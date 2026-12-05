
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
  800041:	e8 4c 24 00 00       	call   802492 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 20 37 80 00       	push   $0x803720
  80004e:	e8 0a 0b 00 00       	call   800b5d <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 22 37 80 00       	push   $0x803722
  80005e:	e8 fa 0a 00 00       	call   800b5d <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 3b 37 80 00       	push   $0x80373b
  80006e:	e8 ea 0a 00 00       	call   800b5d <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 22 37 80 00       	push   $0x803722
  80007e:	e8 da 0a 00 00       	call   800b5d <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 20 37 80 00       	push   $0x803720
  80008e:	e8 ca 0a 00 00       	call   800b5d <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp

			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 54 37 80 00       	push   $0x803754
  8000a5:	e8 8c 11 00 00       	call   801236 <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			NumOfElements = strtol(Line, NULL, 10) ;
  8000ad:	83 ec 04             	sub    $0x4,%esp
  8000b0:	6a 0a                	push   $0xa
  8000b2:	6a 00                	push   $0x0
  8000b4:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  8000ba:	50                   	push   %eax
  8000bb:	e8 8d 17 00 00       	call   80184d <strtol>
  8000c0:	83 c4 10             	add    $0x10,%esp
  8000c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cprintf("Chose the initialization method:\n") ;
  8000c6:	83 ec 0c             	sub    $0xc,%esp
  8000c9:	68 74 37 80 00       	push   $0x803774
  8000ce:	e8 8a 0a 00 00       	call   800b5d <cprintf>
  8000d3:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000d6:	83 ec 0c             	sub    $0xc,%esp
  8000d9:	68 96 37 80 00       	push   $0x803796
  8000de:	e8 7a 0a 00 00       	call   800b5d <cprintf>
  8000e3:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	68 a4 37 80 00       	push   $0x8037a4
  8000ee:	e8 6a 0a 00 00       	call   800b5d <cprintf>
  8000f3:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000f6:	83 ec 0c             	sub    $0xc,%esp
  8000f9:	68 b3 37 80 00       	push   $0x8037b3
  8000fe:	e8 5a 0a 00 00       	call   800b5d <cprintf>
  800103:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  800106:	83 ec 0c             	sub    $0xc,%esp
  800109:	68 c3 37 80 00       	push   $0x8037c3
  80010e:	e8 4a 0a 00 00       	call   800b5d <cprintf>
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
  80014d:	e8 5a 23 00 00       	call   8024ac <sys_unlock_cons>
		//sys_unlock_cons();

		Elements = malloc(sizeof(int) * NumOfElements) ;
  800152:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800155:	c1 e0 02             	shl    $0x2,%eax
  800158:	83 ec 0c             	sub    $0xc,%esp
  80015b:	50                   	push   %eax
  80015c:	e8 f6 1c 00 00       	call   801e57 <malloc>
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
  8001d5:	e8 b8 22 00 00       	call   802492 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001da:	83 ec 0c             	sub    $0xc,%esp
  8001dd:	68 cc 37 80 00       	push   $0x8037cc
  8001e2:	e8 76 09 00 00       	call   800b5d <cprintf>
  8001e7:	83 c4 10             	add    $0x10,%esp
			//		PrintElements(Elements, NumOfElements);
		}
		sys_unlock_cons();
  8001ea:	e8 bd 22 00 00       	call   8024ac <sys_unlock_cons>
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
  80020c:	68 00 38 80 00       	push   $0x803800
  800211:	6a 54                	push   $0x54
  800213:	68 22 38 80 00       	push   $0x803822
  800218:	e8 72 06 00 00       	call   80088f <_panic>
		else
		{
			//			sys_lock_cons();
			sys_lock_cons();
  80021d:	e8 70 22 00 00       	call   802492 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800222:	83 ec 0c             	sub    $0xc,%esp
  800225:	68 40 38 80 00       	push   $0x803840
  80022a:	e8 2e 09 00 00       	call   800b5d <cprintf>
  80022f:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800232:	83 ec 0c             	sub    $0xc,%esp
  800235:	68 74 38 80 00       	push   $0x803874
  80023a:	e8 1e 09 00 00       	call   800b5d <cprintf>
  80023f:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 a8 38 80 00       	push   $0x8038a8
  80024a:	e8 0e 09 00 00       	call   800b5d <cprintf>
  80024f:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800252:	e8 55 22 00 00       	call   8024ac <sys_unlock_cons>
			//			sys_unlock_cons();


		}

		free(Elements) ;
  800257:	83 ec 0c             	sub    $0xc,%esp
  80025a:	ff 75 ec             	pushl  -0x14(%ebp)
  80025d:	e8 3b 1e 00 00       	call   80209d <free>
  800262:	83 c4 10             	add    $0x10,%esp

		//		sys_lock_cons();
		sys_lock_cons();
  800265:	e8 28 22 00 00       	call   802492 <sys_lock_cons>
		{
			Chose = 0 ;
  80026a:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  80026e:	eb 42                	jmp    8002b2 <_main+0x27a>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800270:	83 ec 0c             	sub    $0xc,%esp
  800273:	68 da 38 80 00       	push   $0x8038da
  800278:	e8 e0 08 00 00       	call   800b5d <cprintf>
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
  8002be:	e8 e9 21 00 00       	call   8024ac <sys_unlock_cons>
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
  800570:	68 20 37 80 00       	push   $0x803720
  800575:	e8 e3 05 00 00       	call   800b5d <cprintf>
  80057a:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  80057d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800580:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800587:	8b 45 08             	mov    0x8(%ebp),%eax
  80058a:	01 d0                	add    %edx,%eax
  80058c:	8b 00                	mov    (%eax),%eax
  80058e:	83 ec 08             	sub    $0x8,%esp
  800591:	50                   	push   %eax
  800592:	68 f8 38 80 00       	push   $0x8038f8
  800597:	e8 c1 05 00 00       	call   800b5d <cprintf>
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
  8005c0:	68 fd 38 80 00       	push   $0x8038fd
  8005c5:	e8 93 05 00 00       	call   800b5d <cprintf>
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
  8005e4:	e8 f1 1f 00 00       	call   8025da <sys_cputc>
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
  8005f5:	e8 7f 1e 00 00       	call   802479 <sys_cgetc>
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
  80061e:	e8 e7 20 00 00       	call   80270a <sys_getenvindex>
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
  80063d:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800642:	a1 24 50 80 00       	mov    0x805024,%eax
  800647:	8a 40 18             	mov    0x18(%eax),%al
  80064a:	84 c0                	test   %al,%al
  80064c:	74 0d                	je     80065b <libmain+0x49>
		binaryname = myEnv->prog_name;
  80064e:	a1 24 50 80 00       	mov    0x805024,%eax
  800653:	83 c0 18             	add    $0x18,%eax
  800656:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80065b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80065f:	7e 0a                	jle    80066b <libmain+0x59>
		binaryname = argv[0];
  800661:	8b 45 0c             	mov    0xc(%ebp),%eax
  800664:	8b 00                	mov    (%eax),%eax
  800666:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  80066b:	83 ec 08             	sub    $0x8,%esp
  80066e:	ff 75 0c             	pushl  0xc(%ebp)
  800671:	ff 75 08             	pushl  0x8(%ebp)
  800674:	e8 bf f9 ff ff       	call   800038 <_main>
  800679:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80067c:	a1 00 50 80 00       	mov    0x805000,%eax
  800681:	85 c0                	test   %eax,%eax
  800683:	0f 84 d4 01 00 00    	je     80085d <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800689:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80068f:	bb 7f 3a 80 00       	mov    $0x803a7f,%ebx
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
  8006c7:	e8 3e 22 00 00       	call   80290a <sys_utilities>
  8006cc:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006cf:	e8 be 1d 00 00       	call   802492 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006d4:	83 ec 0c             	sub    $0xc,%esp
  8006d7:	68 1c 39 80 00       	push   $0x80391c
  8006dc:	e8 7c 04 00 00       	call   800b5d <cprintf>
  8006e1:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006e4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006e7:	85 c0                	test   %eax,%eax
  8006e9:	74 58                	je     800743 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006eb:	e8 38 22 00 00       	call   802928 <sys_get_optimal_num_faults>
  8006f0:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006f3:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006f9:	bb e3 3a 80 00       	mov    $0x803ae3,%ebx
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
  800726:	e8 df 21 00 00       	call   80290a <sys_utilities>
  80072b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80072e:	83 ec 08             	sub    $0x8,%esp
  800731:	ff 75 dc             	pushl  -0x24(%ebp)
  800734:	68 44 39 80 00       	push   $0x803944
  800739:	e8 1f 04 00 00       	call   800b5d <cprintf>
  80073e:	83 c4 10             	add    $0x10,%esp
  800741:	eb 59                	jmp    80079c <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800743:	a1 24 50 80 00       	mov    0x805024,%eax
  800748:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80074e:	a1 24 50 80 00       	mov    0x805024,%eax
  800753:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800759:	83 ec 04             	sub    $0x4,%esp
  80075c:	52                   	push   %edx
  80075d:	50                   	push   %eax
  80075e:	68 68 39 80 00       	push   $0x803968
  800763:	e8 f5 03 00 00       	call   800b5d <cprintf>
  800768:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80076b:	a1 24 50 80 00       	mov    0x805024,%eax
  800770:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800776:	a1 24 50 80 00       	mov    0x805024,%eax
  80077b:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800781:	a1 24 50 80 00       	mov    0x805024,%eax
  800786:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80078c:	51                   	push   %ecx
  80078d:	52                   	push   %edx
  80078e:	50                   	push   %eax
  80078f:	68 94 39 80 00       	push   $0x803994
  800794:	e8 c4 03 00 00       	call   800b5d <cprintf>
  800799:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80079c:	a1 24 50 80 00       	mov    0x805024,%eax
  8007a1:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8007a7:	83 ec 08             	sub    $0x8,%esp
  8007aa:	50                   	push   %eax
  8007ab:	68 f1 39 80 00       	push   $0x8039f1
  8007b0:	e8 a8 03 00 00       	call   800b5d <cprintf>
  8007b5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8007b8:	83 ec 0c             	sub    $0xc,%esp
  8007bb:	68 0a 3a 80 00       	push   $0x803a0a
  8007c0:	e8 98 03 00 00       	call   800b5d <cprintf>
  8007c5:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007c8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8007cf:	eb 29                	jmp    8007fa <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8007d1:	a1 24 50 80 00       	mov    0x805024,%eax
  8007d6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007d9:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007df:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8007e3:	83 ec 04             	sub    $0x4,%esp
  8007e6:	50                   	push   %eax
  8007e7:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007ea:	68 26 3a 80 00       	push   $0x803a26
  8007ef:	e8 69 03 00 00       	call   800b5d <cprintf>
  8007f4:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007f7:	ff 45 e4             	incl   -0x1c(%ebp)
  8007fa:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007fe:	7e d1                	jle    8007d1 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800800:	83 ec 0c             	sub    $0xc,%esp
  800803:	68 35 3a 80 00       	push   $0x803a35
  800808:	e8 50 03 00 00       	call   800b5d <cprintf>
  80080d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800810:	a1 24 50 80 00       	mov    0x805024,%eax
  800815:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80081b:	83 ec 08             	sub    $0x8,%esp
  80081e:	50                   	push   %eax
  80081f:	68 3c 3a 80 00       	push   $0x803a3c
  800824:	e8 34 03 00 00       	call   800b5d <cprintf>
  800829:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80082c:	a1 24 50 80 00       	mov    0x805024,%eax
  800831:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800837:	83 ec 08             	sub    $0x8,%esp
  80083a:	50                   	push   %eax
  80083b:	68 5c 3a 80 00       	push   $0x803a5c
  800840:	e8 18 03 00 00       	call   800b5d <cprintf>
  800845:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800848:	83 ec 0c             	sub    $0xc,%esp
  80084b:	68 1c 39 80 00       	push   $0x80391c
  800850:	e8 08 03 00 00       	call   800b5d <cprintf>
  800855:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800858:	e8 4f 1c 00 00       	call   8024ac <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80085d:	e8 1f 00 00 00       	call   800881 <exit>
}
  800862:	90                   	nop
  800863:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800866:	5b                   	pop    %ebx
  800867:	5e                   	pop    %esi
  800868:	5f                   	pop    %edi
  800869:	5d                   	pop    %ebp
  80086a:	c3                   	ret    

0080086b <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80086b:	55                   	push   %ebp
  80086c:	89 e5                	mov    %esp,%ebp
  80086e:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800871:	83 ec 0c             	sub    $0xc,%esp
  800874:	6a 00                	push   $0x0
  800876:	e8 5b 1e 00 00       	call   8026d6 <sys_destroy_env>
  80087b:	83 c4 10             	add    $0x10,%esp
}
  80087e:	90                   	nop
  80087f:	c9                   	leave  
  800880:	c3                   	ret    

00800881 <exit>:

void
exit(void)
{
  800881:	55                   	push   %ebp
  800882:	89 e5                	mov    %esp,%ebp
  800884:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800887:	e8 b0 1e 00 00       	call   80273c <sys_exit_env>
}
  80088c:	90                   	nop
  80088d:	c9                   	leave  
  80088e:	c3                   	ret    

0080088f <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80088f:	55                   	push   %ebp
  800890:	89 e5                	mov    %esp,%ebp
  800892:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800895:	8d 45 10             	lea    0x10(%ebp),%eax
  800898:	83 c0 04             	add    $0x4,%eax
  80089b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80089e:	a1 28 51 80 00       	mov    0x805128,%eax
  8008a3:	85 c0                	test   %eax,%eax
  8008a5:	74 16                	je     8008bd <_panic+0x2e>
		cprintf("%s: ", argv0);
  8008a7:	a1 28 51 80 00       	mov    0x805128,%eax
  8008ac:	83 ec 08             	sub    $0x8,%esp
  8008af:	50                   	push   %eax
  8008b0:	68 48 3b 80 00       	push   $0x803b48
  8008b5:	e8 a3 02 00 00       	call   800b5d <cprintf>
  8008ba:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8008bd:	a1 04 50 80 00       	mov    0x805004,%eax
  8008c2:	83 ec 0c             	sub    $0xc,%esp
  8008c5:	ff 75 0c             	pushl  0xc(%ebp)
  8008c8:	ff 75 08             	pushl  0x8(%ebp)
  8008cb:	50                   	push   %eax
  8008cc:	68 50 3b 80 00       	push   $0x803b50
  8008d1:	6a 74                	push   $0x74
  8008d3:	e8 b2 02 00 00       	call   800b8a <cprintf_colored>
  8008d8:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8008db:	8b 45 10             	mov    0x10(%ebp),%eax
  8008de:	83 ec 08             	sub    $0x8,%esp
  8008e1:	ff 75 f4             	pushl  -0xc(%ebp)
  8008e4:	50                   	push   %eax
  8008e5:	e8 04 02 00 00       	call   800aee <vcprintf>
  8008ea:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008ed:	83 ec 08             	sub    $0x8,%esp
  8008f0:	6a 00                	push   $0x0
  8008f2:	68 78 3b 80 00       	push   $0x803b78
  8008f7:	e8 f2 01 00 00       	call   800aee <vcprintf>
  8008fc:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008ff:	e8 7d ff ff ff       	call   800881 <exit>

	// should not return here
	while (1) ;
  800904:	eb fe                	jmp    800904 <_panic+0x75>

00800906 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800906:	55                   	push   %ebp
  800907:	89 e5                	mov    %esp,%ebp
  800909:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  80090c:	a1 24 50 80 00       	mov    0x805024,%eax
  800911:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800917:	8b 45 0c             	mov    0xc(%ebp),%eax
  80091a:	39 c2                	cmp    %eax,%edx
  80091c:	74 14                	je     800932 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  80091e:	83 ec 04             	sub    $0x4,%esp
  800921:	68 7c 3b 80 00       	push   $0x803b7c
  800926:	6a 26                	push   $0x26
  800928:	68 c8 3b 80 00       	push   $0x803bc8
  80092d:	e8 5d ff ff ff       	call   80088f <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800932:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800939:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800940:	e9 c5 00 00 00       	jmp    800a0a <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800945:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800948:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80094f:	8b 45 08             	mov    0x8(%ebp),%eax
  800952:	01 d0                	add    %edx,%eax
  800954:	8b 00                	mov    (%eax),%eax
  800956:	85 c0                	test   %eax,%eax
  800958:	75 08                	jne    800962 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80095a:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80095d:	e9 a5 00 00 00       	jmp    800a07 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800962:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800969:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800970:	eb 69                	jmp    8009db <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800972:	a1 24 50 80 00       	mov    0x805024,%eax
  800977:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80097d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800980:	89 d0                	mov    %edx,%eax
  800982:	01 c0                	add    %eax,%eax
  800984:	01 d0                	add    %edx,%eax
  800986:	c1 e0 03             	shl    $0x3,%eax
  800989:	01 c8                	add    %ecx,%eax
  80098b:	8a 40 04             	mov    0x4(%eax),%al
  80098e:	84 c0                	test   %al,%al
  800990:	75 46                	jne    8009d8 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800992:	a1 24 50 80 00       	mov    0x805024,%eax
  800997:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80099d:	8b 55 e8             	mov    -0x18(%ebp),%edx
  8009a0:	89 d0                	mov    %edx,%eax
  8009a2:	01 c0                	add    %eax,%eax
  8009a4:	01 d0                	add    %edx,%eax
  8009a6:	c1 e0 03             	shl    $0x3,%eax
  8009a9:	01 c8                	add    %ecx,%eax
  8009ab:	8b 00                	mov    (%eax),%eax
  8009ad:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8009b0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8009b3:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8009b8:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8009ba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009bd:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8009c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8009c7:	01 c8                	add    %ecx,%eax
  8009c9:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8009cb:	39 c2                	cmp    %eax,%edx
  8009cd:	75 09                	jne    8009d8 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8009cf:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8009d6:	eb 15                	jmp    8009ed <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009d8:	ff 45 e8             	incl   -0x18(%ebp)
  8009db:	a1 24 50 80 00       	mov    0x805024,%eax
  8009e0:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8009e6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009e9:	39 c2                	cmp    %eax,%edx
  8009eb:	77 85                	ja     800972 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009ed:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009f1:	75 14                	jne    800a07 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009f3:	83 ec 04             	sub    $0x4,%esp
  8009f6:	68 d4 3b 80 00       	push   $0x803bd4
  8009fb:	6a 3a                	push   $0x3a
  8009fd:	68 c8 3b 80 00       	push   $0x803bc8
  800a02:	e8 88 fe ff ff       	call   80088f <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800a07:	ff 45 f0             	incl   -0x10(%ebp)
  800a0a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a0d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800a10:	0f 8c 2f ff ff ff    	jl     800945 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800a16:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a1d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800a24:	eb 26                	jmp    800a4c <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800a26:	a1 24 50 80 00       	mov    0x805024,%eax
  800a2b:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800a31:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a34:	89 d0                	mov    %edx,%eax
  800a36:	01 c0                	add    %eax,%eax
  800a38:	01 d0                	add    %edx,%eax
  800a3a:	c1 e0 03             	shl    $0x3,%eax
  800a3d:	01 c8                	add    %ecx,%eax
  800a3f:	8a 40 04             	mov    0x4(%eax),%al
  800a42:	3c 01                	cmp    $0x1,%al
  800a44:	75 03                	jne    800a49 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a46:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a49:	ff 45 e0             	incl   -0x20(%ebp)
  800a4c:	a1 24 50 80 00       	mov    0x805024,%eax
  800a51:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a57:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a5a:	39 c2                	cmp    %eax,%edx
  800a5c:	77 c8                	ja     800a26 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a5e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a61:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a64:	74 14                	je     800a7a <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a66:	83 ec 04             	sub    $0x4,%esp
  800a69:	68 28 3c 80 00       	push   $0x803c28
  800a6e:	6a 44                	push   $0x44
  800a70:	68 c8 3b 80 00       	push   $0x803bc8
  800a75:	e8 15 fe ff ff       	call   80088f <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a7a:	90                   	nop
  800a7b:	c9                   	leave  
  800a7c:	c3                   	ret    

00800a7d <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a7d:	55                   	push   %ebp
  800a7e:	89 e5                	mov    %esp,%ebp
  800a80:	53                   	push   %ebx
  800a81:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a84:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a87:	8b 00                	mov    (%eax),%eax
  800a89:	8d 48 01             	lea    0x1(%eax),%ecx
  800a8c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a8f:	89 0a                	mov    %ecx,(%edx)
  800a91:	8b 55 08             	mov    0x8(%ebp),%edx
  800a94:	88 d1                	mov    %dl,%cl
  800a96:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a99:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa0:	8b 00                	mov    (%eax),%eax
  800aa2:	3d ff 00 00 00       	cmp    $0xff,%eax
  800aa7:	75 30                	jne    800ad9 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800aa9:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800aaf:	a0 40 50 80 00       	mov    0x805040,%al
  800ab4:	0f b6 c0             	movzbl %al,%eax
  800ab7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800aba:	8b 09                	mov    (%ecx),%ecx
  800abc:	89 cb                	mov    %ecx,%ebx
  800abe:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ac1:	83 c1 08             	add    $0x8,%ecx
  800ac4:	52                   	push   %edx
  800ac5:	50                   	push   %eax
  800ac6:	53                   	push   %ebx
  800ac7:	51                   	push   %ecx
  800ac8:	e8 81 19 00 00       	call   80244e <sys_cputs>
  800acd:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800ad0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ad3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800ad9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800adc:	8b 40 04             	mov    0x4(%eax),%eax
  800adf:	8d 50 01             	lea    0x1(%eax),%edx
  800ae2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ae5:	89 50 04             	mov    %edx,0x4(%eax)
}
  800ae8:	90                   	nop
  800ae9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800aec:	c9                   	leave  
  800aed:	c3                   	ret    

00800aee <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800aee:	55                   	push   %ebp
  800aef:	89 e5                	mov    %esp,%ebp
  800af1:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800af7:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800afe:	00 00 00 
	b.cnt = 0;
  800b01:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800b08:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800b0b:	ff 75 0c             	pushl  0xc(%ebp)
  800b0e:	ff 75 08             	pushl  0x8(%ebp)
  800b11:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b17:	50                   	push   %eax
  800b18:	68 7d 0a 80 00       	push   $0x800a7d
  800b1d:	e8 5a 02 00 00       	call   800d7c <vprintfmt>
  800b22:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800b25:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800b2b:	a0 40 50 80 00       	mov    0x805040,%al
  800b30:	0f b6 c0             	movzbl %al,%eax
  800b33:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800b39:	52                   	push   %edx
  800b3a:	50                   	push   %eax
  800b3b:	51                   	push   %ecx
  800b3c:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b42:	83 c0 08             	add    $0x8,%eax
  800b45:	50                   	push   %eax
  800b46:	e8 03 19 00 00       	call   80244e <sys_cputs>
  800b4b:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b4e:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
	return b.cnt;
  800b55:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b5b:	c9                   	leave  
  800b5c:	c3                   	ret    

00800b5d <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b5d:	55                   	push   %ebp
  800b5e:	89 e5                	mov    %esp,%ebp
  800b60:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b63:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	va_start(ap, fmt);
  800b6a:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b6d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b70:	8b 45 08             	mov    0x8(%ebp),%eax
  800b73:	83 ec 08             	sub    $0x8,%esp
  800b76:	ff 75 f4             	pushl  -0xc(%ebp)
  800b79:	50                   	push   %eax
  800b7a:	e8 6f ff ff ff       	call   800aee <vcprintf>
  800b7f:	83 c4 10             	add    $0x10,%esp
  800b82:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b85:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b88:	c9                   	leave  
  800b89:	c3                   	ret    

00800b8a <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b8a:	55                   	push   %ebp
  800b8b:	89 e5                	mov    %esp,%ebp
  800b8d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b90:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b97:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9a:	c1 e0 08             	shl    $0x8,%eax
  800b9d:	a3 2c 51 80 00       	mov    %eax,0x80512c
	va_start(ap, fmt);
  800ba2:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ba5:	83 c0 04             	add    $0x4,%eax
  800ba8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800bab:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bae:	83 ec 08             	sub    $0x8,%esp
  800bb1:	ff 75 f4             	pushl  -0xc(%ebp)
  800bb4:	50                   	push   %eax
  800bb5:	e8 34 ff ff ff       	call   800aee <vcprintf>
  800bba:	83 c4 10             	add    $0x10,%esp
  800bbd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800bc0:	c7 05 2c 51 80 00 00 	movl   $0x700,0x80512c
  800bc7:	07 00 00 

	return cnt;
  800bca:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bcd:	c9                   	leave  
  800bce:	c3                   	ret    

00800bcf <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800bcf:	55                   	push   %ebp
  800bd0:	89 e5                	mov    %esp,%ebp
  800bd2:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800bd5:	e8 b8 18 00 00       	call   802492 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800bda:	8d 45 0c             	lea    0xc(%ebp),%eax
  800bdd:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800be0:	8b 45 08             	mov    0x8(%ebp),%eax
  800be3:	83 ec 08             	sub    $0x8,%esp
  800be6:	ff 75 f4             	pushl  -0xc(%ebp)
  800be9:	50                   	push   %eax
  800bea:	e8 ff fe ff ff       	call   800aee <vcprintf>
  800bef:	83 c4 10             	add    $0x10,%esp
  800bf2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800bf5:	e8 b2 18 00 00       	call   8024ac <sys_unlock_cons>
	return cnt;
  800bfa:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bfd:	c9                   	leave  
  800bfe:	c3                   	ret    

00800bff <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800bff:	55                   	push   %ebp
  800c00:	89 e5                	mov    %esp,%ebp
  800c02:	53                   	push   %ebx
  800c03:	83 ec 14             	sub    $0x14,%esp
  800c06:	8b 45 10             	mov    0x10(%ebp),%eax
  800c09:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800c0c:	8b 45 14             	mov    0x14(%ebp),%eax
  800c0f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800c12:	8b 45 18             	mov    0x18(%ebp),%eax
  800c15:	ba 00 00 00 00       	mov    $0x0,%edx
  800c1a:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c1d:	77 55                	ja     800c74 <printnum+0x75>
  800c1f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c22:	72 05                	jb     800c29 <printnum+0x2a>
  800c24:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800c27:	77 4b                	ja     800c74 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800c29:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800c2c:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800c2f:	8b 45 18             	mov    0x18(%ebp),%eax
  800c32:	ba 00 00 00 00       	mov    $0x0,%edx
  800c37:	52                   	push   %edx
  800c38:	50                   	push   %eax
  800c39:	ff 75 f4             	pushl  -0xc(%ebp)
  800c3c:	ff 75 f0             	pushl  -0x10(%ebp)
  800c3f:	e8 5c 28 00 00       	call   8034a0 <__udivdi3>
  800c44:	83 c4 10             	add    $0x10,%esp
  800c47:	83 ec 04             	sub    $0x4,%esp
  800c4a:	ff 75 20             	pushl  0x20(%ebp)
  800c4d:	53                   	push   %ebx
  800c4e:	ff 75 18             	pushl  0x18(%ebp)
  800c51:	52                   	push   %edx
  800c52:	50                   	push   %eax
  800c53:	ff 75 0c             	pushl  0xc(%ebp)
  800c56:	ff 75 08             	pushl  0x8(%ebp)
  800c59:	e8 a1 ff ff ff       	call   800bff <printnum>
  800c5e:	83 c4 20             	add    $0x20,%esp
  800c61:	eb 1a                	jmp    800c7d <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c63:	83 ec 08             	sub    $0x8,%esp
  800c66:	ff 75 0c             	pushl  0xc(%ebp)
  800c69:	ff 75 20             	pushl  0x20(%ebp)
  800c6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6f:	ff d0                	call   *%eax
  800c71:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c74:	ff 4d 1c             	decl   0x1c(%ebp)
  800c77:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c7b:	7f e6                	jg     800c63 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c7d:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c80:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c85:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c88:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c8b:	53                   	push   %ebx
  800c8c:	51                   	push   %ecx
  800c8d:	52                   	push   %edx
  800c8e:	50                   	push   %eax
  800c8f:	e8 1c 29 00 00       	call   8035b0 <__umoddi3>
  800c94:	83 c4 10             	add    $0x10,%esp
  800c97:	05 94 3e 80 00       	add    $0x803e94,%eax
  800c9c:	8a 00                	mov    (%eax),%al
  800c9e:	0f be c0             	movsbl %al,%eax
  800ca1:	83 ec 08             	sub    $0x8,%esp
  800ca4:	ff 75 0c             	pushl  0xc(%ebp)
  800ca7:	50                   	push   %eax
  800ca8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cab:	ff d0                	call   *%eax
  800cad:	83 c4 10             	add    $0x10,%esp
}
  800cb0:	90                   	nop
  800cb1:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800cb4:	c9                   	leave  
  800cb5:	c3                   	ret    

00800cb6 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800cb6:	55                   	push   %ebp
  800cb7:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800cb9:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800cbd:	7e 1c                	jle    800cdb <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800cbf:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc2:	8b 00                	mov    (%eax),%eax
  800cc4:	8d 50 08             	lea    0x8(%eax),%edx
  800cc7:	8b 45 08             	mov    0x8(%ebp),%eax
  800cca:	89 10                	mov    %edx,(%eax)
  800ccc:	8b 45 08             	mov    0x8(%ebp),%eax
  800ccf:	8b 00                	mov    (%eax),%eax
  800cd1:	83 e8 08             	sub    $0x8,%eax
  800cd4:	8b 50 04             	mov    0x4(%eax),%edx
  800cd7:	8b 00                	mov    (%eax),%eax
  800cd9:	eb 40                	jmp    800d1b <getuint+0x65>
	else if (lflag)
  800cdb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cdf:	74 1e                	je     800cff <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800ce1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce4:	8b 00                	mov    (%eax),%eax
  800ce6:	8d 50 04             	lea    0x4(%eax),%edx
  800ce9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cec:	89 10                	mov    %edx,(%eax)
  800cee:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf1:	8b 00                	mov    (%eax),%eax
  800cf3:	83 e8 04             	sub    $0x4,%eax
  800cf6:	8b 00                	mov    (%eax),%eax
  800cf8:	ba 00 00 00 00       	mov    $0x0,%edx
  800cfd:	eb 1c                	jmp    800d1b <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800cff:	8b 45 08             	mov    0x8(%ebp),%eax
  800d02:	8b 00                	mov    (%eax),%eax
  800d04:	8d 50 04             	lea    0x4(%eax),%edx
  800d07:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0a:	89 10                	mov    %edx,(%eax)
  800d0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0f:	8b 00                	mov    (%eax),%eax
  800d11:	83 e8 04             	sub    $0x4,%eax
  800d14:	8b 00                	mov    (%eax),%eax
  800d16:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800d1b:	5d                   	pop    %ebp
  800d1c:	c3                   	ret    

00800d1d <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800d1d:	55                   	push   %ebp
  800d1e:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800d20:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800d24:	7e 1c                	jle    800d42 <getint+0x25>
		return va_arg(*ap, long long);
  800d26:	8b 45 08             	mov    0x8(%ebp),%eax
  800d29:	8b 00                	mov    (%eax),%eax
  800d2b:	8d 50 08             	lea    0x8(%eax),%edx
  800d2e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d31:	89 10                	mov    %edx,(%eax)
  800d33:	8b 45 08             	mov    0x8(%ebp),%eax
  800d36:	8b 00                	mov    (%eax),%eax
  800d38:	83 e8 08             	sub    $0x8,%eax
  800d3b:	8b 50 04             	mov    0x4(%eax),%edx
  800d3e:	8b 00                	mov    (%eax),%eax
  800d40:	eb 38                	jmp    800d7a <getint+0x5d>
	else if (lflag)
  800d42:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d46:	74 1a                	je     800d62 <getint+0x45>
		return va_arg(*ap, long);
  800d48:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4b:	8b 00                	mov    (%eax),%eax
  800d4d:	8d 50 04             	lea    0x4(%eax),%edx
  800d50:	8b 45 08             	mov    0x8(%ebp),%eax
  800d53:	89 10                	mov    %edx,(%eax)
  800d55:	8b 45 08             	mov    0x8(%ebp),%eax
  800d58:	8b 00                	mov    (%eax),%eax
  800d5a:	83 e8 04             	sub    $0x4,%eax
  800d5d:	8b 00                	mov    (%eax),%eax
  800d5f:	99                   	cltd   
  800d60:	eb 18                	jmp    800d7a <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d62:	8b 45 08             	mov    0x8(%ebp),%eax
  800d65:	8b 00                	mov    (%eax),%eax
  800d67:	8d 50 04             	lea    0x4(%eax),%edx
  800d6a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6d:	89 10                	mov    %edx,(%eax)
  800d6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d72:	8b 00                	mov    (%eax),%eax
  800d74:	83 e8 04             	sub    $0x4,%eax
  800d77:	8b 00                	mov    (%eax),%eax
  800d79:	99                   	cltd   
}
  800d7a:	5d                   	pop    %ebp
  800d7b:	c3                   	ret    

00800d7c <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d7c:	55                   	push   %ebp
  800d7d:	89 e5                	mov    %esp,%ebp
  800d7f:	56                   	push   %esi
  800d80:	53                   	push   %ebx
  800d81:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d84:	eb 17                	jmp    800d9d <vprintfmt+0x21>
			if (ch == '\0')
  800d86:	85 db                	test   %ebx,%ebx
  800d88:	0f 84 c1 03 00 00    	je     80114f <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d8e:	83 ec 08             	sub    $0x8,%esp
  800d91:	ff 75 0c             	pushl  0xc(%ebp)
  800d94:	53                   	push   %ebx
  800d95:	8b 45 08             	mov    0x8(%ebp),%eax
  800d98:	ff d0                	call   *%eax
  800d9a:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d9d:	8b 45 10             	mov    0x10(%ebp),%eax
  800da0:	8d 50 01             	lea    0x1(%eax),%edx
  800da3:	89 55 10             	mov    %edx,0x10(%ebp)
  800da6:	8a 00                	mov    (%eax),%al
  800da8:	0f b6 d8             	movzbl %al,%ebx
  800dab:	83 fb 25             	cmp    $0x25,%ebx
  800dae:	75 d6                	jne    800d86 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800db0:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800db4:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800dbb:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800dc2:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800dc9:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800dd0:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd3:	8d 50 01             	lea    0x1(%eax),%edx
  800dd6:	89 55 10             	mov    %edx,0x10(%ebp)
  800dd9:	8a 00                	mov    (%eax),%al
  800ddb:	0f b6 d8             	movzbl %al,%ebx
  800dde:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800de1:	83 f8 5b             	cmp    $0x5b,%eax
  800de4:	0f 87 3d 03 00 00    	ja     801127 <vprintfmt+0x3ab>
  800dea:	8b 04 85 b8 3e 80 00 	mov    0x803eb8(,%eax,4),%eax
  800df1:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800df3:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800df7:	eb d7                	jmp    800dd0 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800df9:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800dfd:	eb d1                	jmp    800dd0 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800dff:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800e06:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800e09:	89 d0                	mov    %edx,%eax
  800e0b:	c1 e0 02             	shl    $0x2,%eax
  800e0e:	01 d0                	add    %edx,%eax
  800e10:	01 c0                	add    %eax,%eax
  800e12:	01 d8                	add    %ebx,%eax
  800e14:	83 e8 30             	sub    $0x30,%eax
  800e17:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800e1a:	8b 45 10             	mov    0x10(%ebp),%eax
  800e1d:	8a 00                	mov    (%eax),%al
  800e1f:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800e22:	83 fb 2f             	cmp    $0x2f,%ebx
  800e25:	7e 3e                	jle    800e65 <vprintfmt+0xe9>
  800e27:	83 fb 39             	cmp    $0x39,%ebx
  800e2a:	7f 39                	jg     800e65 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800e2c:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800e2f:	eb d5                	jmp    800e06 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800e31:	8b 45 14             	mov    0x14(%ebp),%eax
  800e34:	83 c0 04             	add    $0x4,%eax
  800e37:	89 45 14             	mov    %eax,0x14(%ebp)
  800e3a:	8b 45 14             	mov    0x14(%ebp),%eax
  800e3d:	83 e8 04             	sub    $0x4,%eax
  800e40:	8b 00                	mov    (%eax),%eax
  800e42:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800e45:	eb 1f                	jmp    800e66 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e47:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e4b:	79 83                	jns    800dd0 <vprintfmt+0x54>
				width = 0;
  800e4d:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e54:	e9 77 ff ff ff       	jmp    800dd0 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e59:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e60:	e9 6b ff ff ff       	jmp    800dd0 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e65:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e66:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e6a:	0f 89 60 ff ff ff    	jns    800dd0 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e70:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e73:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e76:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e7d:	e9 4e ff ff ff       	jmp    800dd0 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e82:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e85:	e9 46 ff ff ff       	jmp    800dd0 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e8a:	8b 45 14             	mov    0x14(%ebp),%eax
  800e8d:	83 c0 04             	add    $0x4,%eax
  800e90:	89 45 14             	mov    %eax,0x14(%ebp)
  800e93:	8b 45 14             	mov    0x14(%ebp),%eax
  800e96:	83 e8 04             	sub    $0x4,%eax
  800e99:	8b 00                	mov    (%eax),%eax
  800e9b:	83 ec 08             	sub    $0x8,%esp
  800e9e:	ff 75 0c             	pushl  0xc(%ebp)
  800ea1:	50                   	push   %eax
  800ea2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea5:	ff d0                	call   *%eax
  800ea7:	83 c4 10             	add    $0x10,%esp
			break;
  800eaa:	e9 9b 02 00 00       	jmp    80114a <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800eaf:	8b 45 14             	mov    0x14(%ebp),%eax
  800eb2:	83 c0 04             	add    $0x4,%eax
  800eb5:	89 45 14             	mov    %eax,0x14(%ebp)
  800eb8:	8b 45 14             	mov    0x14(%ebp),%eax
  800ebb:	83 e8 04             	sub    $0x4,%eax
  800ebe:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800ec0:	85 db                	test   %ebx,%ebx
  800ec2:	79 02                	jns    800ec6 <vprintfmt+0x14a>
				err = -err;
  800ec4:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800ec6:	83 fb 64             	cmp    $0x64,%ebx
  800ec9:	7f 0b                	jg     800ed6 <vprintfmt+0x15a>
  800ecb:	8b 34 9d 00 3d 80 00 	mov    0x803d00(,%ebx,4),%esi
  800ed2:	85 f6                	test   %esi,%esi
  800ed4:	75 19                	jne    800eef <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ed6:	53                   	push   %ebx
  800ed7:	68 a5 3e 80 00       	push   $0x803ea5
  800edc:	ff 75 0c             	pushl  0xc(%ebp)
  800edf:	ff 75 08             	pushl  0x8(%ebp)
  800ee2:	e8 70 02 00 00       	call   801157 <printfmt>
  800ee7:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800eea:	e9 5b 02 00 00       	jmp    80114a <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800eef:	56                   	push   %esi
  800ef0:	68 ae 3e 80 00       	push   $0x803eae
  800ef5:	ff 75 0c             	pushl  0xc(%ebp)
  800ef8:	ff 75 08             	pushl  0x8(%ebp)
  800efb:	e8 57 02 00 00       	call   801157 <printfmt>
  800f00:	83 c4 10             	add    $0x10,%esp
			break;
  800f03:	e9 42 02 00 00       	jmp    80114a <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800f08:	8b 45 14             	mov    0x14(%ebp),%eax
  800f0b:	83 c0 04             	add    $0x4,%eax
  800f0e:	89 45 14             	mov    %eax,0x14(%ebp)
  800f11:	8b 45 14             	mov    0x14(%ebp),%eax
  800f14:	83 e8 04             	sub    $0x4,%eax
  800f17:	8b 30                	mov    (%eax),%esi
  800f19:	85 f6                	test   %esi,%esi
  800f1b:	75 05                	jne    800f22 <vprintfmt+0x1a6>
				p = "(null)";
  800f1d:	be b1 3e 80 00       	mov    $0x803eb1,%esi
			if (width > 0 && padc != '-')
  800f22:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f26:	7e 6d                	jle    800f95 <vprintfmt+0x219>
  800f28:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800f2c:	74 67                	je     800f95 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800f2e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f31:	83 ec 08             	sub    $0x8,%esp
  800f34:	50                   	push   %eax
  800f35:	56                   	push   %esi
  800f36:	e8 26 05 00 00       	call   801461 <strnlen>
  800f3b:	83 c4 10             	add    $0x10,%esp
  800f3e:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800f41:	eb 16                	jmp    800f59 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800f43:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f47:	83 ec 08             	sub    $0x8,%esp
  800f4a:	ff 75 0c             	pushl  0xc(%ebp)
  800f4d:	50                   	push   %eax
  800f4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f51:	ff d0                	call   *%eax
  800f53:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f56:	ff 4d e4             	decl   -0x1c(%ebp)
  800f59:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f5d:	7f e4                	jg     800f43 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f5f:	eb 34                	jmp    800f95 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f61:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f65:	74 1c                	je     800f83 <vprintfmt+0x207>
  800f67:	83 fb 1f             	cmp    $0x1f,%ebx
  800f6a:	7e 05                	jle    800f71 <vprintfmt+0x1f5>
  800f6c:	83 fb 7e             	cmp    $0x7e,%ebx
  800f6f:	7e 12                	jle    800f83 <vprintfmt+0x207>
					putch('?', putdat);
  800f71:	83 ec 08             	sub    $0x8,%esp
  800f74:	ff 75 0c             	pushl  0xc(%ebp)
  800f77:	6a 3f                	push   $0x3f
  800f79:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7c:	ff d0                	call   *%eax
  800f7e:	83 c4 10             	add    $0x10,%esp
  800f81:	eb 0f                	jmp    800f92 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f83:	83 ec 08             	sub    $0x8,%esp
  800f86:	ff 75 0c             	pushl  0xc(%ebp)
  800f89:	53                   	push   %ebx
  800f8a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f8d:	ff d0                	call   *%eax
  800f8f:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f92:	ff 4d e4             	decl   -0x1c(%ebp)
  800f95:	89 f0                	mov    %esi,%eax
  800f97:	8d 70 01             	lea    0x1(%eax),%esi
  800f9a:	8a 00                	mov    (%eax),%al
  800f9c:	0f be d8             	movsbl %al,%ebx
  800f9f:	85 db                	test   %ebx,%ebx
  800fa1:	74 24                	je     800fc7 <vprintfmt+0x24b>
  800fa3:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800fa7:	78 b8                	js     800f61 <vprintfmt+0x1e5>
  800fa9:	ff 4d e0             	decl   -0x20(%ebp)
  800fac:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800fb0:	79 af                	jns    800f61 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fb2:	eb 13                	jmp    800fc7 <vprintfmt+0x24b>
				putch(' ', putdat);
  800fb4:	83 ec 08             	sub    $0x8,%esp
  800fb7:	ff 75 0c             	pushl  0xc(%ebp)
  800fba:	6a 20                	push   $0x20
  800fbc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fbf:	ff d0                	call   *%eax
  800fc1:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fc4:	ff 4d e4             	decl   -0x1c(%ebp)
  800fc7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fcb:	7f e7                	jg     800fb4 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800fcd:	e9 78 01 00 00       	jmp    80114a <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800fd2:	83 ec 08             	sub    $0x8,%esp
  800fd5:	ff 75 e8             	pushl  -0x18(%ebp)
  800fd8:	8d 45 14             	lea    0x14(%ebp),%eax
  800fdb:	50                   	push   %eax
  800fdc:	e8 3c fd ff ff       	call   800d1d <getint>
  800fe1:	83 c4 10             	add    $0x10,%esp
  800fe4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fe7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fed:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ff0:	85 d2                	test   %edx,%edx
  800ff2:	79 23                	jns    801017 <vprintfmt+0x29b>
				putch('-', putdat);
  800ff4:	83 ec 08             	sub    $0x8,%esp
  800ff7:	ff 75 0c             	pushl  0xc(%ebp)
  800ffa:	6a 2d                	push   $0x2d
  800ffc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fff:	ff d0                	call   *%eax
  801001:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801004:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801007:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80100a:	f7 d8                	neg    %eax
  80100c:	83 d2 00             	adc    $0x0,%edx
  80100f:	f7 da                	neg    %edx
  801011:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801014:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801017:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80101e:	e9 bc 00 00 00       	jmp    8010df <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801023:	83 ec 08             	sub    $0x8,%esp
  801026:	ff 75 e8             	pushl  -0x18(%ebp)
  801029:	8d 45 14             	lea    0x14(%ebp),%eax
  80102c:	50                   	push   %eax
  80102d:	e8 84 fc ff ff       	call   800cb6 <getuint>
  801032:	83 c4 10             	add    $0x10,%esp
  801035:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801038:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80103b:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801042:	e9 98 00 00 00       	jmp    8010df <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801047:	83 ec 08             	sub    $0x8,%esp
  80104a:	ff 75 0c             	pushl  0xc(%ebp)
  80104d:	6a 58                	push   $0x58
  80104f:	8b 45 08             	mov    0x8(%ebp),%eax
  801052:	ff d0                	call   *%eax
  801054:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801057:	83 ec 08             	sub    $0x8,%esp
  80105a:	ff 75 0c             	pushl  0xc(%ebp)
  80105d:	6a 58                	push   $0x58
  80105f:	8b 45 08             	mov    0x8(%ebp),%eax
  801062:	ff d0                	call   *%eax
  801064:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801067:	83 ec 08             	sub    $0x8,%esp
  80106a:	ff 75 0c             	pushl  0xc(%ebp)
  80106d:	6a 58                	push   $0x58
  80106f:	8b 45 08             	mov    0x8(%ebp),%eax
  801072:	ff d0                	call   *%eax
  801074:	83 c4 10             	add    $0x10,%esp
			break;
  801077:	e9 ce 00 00 00       	jmp    80114a <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80107c:	83 ec 08             	sub    $0x8,%esp
  80107f:	ff 75 0c             	pushl  0xc(%ebp)
  801082:	6a 30                	push   $0x30
  801084:	8b 45 08             	mov    0x8(%ebp),%eax
  801087:	ff d0                	call   *%eax
  801089:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80108c:	83 ec 08             	sub    $0x8,%esp
  80108f:	ff 75 0c             	pushl  0xc(%ebp)
  801092:	6a 78                	push   $0x78
  801094:	8b 45 08             	mov    0x8(%ebp),%eax
  801097:	ff d0                	call   *%eax
  801099:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80109c:	8b 45 14             	mov    0x14(%ebp),%eax
  80109f:	83 c0 04             	add    $0x4,%eax
  8010a2:	89 45 14             	mov    %eax,0x14(%ebp)
  8010a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8010a8:	83 e8 04             	sub    $0x4,%eax
  8010ab:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8010ad:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010b0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8010b7:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8010be:	eb 1f                	jmp    8010df <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8010c0:	83 ec 08             	sub    $0x8,%esp
  8010c3:	ff 75 e8             	pushl  -0x18(%ebp)
  8010c6:	8d 45 14             	lea    0x14(%ebp),%eax
  8010c9:	50                   	push   %eax
  8010ca:	e8 e7 fb ff ff       	call   800cb6 <getuint>
  8010cf:	83 c4 10             	add    $0x10,%esp
  8010d2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010d5:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8010d8:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8010df:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8010e3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8010e6:	83 ec 04             	sub    $0x4,%esp
  8010e9:	52                   	push   %edx
  8010ea:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010ed:	50                   	push   %eax
  8010ee:	ff 75 f4             	pushl  -0xc(%ebp)
  8010f1:	ff 75 f0             	pushl  -0x10(%ebp)
  8010f4:	ff 75 0c             	pushl  0xc(%ebp)
  8010f7:	ff 75 08             	pushl  0x8(%ebp)
  8010fa:	e8 00 fb ff ff       	call   800bff <printnum>
  8010ff:	83 c4 20             	add    $0x20,%esp
			break;
  801102:	eb 46                	jmp    80114a <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801104:	83 ec 08             	sub    $0x8,%esp
  801107:	ff 75 0c             	pushl  0xc(%ebp)
  80110a:	53                   	push   %ebx
  80110b:	8b 45 08             	mov    0x8(%ebp),%eax
  80110e:	ff d0                	call   *%eax
  801110:	83 c4 10             	add    $0x10,%esp
			break;
  801113:	eb 35                	jmp    80114a <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801115:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  80111c:	eb 2c                	jmp    80114a <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80111e:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
			break;
  801125:	eb 23                	jmp    80114a <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801127:	83 ec 08             	sub    $0x8,%esp
  80112a:	ff 75 0c             	pushl  0xc(%ebp)
  80112d:	6a 25                	push   $0x25
  80112f:	8b 45 08             	mov    0x8(%ebp),%eax
  801132:	ff d0                	call   *%eax
  801134:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801137:	ff 4d 10             	decl   0x10(%ebp)
  80113a:	eb 03                	jmp    80113f <vprintfmt+0x3c3>
  80113c:	ff 4d 10             	decl   0x10(%ebp)
  80113f:	8b 45 10             	mov    0x10(%ebp),%eax
  801142:	48                   	dec    %eax
  801143:	8a 00                	mov    (%eax),%al
  801145:	3c 25                	cmp    $0x25,%al
  801147:	75 f3                	jne    80113c <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801149:	90                   	nop
		}
	}
  80114a:	e9 35 fc ff ff       	jmp    800d84 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80114f:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801150:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801153:	5b                   	pop    %ebx
  801154:	5e                   	pop    %esi
  801155:	5d                   	pop    %ebp
  801156:	c3                   	ret    

00801157 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801157:	55                   	push   %ebp
  801158:	89 e5                	mov    %esp,%ebp
  80115a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80115d:	8d 45 10             	lea    0x10(%ebp),%eax
  801160:	83 c0 04             	add    $0x4,%eax
  801163:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801166:	8b 45 10             	mov    0x10(%ebp),%eax
  801169:	ff 75 f4             	pushl  -0xc(%ebp)
  80116c:	50                   	push   %eax
  80116d:	ff 75 0c             	pushl  0xc(%ebp)
  801170:	ff 75 08             	pushl  0x8(%ebp)
  801173:	e8 04 fc ff ff       	call   800d7c <vprintfmt>
  801178:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80117b:	90                   	nop
  80117c:	c9                   	leave  
  80117d:	c3                   	ret    

0080117e <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80117e:	55                   	push   %ebp
  80117f:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801181:	8b 45 0c             	mov    0xc(%ebp),%eax
  801184:	8b 40 08             	mov    0x8(%eax),%eax
  801187:	8d 50 01             	lea    0x1(%eax),%edx
  80118a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80118d:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801190:	8b 45 0c             	mov    0xc(%ebp),%eax
  801193:	8b 10                	mov    (%eax),%edx
  801195:	8b 45 0c             	mov    0xc(%ebp),%eax
  801198:	8b 40 04             	mov    0x4(%eax),%eax
  80119b:	39 c2                	cmp    %eax,%edx
  80119d:	73 12                	jae    8011b1 <sprintputch+0x33>
		*b->buf++ = ch;
  80119f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011a2:	8b 00                	mov    (%eax),%eax
  8011a4:	8d 48 01             	lea    0x1(%eax),%ecx
  8011a7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8011aa:	89 0a                	mov    %ecx,(%edx)
  8011ac:	8b 55 08             	mov    0x8(%ebp),%edx
  8011af:	88 10                	mov    %dl,(%eax)
}
  8011b1:	90                   	nop
  8011b2:	5d                   	pop    %ebp
  8011b3:	c3                   	ret    

008011b4 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8011b4:	55                   	push   %ebp
  8011b5:	89 e5                	mov    %esp,%ebp
  8011b7:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8011ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bd:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8011c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011c3:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c9:	01 d0                	add    %edx,%eax
  8011cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011ce:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8011d5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011d9:	74 06                	je     8011e1 <vsnprintf+0x2d>
  8011db:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011df:	7f 07                	jg     8011e8 <vsnprintf+0x34>
		return -E_INVAL;
  8011e1:	b8 03 00 00 00       	mov    $0x3,%eax
  8011e6:	eb 20                	jmp    801208 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011e8:	ff 75 14             	pushl  0x14(%ebp)
  8011eb:	ff 75 10             	pushl  0x10(%ebp)
  8011ee:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011f1:	50                   	push   %eax
  8011f2:	68 7e 11 80 00       	push   $0x80117e
  8011f7:	e8 80 fb ff ff       	call   800d7c <vprintfmt>
  8011fc:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011ff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801202:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801205:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801208:	c9                   	leave  
  801209:	c3                   	ret    

0080120a <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80120a:	55                   	push   %ebp
  80120b:	89 e5                	mov    %esp,%ebp
  80120d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801210:	8d 45 10             	lea    0x10(%ebp),%eax
  801213:	83 c0 04             	add    $0x4,%eax
  801216:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801219:	8b 45 10             	mov    0x10(%ebp),%eax
  80121c:	ff 75 f4             	pushl  -0xc(%ebp)
  80121f:	50                   	push   %eax
  801220:	ff 75 0c             	pushl  0xc(%ebp)
  801223:	ff 75 08             	pushl  0x8(%ebp)
  801226:	e8 89 ff ff ff       	call   8011b4 <vsnprintf>
  80122b:	83 c4 10             	add    $0x10,%esp
  80122e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801231:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801234:	c9                   	leave  
  801235:	c3                   	ret    

00801236 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  801236:	55                   	push   %ebp
  801237:	89 e5                	mov    %esp,%ebp
  801239:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  80123c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801240:	74 13                	je     801255 <readline+0x1f>
		cprintf("%s", prompt);
  801242:	83 ec 08             	sub    $0x8,%esp
  801245:	ff 75 08             	pushl  0x8(%ebp)
  801248:	68 28 40 80 00       	push   $0x804028
  80124d:	e8 0b f9 ff ff       	call   800b5d <cprintf>
  801252:	83 c4 10             	add    $0x10,%esp

	i = 0;
  801255:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  80125c:	83 ec 0c             	sub    $0xc,%esp
  80125f:	6a 00                	push   $0x0
  801261:	e8 a2 f3 ff ff       	call   800608 <iscons>
  801266:	83 c4 10             	add    $0x10,%esp
  801269:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  80126c:	e8 7e f3 ff ff       	call   8005ef <getchar>
  801271:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  801274:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801278:	79 22                	jns    80129c <readline+0x66>
			if (c != -E_EOF)
  80127a:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  80127e:	0f 84 ad 00 00 00    	je     801331 <readline+0xfb>
				cprintf("read error: %e\n", c);
  801284:	83 ec 08             	sub    $0x8,%esp
  801287:	ff 75 ec             	pushl  -0x14(%ebp)
  80128a:	68 2b 40 80 00       	push   $0x80402b
  80128f:	e8 c9 f8 ff ff       	call   800b5d <cprintf>
  801294:	83 c4 10             	add    $0x10,%esp
			break;
  801297:	e9 95 00 00 00       	jmp    801331 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  80129c:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8012a0:	7e 34                	jle    8012d6 <readline+0xa0>
  8012a2:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8012a9:	7f 2b                	jg     8012d6 <readline+0xa0>
			if (echoing)
  8012ab:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012af:	74 0e                	je     8012bf <readline+0x89>
				cputchar(c);
  8012b1:	83 ec 0c             	sub    $0xc,%esp
  8012b4:	ff 75 ec             	pushl  -0x14(%ebp)
  8012b7:	e8 14 f3 ff ff       	call   8005d0 <cputchar>
  8012bc:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  8012bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012c2:	8d 50 01             	lea    0x1(%eax),%edx
  8012c5:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8012c8:	89 c2                	mov    %eax,%edx
  8012ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cd:	01 d0                	add    %edx,%eax
  8012cf:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012d2:	88 10                	mov    %dl,(%eax)
  8012d4:	eb 56                	jmp    80132c <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  8012d6:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8012da:	75 1f                	jne    8012fb <readline+0xc5>
  8012dc:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8012e0:	7e 19                	jle    8012fb <readline+0xc5>
			if (echoing)
  8012e2:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012e6:	74 0e                	je     8012f6 <readline+0xc0>
				cputchar(c);
  8012e8:	83 ec 0c             	sub    $0xc,%esp
  8012eb:	ff 75 ec             	pushl  -0x14(%ebp)
  8012ee:	e8 dd f2 ff ff       	call   8005d0 <cputchar>
  8012f3:	83 c4 10             	add    $0x10,%esp

			i--;
  8012f6:	ff 4d f4             	decl   -0xc(%ebp)
  8012f9:	eb 31                	jmp    80132c <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  8012fb:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8012ff:	74 0a                	je     80130b <readline+0xd5>
  801301:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801305:	0f 85 61 ff ff ff    	jne    80126c <readline+0x36>
			if (echoing)
  80130b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80130f:	74 0e                	je     80131f <readline+0xe9>
				cputchar(c);
  801311:	83 ec 0c             	sub    $0xc,%esp
  801314:	ff 75 ec             	pushl  -0x14(%ebp)
  801317:	e8 b4 f2 ff ff       	call   8005d0 <cputchar>
  80131c:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  80131f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801322:	8b 45 0c             	mov    0xc(%ebp),%eax
  801325:	01 d0                	add    %edx,%eax
  801327:	c6 00 00             	movb   $0x0,(%eax)
			break;
  80132a:	eb 06                	jmp    801332 <readline+0xfc>
		}
	}
  80132c:	e9 3b ff ff ff       	jmp    80126c <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  801331:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  801332:	90                   	nop
  801333:	c9                   	leave  
  801334:	c3                   	ret    

00801335 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  801335:	55                   	push   %ebp
  801336:	89 e5                	mov    %esp,%ebp
  801338:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  80133b:	e8 52 11 00 00       	call   802492 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  801340:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801344:	74 13                	je     801359 <atomic_readline+0x24>
			cprintf("%s", prompt);
  801346:	83 ec 08             	sub    $0x8,%esp
  801349:	ff 75 08             	pushl  0x8(%ebp)
  80134c:	68 28 40 80 00       	push   $0x804028
  801351:	e8 07 f8 ff ff       	call   800b5d <cprintf>
  801356:	83 c4 10             	add    $0x10,%esp

		i = 0;
  801359:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  801360:	83 ec 0c             	sub    $0xc,%esp
  801363:	6a 00                	push   $0x0
  801365:	e8 9e f2 ff ff       	call   800608 <iscons>
  80136a:	83 c4 10             	add    $0x10,%esp
  80136d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  801370:	e8 7a f2 ff ff       	call   8005ef <getchar>
  801375:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  801378:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80137c:	79 22                	jns    8013a0 <atomic_readline+0x6b>
				if (c != -E_EOF)
  80137e:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801382:	0f 84 ad 00 00 00    	je     801435 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  801388:	83 ec 08             	sub    $0x8,%esp
  80138b:	ff 75 ec             	pushl  -0x14(%ebp)
  80138e:	68 2b 40 80 00       	push   $0x80402b
  801393:	e8 c5 f7 ff ff       	call   800b5d <cprintf>
  801398:	83 c4 10             	add    $0x10,%esp
				break;
  80139b:	e9 95 00 00 00       	jmp    801435 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  8013a0:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  8013a4:	7e 34                	jle    8013da <atomic_readline+0xa5>
  8013a6:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  8013ad:	7f 2b                	jg     8013da <atomic_readline+0xa5>
				if (echoing)
  8013af:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013b3:	74 0e                	je     8013c3 <atomic_readline+0x8e>
					cputchar(c);
  8013b5:	83 ec 0c             	sub    $0xc,%esp
  8013b8:	ff 75 ec             	pushl  -0x14(%ebp)
  8013bb:	e8 10 f2 ff ff       	call   8005d0 <cputchar>
  8013c0:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  8013c3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013c6:	8d 50 01             	lea    0x1(%eax),%edx
  8013c9:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8013cc:	89 c2                	mov    %eax,%edx
  8013ce:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d1:	01 d0                	add    %edx,%eax
  8013d3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013d6:	88 10                	mov    %dl,(%eax)
  8013d8:	eb 56                	jmp    801430 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  8013da:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8013de:	75 1f                	jne    8013ff <atomic_readline+0xca>
  8013e0:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8013e4:	7e 19                	jle    8013ff <atomic_readline+0xca>
				if (echoing)
  8013e6:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013ea:	74 0e                	je     8013fa <atomic_readline+0xc5>
					cputchar(c);
  8013ec:	83 ec 0c             	sub    $0xc,%esp
  8013ef:	ff 75 ec             	pushl  -0x14(%ebp)
  8013f2:	e8 d9 f1 ff ff       	call   8005d0 <cputchar>
  8013f7:	83 c4 10             	add    $0x10,%esp
				i--;
  8013fa:	ff 4d f4             	decl   -0xc(%ebp)
  8013fd:	eb 31                	jmp    801430 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  8013ff:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  801403:	74 0a                	je     80140f <atomic_readline+0xda>
  801405:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  801409:	0f 85 61 ff ff ff    	jne    801370 <atomic_readline+0x3b>
				if (echoing)
  80140f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801413:	74 0e                	je     801423 <atomic_readline+0xee>
					cputchar(c);
  801415:	83 ec 0c             	sub    $0xc,%esp
  801418:	ff 75 ec             	pushl  -0x14(%ebp)
  80141b:	e8 b0 f1 ff ff       	call   8005d0 <cputchar>
  801420:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  801423:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801426:	8b 45 0c             	mov    0xc(%ebp),%eax
  801429:	01 d0                	add    %edx,%eax
  80142b:	c6 00 00             	movb   $0x0,(%eax)
				break;
  80142e:	eb 06                	jmp    801436 <atomic_readline+0x101>
			}
		}
  801430:	e9 3b ff ff ff       	jmp    801370 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  801435:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  801436:	e8 71 10 00 00       	call   8024ac <sys_unlock_cons>
}
  80143b:	90                   	nop
  80143c:	c9                   	leave  
  80143d:	c3                   	ret    

0080143e <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80143e:	55                   	push   %ebp
  80143f:	89 e5                	mov    %esp,%ebp
  801441:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801444:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80144b:	eb 06                	jmp    801453 <strlen+0x15>
		n++;
  80144d:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801450:	ff 45 08             	incl   0x8(%ebp)
  801453:	8b 45 08             	mov    0x8(%ebp),%eax
  801456:	8a 00                	mov    (%eax),%al
  801458:	84 c0                	test   %al,%al
  80145a:	75 f1                	jne    80144d <strlen+0xf>
		n++;
	return n;
  80145c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80145f:	c9                   	leave  
  801460:	c3                   	ret    

00801461 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801461:	55                   	push   %ebp
  801462:	89 e5                	mov    %esp,%ebp
  801464:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801467:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80146e:	eb 09                	jmp    801479 <strnlen+0x18>
		n++;
  801470:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801473:	ff 45 08             	incl   0x8(%ebp)
  801476:	ff 4d 0c             	decl   0xc(%ebp)
  801479:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80147d:	74 09                	je     801488 <strnlen+0x27>
  80147f:	8b 45 08             	mov    0x8(%ebp),%eax
  801482:	8a 00                	mov    (%eax),%al
  801484:	84 c0                	test   %al,%al
  801486:	75 e8                	jne    801470 <strnlen+0xf>
		n++;
	return n;
  801488:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80148b:	c9                   	leave  
  80148c:	c3                   	ret    

0080148d <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80148d:	55                   	push   %ebp
  80148e:	89 e5                	mov    %esp,%ebp
  801490:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801493:	8b 45 08             	mov    0x8(%ebp),%eax
  801496:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801499:	90                   	nop
  80149a:	8b 45 08             	mov    0x8(%ebp),%eax
  80149d:	8d 50 01             	lea    0x1(%eax),%edx
  8014a0:	89 55 08             	mov    %edx,0x8(%ebp)
  8014a3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014a6:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014a9:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8014ac:	8a 12                	mov    (%edx),%dl
  8014ae:	88 10                	mov    %dl,(%eax)
  8014b0:	8a 00                	mov    (%eax),%al
  8014b2:	84 c0                	test   %al,%al
  8014b4:	75 e4                	jne    80149a <strcpy+0xd>
		/* do nothing */;
	return ret;
  8014b6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8014b9:	c9                   	leave  
  8014ba:	c3                   	ret    

008014bb <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8014bb:	55                   	push   %ebp
  8014bc:	89 e5                	mov    %esp,%ebp
  8014be:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8014c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8014c7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014ce:	eb 1f                	jmp    8014ef <strncpy+0x34>
		*dst++ = *src;
  8014d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d3:	8d 50 01             	lea    0x1(%eax),%edx
  8014d6:	89 55 08             	mov    %edx,0x8(%ebp)
  8014d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014dc:	8a 12                	mov    (%edx),%dl
  8014de:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8014e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e3:	8a 00                	mov    (%eax),%al
  8014e5:	84 c0                	test   %al,%al
  8014e7:	74 03                	je     8014ec <strncpy+0x31>
			src++;
  8014e9:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8014ec:	ff 45 fc             	incl   -0x4(%ebp)
  8014ef:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014f2:	3b 45 10             	cmp    0x10(%ebp),%eax
  8014f5:	72 d9                	jb     8014d0 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8014f7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014fa:	c9                   	leave  
  8014fb:	c3                   	ret    

008014fc <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8014fc:	55                   	push   %ebp
  8014fd:	89 e5                	mov    %esp,%ebp
  8014ff:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801502:	8b 45 08             	mov    0x8(%ebp),%eax
  801505:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801508:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80150c:	74 30                	je     80153e <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80150e:	eb 16                	jmp    801526 <strlcpy+0x2a>
			*dst++ = *src++;
  801510:	8b 45 08             	mov    0x8(%ebp),%eax
  801513:	8d 50 01             	lea    0x1(%eax),%edx
  801516:	89 55 08             	mov    %edx,0x8(%ebp)
  801519:	8b 55 0c             	mov    0xc(%ebp),%edx
  80151c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80151f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801522:	8a 12                	mov    (%edx),%dl
  801524:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801526:	ff 4d 10             	decl   0x10(%ebp)
  801529:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80152d:	74 09                	je     801538 <strlcpy+0x3c>
  80152f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801532:	8a 00                	mov    (%eax),%al
  801534:	84 c0                	test   %al,%al
  801536:	75 d8                	jne    801510 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801538:	8b 45 08             	mov    0x8(%ebp),%eax
  80153b:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80153e:	8b 55 08             	mov    0x8(%ebp),%edx
  801541:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801544:	29 c2                	sub    %eax,%edx
  801546:	89 d0                	mov    %edx,%eax
}
  801548:	c9                   	leave  
  801549:	c3                   	ret    

0080154a <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80154a:	55                   	push   %ebp
  80154b:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80154d:	eb 06                	jmp    801555 <strcmp+0xb>
		p++, q++;
  80154f:	ff 45 08             	incl   0x8(%ebp)
  801552:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801555:	8b 45 08             	mov    0x8(%ebp),%eax
  801558:	8a 00                	mov    (%eax),%al
  80155a:	84 c0                	test   %al,%al
  80155c:	74 0e                	je     80156c <strcmp+0x22>
  80155e:	8b 45 08             	mov    0x8(%ebp),%eax
  801561:	8a 10                	mov    (%eax),%dl
  801563:	8b 45 0c             	mov    0xc(%ebp),%eax
  801566:	8a 00                	mov    (%eax),%al
  801568:	38 c2                	cmp    %al,%dl
  80156a:	74 e3                	je     80154f <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80156c:	8b 45 08             	mov    0x8(%ebp),%eax
  80156f:	8a 00                	mov    (%eax),%al
  801571:	0f b6 d0             	movzbl %al,%edx
  801574:	8b 45 0c             	mov    0xc(%ebp),%eax
  801577:	8a 00                	mov    (%eax),%al
  801579:	0f b6 c0             	movzbl %al,%eax
  80157c:	29 c2                	sub    %eax,%edx
  80157e:	89 d0                	mov    %edx,%eax
}
  801580:	5d                   	pop    %ebp
  801581:	c3                   	ret    

00801582 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801582:	55                   	push   %ebp
  801583:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801585:	eb 09                	jmp    801590 <strncmp+0xe>
		n--, p++, q++;
  801587:	ff 4d 10             	decl   0x10(%ebp)
  80158a:	ff 45 08             	incl   0x8(%ebp)
  80158d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801590:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801594:	74 17                	je     8015ad <strncmp+0x2b>
  801596:	8b 45 08             	mov    0x8(%ebp),%eax
  801599:	8a 00                	mov    (%eax),%al
  80159b:	84 c0                	test   %al,%al
  80159d:	74 0e                	je     8015ad <strncmp+0x2b>
  80159f:	8b 45 08             	mov    0x8(%ebp),%eax
  8015a2:	8a 10                	mov    (%eax),%dl
  8015a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015a7:	8a 00                	mov    (%eax),%al
  8015a9:	38 c2                	cmp    %al,%dl
  8015ab:	74 da                	je     801587 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8015ad:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015b1:	75 07                	jne    8015ba <strncmp+0x38>
		return 0;
  8015b3:	b8 00 00 00 00       	mov    $0x0,%eax
  8015b8:	eb 14                	jmp    8015ce <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8015ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8015bd:	8a 00                	mov    (%eax),%al
  8015bf:	0f b6 d0             	movzbl %al,%edx
  8015c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015c5:	8a 00                	mov    (%eax),%al
  8015c7:	0f b6 c0             	movzbl %al,%eax
  8015ca:	29 c2                	sub    %eax,%edx
  8015cc:	89 d0                	mov    %edx,%eax
}
  8015ce:	5d                   	pop    %ebp
  8015cf:	c3                   	ret    

008015d0 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8015d0:	55                   	push   %ebp
  8015d1:	89 e5                	mov    %esp,%ebp
  8015d3:	83 ec 04             	sub    $0x4,%esp
  8015d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015d9:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015dc:	eb 12                	jmp    8015f0 <strchr+0x20>
		if (*s == c)
  8015de:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e1:	8a 00                	mov    (%eax),%al
  8015e3:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015e6:	75 05                	jne    8015ed <strchr+0x1d>
			return (char *) s;
  8015e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8015eb:	eb 11                	jmp    8015fe <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8015ed:	ff 45 08             	incl   0x8(%ebp)
  8015f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f3:	8a 00                	mov    (%eax),%al
  8015f5:	84 c0                	test   %al,%al
  8015f7:	75 e5                	jne    8015de <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8015f9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015fe:	c9                   	leave  
  8015ff:	c3                   	ret    

00801600 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801600:	55                   	push   %ebp
  801601:	89 e5                	mov    %esp,%ebp
  801603:	83 ec 04             	sub    $0x4,%esp
  801606:	8b 45 0c             	mov    0xc(%ebp),%eax
  801609:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80160c:	eb 0d                	jmp    80161b <strfind+0x1b>
		if (*s == c)
  80160e:	8b 45 08             	mov    0x8(%ebp),%eax
  801611:	8a 00                	mov    (%eax),%al
  801613:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801616:	74 0e                	je     801626 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801618:	ff 45 08             	incl   0x8(%ebp)
  80161b:	8b 45 08             	mov    0x8(%ebp),%eax
  80161e:	8a 00                	mov    (%eax),%al
  801620:	84 c0                	test   %al,%al
  801622:	75 ea                	jne    80160e <strfind+0xe>
  801624:	eb 01                	jmp    801627 <strfind+0x27>
		if (*s == c)
			break;
  801626:	90                   	nop
	return (char *) s;
  801627:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80162a:	c9                   	leave  
  80162b:	c3                   	ret    

0080162c <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80162c:	55                   	push   %ebp
  80162d:	89 e5                	mov    %esp,%ebp
  80162f:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801632:	8b 45 08             	mov    0x8(%ebp),%eax
  801635:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801638:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80163c:	76 63                	jbe    8016a1 <memset+0x75>
		uint64 data_block = c;
  80163e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801641:	99                   	cltd   
  801642:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801645:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801648:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80164b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80164e:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801652:	c1 e0 08             	shl    $0x8,%eax
  801655:	09 45 f0             	or     %eax,-0x10(%ebp)
  801658:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80165b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80165e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801661:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801665:	c1 e0 10             	shl    $0x10,%eax
  801668:	09 45 f0             	or     %eax,-0x10(%ebp)
  80166b:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80166e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801671:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801674:	89 c2                	mov    %eax,%edx
  801676:	b8 00 00 00 00       	mov    $0x0,%eax
  80167b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80167e:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801681:	eb 18                	jmp    80169b <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801683:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801686:	8d 41 08             	lea    0x8(%ecx),%eax
  801689:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80168c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80168f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801692:	89 01                	mov    %eax,(%ecx)
  801694:	89 51 04             	mov    %edx,0x4(%ecx)
  801697:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80169b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80169f:	77 e2                	ja     801683 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8016a1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016a5:	74 23                	je     8016ca <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8016a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016aa:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016ad:	eb 0e                	jmp    8016bd <memset+0x91>
			*p8++ = (uint8)c;
  8016af:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016b2:	8d 50 01             	lea    0x1(%eax),%edx
  8016b5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016b8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016bb:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8016bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8016c0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016c3:	89 55 10             	mov    %edx,0x10(%ebp)
  8016c6:	85 c0                	test   %eax,%eax
  8016c8:	75 e5                	jne    8016af <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8016ca:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016cd:	c9                   	leave  
  8016ce:	c3                   	ret    

008016cf <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8016cf:	55                   	push   %ebp
  8016d0:	89 e5                	mov    %esp,%ebp
  8016d2:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8016d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8016db:	8b 45 08             	mov    0x8(%ebp),%eax
  8016de:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8016e1:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016e5:	76 24                	jbe    80170b <memcpy+0x3c>
		while(n >= 8){
  8016e7:	eb 1c                	jmp    801705 <memcpy+0x36>
			*d64 = *s64;
  8016e9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016ec:	8b 50 04             	mov    0x4(%eax),%edx
  8016ef:	8b 00                	mov    (%eax),%eax
  8016f1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8016f4:	89 01                	mov    %eax,(%ecx)
  8016f6:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8016f9:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8016fd:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801701:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801705:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801709:	77 de                	ja     8016e9 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80170b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80170f:	74 31                	je     801742 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801711:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801714:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801717:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80171a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80171d:	eb 16                	jmp    801735 <memcpy+0x66>
			*d8++ = *s8++;
  80171f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801722:	8d 50 01             	lea    0x1(%eax),%edx
  801725:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801728:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80172b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80172e:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801731:	8a 12                	mov    (%edx),%dl
  801733:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801735:	8b 45 10             	mov    0x10(%ebp),%eax
  801738:	8d 50 ff             	lea    -0x1(%eax),%edx
  80173b:	89 55 10             	mov    %edx,0x10(%ebp)
  80173e:	85 c0                	test   %eax,%eax
  801740:	75 dd                	jne    80171f <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801742:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801745:	c9                   	leave  
  801746:	c3                   	ret    

00801747 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801747:	55                   	push   %ebp
  801748:	89 e5                	mov    %esp,%ebp
  80174a:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80174d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801750:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801753:	8b 45 08             	mov    0x8(%ebp),%eax
  801756:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801759:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80175c:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80175f:	73 50                	jae    8017b1 <memmove+0x6a>
  801761:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801764:	8b 45 10             	mov    0x10(%ebp),%eax
  801767:	01 d0                	add    %edx,%eax
  801769:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80176c:	76 43                	jbe    8017b1 <memmove+0x6a>
		s += n;
  80176e:	8b 45 10             	mov    0x10(%ebp),%eax
  801771:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801774:	8b 45 10             	mov    0x10(%ebp),%eax
  801777:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80177a:	eb 10                	jmp    80178c <memmove+0x45>
			*--d = *--s;
  80177c:	ff 4d f8             	decl   -0x8(%ebp)
  80177f:	ff 4d fc             	decl   -0x4(%ebp)
  801782:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801785:	8a 10                	mov    (%eax),%dl
  801787:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80178a:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80178c:	8b 45 10             	mov    0x10(%ebp),%eax
  80178f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801792:	89 55 10             	mov    %edx,0x10(%ebp)
  801795:	85 c0                	test   %eax,%eax
  801797:	75 e3                	jne    80177c <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801799:	eb 23                	jmp    8017be <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80179b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80179e:	8d 50 01             	lea    0x1(%eax),%edx
  8017a1:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8017a4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8017a7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8017aa:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8017ad:	8a 12                	mov    (%edx),%dl
  8017af:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8017b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8017b4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017b7:	89 55 10             	mov    %edx,0x10(%ebp)
  8017ba:	85 c0                	test   %eax,%eax
  8017bc:	75 dd                	jne    80179b <memmove+0x54>
			*d++ = *s++;

	return dst;
  8017be:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017c1:	c9                   	leave  
  8017c2:	c3                   	ret    

008017c3 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8017c3:	55                   	push   %ebp
  8017c4:	89 e5                	mov    %esp,%ebp
  8017c6:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8017c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8017cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017d2:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8017d5:	eb 2a                	jmp    801801 <memcmp+0x3e>
		if (*s1 != *s2)
  8017d7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017da:	8a 10                	mov    (%eax),%dl
  8017dc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017df:	8a 00                	mov    (%eax),%al
  8017e1:	38 c2                	cmp    %al,%dl
  8017e3:	74 16                	je     8017fb <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8017e5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017e8:	8a 00                	mov    (%eax),%al
  8017ea:	0f b6 d0             	movzbl %al,%edx
  8017ed:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017f0:	8a 00                	mov    (%eax),%al
  8017f2:	0f b6 c0             	movzbl %al,%eax
  8017f5:	29 c2                	sub    %eax,%edx
  8017f7:	89 d0                	mov    %edx,%eax
  8017f9:	eb 18                	jmp    801813 <memcmp+0x50>
		s1++, s2++;
  8017fb:	ff 45 fc             	incl   -0x4(%ebp)
  8017fe:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801801:	8b 45 10             	mov    0x10(%ebp),%eax
  801804:	8d 50 ff             	lea    -0x1(%eax),%edx
  801807:	89 55 10             	mov    %edx,0x10(%ebp)
  80180a:	85 c0                	test   %eax,%eax
  80180c:	75 c9                	jne    8017d7 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80180e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801813:	c9                   	leave  
  801814:	c3                   	ret    

00801815 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801815:	55                   	push   %ebp
  801816:	89 e5                	mov    %esp,%ebp
  801818:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80181b:	8b 55 08             	mov    0x8(%ebp),%edx
  80181e:	8b 45 10             	mov    0x10(%ebp),%eax
  801821:	01 d0                	add    %edx,%eax
  801823:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801826:	eb 15                	jmp    80183d <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801828:	8b 45 08             	mov    0x8(%ebp),%eax
  80182b:	8a 00                	mov    (%eax),%al
  80182d:	0f b6 d0             	movzbl %al,%edx
  801830:	8b 45 0c             	mov    0xc(%ebp),%eax
  801833:	0f b6 c0             	movzbl %al,%eax
  801836:	39 c2                	cmp    %eax,%edx
  801838:	74 0d                	je     801847 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80183a:	ff 45 08             	incl   0x8(%ebp)
  80183d:	8b 45 08             	mov    0x8(%ebp),%eax
  801840:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801843:	72 e3                	jb     801828 <memfind+0x13>
  801845:	eb 01                	jmp    801848 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801847:	90                   	nop
	return (void *) s;
  801848:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80184b:	c9                   	leave  
  80184c:	c3                   	ret    

0080184d <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80184d:	55                   	push   %ebp
  80184e:	89 e5                	mov    %esp,%ebp
  801850:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801853:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80185a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801861:	eb 03                	jmp    801866 <strtol+0x19>
		s++;
  801863:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801866:	8b 45 08             	mov    0x8(%ebp),%eax
  801869:	8a 00                	mov    (%eax),%al
  80186b:	3c 20                	cmp    $0x20,%al
  80186d:	74 f4                	je     801863 <strtol+0x16>
  80186f:	8b 45 08             	mov    0x8(%ebp),%eax
  801872:	8a 00                	mov    (%eax),%al
  801874:	3c 09                	cmp    $0x9,%al
  801876:	74 eb                	je     801863 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801878:	8b 45 08             	mov    0x8(%ebp),%eax
  80187b:	8a 00                	mov    (%eax),%al
  80187d:	3c 2b                	cmp    $0x2b,%al
  80187f:	75 05                	jne    801886 <strtol+0x39>
		s++;
  801881:	ff 45 08             	incl   0x8(%ebp)
  801884:	eb 13                	jmp    801899 <strtol+0x4c>
	else if (*s == '-')
  801886:	8b 45 08             	mov    0x8(%ebp),%eax
  801889:	8a 00                	mov    (%eax),%al
  80188b:	3c 2d                	cmp    $0x2d,%al
  80188d:	75 0a                	jne    801899 <strtol+0x4c>
		s++, neg = 1;
  80188f:	ff 45 08             	incl   0x8(%ebp)
  801892:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801899:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80189d:	74 06                	je     8018a5 <strtol+0x58>
  80189f:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8018a3:	75 20                	jne    8018c5 <strtol+0x78>
  8018a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a8:	8a 00                	mov    (%eax),%al
  8018aa:	3c 30                	cmp    $0x30,%al
  8018ac:	75 17                	jne    8018c5 <strtol+0x78>
  8018ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b1:	40                   	inc    %eax
  8018b2:	8a 00                	mov    (%eax),%al
  8018b4:	3c 78                	cmp    $0x78,%al
  8018b6:	75 0d                	jne    8018c5 <strtol+0x78>
		s += 2, base = 16;
  8018b8:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8018bc:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8018c3:	eb 28                	jmp    8018ed <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8018c5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018c9:	75 15                	jne    8018e0 <strtol+0x93>
  8018cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ce:	8a 00                	mov    (%eax),%al
  8018d0:	3c 30                	cmp    $0x30,%al
  8018d2:	75 0c                	jne    8018e0 <strtol+0x93>
		s++, base = 8;
  8018d4:	ff 45 08             	incl   0x8(%ebp)
  8018d7:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8018de:	eb 0d                	jmp    8018ed <strtol+0xa0>
	else if (base == 0)
  8018e0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018e4:	75 07                	jne    8018ed <strtol+0xa0>
		base = 10;
  8018e6:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8018ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f0:	8a 00                	mov    (%eax),%al
  8018f2:	3c 2f                	cmp    $0x2f,%al
  8018f4:	7e 19                	jle    80190f <strtol+0xc2>
  8018f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f9:	8a 00                	mov    (%eax),%al
  8018fb:	3c 39                	cmp    $0x39,%al
  8018fd:	7f 10                	jg     80190f <strtol+0xc2>
			dig = *s - '0';
  8018ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801902:	8a 00                	mov    (%eax),%al
  801904:	0f be c0             	movsbl %al,%eax
  801907:	83 e8 30             	sub    $0x30,%eax
  80190a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80190d:	eb 42                	jmp    801951 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80190f:	8b 45 08             	mov    0x8(%ebp),%eax
  801912:	8a 00                	mov    (%eax),%al
  801914:	3c 60                	cmp    $0x60,%al
  801916:	7e 19                	jle    801931 <strtol+0xe4>
  801918:	8b 45 08             	mov    0x8(%ebp),%eax
  80191b:	8a 00                	mov    (%eax),%al
  80191d:	3c 7a                	cmp    $0x7a,%al
  80191f:	7f 10                	jg     801931 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801921:	8b 45 08             	mov    0x8(%ebp),%eax
  801924:	8a 00                	mov    (%eax),%al
  801926:	0f be c0             	movsbl %al,%eax
  801929:	83 e8 57             	sub    $0x57,%eax
  80192c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80192f:	eb 20                	jmp    801951 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801931:	8b 45 08             	mov    0x8(%ebp),%eax
  801934:	8a 00                	mov    (%eax),%al
  801936:	3c 40                	cmp    $0x40,%al
  801938:	7e 39                	jle    801973 <strtol+0x126>
  80193a:	8b 45 08             	mov    0x8(%ebp),%eax
  80193d:	8a 00                	mov    (%eax),%al
  80193f:	3c 5a                	cmp    $0x5a,%al
  801941:	7f 30                	jg     801973 <strtol+0x126>
			dig = *s - 'A' + 10;
  801943:	8b 45 08             	mov    0x8(%ebp),%eax
  801946:	8a 00                	mov    (%eax),%al
  801948:	0f be c0             	movsbl %al,%eax
  80194b:	83 e8 37             	sub    $0x37,%eax
  80194e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801951:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801954:	3b 45 10             	cmp    0x10(%ebp),%eax
  801957:	7d 19                	jge    801972 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801959:	ff 45 08             	incl   0x8(%ebp)
  80195c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80195f:	0f af 45 10          	imul   0x10(%ebp),%eax
  801963:	89 c2                	mov    %eax,%edx
  801965:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801968:	01 d0                	add    %edx,%eax
  80196a:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80196d:	e9 7b ff ff ff       	jmp    8018ed <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801972:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801973:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801977:	74 08                	je     801981 <strtol+0x134>
		*endptr = (char *) s;
  801979:	8b 45 0c             	mov    0xc(%ebp),%eax
  80197c:	8b 55 08             	mov    0x8(%ebp),%edx
  80197f:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801981:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801985:	74 07                	je     80198e <strtol+0x141>
  801987:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80198a:	f7 d8                	neg    %eax
  80198c:	eb 03                	jmp    801991 <strtol+0x144>
  80198e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801991:	c9                   	leave  
  801992:	c3                   	ret    

00801993 <ltostr>:

void
ltostr(long value, char *str)
{
  801993:	55                   	push   %ebp
  801994:	89 e5                	mov    %esp,%ebp
  801996:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801999:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8019a0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8019a7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8019ab:	79 13                	jns    8019c0 <ltostr+0x2d>
	{
		neg = 1;
  8019ad:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8019b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b7:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8019ba:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8019bd:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8019c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c3:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8019c8:	99                   	cltd   
  8019c9:	f7 f9                	idiv   %ecx
  8019cb:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8019ce:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019d1:	8d 50 01             	lea    0x1(%eax),%edx
  8019d4:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019d7:	89 c2                	mov    %eax,%edx
  8019d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019dc:	01 d0                	add    %edx,%eax
  8019de:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8019e1:	83 c2 30             	add    $0x30,%edx
  8019e4:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8019e6:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8019e9:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8019ee:	f7 e9                	imul   %ecx
  8019f0:	c1 fa 02             	sar    $0x2,%edx
  8019f3:	89 c8                	mov    %ecx,%eax
  8019f5:	c1 f8 1f             	sar    $0x1f,%eax
  8019f8:	29 c2                	sub    %eax,%edx
  8019fa:	89 d0                	mov    %edx,%eax
  8019fc:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8019ff:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801a03:	75 bb                	jne    8019c0 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801a05:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801a0c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a0f:	48                   	dec    %eax
  801a10:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801a13:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801a17:	74 3d                	je     801a56 <ltostr+0xc3>
		start = 1 ;
  801a19:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801a20:	eb 34                	jmp    801a56 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801a22:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a25:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a28:	01 d0                	add    %edx,%eax
  801a2a:	8a 00                	mov    (%eax),%al
  801a2c:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801a2f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a32:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a35:	01 c2                	add    %eax,%edx
  801a37:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801a3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a3d:	01 c8                	add    %ecx,%eax
  801a3f:	8a 00                	mov    (%eax),%al
  801a41:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801a43:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a46:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a49:	01 c2                	add    %eax,%edx
  801a4b:	8a 45 eb             	mov    -0x15(%ebp),%al
  801a4e:	88 02                	mov    %al,(%edx)
		start++ ;
  801a50:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801a53:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801a56:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a59:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a5c:	7c c4                	jl     801a22 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801a5e:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801a61:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a64:	01 d0                	add    %edx,%eax
  801a66:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801a69:	90                   	nop
  801a6a:	c9                   	leave  
  801a6b:	c3                   	ret    

00801a6c <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801a6c:	55                   	push   %ebp
  801a6d:	89 e5                	mov    %esp,%ebp
  801a6f:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801a72:	ff 75 08             	pushl  0x8(%ebp)
  801a75:	e8 c4 f9 ff ff       	call   80143e <strlen>
  801a7a:	83 c4 04             	add    $0x4,%esp
  801a7d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801a80:	ff 75 0c             	pushl  0xc(%ebp)
  801a83:	e8 b6 f9 ff ff       	call   80143e <strlen>
  801a88:	83 c4 04             	add    $0x4,%esp
  801a8b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801a8e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801a95:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a9c:	eb 17                	jmp    801ab5 <strcconcat+0x49>
		final[s] = str1[s] ;
  801a9e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801aa1:	8b 45 10             	mov    0x10(%ebp),%eax
  801aa4:	01 c2                	add    %eax,%edx
  801aa6:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801aa9:	8b 45 08             	mov    0x8(%ebp),%eax
  801aac:	01 c8                	add    %ecx,%eax
  801aae:	8a 00                	mov    (%eax),%al
  801ab0:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801ab2:	ff 45 fc             	incl   -0x4(%ebp)
  801ab5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ab8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801abb:	7c e1                	jl     801a9e <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801abd:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801ac4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801acb:	eb 1f                	jmp    801aec <strcconcat+0x80>
		final[s++] = str2[i] ;
  801acd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ad0:	8d 50 01             	lea    0x1(%eax),%edx
  801ad3:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801ad6:	89 c2                	mov    %eax,%edx
  801ad8:	8b 45 10             	mov    0x10(%ebp),%eax
  801adb:	01 c2                	add    %eax,%edx
  801add:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801ae0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ae3:	01 c8                	add    %ecx,%eax
  801ae5:	8a 00                	mov    (%eax),%al
  801ae7:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801ae9:	ff 45 f8             	incl   -0x8(%ebp)
  801aec:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801aef:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801af2:	7c d9                	jl     801acd <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801af4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801af7:	8b 45 10             	mov    0x10(%ebp),%eax
  801afa:	01 d0                	add    %edx,%eax
  801afc:	c6 00 00             	movb   $0x0,(%eax)
}
  801aff:	90                   	nop
  801b00:	c9                   	leave  
  801b01:	c3                   	ret    

00801b02 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801b02:	55                   	push   %ebp
  801b03:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801b05:	8b 45 14             	mov    0x14(%ebp),%eax
  801b08:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801b0e:	8b 45 14             	mov    0x14(%ebp),%eax
  801b11:	8b 00                	mov    (%eax),%eax
  801b13:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b1a:	8b 45 10             	mov    0x10(%ebp),%eax
  801b1d:	01 d0                	add    %edx,%eax
  801b1f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b25:	eb 0c                	jmp    801b33 <strsplit+0x31>
			*string++ = 0;
  801b27:	8b 45 08             	mov    0x8(%ebp),%eax
  801b2a:	8d 50 01             	lea    0x1(%eax),%edx
  801b2d:	89 55 08             	mov    %edx,0x8(%ebp)
  801b30:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b33:	8b 45 08             	mov    0x8(%ebp),%eax
  801b36:	8a 00                	mov    (%eax),%al
  801b38:	84 c0                	test   %al,%al
  801b3a:	74 18                	je     801b54 <strsplit+0x52>
  801b3c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3f:	8a 00                	mov    (%eax),%al
  801b41:	0f be c0             	movsbl %al,%eax
  801b44:	50                   	push   %eax
  801b45:	ff 75 0c             	pushl  0xc(%ebp)
  801b48:	e8 83 fa ff ff       	call   8015d0 <strchr>
  801b4d:	83 c4 08             	add    $0x8,%esp
  801b50:	85 c0                	test   %eax,%eax
  801b52:	75 d3                	jne    801b27 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801b54:	8b 45 08             	mov    0x8(%ebp),%eax
  801b57:	8a 00                	mov    (%eax),%al
  801b59:	84 c0                	test   %al,%al
  801b5b:	74 5a                	je     801bb7 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801b5d:	8b 45 14             	mov    0x14(%ebp),%eax
  801b60:	8b 00                	mov    (%eax),%eax
  801b62:	83 f8 0f             	cmp    $0xf,%eax
  801b65:	75 07                	jne    801b6e <strsplit+0x6c>
		{
			return 0;
  801b67:	b8 00 00 00 00       	mov    $0x0,%eax
  801b6c:	eb 66                	jmp    801bd4 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801b6e:	8b 45 14             	mov    0x14(%ebp),%eax
  801b71:	8b 00                	mov    (%eax),%eax
  801b73:	8d 48 01             	lea    0x1(%eax),%ecx
  801b76:	8b 55 14             	mov    0x14(%ebp),%edx
  801b79:	89 0a                	mov    %ecx,(%edx)
  801b7b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b82:	8b 45 10             	mov    0x10(%ebp),%eax
  801b85:	01 c2                	add    %eax,%edx
  801b87:	8b 45 08             	mov    0x8(%ebp),%eax
  801b8a:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b8c:	eb 03                	jmp    801b91 <strsplit+0x8f>
			string++;
  801b8e:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b91:	8b 45 08             	mov    0x8(%ebp),%eax
  801b94:	8a 00                	mov    (%eax),%al
  801b96:	84 c0                	test   %al,%al
  801b98:	74 8b                	je     801b25 <strsplit+0x23>
  801b9a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b9d:	8a 00                	mov    (%eax),%al
  801b9f:	0f be c0             	movsbl %al,%eax
  801ba2:	50                   	push   %eax
  801ba3:	ff 75 0c             	pushl  0xc(%ebp)
  801ba6:	e8 25 fa ff ff       	call   8015d0 <strchr>
  801bab:	83 c4 08             	add    $0x8,%esp
  801bae:	85 c0                	test   %eax,%eax
  801bb0:	74 dc                	je     801b8e <strsplit+0x8c>
			string++;
	}
  801bb2:	e9 6e ff ff ff       	jmp    801b25 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801bb7:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801bb8:	8b 45 14             	mov    0x14(%ebp),%eax
  801bbb:	8b 00                	mov    (%eax),%eax
  801bbd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bc4:	8b 45 10             	mov    0x10(%ebp),%eax
  801bc7:	01 d0                	add    %edx,%eax
  801bc9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801bcf:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801bd4:	c9                   	leave  
  801bd5:	c3                   	ret    

00801bd6 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801bd6:	55                   	push   %ebp
  801bd7:	89 e5                	mov    %esp,%ebp
  801bd9:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801bdc:	8b 45 08             	mov    0x8(%ebp),%eax
  801bdf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801be2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801be9:	eb 4a                	jmp    801c35 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801beb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bee:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf1:	01 c2                	add    %eax,%edx
  801bf3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801bf6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf9:	01 c8                	add    %ecx,%eax
  801bfb:	8a 00                	mov    (%eax),%al
  801bfd:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801bff:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c02:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c05:	01 d0                	add    %edx,%eax
  801c07:	8a 00                	mov    (%eax),%al
  801c09:	3c 40                	cmp    $0x40,%al
  801c0b:	7e 25                	jle    801c32 <str2lower+0x5c>
  801c0d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c10:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c13:	01 d0                	add    %edx,%eax
  801c15:	8a 00                	mov    (%eax),%al
  801c17:	3c 5a                	cmp    $0x5a,%al
  801c19:	7f 17                	jg     801c32 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801c1b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c1e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c21:	01 d0                	add    %edx,%eax
  801c23:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c26:	8b 55 08             	mov    0x8(%ebp),%edx
  801c29:	01 ca                	add    %ecx,%edx
  801c2b:	8a 12                	mov    (%edx),%dl
  801c2d:	83 c2 20             	add    $0x20,%edx
  801c30:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801c32:	ff 45 fc             	incl   -0x4(%ebp)
  801c35:	ff 75 0c             	pushl  0xc(%ebp)
  801c38:	e8 01 f8 ff ff       	call   80143e <strlen>
  801c3d:	83 c4 04             	add    $0x4,%esp
  801c40:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801c43:	7f a6                	jg     801beb <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801c45:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c48:	c9                   	leave  
  801c49:	c3                   	ret    

00801c4a <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801c4a:	55                   	push   %ebp
  801c4b:	89 e5                	mov    %esp,%ebp
  801c4d:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801c50:	a1 10 50 80 00       	mov    0x805010,%eax
  801c55:	85 c0                	test   %eax,%eax
  801c57:	74 2d                	je     801c86 <uheap_init+0x3c>
	{
		buddy_init();
  801c59:	e8 38 0d 00 00       	call   802996 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801c5e:	e8 e2 0b 00 00       	call   802845 <sys_get_uheap_strategy>
  801c63:	a3 48 50 80 00       	mov    %eax,0x805048
		uheapPageAllocStart = USER_HEAP_START;
  801c68:	c7 05 20 51 80 00 00 	movl   $0x80000000,0x805120
  801c6f:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801c72:	c7 05 4c 50 80 00 00 	movl   $0x80000000,0x80504c
  801c79:	00 00 80 
		__firstTimeFlag = 0;
  801c7c:	c7 05 10 50 80 00 00 	movl   $0x0,0x805010
  801c83:	00 00 00 
	}
}
  801c86:	90                   	nop
  801c87:	c9                   	leave  
  801c88:	c3                   	ret    

00801c89 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801c89:	55                   	push   %ebp
  801c8a:	89 e5                	mov    %esp,%ebp
  801c8c:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801c8f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c92:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801c95:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c98:	05 00 00 00 80       	add    $0x80000000,%eax
  801c9d:	c1 e8 0c             	shr    $0xc,%eax
  801ca0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801ca3:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801ca6:	c9                   	leave  
  801ca7:	c3                   	ret    

00801ca8 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801ca8:	55                   	push   %ebp
  801ca9:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801cab:	8b 45 08             	mov    0x8(%ebp),%eax
  801cae:	05 00 00 08 00       	add    $0x80000,%eax
  801cb3:	c1 e0 0c             	shl    $0xc,%eax
}
  801cb6:	5d                   	pop    %ebp
  801cb7:	c3                   	ret    

00801cb8 <uremgap>:

void uremgap(uint32 curgap)
{
  801cb8:	55                   	push   %ebp
  801cb9:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801cbb:	8b 45 08             	mov    0x8(%ebp),%eax
  801cbe:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801cc5:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cca:	74 1d                	je     801ce9 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801ccc:	8b 45 08             	mov    0x8(%ebp),%eax
  801ccf:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801cd6:	8b 55 08             	mov    0x8(%ebp),%edx
  801cd9:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801ce0:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801ce7:	eb 0f                	jmp    801cf8 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801ce9:	8b 45 08             	mov    0x8(%ebp),%eax
  801cec:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801cf3:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801cf8:	8b 45 08             	mov    0x8(%ebp),%eax
  801cfb:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801d02:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d07:	74 1d                	je     801d26 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801d09:	8b 45 08             	mov    0x8(%ebp),%eax
  801d0c:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801d13:	8b 55 08             	mov    0x8(%ebp),%edx
  801d16:	8b 14 95 60 51 88 00 	mov    0x885160(,%edx,4),%edx
  801d1d:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
  801d24:	eb 0f                	jmp    801d35 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801d26:	8b 45 08             	mov    0x8(%ebp),%eax
  801d29:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801d30:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801d35:	8b 45 08             	mov    0x8(%ebp),%eax
  801d38:	c7 04 85 60 51 88 00 	movl   $0xa0000000,0x885160(,%eax,4)
  801d3f:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801d43:	8b 45 08             	mov    0x8(%ebp),%eax
  801d46:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801d4d:	00 00 00 a0 
}
  801d51:	90                   	nop
  801d52:	5d                   	pop    %ebp
  801d53:	c3                   	ret    

00801d54 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801d54:	55                   	push   %ebp
  801d55:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801d57:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d5a:	8b 55 08             	mov    0x8(%ebp),%edx
  801d5d:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)

    if (idxafter == UMAXXING)
  801d64:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801d6b:	75 1a                	jne    801d87 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801d6d:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801d73:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d76:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        UFirstGap = curgap;
  801d7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d80:	a3 08 50 80 00       	mov    %eax,0x805008
  801d85:	eb 21                	jmp    801da8 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801d87:	8b 45 08             	mov    0x8(%ebp),%eax
  801d8a:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801d91:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d94:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        unext[idxafter] = curgap;
  801d9b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d9e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801da1:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801da8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dab:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801db2:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801db7:	74 16                	je     801dcf <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801db9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dbc:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801dc3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801dc6:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    else
        ULastGap = curgap;
}
  801dcd:	eb 08                	jmp    801dd7 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801dcf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dd2:	a3 0c 50 80 00       	mov    %eax,0x80500c
}
  801dd7:	90                   	nop
  801dd8:	5d                   	pop    %ebp
  801dd9:	c3                   	ret    

00801dda <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801dda:	55                   	push   %ebp
  801ddb:	89 e5                	mov    %esp,%ebp
  801ddd:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801de0:	83 ec 0c             	sub    $0xc,%esp
  801de3:	68 00 10 00 00       	push   $0x1000
  801de8:	e8 6a 00 00 00       	call   801e57 <malloc>
  801ded:	83 c4 10             	add    $0x10,%esp
  801df0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801df3:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801df7:	75 07                	jne    801e00 <create_buddy_space+0x26>
  801df9:	b8 00 00 00 00       	mov    $0x0,%eax
  801dfe:	eb 22                	jmp    801e22 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801e00:	83 ec 0c             	sub    $0xc,%esp
  801e03:	ff 75 f4             	pushl  -0xc(%ebp)
  801e06:	e8 7e fe ff ff       	call   801c89 <ugetindex>
  801e0b:	83 c4 10             	add    $0x10,%esp
  801e0e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801e11:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e14:	c7 04 85 a0 51 98 00 	movl   $0x1,0x9851a0(,%eax,4)
  801e1b:	01 00 00 00 
	return va;
  801e1f:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801e22:	c9                   	leave  
  801e23:	c3                   	ret    

00801e24 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801e24:	55                   	push   %ebp
  801e25:	89 e5                	mov    %esp,%ebp
  801e27:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801e2a:	ff 75 08             	pushl  0x8(%ebp)
  801e2d:	e8 57 fe ff ff       	call   801c89 <ugetindex>
  801e32:	83 c4 04             	add    $0x4,%esp
  801e35:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801e38:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e3b:	c7 04 85 a0 51 98 00 	movl   $0x0,0x9851a0(,%eax,4)
  801e42:	00 00 00 00 
	free(va);
  801e46:	83 ec 0c             	sub    $0xc,%esp
  801e49:	ff 75 08             	pushl  0x8(%ebp)
  801e4c:	e8 4c 02 00 00       	call   80209d <free>
  801e51:	83 c4 10             	add    $0x10,%esp
}
  801e54:	90                   	nop
  801e55:	c9                   	leave  
  801e56:	c3                   	ret    

00801e57 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801e57:	55                   	push   %ebp
  801e58:	89 e5                	mov    %esp,%ebp
  801e5a:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e5d:	e8 e8 fd ff ff       	call   801c4a <uheap_init>
	if (size == 0) return NULL ;
  801e62:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e66:	75 0a                	jne    801e72 <malloc+0x1b>
  801e68:	b8 00 00 00 00       	mov    $0x0,%eax
  801e6d:	e9 29 02 00 00       	jmp    80209b <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801e72:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801e79:	77 13                	ja     801e8e <malloc+0x37>
  801e7b:	83 ec 0c             	sub    $0xc,%esp
  801e7e:	ff 75 08             	pushl  0x8(%ebp)
  801e81:	e8 ca 0b 00 00       	call   802a50 <alloc_block>
  801e86:	83 c4 10             	add    $0x10,%esp
  801e89:	e9 0d 02 00 00       	jmp    80209b <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801e8e:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801e95:	76 0a                	jbe    801ea1 <malloc+0x4a>
  801e97:	b8 00 00 00 00       	mov    $0x0,%eax
  801e9c:	e9 fa 01 00 00       	jmp    80209b <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801ea1:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801ea8:	8b 55 08             	mov    0x8(%ebp),%edx
  801eab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801eae:	01 d0                	add    %edx,%eax
  801eb0:	48                   	dec    %eax
  801eb1:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801eb4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801eb7:	ba 00 00 00 00       	mov    $0x0,%edx
  801ebc:	f7 75 ec             	divl   -0x14(%ebp)
  801ebf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ec2:	29 d0                	sub    %edx,%eax
  801ec4:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801ec7:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801ece:	a1 08 50 80 00       	mov    0x805008,%eax
  801ed3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ed6:	eb 4b                	jmp    801f23 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801ed8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801edb:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801ee2:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ee5:	75 08                	jne    801eef <malloc+0x98>
			mx = cur;
  801ee7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eea:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801eed:	eb 3d                	jmp    801f2c <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801eef:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801ef6:	74 18                	je     801f10 <malloc+0xb9>
  801ef8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801efb:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  801f02:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f05:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801f0c:	39 c2                	cmp    %eax,%edx
  801f0e:	73 06                	jae    801f16 <malloc+0xbf>
  801f10:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f13:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801f16:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f19:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f20:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801f23:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801f2a:	75 ac                	jne    801ed8 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801f2c:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f33:	0f 84 a3 00 00 00    	je     801fdc <malloc+0x185>
  801f39:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f3c:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801f43:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f46:	0f 86 90 00 00 00    	jbe    801fdc <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801f4c:	83 ec 0c             	sub    $0xc,%esp
  801f4f:	ff 75 f0             	pushl  -0x10(%ebp)
  801f52:	e8 51 fd ff ff       	call   801ca8 <ugetaddr>
  801f57:	83 c4 10             	add    $0x10,%esp
  801f5a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801f5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f60:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801f67:	2b 45 08             	sub    0x8(%ebp),%eax
  801f6a:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801f6d:	8b 45 08             	mov    0x8(%ebp),%eax
  801f70:	c1 e8 0c             	shr    $0xc,%eax
  801f73:	89 c2                	mov    %eax,%edx
  801f75:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f78:	01 d0                	add    %edx,%eax
  801f7a:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801f7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f80:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f87:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801f8a:	83 ec 0c             	sub    $0xc,%esp
  801f8d:	ff 75 f0             	pushl  -0x10(%ebp)
  801f90:	e8 23 fd ff ff       	call   801cb8 <uremgap>
  801f95:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f98:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f9b:	8b 55 08             	mov    0x8(%ebp),%edx
  801f9e:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		usz[newadd] = newsz;
  801fa5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801fa8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801fab:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uaddgap(prv, newadd);
  801fb2:	83 ec 08             	sub    $0x8,%esp
  801fb5:	ff 75 dc             	pushl  -0x24(%ebp)
  801fb8:	ff 75 d8             	pushl  -0x28(%ebp)
  801fbb:	e8 94 fd ff ff       	call   801d54 <uaddgap>
  801fc0:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801fc3:	83 ec 08             	sub    $0x8,%esp
  801fc6:	ff 75 08             	pushl  0x8(%ebp)
  801fc9:	ff 75 e4             	pushl  -0x1c(%ebp)
  801fcc:	e8 a9 09 00 00       	call   80297a <sys_allocate_user_mem>
  801fd1:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fd4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801fd7:	e9 bf 00 00 00       	jmp    80209b <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801fdc:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801fe3:	74 51                	je     802036 <malloc+0x1df>
  801fe5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fe8:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801fef:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ff2:	75 42                	jne    802036 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801ff4:	83 ec 0c             	sub    $0xc,%esp
  801ff7:	ff 75 f0             	pushl  -0x10(%ebp)
  801ffa:	e8 a9 fc ff ff       	call   801ca8 <ugetaddr>
  801fff:	83 c4 10             	add    $0x10,%esp
  802002:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  802005:	83 ec 0c             	sub    $0xc,%esp
  802008:	ff 75 f0             	pushl  -0x10(%ebp)
  80200b:	e8 a8 fc ff ff       	call   801cb8 <uremgap>
  802010:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802013:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802016:	8b 55 08             	mov    0x8(%ebp),%edx
  802019:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  802020:	83 ec 08             	sub    $0x8,%esp
  802023:	ff 75 08             	pushl  0x8(%ebp)
  802026:	ff 75 d4             	pushl  -0x2c(%ebp)
  802029:	e8 4c 09 00 00       	call   80297a <sys_allocate_user_mem>
  80202e:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802031:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802034:	eb 65                	jmp    80209b <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  802036:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80203b:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802040:	29 c2                	sub    %eax,%edx
  802042:	89 d0                	mov    %edx,%eax
  802044:	3b 45 08             	cmp    0x8(%ebp),%eax
  802047:	73 07                	jae    802050 <malloc+0x1f9>
  802049:	b8 00 00 00 00       	mov    $0x0,%eax
  80204e:	eb 4b                	jmp    80209b <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  802050:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802055:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  802058:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80205b:	83 ec 0c             	sub    $0xc,%esp
  80205e:	50                   	push   %eax
  80205f:	e8 25 fc ff ff       	call   801c89 <ugetindex>
  802064:	83 c4 10             	add    $0x10,%esp
  802067:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80206a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80206d:	8b 55 08             	mov    0x8(%ebp),%edx
  802070:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uheapPageAllocBreak += size;
  802077:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  80207d:	8b 45 08             	mov    0x8(%ebp),%eax
  802080:	01 d0                	add    %edx,%eax
  802082:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  802087:	83 ec 08             	sub    $0x8,%esp
  80208a:	ff 75 08             	pushl  0x8(%ebp)
  80208d:	ff 75 d0             	pushl  -0x30(%ebp)
  802090:	e8 e5 08 00 00       	call   80297a <sys_allocate_user_mem>
  802095:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802098:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  80209b:	c9                   	leave  
  80209c:	c3                   	ret    

0080209d <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80209d:	55                   	push   %ebp
  80209e:	89 e5                	mov    %esp,%ebp
  8020a0:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8020a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8020a6:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8020a9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020ac:	85 c0                	test   %eax,%eax
  8020ae:	0f 89 fd 01 00 00    	jns    8022b1 <free+0x214>
  8020b4:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8020b9:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8020bc:	0f 83 ef 01 00 00    	jae    8022b1 <free+0x214>
  8020c2:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8020c6:	0f 84 e5 01 00 00    	je     8022b1 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8020cc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020cf:	50                   	push   %eax
  8020d0:	e8 b4 fb ff ff       	call   801c89 <ugetindex>
  8020d5:	83 c4 04             	add    $0x4,%esp
  8020d8:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8020db:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020de:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8020e5:	85 c0                	test   %eax,%eax
  8020e7:	74 13                	je     8020fc <free+0x5f>
		free_block(virtual_address);
  8020e9:	83 ec 0c             	sub    $0xc,%esp
  8020ec:	ff 75 08             	pushl  0x8(%ebp)
  8020ef:	e8 12 0e 00 00       	call   802f06 <free_block>
  8020f4:	83 c4 10             	add    $0x10,%esp
		return;
  8020f7:	e9 b9 01 00 00       	jmp    8022b5 <free+0x218>
	}
	uint32 size = usz[index];
  8020fc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020ff:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802106:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802109:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80210c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80210f:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802116:	a1 08 50 80 00       	mov    0x805008,%eax
  80211b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80211e:	eb 1b                	jmp    80213b <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802120:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802123:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802126:	73 1e                	jae    802146 <free+0xa9>
  802128:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80212b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80212e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802131:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802138:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80213b:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802142:	75 dc                	jne    802120 <free+0x83>
  802144:	eb 01                	jmp    802147 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802146:	90                   	nop
	}
	uaddgap(insertidx, cur);
  802147:	83 ec 08             	sub    $0x8,%esp
  80214a:	ff 75 e0             	pushl  -0x20(%ebp)
  80214d:	ff 75 f0             	pushl  -0x10(%ebp)
  802150:	e8 ff fb ff ff       	call   801d54 <uaddgap>
  802155:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  802158:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80215b:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802162:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802165:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802168:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80216f:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802172:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  802179:	74 55                	je     8021d0 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80217b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80217e:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802185:	c1 e8 0c             	shr    $0xc,%eax
  802188:	89 c2                	mov    %eax,%edx
  80218a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80218d:	01 d0                	add    %edx,%eax
  80218f:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802192:	75 3c                	jne    8021d0 <free+0x133>
			usz[cur] += usz[nxt];
  802194:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802197:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  80219e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021a1:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8021a8:	01 c2                	add    %eax,%edx
  8021aa:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021ad:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[nxt] = 0;
  8021b4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021b7:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8021be:	00 00 00 00 
			uremgap(nxt);
  8021c2:	83 ec 0c             	sub    $0xc,%esp
  8021c5:	ff 75 dc             	pushl  -0x24(%ebp)
  8021c8:	e8 eb fa ff ff       	call   801cb8 <uremgap>
  8021cd:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8021d0:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8021d7:	74 5b                	je     802234 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8021d9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021dc:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8021e3:	c1 e8 0c             	shr    $0xc,%eax
  8021e6:	89 c2                	mov    %eax,%edx
  8021e8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021eb:	01 d0                	add    %edx,%eax
  8021ed:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8021f0:	75 42                	jne    802234 <free+0x197>
			usz[prv] += usz[cur];
  8021f2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021f5:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  8021fc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021ff:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802206:	01 c2                	add    %eax,%edx
  802208:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80220b:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[cur] = 0;
  802212:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802215:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  80221c:	00 00 00 00 
			uremgap(cur);
  802220:	83 ec 0c             	sub    $0xc,%esp
  802223:	ff 75 e0             	pushl  -0x20(%ebp)
  802226:	e8 8d fa ff ff       	call   801cb8 <uremgap>
  80222b:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80222e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802231:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802234:	83 ec 08             	sub    $0x8,%esp
  802237:	ff 75 e4             	pushl  -0x1c(%ebp)
  80223a:	ff 75 ec             	pushl  -0x14(%ebp)
  80223d:	e8 1c 07 00 00       	call   80295e <sys_free_user_mem>
  802242:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802245:	eb 5c                	jmp    8022a3 <free+0x206>
		uint32 tmp = ULastGap;
  802247:	a1 0c 50 80 00       	mov    0x80500c,%eax
  80224c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80224f:	83 ec 0c             	sub    $0xc,%esp
  802252:	ff 75 d4             	pushl  -0x2c(%ebp)
  802255:	e8 4e fa ff ff       	call   801ca8 <ugetaddr>
  80225a:	83 c4 10             	add    $0x10,%esp
  80225d:	89 c2                	mov    %eax,%edx
  80225f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802262:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802269:	01 c2                	add    %eax,%edx
  80226b:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802270:	39 c2                	cmp    %eax,%edx
  802272:	75 40                	jne    8022b4 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802274:	83 ec 0c             	sub    $0xc,%esp
  802277:	ff 75 d4             	pushl  -0x2c(%ebp)
  80227a:	e8 29 fa ff ff       	call   801ca8 <ugetaddr>
  80227f:	83 c4 10             	add    $0x10,%esp
  802282:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  802287:	83 ec 0c             	sub    $0xc,%esp
  80228a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80228d:	e8 26 fa ff ff       	call   801cb8 <uremgap>
  802292:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802295:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802298:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  80229f:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8022a3:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8022a8:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8022ad:	75 98                	jne    802247 <free+0x1aa>
  8022af:	eb 04                	jmp    8022b5 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8022b1:	90                   	nop
  8022b2:	eb 01                	jmp    8022b5 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8022b4:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8022b5:	c9                   	leave  
  8022b6:	c3                   	ret    

008022b7 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8022b7:	55                   	push   %ebp
  8022b8:	89 e5                	mov    %esp,%ebp
  8022ba:	83 ec 38             	sub    $0x38,%esp
  8022bd:	8b 45 10             	mov    0x10(%ebp),%eax
  8022c0:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022c3:	e8 82 f9 ff ff       	call   801c4a <uheap_init>
	if (size == 0) return NULL ;
  8022c8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022cc:	75 0a                	jne    8022d8 <smalloc+0x21>
  8022ce:	b8 00 00 00 00       	mov    $0x0,%eax
  8022d3:	e9 87 00 00 00       	jmp    80235f <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8022d8:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8022df:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022e2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022e5:	01 d0                	add    %edx,%eax
  8022e7:	48                   	dec    %eax
  8022e8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8022eb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022ee:	ba 00 00 00 00       	mov    $0x0,%edx
  8022f3:	f7 75 f4             	divl   -0xc(%ebp)
  8022f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022f9:	29 d0                	sub    %edx,%eax
  8022fb:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8022fe:	83 ec 0c             	sub    $0xc,%esp
  802301:	ff 75 ec             	pushl  -0x14(%ebp)
  802304:	e8 4e fb ff ff       	call   801e57 <malloc>
  802309:	83 c4 10             	add    $0x10,%esp
  80230c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80230f:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802313:	75 07                	jne    80231c <smalloc+0x65>
  802315:	b8 00 00 00 00       	mov    $0x0,%eax
  80231a:	eb 43                	jmp    80235f <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  80231c:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802320:	ff 75 e8             	pushl  -0x18(%ebp)
  802323:	50                   	push   %eax
  802324:	ff 75 0c             	pushl  0xc(%ebp)
  802327:	ff 75 08             	pushl  0x8(%ebp)
  80232a:	e8 eb 02 00 00       	call   80261a <sys_create_shared_object>
  80232f:	83 c4 10             	add    $0x10,%esp
  802332:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  802335:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  802339:	74 0c                	je     802347 <smalloc+0x90>
  80233b:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  80233f:	74 06                	je     802347 <smalloc+0x90>
  802341:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  802345:	75 15                	jne    80235c <smalloc+0xa5>
		free(va);
  802347:	83 ec 0c             	sub    $0xc,%esp
  80234a:	ff 75 e8             	pushl  -0x18(%ebp)
  80234d:	e8 4b fd ff ff       	call   80209d <free>
  802352:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802355:	b8 00 00 00 00       	mov    $0x0,%eax
  80235a:	eb 03                	jmp    80235f <smalloc+0xa8>
	}
	return va;
  80235c:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80235f:	c9                   	leave  
  802360:	c3                   	ret    

00802361 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802361:	55                   	push   %ebp
  802362:	89 e5                	mov    %esp,%ebp
  802364:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802367:	e8 de f8 ff ff       	call   801c4a <uheap_init>
	//==============================================================
	int size = 0;
  80236c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802373:	8b 45 08             	mov    0x8(%ebp),%eax
  802376:	83 ec 04             	sub    $0x4,%esp
  802379:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80237c:	52                   	push   %edx
  80237d:	ff 75 0c             	pushl  0xc(%ebp)
  802380:	50                   	push   %eax
  802381:	e8 be 02 00 00       	call   802644 <sys_get_share_info>
  802386:	83 c4 10             	add    $0x10,%esp
  802389:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  80238c:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  802390:	75 07                	jne    802399 <sget+0x38>
  802392:	b8 00 00 00 00       	mov    $0x0,%eax
  802397:	eb 6b                	jmp    802404 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  802399:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8023a0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023a3:	89 c2                	mov    %eax,%edx
  8023a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023a8:	01 d0                	add    %edx,%eax
  8023aa:	48                   	dec    %eax
  8023ab:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8023ae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023b1:	ba 00 00 00 00       	mov    $0x0,%edx
  8023b6:	f7 75 f0             	divl   -0x10(%ebp)
  8023b9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023bc:	29 d0                	sub    %edx,%eax
  8023be:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8023c1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023c4:	83 ec 0c             	sub    $0xc,%esp
  8023c7:	50                   	push   %eax
  8023c8:	e8 8a fa ff ff       	call   801e57 <malloc>
  8023cd:	83 c4 10             	add    $0x10,%esp
  8023d0:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8023d3:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8023d7:	75 07                	jne    8023e0 <sget+0x7f>
  8023d9:	b8 00 00 00 00       	mov    $0x0,%eax
  8023de:	eb 24                	jmp    802404 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8023e0:	83 ec 08             	sub    $0x8,%esp
  8023e3:	ff 75 e8             	pushl  -0x18(%ebp)
  8023e6:	ff 75 f4             	pushl  -0xc(%ebp)
  8023e9:	e8 74 02 00 00       	call   802662 <sys_get_shared_object>
  8023ee:	83 c4 10             	add    $0x10,%esp
  8023f1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8023f4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023f8:	75 05                	jne    8023ff <sget+0x9e>
  8023fa:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023fd:	eb 05                	jmp    802404 <sget+0xa3>
	else return NULL;
  8023ff:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802404:	c9                   	leave  
  802405:	c3                   	ret    

00802406 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802406:	55                   	push   %ebp
  802407:	89 e5                	mov    %esp,%ebp
  802409:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80240c:	83 ec 04             	sub    $0x4,%esp
  80240f:	68 3c 40 80 00       	push   $0x80403c
  802414:	68 0f 01 00 00       	push   $0x10f
  802419:	68 60 40 80 00       	push   $0x804060
  80241e:	e8 6c e4 ff ff       	call   80088f <_panic>

00802423 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802423:	55                   	push   %ebp
  802424:	89 e5                	mov    %esp,%ebp
  802426:	57                   	push   %edi
  802427:	56                   	push   %esi
  802428:	53                   	push   %ebx
  802429:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80242c:	8b 45 08             	mov    0x8(%ebp),%eax
  80242f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802432:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802435:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802438:	8b 7d 18             	mov    0x18(%ebp),%edi
  80243b:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80243e:	cd 30                	int    $0x30
  802440:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802443:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802446:	83 c4 10             	add    $0x10,%esp
  802449:	5b                   	pop    %ebx
  80244a:	5e                   	pop    %esi
  80244b:	5f                   	pop    %edi
  80244c:	5d                   	pop    %ebp
  80244d:	c3                   	ret    

0080244e <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80244e:	55                   	push   %ebp
  80244f:	89 e5                	mov    %esp,%ebp
  802451:	83 ec 04             	sub    $0x4,%esp
  802454:	8b 45 10             	mov    0x10(%ebp),%eax
  802457:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80245a:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80245d:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802461:	8b 45 08             	mov    0x8(%ebp),%eax
  802464:	6a 00                	push   $0x0
  802466:	51                   	push   %ecx
  802467:	52                   	push   %edx
  802468:	ff 75 0c             	pushl  0xc(%ebp)
  80246b:	50                   	push   %eax
  80246c:	6a 00                	push   $0x0
  80246e:	e8 b0 ff ff ff       	call   802423 <syscall>
  802473:	83 c4 18             	add    $0x18,%esp
}
  802476:	90                   	nop
  802477:	c9                   	leave  
  802478:	c3                   	ret    

00802479 <sys_cgetc>:

int
sys_cgetc(void)
{
  802479:	55                   	push   %ebp
  80247a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80247c:	6a 00                	push   $0x0
  80247e:	6a 00                	push   $0x0
  802480:	6a 00                	push   $0x0
  802482:	6a 00                	push   $0x0
  802484:	6a 00                	push   $0x0
  802486:	6a 02                	push   $0x2
  802488:	e8 96 ff ff ff       	call   802423 <syscall>
  80248d:	83 c4 18             	add    $0x18,%esp
}
  802490:	c9                   	leave  
  802491:	c3                   	ret    

00802492 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802492:	55                   	push   %ebp
  802493:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802495:	6a 00                	push   $0x0
  802497:	6a 00                	push   $0x0
  802499:	6a 00                	push   $0x0
  80249b:	6a 00                	push   $0x0
  80249d:	6a 00                	push   $0x0
  80249f:	6a 03                	push   $0x3
  8024a1:	e8 7d ff ff ff       	call   802423 <syscall>
  8024a6:	83 c4 18             	add    $0x18,%esp
}
  8024a9:	90                   	nop
  8024aa:	c9                   	leave  
  8024ab:	c3                   	ret    

008024ac <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8024ac:	55                   	push   %ebp
  8024ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8024af:	6a 00                	push   $0x0
  8024b1:	6a 00                	push   $0x0
  8024b3:	6a 00                	push   $0x0
  8024b5:	6a 00                	push   $0x0
  8024b7:	6a 00                	push   $0x0
  8024b9:	6a 04                	push   $0x4
  8024bb:	e8 63 ff ff ff       	call   802423 <syscall>
  8024c0:	83 c4 18             	add    $0x18,%esp
}
  8024c3:	90                   	nop
  8024c4:	c9                   	leave  
  8024c5:	c3                   	ret    

008024c6 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8024c6:	55                   	push   %ebp
  8024c7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8024c9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8024cf:	6a 00                	push   $0x0
  8024d1:	6a 00                	push   $0x0
  8024d3:	6a 00                	push   $0x0
  8024d5:	52                   	push   %edx
  8024d6:	50                   	push   %eax
  8024d7:	6a 08                	push   $0x8
  8024d9:	e8 45 ff ff ff       	call   802423 <syscall>
  8024de:	83 c4 18             	add    $0x18,%esp
}
  8024e1:	c9                   	leave  
  8024e2:	c3                   	ret    

008024e3 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8024e3:	55                   	push   %ebp
  8024e4:	89 e5                	mov    %esp,%ebp
  8024e6:	56                   	push   %esi
  8024e7:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8024e8:	8b 75 18             	mov    0x18(%ebp),%esi
  8024eb:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8024ee:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8024f7:	56                   	push   %esi
  8024f8:	53                   	push   %ebx
  8024f9:	51                   	push   %ecx
  8024fa:	52                   	push   %edx
  8024fb:	50                   	push   %eax
  8024fc:	6a 09                	push   $0x9
  8024fe:	e8 20 ff ff ff       	call   802423 <syscall>
  802503:	83 c4 18             	add    $0x18,%esp
}
  802506:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802509:	5b                   	pop    %ebx
  80250a:	5e                   	pop    %esi
  80250b:	5d                   	pop    %ebp
  80250c:	c3                   	ret    

0080250d <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80250d:	55                   	push   %ebp
  80250e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802510:	6a 00                	push   $0x0
  802512:	6a 00                	push   $0x0
  802514:	6a 00                	push   $0x0
  802516:	6a 00                	push   $0x0
  802518:	ff 75 08             	pushl  0x8(%ebp)
  80251b:	6a 0a                	push   $0xa
  80251d:	e8 01 ff ff ff       	call   802423 <syscall>
  802522:	83 c4 18             	add    $0x18,%esp
}
  802525:	c9                   	leave  
  802526:	c3                   	ret    

00802527 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802527:	55                   	push   %ebp
  802528:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80252a:	6a 00                	push   $0x0
  80252c:	6a 00                	push   $0x0
  80252e:	6a 00                	push   $0x0
  802530:	ff 75 0c             	pushl  0xc(%ebp)
  802533:	ff 75 08             	pushl  0x8(%ebp)
  802536:	6a 0b                	push   $0xb
  802538:	e8 e6 fe ff ff       	call   802423 <syscall>
  80253d:	83 c4 18             	add    $0x18,%esp
}
  802540:	c9                   	leave  
  802541:	c3                   	ret    

00802542 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802542:	55                   	push   %ebp
  802543:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802545:	6a 00                	push   $0x0
  802547:	6a 00                	push   $0x0
  802549:	6a 00                	push   $0x0
  80254b:	6a 00                	push   $0x0
  80254d:	6a 00                	push   $0x0
  80254f:	6a 0c                	push   $0xc
  802551:	e8 cd fe ff ff       	call   802423 <syscall>
  802556:	83 c4 18             	add    $0x18,%esp
}
  802559:	c9                   	leave  
  80255a:	c3                   	ret    

0080255b <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80255b:	55                   	push   %ebp
  80255c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80255e:	6a 00                	push   $0x0
  802560:	6a 00                	push   $0x0
  802562:	6a 00                	push   $0x0
  802564:	6a 00                	push   $0x0
  802566:	6a 00                	push   $0x0
  802568:	6a 0d                	push   $0xd
  80256a:	e8 b4 fe ff ff       	call   802423 <syscall>
  80256f:	83 c4 18             	add    $0x18,%esp
}
  802572:	c9                   	leave  
  802573:	c3                   	ret    

00802574 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802574:	55                   	push   %ebp
  802575:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802577:	6a 00                	push   $0x0
  802579:	6a 00                	push   $0x0
  80257b:	6a 00                	push   $0x0
  80257d:	6a 00                	push   $0x0
  80257f:	6a 00                	push   $0x0
  802581:	6a 0e                	push   $0xe
  802583:	e8 9b fe ff ff       	call   802423 <syscall>
  802588:	83 c4 18             	add    $0x18,%esp
}
  80258b:	c9                   	leave  
  80258c:	c3                   	ret    

0080258d <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80258d:	55                   	push   %ebp
  80258e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802590:	6a 00                	push   $0x0
  802592:	6a 00                	push   $0x0
  802594:	6a 00                	push   $0x0
  802596:	6a 00                	push   $0x0
  802598:	6a 00                	push   $0x0
  80259a:	6a 0f                	push   $0xf
  80259c:	e8 82 fe ff ff       	call   802423 <syscall>
  8025a1:	83 c4 18             	add    $0x18,%esp
}
  8025a4:	c9                   	leave  
  8025a5:	c3                   	ret    

008025a6 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8025a6:	55                   	push   %ebp
  8025a7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8025a9:	6a 00                	push   $0x0
  8025ab:	6a 00                	push   $0x0
  8025ad:	6a 00                	push   $0x0
  8025af:	6a 00                	push   $0x0
  8025b1:	ff 75 08             	pushl  0x8(%ebp)
  8025b4:	6a 10                	push   $0x10
  8025b6:	e8 68 fe ff ff       	call   802423 <syscall>
  8025bb:	83 c4 18             	add    $0x18,%esp
}
  8025be:	c9                   	leave  
  8025bf:	c3                   	ret    

008025c0 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8025c0:	55                   	push   %ebp
  8025c1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8025c3:	6a 00                	push   $0x0
  8025c5:	6a 00                	push   $0x0
  8025c7:	6a 00                	push   $0x0
  8025c9:	6a 00                	push   $0x0
  8025cb:	6a 00                	push   $0x0
  8025cd:	6a 11                	push   $0x11
  8025cf:	e8 4f fe ff ff       	call   802423 <syscall>
  8025d4:	83 c4 18             	add    $0x18,%esp
}
  8025d7:	90                   	nop
  8025d8:	c9                   	leave  
  8025d9:	c3                   	ret    

008025da <sys_cputc>:

void
sys_cputc(const char c)
{
  8025da:	55                   	push   %ebp
  8025db:	89 e5                	mov    %esp,%ebp
  8025dd:	83 ec 04             	sub    $0x4,%esp
  8025e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8025e6:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025ea:	6a 00                	push   $0x0
  8025ec:	6a 00                	push   $0x0
  8025ee:	6a 00                	push   $0x0
  8025f0:	6a 00                	push   $0x0
  8025f2:	50                   	push   %eax
  8025f3:	6a 01                	push   $0x1
  8025f5:	e8 29 fe ff ff       	call   802423 <syscall>
  8025fa:	83 c4 18             	add    $0x18,%esp
}
  8025fd:	90                   	nop
  8025fe:	c9                   	leave  
  8025ff:	c3                   	ret    

00802600 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802600:	55                   	push   %ebp
  802601:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802603:	6a 00                	push   $0x0
  802605:	6a 00                	push   $0x0
  802607:	6a 00                	push   $0x0
  802609:	6a 00                	push   $0x0
  80260b:	6a 00                	push   $0x0
  80260d:	6a 14                	push   $0x14
  80260f:	e8 0f fe ff ff       	call   802423 <syscall>
  802614:	83 c4 18             	add    $0x18,%esp
}
  802617:	90                   	nop
  802618:	c9                   	leave  
  802619:	c3                   	ret    

0080261a <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80261a:	55                   	push   %ebp
  80261b:	89 e5                	mov    %esp,%ebp
  80261d:	83 ec 04             	sub    $0x4,%esp
  802620:	8b 45 10             	mov    0x10(%ebp),%eax
  802623:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802626:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802629:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80262d:	8b 45 08             	mov    0x8(%ebp),%eax
  802630:	6a 00                	push   $0x0
  802632:	51                   	push   %ecx
  802633:	52                   	push   %edx
  802634:	ff 75 0c             	pushl  0xc(%ebp)
  802637:	50                   	push   %eax
  802638:	6a 15                	push   $0x15
  80263a:	e8 e4 fd ff ff       	call   802423 <syscall>
  80263f:	83 c4 18             	add    $0x18,%esp
}
  802642:	c9                   	leave  
  802643:	c3                   	ret    

00802644 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802644:	55                   	push   %ebp
  802645:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802647:	8b 55 10             	mov    0x10(%ebp),%edx
  80264a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80264d:	6a 00                	push   $0x0
  80264f:	6a 00                	push   $0x0
  802651:	52                   	push   %edx
  802652:	50                   	push   %eax
  802653:	ff 75 08             	pushl  0x8(%ebp)
  802656:	6a 16                	push   $0x16
  802658:	e8 c6 fd ff ff       	call   802423 <syscall>
  80265d:	83 c4 18             	add    $0x18,%esp
}
  802660:	c9                   	leave  
  802661:	c3                   	ret    

00802662 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802662:	55                   	push   %ebp
  802663:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802665:	8b 55 0c             	mov    0xc(%ebp),%edx
  802668:	8b 45 08             	mov    0x8(%ebp),%eax
  80266b:	6a 00                	push   $0x0
  80266d:	6a 00                	push   $0x0
  80266f:	6a 00                	push   $0x0
  802671:	52                   	push   %edx
  802672:	50                   	push   %eax
  802673:	6a 17                	push   $0x17
  802675:	e8 a9 fd ff ff       	call   802423 <syscall>
  80267a:	83 c4 18             	add    $0x18,%esp
}
  80267d:	c9                   	leave  
  80267e:	c3                   	ret    

0080267f <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80267f:	55                   	push   %ebp
  802680:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802682:	8b 55 0c             	mov    0xc(%ebp),%edx
  802685:	8b 45 08             	mov    0x8(%ebp),%eax
  802688:	6a 00                	push   $0x0
  80268a:	6a 00                	push   $0x0
  80268c:	6a 00                	push   $0x0
  80268e:	52                   	push   %edx
  80268f:	50                   	push   %eax
  802690:	6a 18                	push   $0x18
  802692:	e8 8c fd ff ff       	call   802423 <syscall>
  802697:	83 c4 18             	add    $0x18,%esp
}
  80269a:	c9                   	leave  
  80269b:	c3                   	ret    

0080269c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80269c:	55                   	push   %ebp
  80269d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80269f:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a2:	6a 00                	push   $0x0
  8026a4:	ff 75 14             	pushl  0x14(%ebp)
  8026a7:	ff 75 10             	pushl  0x10(%ebp)
  8026aa:	ff 75 0c             	pushl  0xc(%ebp)
  8026ad:	50                   	push   %eax
  8026ae:	6a 19                	push   $0x19
  8026b0:	e8 6e fd ff ff       	call   802423 <syscall>
  8026b5:	83 c4 18             	add    $0x18,%esp
}
  8026b8:	c9                   	leave  
  8026b9:	c3                   	ret    

008026ba <sys_run_env>:

void sys_run_env(int32 envId)
{
  8026ba:	55                   	push   %ebp
  8026bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8026bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c0:	6a 00                	push   $0x0
  8026c2:	6a 00                	push   $0x0
  8026c4:	6a 00                	push   $0x0
  8026c6:	6a 00                	push   $0x0
  8026c8:	50                   	push   %eax
  8026c9:	6a 1a                	push   $0x1a
  8026cb:	e8 53 fd ff ff       	call   802423 <syscall>
  8026d0:	83 c4 18             	add    $0x18,%esp
}
  8026d3:	90                   	nop
  8026d4:	c9                   	leave  
  8026d5:	c3                   	ret    

008026d6 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8026d6:	55                   	push   %ebp
  8026d7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8026d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8026dc:	6a 00                	push   $0x0
  8026de:	6a 00                	push   $0x0
  8026e0:	6a 00                	push   $0x0
  8026e2:	6a 00                	push   $0x0
  8026e4:	50                   	push   %eax
  8026e5:	6a 1b                	push   $0x1b
  8026e7:	e8 37 fd ff ff       	call   802423 <syscall>
  8026ec:	83 c4 18             	add    $0x18,%esp
}
  8026ef:	c9                   	leave  
  8026f0:	c3                   	ret    

008026f1 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8026f1:	55                   	push   %ebp
  8026f2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8026f4:	6a 00                	push   $0x0
  8026f6:	6a 00                	push   $0x0
  8026f8:	6a 00                	push   $0x0
  8026fa:	6a 00                	push   $0x0
  8026fc:	6a 00                	push   $0x0
  8026fe:	6a 05                	push   $0x5
  802700:	e8 1e fd ff ff       	call   802423 <syscall>
  802705:	83 c4 18             	add    $0x18,%esp
}
  802708:	c9                   	leave  
  802709:	c3                   	ret    

0080270a <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80270a:	55                   	push   %ebp
  80270b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80270d:	6a 00                	push   $0x0
  80270f:	6a 00                	push   $0x0
  802711:	6a 00                	push   $0x0
  802713:	6a 00                	push   $0x0
  802715:	6a 00                	push   $0x0
  802717:	6a 06                	push   $0x6
  802719:	e8 05 fd ff ff       	call   802423 <syscall>
  80271e:	83 c4 18             	add    $0x18,%esp
}
  802721:	c9                   	leave  
  802722:	c3                   	ret    

00802723 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802723:	55                   	push   %ebp
  802724:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802726:	6a 00                	push   $0x0
  802728:	6a 00                	push   $0x0
  80272a:	6a 00                	push   $0x0
  80272c:	6a 00                	push   $0x0
  80272e:	6a 00                	push   $0x0
  802730:	6a 07                	push   $0x7
  802732:	e8 ec fc ff ff       	call   802423 <syscall>
  802737:	83 c4 18             	add    $0x18,%esp
}
  80273a:	c9                   	leave  
  80273b:	c3                   	ret    

0080273c <sys_exit_env>:


void sys_exit_env(void)
{
  80273c:	55                   	push   %ebp
  80273d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80273f:	6a 00                	push   $0x0
  802741:	6a 00                	push   $0x0
  802743:	6a 00                	push   $0x0
  802745:	6a 00                	push   $0x0
  802747:	6a 00                	push   $0x0
  802749:	6a 1c                	push   $0x1c
  80274b:	e8 d3 fc ff ff       	call   802423 <syscall>
  802750:	83 c4 18             	add    $0x18,%esp
}
  802753:	90                   	nop
  802754:	c9                   	leave  
  802755:	c3                   	ret    

00802756 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802756:	55                   	push   %ebp
  802757:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802759:	6a 00                	push   $0x0
  80275b:	6a 00                	push   $0x0
  80275d:	ff 75 10             	pushl  0x10(%ebp)
  802760:	ff 75 0c             	pushl  0xc(%ebp)
  802763:	ff 75 08             	pushl  0x8(%ebp)
  802766:	6a 13                	push   $0x13
  802768:	e8 b6 fc ff ff       	call   802423 <syscall>
  80276d:	83 c4 18             	add    $0x18,%esp
	return ;
  802770:	90                   	nop
}
  802771:	c9                   	leave  
  802772:	c3                   	ret    

00802773 <sys_rcr2>:
uint32 sys_rcr2()
{
  802773:	55                   	push   %ebp
  802774:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802776:	6a 00                	push   $0x0
  802778:	6a 00                	push   $0x0
  80277a:	6a 00                	push   $0x0
  80277c:	6a 00                	push   $0x0
  80277e:	6a 00                	push   $0x0
  802780:	6a 1e                	push   $0x1e
  802782:	e8 9c fc ff ff       	call   802423 <syscall>
  802787:	83 c4 18             	add    $0x18,%esp
}
  80278a:	c9                   	leave  
  80278b:	c3                   	ret    

0080278c <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80278c:	55                   	push   %ebp
  80278d:	89 e5                	mov    %esp,%ebp
  80278f:	83 ec 04             	sub    $0x4,%esp
  802792:	8b 45 08             	mov    0x8(%ebp),%eax
  802795:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802798:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80279c:	6a 00                	push   $0x0
  80279e:	6a 00                	push   $0x0
  8027a0:	6a 00                	push   $0x0
  8027a2:	6a 00                	push   $0x0
  8027a4:	50                   	push   %eax
  8027a5:	6a 1f                	push   $0x1f
  8027a7:	e8 77 fc ff ff       	call   802423 <syscall>
  8027ac:	83 c4 18             	add    $0x18,%esp
	return ;
  8027af:	90                   	nop
}
  8027b0:	c9                   	leave  
  8027b1:	c3                   	ret    

008027b2 <rsttst>:
void rsttst()
{
  8027b2:	55                   	push   %ebp
  8027b3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8027b5:	6a 00                	push   $0x0
  8027b7:	6a 00                	push   $0x0
  8027b9:	6a 00                	push   $0x0
  8027bb:	6a 00                	push   $0x0
  8027bd:	6a 00                	push   $0x0
  8027bf:	6a 21                	push   $0x21
  8027c1:	e8 5d fc ff ff       	call   802423 <syscall>
  8027c6:	83 c4 18             	add    $0x18,%esp
	return ;
  8027c9:	90                   	nop
}
  8027ca:	c9                   	leave  
  8027cb:	c3                   	ret    

008027cc <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8027cc:	55                   	push   %ebp
  8027cd:	89 e5                	mov    %esp,%ebp
  8027cf:	83 ec 04             	sub    $0x4,%esp
  8027d2:	8b 45 14             	mov    0x14(%ebp),%eax
  8027d5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8027d8:	8b 55 18             	mov    0x18(%ebp),%edx
  8027db:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027df:	52                   	push   %edx
  8027e0:	50                   	push   %eax
  8027e1:	ff 75 10             	pushl  0x10(%ebp)
  8027e4:	ff 75 0c             	pushl  0xc(%ebp)
  8027e7:	ff 75 08             	pushl  0x8(%ebp)
  8027ea:	6a 20                	push   $0x20
  8027ec:	e8 32 fc ff ff       	call   802423 <syscall>
  8027f1:	83 c4 18             	add    $0x18,%esp
	return ;
  8027f4:	90                   	nop
}
  8027f5:	c9                   	leave  
  8027f6:	c3                   	ret    

008027f7 <chktst>:
void chktst(uint32 n)
{
  8027f7:	55                   	push   %ebp
  8027f8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8027fa:	6a 00                	push   $0x0
  8027fc:	6a 00                	push   $0x0
  8027fe:	6a 00                	push   $0x0
  802800:	6a 00                	push   $0x0
  802802:	ff 75 08             	pushl  0x8(%ebp)
  802805:	6a 22                	push   $0x22
  802807:	e8 17 fc ff ff       	call   802423 <syscall>
  80280c:	83 c4 18             	add    $0x18,%esp
	return ;
  80280f:	90                   	nop
}
  802810:	c9                   	leave  
  802811:	c3                   	ret    

00802812 <inctst>:

void inctst()
{
  802812:	55                   	push   %ebp
  802813:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802815:	6a 00                	push   $0x0
  802817:	6a 00                	push   $0x0
  802819:	6a 00                	push   $0x0
  80281b:	6a 00                	push   $0x0
  80281d:	6a 00                	push   $0x0
  80281f:	6a 23                	push   $0x23
  802821:	e8 fd fb ff ff       	call   802423 <syscall>
  802826:	83 c4 18             	add    $0x18,%esp
	return ;
  802829:	90                   	nop
}
  80282a:	c9                   	leave  
  80282b:	c3                   	ret    

0080282c <gettst>:
uint32 gettst()
{
  80282c:	55                   	push   %ebp
  80282d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80282f:	6a 00                	push   $0x0
  802831:	6a 00                	push   $0x0
  802833:	6a 00                	push   $0x0
  802835:	6a 00                	push   $0x0
  802837:	6a 00                	push   $0x0
  802839:	6a 24                	push   $0x24
  80283b:	e8 e3 fb ff ff       	call   802423 <syscall>
  802840:	83 c4 18             	add    $0x18,%esp
}
  802843:	c9                   	leave  
  802844:	c3                   	ret    

00802845 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802845:	55                   	push   %ebp
  802846:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802848:	6a 00                	push   $0x0
  80284a:	6a 00                	push   $0x0
  80284c:	6a 00                	push   $0x0
  80284e:	6a 00                	push   $0x0
  802850:	6a 00                	push   $0x0
  802852:	6a 25                	push   $0x25
  802854:	e8 ca fb ff ff       	call   802423 <syscall>
  802859:	83 c4 18             	add    $0x18,%esp
  80285c:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802861:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802866:	c9                   	leave  
  802867:	c3                   	ret    

00802868 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802868:	55                   	push   %ebp
  802869:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80286b:	8b 45 08             	mov    0x8(%ebp),%eax
  80286e:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802873:	6a 00                	push   $0x0
  802875:	6a 00                	push   $0x0
  802877:	6a 00                	push   $0x0
  802879:	6a 00                	push   $0x0
  80287b:	ff 75 08             	pushl  0x8(%ebp)
  80287e:	6a 26                	push   $0x26
  802880:	e8 9e fb ff ff       	call   802423 <syscall>
  802885:	83 c4 18             	add    $0x18,%esp
	return ;
  802888:	90                   	nop
}
  802889:	c9                   	leave  
  80288a:	c3                   	ret    

0080288b <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80288b:	55                   	push   %ebp
  80288c:	89 e5                	mov    %esp,%ebp
  80288e:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80288f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802892:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802895:	8b 55 0c             	mov    0xc(%ebp),%edx
  802898:	8b 45 08             	mov    0x8(%ebp),%eax
  80289b:	6a 00                	push   $0x0
  80289d:	53                   	push   %ebx
  80289e:	51                   	push   %ecx
  80289f:	52                   	push   %edx
  8028a0:	50                   	push   %eax
  8028a1:	6a 27                	push   $0x27
  8028a3:	e8 7b fb ff ff       	call   802423 <syscall>
  8028a8:	83 c4 18             	add    $0x18,%esp
}
  8028ab:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8028ae:	c9                   	leave  
  8028af:	c3                   	ret    

008028b0 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8028b0:	55                   	push   %ebp
  8028b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8028b3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8028b9:	6a 00                	push   $0x0
  8028bb:	6a 00                	push   $0x0
  8028bd:	6a 00                	push   $0x0
  8028bf:	52                   	push   %edx
  8028c0:	50                   	push   %eax
  8028c1:	6a 28                	push   $0x28
  8028c3:	e8 5b fb ff ff       	call   802423 <syscall>
  8028c8:	83 c4 18             	add    $0x18,%esp
}
  8028cb:	c9                   	leave  
  8028cc:	c3                   	ret    

008028cd <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8028cd:	55                   	push   %ebp
  8028ce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8028d0:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8028d3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d9:	6a 00                	push   $0x0
  8028db:	51                   	push   %ecx
  8028dc:	ff 75 10             	pushl  0x10(%ebp)
  8028df:	52                   	push   %edx
  8028e0:	50                   	push   %eax
  8028e1:	6a 29                	push   $0x29
  8028e3:	e8 3b fb ff ff       	call   802423 <syscall>
  8028e8:	83 c4 18             	add    $0x18,%esp
}
  8028eb:	c9                   	leave  
  8028ec:	c3                   	ret    

008028ed <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8028ed:	55                   	push   %ebp
  8028ee:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8028f0:	6a 00                	push   $0x0
  8028f2:	6a 00                	push   $0x0
  8028f4:	ff 75 10             	pushl  0x10(%ebp)
  8028f7:	ff 75 0c             	pushl  0xc(%ebp)
  8028fa:	ff 75 08             	pushl  0x8(%ebp)
  8028fd:	6a 12                	push   $0x12
  8028ff:	e8 1f fb ff ff       	call   802423 <syscall>
  802904:	83 c4 18             	add    $0x18,%esp
	return ;
  802907:	90                   	nop
}
  802908:	c9                   	leave  
  802909:	c3                   	ret    

0080290a <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80290a:	55                   	push   %ebp
  80290b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80290d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802910:	8b 45 08             	mov    0x8(%ebp),%eax
  802913:	6a 00                	push   $0x0
  802915:	6a 00                	push   $0x0
  802917:	6a 00                	push   $0x0
  802919:	52                   	push   %edx
  80291a:	50                   	push   %eax
  80291b:	6a 2a                	push   $0x2a
  80291d:	e8 01 fb ff ff       	call   802423 <syscall>
  802922:	83 c4 18             	add    $0x18,%esp
	return;
  802925:	90                   	nop
}
  802926:	c9                   	leave  
  802927:	c3                   	ret    

00802928 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802928:	55                   	push   %ebp
  802929:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80292b:	6a 00                	push   $0x0
  80292d:	6a 00                	push   $0x0
  80292f:	6a 00                	push   $0x0
  802931:	6a 00                	push   $0x0
  802933:	6a 00                	push   $0x0
  802935:	6a 2b                	push   $0x2b
  802937:	e8 e7 fa ff ff       	call   802423 <syscall>
  80293c:	83 c4 18             	add    $0x18,%esp
}
  80293f:	c9                   	leave  
  802940:	c3                   	ret    

00802941 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802941:	55                   	push   %ebp
  802942:	89 e5                	mov    %esp,%ebp
  802944:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802947:	83 ec 04             	sub    $0x4,%esp
  80294a:	68 6c 40 80 00       	push   $0x80406c
  80294f:	68 0a 01 00 00       	push   $0x10a
  802954:	68 7c 40 80 00       	push   $0x80407c
  802959:	e8 31 df ff ff       	call   80088f <_panic>

0080295e <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80295e:	55                   	push   %ebp
  80295f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802961:	6a 00                	push   $0x0
  802963:	6a 00                	push   $0x0
  802965:	6a 00                	push   $0x0
  802967:	ff 75 0c             	pushl  0xc(%ebp)
  80296a:	ff 75 08             	pushl  0x8(%ebp)
  80296d:	6a 33                	push   $0x33
  80296f:	e8 af fa ff ff       	call   802423 <syscall>
  802974:	83 c4 18             	add    $0x18,%esp
	return;
  802977:	90                   	nop
}
  802978:	c9                   	leave  
  802979:	c3                   	ret    

0080297a <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80297a:	55                   	push   %ebp
  80297b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80297d:	6a 00                	push   $0x0
  80297f:	6a 00                	push   $0x0
  802981:	6a 00                	push   $0x0
  802983:	ff 75 0c             	pushl  0xc(%ebp)
  802986:	ff 75 08             	pushl  0x8(%ebp)
  802989:	6a 34                	push   $0x34
  80298b:	e8 93 fa ff ff       	call   802423 <syscall>
  802990:	83 c4 18             	add    $0x18,%esp
	return ;
  802993:	90                   	nop
}
  802994:	c9                   	leave  
  802995:	c3                   	ret    

00802996 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802996:	55                   	push   %ebp
  802997:	89 e5                	mov    %esp,%ebp
  802999:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80299c:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8029a3:	eb 36                	jmp    8029db <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8029a5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029a8:	c1 e0 04             	shl    $0x4,%eax
  8029ab:	05 60 50 80 00       	add    $0x805060,%eax
  8029b0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8029b6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029b9:	c1 e0 04             	shl    $0x4,%eax
  8029bc:	05 64 50 80 00       	add    $0x805064,%eax
  8029c1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8029c7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029ca:	c1 e0 04             	shl    $0x4,%eax
  8029cd:	05 6c 50 80 00       	add    $0x80506c,%eax
  8029d2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8029d8:	ff 45 fc             	incl   -0x4(%ebp)
  8029db:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8029df:	7e c4                	jle    8029a5 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8029e1:	90                   	nop
  8029e2:	c9                   	leave  
  8029e3:	c3                   	ret    

008029e4 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8029e4:	55                   	push   %ebp
  8029e5:	89 e5                	mov    %esp,%ebp
  8029e7:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029ea:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8029f1:	eb 24                	jmp    802a17 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8029f3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029f6:	c1 e0 04             	shl    $0x4,%eax
  8029f9:	05 6c 50 80 00       	add    $0x80506c,%eax
  8029fe:	8b 00                	mov    (%eax),%eax
  802a00:	83 ec 04             	sub    $0x4,%esp
  802a03:	50                   	push   %eax
  802a04:	ff 75 f4             	pushl  -0xc(%ebp)
  802a07:	68 8c 40 80 00       	push   $0x80408c
  802a0c:	e8 4c e1 ff ff       	call   800b5d <cprintf>
  802a11:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802a14:	ff 45 f4             	incl   -0xc(%ebp)
  802a17:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802a1b:	7e d6                	jle    8029f3 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802a1d:	90                   	nop
  802a1e:	c9                   	leave  
  802a1f:	c3                   	ret    

00802a20 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802a20:	55                   	push   %ebp
  802a21:	89 e5                	mov    %esp,%ebp
  802a23:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802a26:	8b 45 08             	mov    0x8(%ebp),%eax
  802a29:	83 e8 0a             	sub    $0xa,%eax
  802a2c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802a2f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a32:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802a35:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a38:	8a 00                	mov    (%eax),%al
  802a3a:	0f b6 c0             	movzbl %al,%eax
  802a3d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802a40:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a43:	ba 01 00 00 00       	mov    $0x1,%edx
  802a48:	88 c1                	mov    %al,%cl
  802a4a:	d3 e2                	shl    %cl,%edx
  802a4c:	89 d0                	mov    %edx,%eax

}
  802a4e:	c9                   	leave  
  802a4f:	c3                   	ret    

00802a50 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802a50:	55                   	push   %ebp
  802a51:	89 e5                	mov    %esp,%ebp
  802a53:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802a56:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a5a:	75 0a                	jne    802a66 <alloc_block+0x16>
  802a5c:	b8 00 00 00 00       	mov    $0x0,%eax
  802a61:	e9 9e 04 00 00       	jmp    802f04 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802a66:	8b 45 08             	mov    0x8(%ebp),%eax
  802a69:	83 c0 0a             	add    $0xa,%eax
  802a6c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a6f:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802a76:	eb 1e                	jmp    802a96 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802a78:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a7b:	ba 01 00 00 00       	mov    $0x1,%edx
  802a80:	88 c1                	mov    %al,%cl
  802a82:	d3 e2                	shl    %cl,%edx
  802a84:	89 d0                	mov    %edx,%eax
  802a86:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802a89:	72 08                	jb     802a93 <alloc_block+0x43>
			level=i;
  802a8b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a8e:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802a91:	eb 09                	jmp    802a9c <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a93:	ff 45 f0             	incl   -0x10(%ebp)
  802a96:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a9a:	7e dc                	jle    802a78 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802a9c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802aa3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802aa6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802aa9:	eb 23                	jmp    802ace <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802aab:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802aae:	c1 e0 04             	shl    $0x4,%eax
  802ab1:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ab6:	8b 00                	mov    (%eax),%eax
  802ab8:	85 c0                	test   %eax,%eax
  802aba:	74 0f                	je     802acb <alloc_block+0x7b>
			found = 1;
  802abc:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802ac3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ac6:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802ac9:	eb 09                	jmp    802ad4 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802acb:	ff 45 e4             	incl   -0x1c(%ebp)
  802ace:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802ad2:	7e d7                	jle    802aab <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802ad4:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802ad8:	0f 85 4e 03 00 00    	jne    802e2c <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802ade:	e8 f7 f2 ff ff       	call   801dda <create_buddy_space>
  802ae3:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802ae6:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802aea:	75 0a                	jne    802af6 <alloc_block+0xa6>
  802aec:	b8 00 00 00 00       	mov    $0x0,%eax
  802af1:	e9 0e 04 00 00       	jmp    802f04 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802af6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802af9:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802afc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802aff:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802b02:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802b05:	05 00 08 00 00       	add    $0x800,%eax
  802b0a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802b0d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802b10:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802b13:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b16:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802b1a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b1d:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802b20:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b23:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802b27:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b2a:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802b2d:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802b31:	75 14                	jne    802b47 <alloc_block+0xf7>
  802b33:	83 ec 04             	sub    $0x4,%esp
  802b36:	68 9c 40 80 00       	push   $0x80409c
  802b3b:	6a 5a                	push   $0x5a
  802b3d:	68 bf 40 80 00       	push   $0x8040bf
  802b42:	e8 48 dd ff ff       	call   80088f <_panic>
  802b47:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802b4d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b50:	89 50 02             	mov    %edx,0x2(%eax)
  802b53:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b56:	8b 40 02             	mov    0x2(%eax),%eax
  802b59:	85 c0                	test   %eax,%eax
  802b5b:	74 0d                	je     802b6a <alloc_block+0x11a>
  802b5d:	a1 10 51 80 00       	mov    0x805110,%eax
  802b62:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802b65:	89 50 06             	mov    %edx,0x6(%eax)
  802b68:	eb 08                	jmp    802b72 <alloc_block+0x122>
  802b6a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b6d:	a3 14 51 80 00       	mov    %eax,0x805114
  802b72:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b75:	a3 10 51 80 00       	mov    %eax,0x805110
  802b7a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b7d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b84:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802b89:	40                   	inc    %eax
  802b8a:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802b8f:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b93:	75 14                	jne    802ba9 <alloc_block+0x159>
  802b95:	83 ec 04             	sub    $0x4,%esp
  802b98:	68 9c 40 80 00       	push   $0x80409c
  802b9d:	6a 5b                	push   $0x5b
  802b9f:	68 bf 40 80 00       	push   $0x8040bf
  802ba4:	e8 e6 dc ff ff       	call   80088f <_panic>
  802ba9:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802baf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb2:	89 50 02             	mov    %edx,0x2(%eax)
  802bb5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb8:	8b 40 02             	mov    0x2(%eax),%eax
  802bbb:	85 c0                	test   %eax,%eax
  802bbd:	74 0d                	je     802bcc <alloc_block+0x17c>
  802bbf:	a1 10 51 80 00       	mov    0x805110,%eax
  802bc4:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802bc7:	89 50 06             	mov    %edx,0x6(%eax)
  802bca:	eb 08                	jmp    802bd4 <alloc_block+0x184>
  802bcc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bcf:	a3 14 51 80 00       	mov    %eax,0x805114
  802bd4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bd7:	a3 10 51 80 00       	mov    %eax,0x805110
  802bdc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bdf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802be6:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802beb:	40                   	inc    %eax
  802bec:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802bf1:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802bf8:	e9 2f 02 00 00       	jmp    802e2c <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802bfd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c00:	c1 e0 04             	shl    $0x4,%eax
  802c03:	05 60 50 80 00       	add    $0x805060,%eax
  802c08:	8b 00                	mov    (%eax),%eax
  802c0a:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802c0d:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802c11:	75 14                	jne    802c27 <alloc_block+0x1d7>
  802c13:	83 ec 04             	sub    $0x4,%esp
  802c16:	68 d7 40 80 00       	push   $0x8040d7
  802c1b:	6a 62                	push   $0x62
  802c1d:	68 bf 40 80 00       	push   $0x8040bf
  802c22:	e8 68 dc ff ff       	call   80088f <_panic>
  802c27:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c2a:	8b 40 02             	mov    0x2(%eax),%eax
  802c2d:	85 c0                	test   %eax,%eax
  802c2f:	74 11                	je     802c42 <alloc_block+0x1f2>
  802c31:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c34:	8b 40 02             	mov    0x2(%eax),%eax
  802c37:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c3a:	8b 52 06             	mov    0x6(%edx),%edx
  802c3d:	89 50 06             	mov    %edx,0x6(%eax)
  802c40:	eb 14                	jmp    802c56 <alloc_block+0x206>
  802c42:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c45:	8b 40 06             	mov    0x6(%eax),%eax
  802c48:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c4b:	c1 e2 04             	shl    $0x4,%edx
  802c4e:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802c54:	89 02                	mov    %eax,(%edx)
  802c56:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c59:	8b 40 06             	mov    0x6(%eax),%eax
  802c5c:	85 c0                	test   %eax,%eax
  802c5e:	74 11                	je     802c71 <alloc_block+0x221>
  802c60:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c63:	8b 40 06             	mov    0x6(%eax),%eax
  802c66:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c69:	8b 52 02             	mov    0x2(%edx),%edx
  802c6c:	89 50 02             	mov    %edx,0x2(%eax)
  802c6f:	eb 14                	jmp    802c85 <alloc_block+0x235>
  802c71:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c74:	8b 40 02             	mov    0x2(%eax),%eax
  802c77:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c7a:	c1 e2 04             	shl    $0x4,%edx
  802c7d:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802c83:	89 02                	mov    %eax,(%edx)
  802c85:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c88:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c8f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c92:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c99:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c9c:	c1 e0 04             	shl    $0x4,%eax
  802c9f:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ca4:	8b 00                	mov    (%eax),%eax
  802ca6:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ca9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cac:	c1 e0 04             	shl    $0x4,%eax
  802caf:	05 6c 50 80 00       	add    $0x80506c,%eax
  802cb4:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802cb6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cb9:	48                   	dec    %eax
  802cba:	ba 01 00 00 00       	mov    $0x1,%edx
  802cbf:	88 c1                	mov    %al,%cl
  802cc1:	d3 e2                	shl    %cl,%edx
  802cc3:	89 d0                	mov    %edx,%eax
  802cc5:	89 c2                	mov    %eax,%edx
  802cc7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cca:	31 d0                	xor    %edx,%eax
  802ccc:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802ccf:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cd2:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802cd5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cd8:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cdb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cde:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802ce0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ce3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802ce7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cea:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802cee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cf1:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cf4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cf7:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802cf9:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802cfd:	75 14                	jne    802d13 <alloc_block+0x2c3>
  802cff:	83 ec 04             	sub    $0x4,%esp
  802d02:	68 9c 40 80 00       	push   $0x80409c
  802d07:	6a 69                	push   $0x69
  802d09:	68 bf 40 80 00       	push   $0x8040bf
  802d0e:	e8 7c db ff ff       	call   80088f <_panic>
  802d13:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d16:	48                   	dec    %eax
  802d17:	c1 e0 04             	shl    $0x4,%eax
  802d1a:	05 60 50 80 00       	add    $0x805060,%eax
  802d1f:	8b 10                	mov    (%eax),%edx
  802d21:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d24:	89 50 02             	mov    %edx,0x2(%eax)
  802d27:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d2a:	8b 40 02             	mov    0x2(%eax),%eax
  802d2d:	85 c0                	test   %eax,%eax
  802d2f:	74 16                	je     802d47 <alloc_block+0x2f7>
  802d31:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d34:	48                   	dec    %eax
  802d35:	c1 e0 04             	shl    $0x4,%eax
  802d38:	05 60 50 80 00       	add    $0x805060,%eax
  802d3d:	8b 00                	mov    (%eax),%eax
  802d3f:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802d42:	89 50 06             	mov    %edx,0x6(%eax)
  802d45:	eb 12                	jmp    802d59 <alloc_block+0x309>
  802d47:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d4a:	48                   	dec    %eax
  802d4b:	c1 e0 04             	shl    $0x4,%eax
  802d4e:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802d54:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d57:	89 02                	mov    %eax,(%edx)
  802d59:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d5c:	48                   	dec    %eax
  802d5d:	c1 e0 04             	shl    $0x4,%eax
  802d60:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802d66:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d69:	89 02                	mov    %eax,(%edx)
  802d6b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d6e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d75:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d78:	48                   	dec    %eax
  802d79:	89 c2                	mov    %eax,%edx
  802d7b:	c1 e2 04             	shl    $0x4,%edx
  802d7e:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802d84:	8b 12                	mov    (%edx),%edx
  802d86:	42                   	inc    %edx
  802d87:	c1 e0 04             	shl    $0x4,%eax
  802d8a:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d8f:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802d91:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d95:	75 14                	jne    802dab <alloc_block+0x35b>
  802d97:	83 ec 04             	sub    $0x4,%esp
  802d9a:	68 9c 40 80 00       	push   $0x80409c
  802d9f:	6a 6a                	push   $0x6a
  802da1:	68 bf 40 80 00       	push   $0x8040bf
  802da6:	e8 e4 da ff ff       	call   80088f <_panic>
  802dab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dae:	48                   	dec    %eax
  802daf:	c1 e0 04             	shl    $0x4,%eax
  802db2:	05 60 50 80 00       	add    $0x805060,%eax
  802db7:	8b 10                	mov    (%eax),%edx
  802db9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dbc:	89 50 02             	mov    %edx,0x2(%eax)
  802dbf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dc2:	8b 40 02             	mov    0x2(%eax),%eax
  802dc5:	85 c0                	test   %eax,%eax
  802dc7:	74 16                	je     802ddf <alloc_block+0x38f>
  802dc9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dcc:	48                   	dec    %eax
  802dcd:	c1 e0 04             	shl    $0x4,%eax
  802dd0:	05 60 50 80 00       	add    $0x805060,%eax
  802dd5:	8b 00                	mov    (%eax),%eax
  802dd7:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802dda:	89 50 06             	mov    %edx,0x6(%eax)
  802ddd:	eb 12                	jmp    802df1 <alloc_block+0x3a1>
  802ddf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802de2:	48                   	dec    %eax
  802de3:	c1 e0 04             	shl    $0x4,%eax
  802de6:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802dec:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802def:	89 02                	mov    %eax,(%edx)
  802df1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802df4:	48                   	dec    %eax
  802df5:	c1 e0 04             	shl    $0x4,%eax
  802df8:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802dfe:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e01:	89 02                	mov    %eax,(%edx)
  802e03:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e06:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e0d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e10:	48                   	dec    %eax
  802e11:	89 c2                	mov    %eax,%edx
  802e13:	c1 e2 04             	shl    $0x4,%edx
  802e16:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802e1c:	8b 12                	mov    (%edx),%edx
  802e1e:	42                   	inc    %edx
  802e1f:	c1 e0 04             	shl    $0x4,%eax
  802e22:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e27:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802e29:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802e2c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e2f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e32:	0f 87 c5 fd ff ff    	ja     802bfd <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802e38:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e3b:	c1 e0 04             	shl    $0x4,%eax
  802e3e:	05 60 50 80 00       	add    $0x805060,%eax
  802e43:	8b 00                	mov    (%eax),%eax
  802e45:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802e48:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802e4c:	75 14                	jne    802e62 <alloc_block+0x412>
  802e4e:	83 ec 04             	sub    $0x4,%esp
  802e51:	68 d7 40 80 00       	push   $0x8040d7
  802e56:	6a 6e                	push   $0x6e
  802e58:	68 bf 40 80 00       	push   $0x8040bf
  802e5d:	e8 2d da ff ff       	call   80088f <_panic>
  802e62:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e65:	8b 40 02             	mov    0x2(%eax),%eax
  802e68:	85 c0                	test   %eax,%eax
  802e6a:	74 11                	je     802e7d <alloc_block+0x42d>
  802e6c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e6f:	8b 40 02             	mov    0x2(%eax),%eax
  802e72:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e75:	8b 52 06             	mov    0x6(%edx),%edx
  802e78:	89 50 06             	mov    %edx,0x6(%eax)
  802e7b:	eb 14                	jmp    802e91 <alloc_block+0x441>
  802e7d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e80:	8b 40 06             	mov    0x6(%eax),%eax
  802e83:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e86:	c1 e2 04             	shl    $0x4,%edx
  802e89:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802e8f:	89 02                	mov    %eax,(%edx)
  802e91:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e94:	8b 40 06             	mov    0x6(%eax),%eax
  802e97:	85 c0                	test   %eax,%eax
  802e99:	74 11                	je     802eac <alloc_block+0x45c>
  802e9b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e9e:	8b 40 06             	mov    0x6(%eax),%eax
  802ea1:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802ea4:	8b 52 02             	mov    0x2(%edx),%edx
  802ea7:	89 50 02             	mov    %edx,0x2(%eax)
  802eaa:	eb 14                	jmp    802ec0 <alloc_block+0x470>
  802eac:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eaf:	8b 40 02             	mov    0x2(%eax),%eax
  802eb2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802eb5:	c1 e2 04             	shl    $0x4,%edx
  802eb8:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802ebe:	89 02                	mov    %eax,(%edx)
  802ec0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ec3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802eca:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ecd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ed4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ed7:	c1 e0 04             	shl    $0x4,%eax
  802eda:	05 6c 50 80 00       	add    $0x80506c,%eax
  802edf:	8b 00                	mov    (%eax),%eax
  802ee1:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ee4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ee7:	c1 e0 04             	shl    $0x4,%eax
  802eea:	05 6c 50 80 00       	add    $0x80506c,%eax
  802eef:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802ef1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ef4:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802ef8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802efb:	83 c0 0a             	add    $0xa,%eax
  802efe:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802f01:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802f04:	c9                   	leave  
  802f05:	c3                   	ret    

00802f06 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802f06:	55                   	push   %ebp
  802f07:	89 e5                	mov    %esp,%ebp
  802f09:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802f0c:	8b 45 08             	mov    0x8(%ebp),%eax
  802f0f:	83 e8 0a             	sub    $0xa,%eax
  802f12:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802f15:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f18:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802f1b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f1e:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f22:	e9 1a 01 00 00       	jmp    803041 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802f27:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f2a:	83 c0 0a             	add    $0xa,%eax
  802f2d:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802f30:	ff 75 ec             	pushl  -0x14(%ebp)
  802f33:	e8 e8 fa ff ff       	call   802a20 <get_block_size>
  802f38:	83 c4 04             	add    $0x4,%esp
  802f3b:	33 45 f4             	xor    -0xc(%ebp),%eax
  802f3e:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802f41:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f44:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802f47:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f4a:	8a 40 01             	mov    0x1(%eax),%al
  802f4d:	3c 01                	cmp    $0x1,%al
  802f4f:	0f 85 f9 00 00 00    	jne    80304e <free_block+0x148>
  802f55:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f58:	8a 10                	mov    (%eax),%dl
  802f5a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f5d:	8a 00                	mov    (%eax),%al
  802f5f:	38 c2                	cmp    %al,%dl
  802f61:	0f 85 e7 00 00 00    	jne    80304e <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802f67:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f6a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f6d:	73 06                	jae    802f75 <free_block+0x6f>
  802f6f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f72:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802f75:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f79:	75 17                	jne    802f92 <free_block+0x8c>
  802f7b:	83 ec 04             	sub    $0x4,%esp
  802f7e:	68 d7 40 80 00       	push   $0x8040d7
  802f83:	68 83 00 00 00       	push   $0x83
  802f88:	68 bf 40 80 00       	push   $0x8040bf
  802f8d:	e8 fd d8 ff ff       	call   80088f <_panic>
  802f92:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f95:	8b 40 02             	mov    0x2(%eax),%eax
  802f98:	85 c0                	test   %eax,%eax
  802f9a:	74 11                	je     802fad <free_block+0xa7>
  802f9c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f9f:	8b 40 02             	mov    0x2(%eax),%eax
  802fa2:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802fa5:	8b 52 06             	mov    0x6(%edx),%edx
  802fa8:	89 50 06             	mov    %edx,0x6(%eax)
  802fab:	eb 19                	jmp    802fc6 <free_block+0xc0>
  802fad:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fb0:	8a 00                	mov    (%eax),%al
  802fb2:	0f b6 d0             	movzbl %al,%edx
  802fb5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fb8:	8b 40 06             	mov    0x6(%eax),%eax
  802fbb:	c1 e2 04             	shl    $0x4,%edx
  802fbe:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802fc4:	89 02                	mov    %eax,(%edx)
  802fc6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fc9:	8b 40 06             	mov    0x6(%eax),%eax
  802fcc:	85 c0                	test   %eax,%eax
  802fce:	74 11                	je     802fe1 <free_block+0xdb>
  802fd0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fd3:	8b 40 06             	mov    0x6(%eax),%eax
  802fd6:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802fd9:	8b 52 02             	mov    0x2(%edx),%edx
  802fdc:	89 50 02             	mov    %edx,0x2(%eax)
  802fdf:	eb 19                	jmp    802ffa <free_block+0xf4>
  802fe1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fe4:	8a 00                	mov    (%eax),%al
  802fe6:	0f b6 d0             	movzbl %al,%edx
  802fe9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fec:	8b 40 02             	mov    0x2(%eax),%eax
  802fef:	c1 e2 04             	shl    $0x4,%edx
  802ff2:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802ff8:	89 02                	mov    %eax,(%edx)
  802ffa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ffd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803004:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803007:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80300e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803011:	8a 00                	mov    (%eax),%al
  803013:	0f b6 c0             	movzbl %al,%eax
  803016:	89 c2                	mov    %eax,%edx
  803018:	c1 e2 04             	shl    $0x4,%edx
  80301b:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803021:	8b 12                	mov    (%edx),%edx
  803023:	4a                   	dec    %edx
  803024:	c1 e0 04             	shl    $0x4,%eax
  803027:	05 6c 50 80 00       	add    $0x80506c,%eax
  80302c:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  80302e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803031:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803034:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803037:	8a 00                	mov    (%eax),%al
  803039:	8d 50 01             	lea    0x1(%eax),%edx
  80303c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80303f:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803041:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803044:	8a 00                	mov    (%eax),%al
  803046:	3c 0b                	cmp    $0xb,%al
  803048:	0f 86 d9 fe ff ff    	jbe    802f27 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80304e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803051:	8a 00                	mov    (%eax),%al
  803053:	3c 0b                	cmp    $0xb,%al
  803055:	76 1c                	jbe    803073 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803057:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80305a:	83 c0 0a             	add    $0xa,%eax
  80305d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803060:	83 ec 0c             	sub    $0xc,%esp
  803063:	ff 75 e0             	pushl  -0x20(%ebp)
  803066:	e8 b9 ed ff ff       	call   801e24 <delete_buddy_space>
  80306b:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80306e:	e9 af 00 00 00       	jmp    803122 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803073:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803077:	75 17                	jne    803090 <free_block+0x18a>
  803079:	83 ec 04             	sub    $0x4,%esp
  80307c:	68 9c 40 80 00       	push   $0x80409c
  803081:	68 8d 00 00 00       	push   $0x8d
  803086:	68 bf 40 80 00       	push   $0x8040bf
  80308b:	e8 ff d7 ff ff       	call   80088f <_panic>
  803090:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803093:	8a 00                	mov    (%eax),%al
  803095:	0f b6 c0             	movzbl %al,%eax
  803098:	c1 e0 04             	shl    $0x4,%eax
  80309b:	05 60 50 80 00       	add    $0x805060,%eax
  8030a0:	8b 10                	mov    (%eax),%edx
  8030a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a5:	89 50 02             	mov    %edx,0x2(%eax)
  8030a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030ab:	8b 40 02             	mov    0x2(%eax),%eax
  8030ae:	85 c0                	test   %eax,%eax
  8030b0:	74 1a                	je     8030cc <free_block+0x1c6>
  8030b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030b5:	8a 00                	mov    (%eax),%al
  8030b7:	0f b6 c0             	movzbl %al,%eax
  8030ba:	c1 e0 04             	shl    $0x4,%eax
  8030bd:	05 60 50 80 00       	add    $0x805060,%eax
  8030c2:	8b 00                	mov    (%eax),%eax
  8030c4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8030c7:	89 50 06             	mov    %edx,0x6(%eax)
  8030ca:	eb 16                	jmp    8030e2 <free_block+0x1dc>
  8030cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030cf:	8a 00                	mov    (%eax),%al
  8030d1:	0f b6 c0             	movzbl %al,%eax
  8030d4:	c1 e0 04             	shl    $0x4,%eax
  8030d7:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8030dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030e0:	89 02                	mov    %eax,(%edx)
  8030e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030e5:	8a 00                	mov    (%eax),%al
  8030e7:	0f b6 c0             	movzbl %al,%eax
  8030ea:	c1 e0 04             	shl    $0x4,%eax
  8030ed:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8030f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030f6:	89 02                	mov    %eax,(%edx)
  8030f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030fb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803102:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803105:	8a 00                	mov    (%eax),%al
  803107:	0f b6 c0             	movzbl %al,%eax
  80310a:	89 c2                	mov    %eax,%edx
  80310c:	c1 e2 04             	shl    $0x4,%edx
  80310f:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803115:	8b 12                	mov    (%edx),%edx
  803117:	42                   	inc    %edx
  803118:	c1 e0 04             	shl    $0x4,%eax
  80311b:	05 6c 50 80 00       	add    $0x80506c,%eax
  803120:	89 10                	mov    %edx,(%eax)
}
  803122:	90                   	nop
  803123:	c9                   	leave  
  803124:	c3                   	ret    

00803125 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803125:	55                   	push   %ebp
  803126:	89 e5                	mov    %esp,%ebp
  803128:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
  80312b:	8b 45 08             	mov    0x8(%ebp),%eax
  80312e:	83 e8 0a             	sub    $0xa,%eax
  803131:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  803134:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803137:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  80313a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80313d:	83 c0 0a             	add    $0xa,%eax
  803140:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803143:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80314a:	eb 1e                	jmp    80316a <realloc_block+0x45>
		if(BLOCK_SIZE(i)>=real_size){
  80314c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80314f:	ba 01 00 00 00       	mov    $0x1,%edx
  803154:	88 c1                	mov    %al,%cl
  803156:	d3 e2                	shl    %cl,%edx
  803158:	89 d0                	mov    %edx,%eax
  80315a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80315d:	72 08                	jb     803167 <realloc_block+0x42>
			needed_level=i;
  80315f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803162:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803165:	eb 09                	jmp    803170 <realloc_block+0x4b>
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803167:	ff 45 f0             	incl   -0x10(%ebp)
  80316a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80316e:	7e dc                	jle    80314c <realloc_block+0x27>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
  803170:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803173:	8a 00                	mov    (%eax),%al
  803175:	0f b6 c0             	movzbl %al,%eax
  803178:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80317b:	0f 8c 0b 01 00 00    	jl     80328c <realloc_block+0x167>
		while(cur->level>needed_level){
  803181:	e9 ed 00 00 00       	jmp    803273 <realloc_block+0x14e>
			uint32 baddress= (address^BLOCK_SIZE(((cur->level)-1)));
  803186:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803189:	8a 00                	mov    (%eax),%al
  80318b:	0f b6 c0             	movzbl %al,%eax
  80318e:	48                   	dec    %eax
  80318f:	ba 01 00 00 00       	mov    $0x1,%edx
  803194:	88 c1                	mov    %al,%cl
  803196:	d3 e2                	shl    %cl,%edx
  803198:	89 d0                	mov    %edx,%eax
  80319a:	33 45 e4             	xor    -0x1c(%ebp),%eax
  80319d:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8031a0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031a3:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8031a6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031a9:	8a 00                	mov    (%eax),%al
  8031ab:	8d 50 ff             	lea    -0x1(%eax),%edx
  8031ae:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031b1:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8031b3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031b6:	8a 10                	mov    (%eax),%dl
  8031b8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031bb:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8031bd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031c0:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8031c4:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8031c8:	75 17                	jne    8031e1 <realloc_block+0xbc>
  8031ca:	83 ec 04             	sub    $0x4,%esp
  8031cd:	68 9c 40 80 00       	push   $0x80409c
  8031d2:	68 ae 00 00 00       	push   $0xae
  8031d7:	68 bf 40 80 00       	push   $0x8040bf
  8031dc:	e8 ae d6 ff ff       	call   80088f <_panic>
  8031e1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031e4:	8a 00                	mov    (%eax),%al
  8031e6:	0f b6 c0             	movzbl %al,%eax
  8031e9:	c1 e0 04             	shl    $0x4,%eax
  8031ec:	05 60 50 80 00       	add    $0x805060,%eax
  8031f1:	8b 10                	mov    (%eax),%edx
  8031f3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031f6:	89 50 02             	mov    %edx,0x2(%eax)
  8031f9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031fc:	8b 40 02             	mov    0x2(%eax),%eax
  8031ff:	85 c0                	test   %eax,%eax
  803201:	74 1a                	je     80321d <realloc_block+0xf8>
  803203:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803206:	8a 00                	mov    (%eax),%al
  803208:	0f b6 c0             	movzbl %al,%eax
  80320b:	c1 e0 04             	shl    $0x4,%eax
  80320e:	05 60 50 80 00       	add    $0x805060,%eax
  803213:	8b 00                	mov    (%eax),%eax
  803215:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803218:	89 50 06             	mov    %edx,0x6(%eax)
  80321b:	eb 16                	jmp    803233 <realloc_block+0x10e>
  80321d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803220:	8a 00                	mov    (%eax),%al
  803222:	0f b6 c0             	movzbl %al,%eax
  803225:	c1 e0 04             	shl    $0x4,%eax
  803228:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80322e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803231:	89 02                	mov    %eax,(%edx)
  803233:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803236:	8a 00                	mov    (%eax),%al
  803238:	0f b6 c0             	movzbl %al,%eax
  80323b:	c1 e0 04             	shl    $0x4,%eax
  80323e:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803244:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803247:	89 02                	mov    %eax,(%edx)
  803249:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80324c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803253:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803256:	8a 00                	mov    (%eax),%al
  803258:	0f b6 c0             	movzbl %al,%eax
  80325b:	89 c2                	mov    %eax,%edx
  80325d:	c1 e2 04             	shl    $0x4,%edx
  803260:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803266:	8b 12                	mov    (%edx),%edx
  803268:	42                   	inc    %edx
  803269:	c1 e0 04             	shl    $0x4,%eax
  80326c:	05 6c 50 80 00       	add    $0x80506c,%eax
  803271:	89 10                	mov    %edx,(%eax)
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803273:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803276:	8a 00                	mov    (%eax),%al
  803278:	0f b6 c0             	movzbl %al,%eax
  80327b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80327e:	0f 8f 02 ff ff ff    	jg     803186 <realloc_block+0x61>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  803284:	8b 45 08             	mov    0x8(%ebp),%eax
  803287:	e9 11 02 00 00       	jmp    80349d <realloc_block+0x378>
	}
	uint32 check_address=address;
  80328c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80328f:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  803292:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803295:	8a 00                	mov    (%eax),%al
  803297:	0f b6 c0             	movzbl %al,%eax
  80329a:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  80329d:	eb 42                	jmp    8032e1 <realloc_block+0x1bc>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80329f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032a2:	ba 01 00 00 00       	mov    $0x1,%edx
  8032a7:	88 c1                	mov    %al,%cl
  8032a9:	d3 e2                	shl    %cl,%edx
  8032ab:	89 d0                	mov    %edx,%eax
  8032ad:	33 45 ec             	xor    -0x14(%ebp),%eax
  8032b0:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8032b3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032b6:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8032b9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032bc:	8a 40 01             	mov    0x1(%eax),%al
  8032bf:	3c 01                	cmp    $0x1,%al
  8032c1:	75 26                	jne    8032e9 <realloc_block+0x1c4>
  8032c3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032c6:	8a 00                	mov    (%eax),%al
  8032c8:	0f b6 c0             	movzbl %al,%eax
  8032cb:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8032ce:	75 19                	jne    8032e9 <realloc_block+0x1c4>
			if(buddy_address<check_address) check_address=buddy_address;
  8032d0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032d3:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8032d6:	73 06                	jae    8032de <realloc_block+0x1b9>
  8032d8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032db:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8032de:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  8032e1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032e4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032e7:	7c b6                	jl     80329f <realloc_block+0x17a>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  8032e9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032ec:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032ef:	0f 85 56 01 00 00    	jne    80344b <realloc_block+0x326>
		check_address=address;
  8032f5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032f8:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  8032fb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032fe:	8a 00                	mov    (%eax),%al
  803300:	0f b6 c0             	movzbl %al,%eax
  803303:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  803306:	e9 e4 00 00 00       	jmp    8033ef <realloc_block+0x2ca>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80330b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80330e:	ba 01 00 00 00       	mov    $0x1,%edx
  803313:	88 c1                	mov    %al,%cl
  803315:	d3 e2                	shl    %cl,%edx
  803317:	89 d0                	mov    %edx,%eax
  803319:	33 45 ec             	xor    -0x14(%ebp),%eax
  80331c:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80331f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803322:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803325:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803329:	75 17                	jne    803342 <realloc_block+0x21d>
  80332b:	83 ec 04             	sub    $0x4,%esp
  80332e:	68 d7 40 80 00       	push   $0x8040d7
  803333:	68 c4 00 00 00       	push   $0xc4
  803338:	68 bf 40 80 00       	push   $0x8040bf
  80333d:	e8 4d d5 ff ff       	call   80088f <_panic>
  803342:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803345:	8b 40 02             	mov    0x2(%eax),%eax
  803348:	85 c0                	test   %eax,%eax
  80334a:	74 11                	je     80335d <realloc_block+0x238>
  80334c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80334f:	8b 40 02             	mov    0x2(%eax),%eax
  803352:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803355:	8b 52 06             	mov    0x6(%edx),%edx
  803358:	89 50 06             	mov    %edx,0x6(%eax)
  80335b:	eb 19                	jmp    803376 <realloc_block+0x251>
  80335d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803360:	8a 00                	mov    (%eax),%al
  803362:	0f b6 d0             	movzbl %al,%edx
  803365:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803368:	8b 40 06             	mov    0x6(%eax),%eax
  80336b:	c1 e2 04             	shl    $0x4,%edx
  80336e:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803374:	89 02                	mov    %eax,(%edx)
  803376:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803379:	8b 40 06             	mov    0x6(%eax),%eax
  80337c:	85 c0                	test   %eax,%eax
  80337e:	74 11                	je     803391 <realloc_block+0x26c>
  803380:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803383:	8b 40 06             	mov    0x6(%eax),%eax
  803386:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803389:	8b 52 02             	mov    0x2(%edx),%edx
  80338c:	89 50 02             	mov    %edx,0x2(%eax)
  80338f:	eb 19                	jmp    8033aa <realloc_block+0x285>
  803391:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803394:	8a 00                	mov    (%eax),%al
  803396:	0f b6 d0             	movzbl %al,%edx
  803399:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80339c:	8b 40 02             	mov    0x2(%eax),%eax
  80339f:	c1 e2 04             	shl    $0x4,%edx
  8033a2:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8033a8:	89 02                	mov    %eax,(%edx)
  8033aa:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033ad:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8033b4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033b7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8033be:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033c1:	8a 00                	mov    (%eax),%al
  8033c3:	0f b6 c0             	movzbl %al,%eax
  8033c6:	89 c2                	mov    %eax,%edx
  8033c8:	c1 e2 04             	shl    $0x4,%edx
  8033cb:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8033d1:	8b 12                	mov    (%edx),%edx
  8033d3:	4a                   	dec    %edx
  8033d4:	c1 e0 04             	shl    $0x4,%eax
  8033d7:	05 6c 50 80 00       	add    $0x80506c,%eax
  8033dc:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8033de:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8033e1:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8033e4:	73 06                	jae    8033ec <realloc_block+0x2c7>
  8033e6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8033e9:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8033ec:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  8033ef:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033f2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8033f5:	0f 8c 10 ff ff ff    	jl     80330b <realloc_block+0x1e6>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  8033fb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033fe:	83 c0 0a             	add    $0xa,%eax
  803401:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803404:	8b 45 08             	mov    0x8(%ebp),%eax
  803407:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  80340a:	74 23                	je     80342f <realloc_block+0x30a>
  80340c:	83 ec 0c             	sub    $0xc,%esp
  80340f:	ff 75 08             	pushl  0x8(%ebp)
  803412:	e8 09 f6 ff ff       	call   802a20 <get_block_size>
  803417:	83 c4 10             	add    $0x10,%esp
  80341a:	83 e8 0a             	sub    $0xa,%eax
  80341d:	83 ec 04             	sub    $0x4,%esp
  803420:	50                   	push   %eax
  803421:	ff 75 08             	pushl  0x8(%ebp)
  803424:	ff 75 c0             	pushl  -0x40(%ebp)
  803427:	e8 1b e3 ff ff       	call   801747 <memmove>
  80342c:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  80342f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803432:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  803435:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803438:	88 c2                	mov    %al,%dl
  80343a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80343d:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  80343f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803442:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803446:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803449:	eb 52                	jmp    80349d <realloc_block+0x378>
	}
	void *ret_address=alloc_block(newSize);
  80344b:	83 ec 0c             	sub    $0xc,%esp
  80344e:	ff 75 0c             	pushl  0xc(%ebp)
  803451:	e8 fa f5 ff ff       	call   802a50 <alloc_block>
  803456:	83 c4 10             	add    $0x10,%esp
  803459:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  80345c:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  803460:	74 36                	je     803498 <realloc_block+0x373>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803462:	83 ec 0c             	sub    $0xc,%esp
  803465:	ff 75 08             	pushl  0x8(%ebp)
  803468:	e8 b3 f5 ff ff       	call   802a20 <get_block_size>
  80346d:	83 c4 10             	add    $0x10,%esp
  803470:	83 e8 0a             	sub    $0xa,%eax
  803473:	83 ec 04             	sub    $0x4,%esp
  803476:	50                   	push   %eax
  803477:	ff 75 08             	pushl  0x8(%ebp)
  80347a:	ff 75 b8             	pushl  -0x48(%ebp)
  80347d:	e8 4d e2 ff ff       	call   8016cf <memcpy>
  803482:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  803485:	83 ec 0c             	sub    $0xc,%esp
  803488:	ff 75 08             	pushl  0x8(%ebp)
  80348b:	e8 76 fa ff ff       	call   802f06 <free_block>
  803490:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  803493:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803496:	eb 05                	jmp    80349d <realloc_block+0x378>
	}
	return NULL;
  803498:	b8 00 00 00 00       	mov    $0x0,%eax

}
  80349d:	c9                   	leave  
  80349e:	c3                   	ret    
  80349f:	90                   	nop

008034a0 <__udivdi3>:
  8034a0:	55                   	push   %ebp
  8034a1:	57                   	push   %edi
  8034a2:	56                   	push   %esi
  8034a3:	53                   	push   %ebx
  8034a4:	83 ec 1c             	sub    $0x1c,%esp
  8034a7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8034ab:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8034af:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8034b3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8034b7:	89 ca                	mov    %ecx,%edx
  8034b9:	89 f8                	mov    %edi,%eax
  8034bb:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8034bf:	85 f6                	test   %esi,%esi
  8034c1:	75 2d                	jne    8034f0 <__udivdi3+0x50>
  8034c3:	39 cf                	cmp    %ecx,%edi
  8034c5:	77 65                	ja     80352c <__udivdi3+0x8c>
  8034c7:	89 fd                	mov    %edi,%ebp
  8034c9:	85 ff                	test   %edi,%edi
  8034cb:	75 0b                	jne    8034d8 <__udivdi3+0x38>
  8034cd:	b8 01 00 00 00       	mov    $0x1,%eax
  8034d2:	31 d2                	xor    %edx,%edx
  8034d4:	f7 f7                	div    %edi
  8034d6:	89 c5                	mov    %eax,%ebp
  8034d8:	31 d2                	xor    %edx,%edx
  8034da:	89 c8                	mov    %ecx,%eax
  8034dc:	f7 f5                	div    %ebp
  8034de:	89 c1                	mov    %eax,%ecx
  8034e0:	89 d8                	mov    %ebx,%eax
  8034e2:	f7 f5                	div    %ebp
  8034e4:	89 cf                	mov    %ecx,%edi
  8034e6:	89 fa                	mov    %edi,%edx
  8034e8:	83 c4 1c             	add    $0x1c,%esp
  8034eb:	5b                   	pop    %ebx
  8034ec:	5e                   	pop    %esi
  8034ed:	5f                   	pop    %edi
  8034ee:	5d                   	pop    %ebp
  8034ef:	c3                   	ret    
  8034f0:	39 ce                	cmp    %ecx,%esi
  8034f2:	77 28                	ja     80351c <__udivdi3+0x7c>
  8034f4:	0f bd fe             	bsr    %esi,%edi
  8034f7:	83 f7 1f             	xor    $0x1f,%edi
  8034fa:	75 40                	jne    80353c <__udivdi3+0x9c>
  8034fc:	39 ce                	cmp    %ecx,%esi
  8034fe:	72 0a                	jb     80350a <__udivdi3+0x6a>
  803500:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803504:	0f 87 9e 00 00 00    	ja     8035a8 <__udivdi3+0x108>
  80350a:	b8 01 00 00 00       	mov    $0x1,%eax
  80350f:	89 fa                	mov    %edi,%edx
  803511:	83 c4 1c             	add    $0x1c,%esp
  803514:	5b                   	pop    %ebx
  803515:	5e                   	pop    %esi
  803516:	5f                   	pop    %edi
  803517:	5d                   	pop    %ebp
  803518:	c3                   	ret    
  803519:	8d 76 00             	lea    0x0(%esi),%esi
  80351c:	31 ff                	xor    %edi,%edi
  80351e:	31 c0                	xor    %eax,%eax
  803520:	89 fa                	mov    %edi,%edx
  803522:	83 c4 1c             	add    $0x1c,%esp
  803525:	5b                   	pop    %ebx
  803526:	5e                   	pop    %esi
  803527:	5f                   	pop    %edi
  803528:	5d                   	pop    %ebp
  803529:	c3                   	ret    
  80352a:	66 90                	xchg   %ax,%ax
  80352c:	89 d8                	mov    %ebx,%eax
  80352e:	f7 f7                	div    %edi
  803530:	31 ff                	xor    %edi,%edi
  803532:	89 fa                	mov    %edi,%edx
  803534:	83 c4 1c             	add    $0x1c,%esp
  803537:	5b                   	pop    %ebx
  803538:	5e                   	pop    %esi
  803539:	5f                   	pop    %edi
  80353a:	5d                   	pop    %ebp
  80353b:	c3                   	ret    
  80353c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803541:	89 eb                	mov    %ebp,%ebx
  803543:	29 fb                	sub    %edi,%ebx
  803545:	89 f9                	mov    %edi,%ecx
  803547:	d3 e6                	shl    %cl,%esi
  803549:	89 c5                	mov    %eax,%ebp
  80354b:	88 d9                	mov    %bl,%cl
  80354d:	d3 ed                	shr    %cl,%ebp
  80354f:	89 e9                	mov    %ebp,%ecx
  803551:	09 f1                	or     %esi,%ecx
  803553:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803557:	89 f9                	mov    %edi,%ecx
  803559:	d3 e0                	shl    %cl,%eax
  80355b:	89 c5                	mov    %eax,%ebp
  80355d:	89 d6                	mov    %edx,%esi
  80355f:	88 d9                	mov    %bl,%cl
  803561:	d3 ee                	shr    %cl,%esi
  803563:	89 f9                	mov    %edi,%ecx
  803565:	d3 e2                	shl    %cl,%edx
  803567:	8b 44 24 08          	mov    0x8(%esp),%eax
  80356b:	88 d9                	mov    %bl,%cl
  80356d:	d3 e8                	shr    %cl,%eax
  80356f:	09 c2                	or     %eax,%edx
  803571:	89 d0                	mov    %edx,%eax
  803573:	89 f2                	mov    %esi,%edx
  803575:	f7 74 24 0c          	divl   0xc(%esp)
  803579:	89 d6                	mov    %edx,%esi
  80357b:	89 c3                	mov    %eax,%ebx
  80357d:	f7 e5                	mul    %ebp
  80357f:	39 d6                	cmp    %edx,%esi
  803581:	72 19                	jb     80359c <__udivdi3+0xfc>
  803583:	74 0b                	je     803590 <__udivdi3+0xf0>
  803585:	89 d8                	mov    %ebx,%eax
  803587:	31 ff                	xor    %edi,%edi
  803589:	e9 58 ff ff ff       	jmp    8034e6 <__udivdi3+0x46>
  80358e:	66 90                	xchg   %ax,%ax
  803590:	8b 54 24 08          	mov    0x8(%esp),%edx
  803594:	89 f9                	mov    %edi,%ecx
  803596:	d3 e2                	shl    %cl,%edx
  803598:	39 c2                	cmp    %eax,%edx
  80359a:	73 e9                	jae    803585 <__udivdi3+0xe5>
  80359c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80359f:	31 ff                	xor    %edi,%edi
  8035a1:	e9 40 ff ff ff       	jmp    8034e6 <__udivdi3+0x46>
  8035a6:	66 90                	xchg   %ax,%ax
  8035a8:	31 c0                	xor    %eax,%eax
  8035aa:	e9 37 ff ff ff       	jmp    8034e6 <__udivdi3+0x46>
  8035af:	90                   	nop

008035b0 <__umoddi3>:
  8035b0:	55                   	push   %ebp
  8035b1:	57                   	push   %edi
  8035b2:	56                   	push   %esi
  8035b3:	53                   	push   %ebx
  8035b4:	83 ec 1c             	sub    $0x1c,%esp
  8035b7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8035bb:	8b 74 24 34          	mov    0x34(%esp),%esi
  8035bf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8035c3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8035c7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8035cb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8035cf:	89 f3                	mov    %esi,%ebx
  8035d1:	89 fa                	mov    %edi,%edx
  8035d3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8035d7:	89 34 24             	mov    %esi,(%esp)
  8035da:	85 c0                	test   %eax,%eax
  8035dc:	75 1a                	jne    8035f8 <__umoddi3+0x48>
  8035de:	39 f7                	cmp    %esi,%edi
  8035e0:	0f 86 a2 00 00 00    	jbe    803688 <__umoddi3+0xd8>
  8035e6:	89 c8                	mov    %ecx,%eax
  8035e8:	89 f2                	mov    %esi,%edx
  8035ea:	f7 f7                	div    %edi
  8035ec:	89 d0                	mov    %edx,%eax
  8035ee:	31 d2                	xor    %edx,%edx
  8035f0:	83 c4 1c             	add    $0x1c,%esp
  8035f3:	5b                   	pop    %ebx
  8035f4:	5e                   	pop    %esi
  8035f5:	5f                   	pop    %edi
  8035f6:	5d                   	pop    %ebp
  8035f7:	c3                   	ret    
  8035f8:	39 f0                	cmp    %esi,%eax
  8035fa:	0f 87 ac 00 00 00    	ja     8036ac <__umoddi3+0xfc>
  803600:	0f bd e8             	bsr    %eax,%ebp
  803603:	83 f5 1f             	xor    $0x1f,%ebp
  803606:	0f 84 ac 00 00 00    	je     8036b8 <__umoddi3+0x108>
  80360c:	bf 20 00 00 00       	mov    $0x20,%edi
  803611:	29 ef                	sub    %ebp,%edi
  803613:	89 fe                	mov    %edi,%esi
  803615:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803619:	89 e9                	mov    %ebp,%ecx
  80361b:	d3 e0                	shl    %cl,%eax
  80361d:	89 d7                	mov    %edx,%edi
  80361f:	89 f1                	mov    %esi,%ecx
  803621:	d3 ef                	shr    %cl,%edi
  803623:	09 c7                	or     %eax,%edi
  803625:	89 e9                	mov    %ebp,%ecx
  803627:	d3 e2                	shl    %cl,%edx
  803629:	89 14 24             	mov    %edx,(%esp)
  80362c:	89 d8                	mov    %ebx,%eax
  80362e:	d3 e0                	shl    %cl,%eax
  803630:	89 c2                	mov    %eax,%edx
  803632:	8b 44 24 08          	mov    0x8(%esp),%eax
  803636:	d3 e0                	shl    %cl,%eax
  803638:	89 44 24 04          	mov    %eax,0x4(%esp)
  80363c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803640:	89 f1                	mov    %esi,%ecx
  803642:	d3 e8                	shr    %cl,%eax
  803644:	09 d0                	or     %edx,%eax
  803646:	d3 eb                	shr    %cl,%ebx
  803648:	89 da                	mov    %ebx,%edx
  80364a:	f7 f7                	div    %edi
  80364c:	89 d3                	mov    %edx,%ebx
  80364e:	f7 24 24             	mull   (%esp)
  803651:	89 c6                	mov    %eax,%esi
  803653:	89 d1                	mov    %edx,%ecx
  803655:	39 d3                	cmp    %edx,%ebx
  803657:	0f 82 87 00 00 00    	jb     8036e4 <__umoddi3+0x134>
  80365d:	0f 84 91 00 00 00    	je     8036f4 <__umoddi3+0x144>
  803663:	8b 54 24 04          	mov    0x4(%esp),%edx
  803667:	29 f2                	sub    %esi,%edx
  803669:	19 cb                	sbb    %ecx,%ebx
  80366b:	89 d8                	mov    %ebx,%eax
  80366d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803671:	d3 e0                	shl    %cl,%eax
  803673:	89 e9                	mov    %ebp,%ecx
  803675:	d3 ea                	shr    %cl,%edx
  803677:	09 d0                	or     %edx,%eax
  803679:	89 e9                	mov    %ebp,%ecx
  80367b:	d3 eb                	shr    %cl,%ebx
  80367d:	89 da                	mov    %ebx,%edx
  80367f:	83 c4 1c             	add    $0x1c,%esp
  803682:	5b                   	pop    %ebx
  803683:	5e                   	pop    %esi
  803684:	5f                   	pop    %edi
  803685:	5d                   	pop    %ebp
  803686:	c3                   	ret    
  803687:	90                   	nop
  803688:	89 fd                	mov    %edi,%ebp
  80368a:	85 ff                	test   %edi,%edi
  80368c:	75 0b                	jne    803699 <__umoddi3+0xe9>
  80368e:	b8 01 00 00 00       	mov    $0x1,%eax
  803693:	31 d2                	xor    %edx,%edx
  803695:	f7 f7                	div    %edi
  803697:	89 c5                	mov    %eax,%ebp
  803699:	89 f0                	mov    %esi,%eax
  80369b:	31 d2                	xor    %edx,%edx
  80369d:	f7 f5                	div    %ebp
  80369f:	89 c8                	mov    %ecx,%eax
  8036a1:	f7 f5                	div    %ebp
  8036a3:	89 d0                	mov    %edx,%eax
  8036a5:	e9 44 ff ff ff       	jmp    8035ee <__umoddi3+0x3e>
  8036aa:	66 90                	xchg   %ax,%ax
  8036ac:	89 c8                	mov    %ecx,%eax
  8036ae:	89 f2                	mov    %esi,%edx
  8036b0:	83 c4 1c             	add    $0x1c,%esp
  8036b3:	5b                   	pop    %ebx
  8036b4:	5e                   	pop    %esi
  8036b5:	5f                   	pop    %edi
  8036b6:	5d                   	pop    %ebp
  8036b7:	c3                   	ret    
  8036b8:	3b 04 24             	cmp    (%esp),%eax
  8036bb:	72 06                	jb     8036c3 <__umoddi3+0x113>
  8036bd:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8036c1:	77 0f                	ja     8036d2 <__umoddi3+0x122>
  8036c3:	89 f2                	mov    %esi,%edx
  8036c5:	29 f9                	sub    %edi,%ecx
  8036c7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8036cb:	89 14 24             	mov    %edx,(%esp)
  8036ce:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8036d2:	8b 44 24 04          	mov    0x4(%esp),%eax
  8036d6:	8b 14 24             	mov    (%esp),%edx
  8036d9:	83 c4 1c             	add    $0x1c,%esp
  8036dc:	5b                   	pop    %ebx
  8036dd:	5e                   	pop    %esi
  8036de:	5f                   	pop    %edi
  8036df:	5d                   	pop    %ebp
  8036e0:	c3                   	ret    
  8036e1:	8d 76 00             	lea    0x0(%esi),%esi
  8036e4:	2b 04 24             	sub    (%esp),%eax
  8036e7:	19 fa                	sbb    %edi,%edx
  8036e9:	89 d1                	mov    %edx,%ecx
  8036eb:	89 c6                	mov    %eax,%esi
  8036ed:	e9 71 ff ff ff       	jmp    803663 <__umoddi3+0xb3>
  8036f2:	66 90                	xchg   %ax,%ax
  8036f4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8036f8:	72 ea                	jb     8036e4 <__umoddi3+0x134>
  8036fa:	89 d9                	mov    %ebx,%ecx
  8036fc:	e9 62 ff ff ff       	jmp    803663 <__umoddi3+0xb3>
