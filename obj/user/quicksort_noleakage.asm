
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
  800041:	e8 ec 24 00 00       	call   802532 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 00 38 80 00       	push   $0x803800
  80004e:	e8 0a 0b 00 00       	call   800b5d <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 02 38 80 00       	push   $0x803802
  80005e:	e8 fa 0a 00 00       	call   800b5d <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 1b 38 80 00       	push   $0x80381b
  80006e:	e8 ea 0a 00 00       	call   800b5d <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 02 38 80 00       	push   $0x803802
  80007e:	e8 da 0a 00 00       	call   800b5d <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 00 38 80 00       	push   $0x803800
  80008e:	e8 ca 0a 00 00       	call   800b5d <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp

			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 34 38 80 00       	push   $0x803834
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
  8000c9:	68 54 38 80 00       	push   $0x803854
  8000ce:	e8 8a 0a 00 00       	call   800b5d <cprintf>
  8000d3:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000d6:	83 ec 0c             	sub    $0xc,%esp
  8000d9:	68 76 38 80 00       	push   $0x803876
  8000de:	e8 7a 0a 00 00       	call   800b5d <cprintf>
  8000e3:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	68 84 38 80 00       	push   $0x803884
  8000ee:	e8 6a 0a 00 00       	call   800b5d <cprintf>
  8000f3:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000f6:	83 ec 0c             	sub    $0xc,%esp
  8000f9:	68 93 38 80 00       	push   $0x803893
  8000fe:	e8 5a 0a 00 00       	call   800b5d <cprintf>
  800103:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  800106:	83 ec 0c             	sub    $0xc,%esp
  800109:	68 a3 38 80 00       	push   $0x8038a3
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
  80014d:	e8 fa 23 00 00       	call   80254c <sys_unlock_cons>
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
  8001d5:	e8 58 23 00 00       	call   802532 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001da:	83 ec 0c             	sub    $0xc,%esp
  8001dd:	68 ac 38 80 00       	push   $0x8038ac
  8001e2:	e8 76 09 00 00       	call   800b5d <cprintf>
  8001e7:	83 c4 10             	add    $0x10,%esp
			//		PrintElements(Elements, NumOfElements);
		}
		sys_unlock_cons();
  8001ea:	e8 5d 23 00 00       	call   80254c <sys_unlock_cons>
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
  80020c:	68 e0 38 80 00       	push   $0x8038e0
  800211:	6a 54                	push   $0x54
  800213:	68 02 39 80 00       	push   $0x803902
  800218:	e8 72 06 00 00       	call   80088f <_panic>
		else
		{
			//			sys_lock_cons();
			sys_lock_cons();
  80021d:	e8 10 23 00 00       	call   802532 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800222:	83 ec 0c             	sub    $0xc,%esp
  800225:	68 20 39 80 00       	push   $0x803920
  80022a:	e8 2e 09 00 00       	call   800b5d <cprintf>
  80022f:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800232:	83 ec 0c             	sub    $0xc,%esp
  800235:	68 54 39 80 00       	push   $0x803954
  80023a:	e8 1e 09 00 00       	call   800b5d <cprintf>
  80023f:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 88 39 80 00       	push   $0x803988
  80024a:	e8 0e 09 00 00       	call   800b5d <cprintf>
  80024f:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800252:	e8 f5 22 00 00       	call   80254c <sys_unlock_cons>
			//			sys_unlock_cons();


		}

		free(Elements) ;
  800257:	83 ec 0c             	sub    $0xc,%esp
  80025a:	ff 75 ec             	pushl  -0x14(%ebp)
  80025d:	e8 3f 1e 00 00       	call   8020a1 <free>
  800262:	83 c4 10             	add    $0x10,%esp

		//		sys_lock_cons();
		sys_lock_cons();
  800265:	e8 c8 22 00 00       	call   802532 <sys_lock_cons>
		{
			Chose = 0 ;
  80026a:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  80026e:	eb 42                	jmp    8002b2 <_main+0x27a>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800270:	83 ec 0c             	sub    $0xc,%esp
  800273:	68 ba 39 80 00       	push   $0x8039ba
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
  8002be:	e8 89 22 00 00       	call   80254c <sys_unlock_cons>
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
  800570:	68 00 38 80 00       	push   $0x803800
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
  800592:	68 d8 39 80 00       	push   $0x8039d8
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
  8005c0:	68 dd 39 80 00       	push   $0x8039dd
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
  8005e4:	e8 91 20 00 00       	call   80267a <sys_cputc>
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
  8005f5:	e8 1f 1f 00 00       	call   802519 <sys_cgetc>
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
  80061e:	e8 87 21 00 00       	call   8027aa <sys_getenvindex>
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
  80068f:	bb 5f 3b 80 00       	mov    $0x803b5f,%ebx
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
  8006c7:	e8 de 22 00 00       	call   8029aa <sys_utilities>
  8006cc:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006cf:	e8 5e 1e 00 00       	call   802532 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006d4:	83 ec 0c             	sub    $0xc,%esp
  8006d7:	68 fc 39 80 00       	push   $0x8039fc
  8006dc:	e8 7c 04 00 00       	call   800b5d <cprintf>
  8006e1:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006e4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006e7:	85 c0                	test   %eax,%eax
  8006e9:	74 58                	je     800743 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006eb:	e8 d8 22 00 00       	call   8029c8 <sys_get_optimal_num_faults>
  8006f0:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006f3:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006f9:	bb c3 3b 80 00       	mov    $0x803bc3,%ebx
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
  800726:	e8 7f 22 00 00       	call   8029aa <sys_utilities>
  80072b:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80072e:	83 ec 08             	sub    $0x8,%esp
  800731:	ff 75 dc             	pushl  -0x24(%ebp)
  800734:	68 24 3a 80 00       	push   $0x803a24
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
  80075e:	68 48 3a 80 00       	push   $0x803a48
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
  80078f:	68 74 3a 80 00       	push   $0x803a74
  800794:	e8 c4 03 00 00       	call   800b5d <cprintf>
  800799:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80079c:	a1 24 50 80 00       	mov    0x805024,%eax
  8007a1:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8007a7:	83 ec 08             	sub    $0x8,%esp
  8007aa:	50                   	push   %eax
  8007ab:	68 d1 3a 80 00       	push   $0x803ad1
  8007b0:	e8 a8 03 00 00       	call   800b5d <cprintf>
  8007b5:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8007b8:	83 ec 0c             	sub    $0xc,%esp
  8007bb:	68 ea 3a 80 00       	push   $0x803aea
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
  8007ea:	68 06 3b 80 00       	push   $0x803b06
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
  800803:	68 15 3b 80 00       	push   $0x803b15
  800808:	e8 50 03 00 00       	call   800b5d <cprintf>
  80080d:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800810:	a1 24 50 80 00       	mov    0x805024,%eax
  800815:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80081b:	83 ec 08             	sub    $0x8,%esp
  80081e:	50                   	push   %eax
  80081f:	68 1c 3b 80 00       	push   $0x803b1c
  800824:	e8 34 03 00 00       	call   800b5d <cprintf>
  800829:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80082c:	a1 24 50 80 00       	mov    0x805024,%eax
  800831:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800837:	83 ec 08             	sub    $0x8,%esp
  80083a:	50                   	push   %eax
  80083b:	68 3c 3b 80 00       	push   $0x803b3c
  800840:	e8 18 03 00 00       	call   800b5d <cprintf>
  800845:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800848:	83 ec 0c             	sub    $0xc,%esp
  80084b:	68 fc 39 80 00       	push   $0x8039fc
  800850:	e8 08 03 00 00       	call   800b5d <cprintf>
  800855:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800858:	e8 ef 1c 00 00       	call   80254c <sys_unlock_cons>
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
  800876:	e8 fb 1e 00 00       	call   802776 <sys_destroy_env>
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
  800887:	e8 50 1f 00 00       	call   8027dc <sys_exit_env>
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
  8008b0:	68 28 3c 80 00       	push   $0x803c28
  8008b5:	e8 a3 02 00 00       	call   800b5d <cprintf>
  8008ba:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8008bd:	a1 04 50 80 00       	mov    0x805004,%eax
  8008c2:	83 ec 0c             	sub    $0xc,%esp
  8008c5:	ff 75 0c             	pushl  0xc(%ebp)
  8008c8:	ff 75 08             	pushl  0x8(%ebp)
  8008cb:	50                   	push   %eax
  8008cc:	68 30 3c 80 00       	push   $0x803c30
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
  8008f2:	68 58 3c 80 00       	push   $0x803c58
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
  800921:	68 5c 3c 80 00       	push   $0x803c5c
  800926:	6a 26                	push   $0x26
  800928:	68 a8 3c 80 00       	push   $0x803ca8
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
  8009f6:	68 b4 3c 80 00       	push   $0x803cb4
  8009fb:	6a 3a                	push   $0x3a
  8009fd:	68 a8 3c 80 00       	push   $0x803ca8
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
  800a69:	68 08 3d 80 00       	push   $0x803d08
  800a6e:	6a 44                	push   $0x44
  800a70:	68 a8 3c 80 00       	push   $0x803ca8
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
  800ac8:	e8 21 1a 00 00       	call   8024ee <sys_cputs>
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
  800b46:	e8 a3 19 00 00       	call   8024ee <sys_cputs>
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
  800bd5:	e8 58 19 00 00       	call   802532 <sys_lock_cons>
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
  800bf5:	e8 52 19 00 00       	call   80254c <sys_unlock_cons>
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
  800c3f:	e8 4c 29 00 00       	call   803590 <__udivdi3>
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
  800c8f:	e8 0c 2a 00 00       	call   8036a0 <__umoddi3>
  800c94:	83 c4 10             	add    $0x10,%esp
  800c97:	05 74 3f 80 00       	add    $0x803f74,%eax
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
  800dea:	8b 04 85 98 3f 80 00 	mov    0x803f98(,%eax,4),%eax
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
  800ecb:	8b 34 9d e0 3d 80 00 	mov    0x803de0(,%ebx,4),%esi
  800ed2:	85 f6                	test   %esi,%esi
  800ed4:	75 19                	jne    800eef <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ed6:	53                   	push   %ebx
  800ed7:	68 85 3f 80 00       	push   $0x803f85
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
  800ef0:	68 8e 3f 80 00       	push   $0x803f8e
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
  800f1d:	be 91 3f 80 00       	mov    $0x803f91,%esi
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
  801248:	68 08 41 80 00       	push   $0x804108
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
  80128a:	68 0b 41 80 00       	push   $0x80410b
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
  80133b:	e8 f2 11 00 00       	call   802532 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  801340:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801344:	74 13                	je     801359 <atomic_readline+0x24>
			cprintf("%s", prompt);
  801346:	83 ec 08             	sub    $0x8,%esp
  801349:	ff 75 08             	pushl  0x8(%ebp)
  80134c:	68 08 41 80 00       	push   $0x804108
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
  80138e:	68 0b 41 80 00       	push   $0x80410b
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
  801436:	e8 11 11 00 00       	call   80254c <sys_unlock_cons>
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
  801c59:	e8 d8 0d 00 00       	call   802a36 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801c5e:	e8 82 0c 00 00       	call   8028e5 <sys_get_uheap_strategy>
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
  801cbe:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801cc5:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cca:	74 1d                	je     801ce9 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801ccc:	8b 45 08             	mov    0x8(%ebp),%eax
  801ccf:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801cd6:	8b 55 08             	mov    0x8(%ebp),%edx
  801cd9:	8b 14 95 a0 51 98 00 	mov    0x9851a0(,%edx,4),%edx
  801ce0:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
  801ce7:	eb 0f                	jmp    801cf8 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801ce9:	8b 45 08             	mov    0x8(%ebp),%eax
  801cec:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801cf3:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801cf8:	8b 45 08             	mov    0x8(%ebp),%eax
  801cfb:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801d02:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d07:	74 1d                	je     801d26 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801d09:	8b 45 08             	mov    0x8(%ebp),%eax
  801d0c:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801d13:	8b 55 08             	mov    0x8(%ebp),%edx
  801d16:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801d1d:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801d24:	eb 0f                	jmp    801d35 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801d26:	8b 45 08             	mov    0x8(%ebp),%eax
  801d29:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801d30:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801d35:	8b 45 08             	mov    0x8(%ebp),%eax
  801d38:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801d3f:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801d43:	8b 45 08             	mov    0x8(%ebp),%eax
  801d46:	c7 04 85 a0 51 98 00 	movl   $0xa0000000,0x9851a0(,%eax,4)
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
  801d5d:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)

    if (idxafter == UMAXXING)
  801d64:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801d6b:	75 1a                	jne    801d87 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801d6d:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801d73:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d76:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        UFirstGap = curgap;
  801d7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d80:	a3 08 50 80 00       	mov    %eax,0x805008
  801d85:	eb 21                	jmp    801da8 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801d87:	8b 45 08             	mov    0x8(%ebp),%eax
  801d8a:	8b 14 85 80 51 90 00 	mov    0x905180(,%eax,4),%edx
  801d91:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d94:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        unext[idxafter] = curgap;
  801d9b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d9e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801da1:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801da8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dab:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801db2:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801db7:	74 16                	je     801dcf <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801db9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dbc:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801dc3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801dc6:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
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
  801e14:	c7 04 85 c0 51 a0 00 	movl   $0x1,0xa051c0(,%eax,4)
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
  801e3b:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  801e42:	00 00 00 00 
	free(va);
  801e46:	83 ec 0c             	sub    $0xc,%esp
  801e49:	ff 75 08             	pushl  0x8(%ebp)
  801e4c:	e8 50 02 00 00       	call   8020a1 <free>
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
  801e6d:	e9 2d 02 00 00       	jmp    80209f <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801e72:	8b 45 08             	mov    0x8(%ebp),%eax
  801e75:	83 c0 0a             	add    $0xa,%eax
  801e78:	3d 00 08 00 00       	cmp    $0x800,%eax
  801e7d:	77 13                	ja     801e92 <malloc+0x3b>
  801e7f:	83 ec 0c             	sub    $0xc,%esp
  801e82:	ff 75 08             	pushl  0x8(%ebp)
  801e85:	e8 66 0c 00 00       	call   802af0 <alloc_block>
  801e8a:	83 c4 10             	add    $0x10,%esp
  801e8d:	e9 0d 02 00 00       	jmp    80209f <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801e92:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801e99:	8b 55 08             	mov    0x8(%ebp),%edx
  801e9c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e9f:	01 d0                	add    %edx,%eax
  801ea1:	48                   	dec    %eax
  801ea2:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801ea5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ea8:	ba 00 00 00 00       	mov    $0x0,%edx
  801ead:	f7 75 ec             	divl   -0x14(%ebp)
  801eb0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801eb3:	29 d0                	sub    %edx,%eax
  801eb5:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801eb8:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801ebf:	76 0a                	jbe    801ecb <malloc+0x74>
  801ec1:	b8 00 00 00 00       	mov    $0x0,%eax
  801ec6:	e9 d4 01 00 00       	jmp    80209f <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801ecb:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801ed2:	a1 08 50 80 00       	mov    0x805008,%eax
  801ed7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801eda:	eb 4b                	jmp    801f27 <malloc+0xd0>
	{
		if(usz[cur] == size){
  801edc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801edf:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801ee6:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ee9:	75 08                	jne    801ef3 <malloc+0x9c>
			mx = cur;
  801eeb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eee:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801ef1:	eb 3d                	jmp    801f30 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801ef3:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801efa:	74 18                	je     801f14 <malloc+0xbd>
  801efc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eff:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801f06:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f09:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f10:	39 c2                	cmp    %eax,%edx
  801f12:	73 06                	jae    801f1a <malloc+0xc3>
  801f14:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f17:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801f1a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f1d:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f24:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801f27:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801f2e:	75 ac                	jne    801edc <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801f30:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f37:	0f 84 a3 00 00 00    	je     801fe0 <malloc+0x189>
  801f3d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f40:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f47:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f4a:	0f 86 90 00 00 00    	jbe    801fe0 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801f50:	83 ec 0c             	sub    $0xc,%esp
  801f53:	ff 75 f0             	pushl  -0x10(%ebp)
  801f56:	e8 4d fd ff ff       	call   801ca8 <ugetaddr>
  801f5b:	83 c4 10             	add    $0x10,%esp
  801f5e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801f61:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f64:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f6b:	2b 45 08             	sub    0x8(%ebp),%eax
  801f6e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801f71:	8b 45 08             	mov    0x8(%ebp),%eax
  801f74:	c1 e8 0c             	shr    $0xc,%eax
  801f77:	89 c2                	mov    %eax,%edx
  801f79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f7c:	01 d0                	add    %edx,%eax
  801f7e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801f81:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f84:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801f8b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801f8e:	83 ec 0c             	sub    $0xc,%esp
  801f91:	ff 75 f0             	pushl  -0x10(%ebp)
  801f94:	e8 1f fd ff ff       	call   801cb8 <uremgap>
  801f99:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f9f:	8b 55 08             	mov    0x8(%ebp),%edx
  801fa2:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  801fa9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801fac:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801faf:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  801fb6:	83 ec 08             	sub    $0x8,%esp
  801fb9:	ff 75 dc             	pushl  -0x24(%ebp)
  801fbc:	ff 75 d8             	pushl  -0x28(%ebp)
  801fbf:	e8 90 fd ff ff       	call   801d54 <uaddgap>
  801fc4:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801fc7:	83 ec 08             	sub    $0x8,%esp
  801fca:	ff 75 08             	pushl  0x8(%ebp)
  801fcd:	ff 75 e4             	pushl  -0x1c(%ebp)
  801fd0:	e8 45 0a 00 00       	call   802a1a <sys_allocate_user_mem>
  801fd5:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fd8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801fdb:	e9 bf 00 00 00       	jmp    80209f <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801fe0:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801fe7:	74 51                	je     80203a <malloc+0x1e3>
  801fe9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fec:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801ff3:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ff6:	75 42                	jne    80203a <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801ff8:	83 ec 0c             	sub    $0xc,%esp
  801ffb:	ff 75 f0             	pushl  -0x10(%ebp)
  801ffe:	e8 a5 fc ff ff       	call   801ca8 <ugetaddr>
  802003:	83 c4 10             	add    $0x10,%esp
  802006:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  802009:	83 ec 0c             	sub    $0xc,%esp
  80200c:	ff 75 f0             	pushl  -0x10(%ebp)
  80200f:	e8 a4 fc ff ff       	call   801cb8 <uremgap>
  802014:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802017:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80201a:	8b 55 08             	mov    0x8(%ebp),%edx
  80201d:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  802024:	83 ec 08             	sub    $0x8,%esp
  802027:	ff 75 08             	pushl  0x8(%ebp)
  80202a:	ff 75 d4             	pushl  -0x2c(%ebp)
  80202d:	e8 e8 09 00 00       	call   802a1a <sys_allocate_user_mem>
  802032:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802035:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802038:	eb 65                	jmp    80209f <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80203a:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80203f:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802044:	29 c2                	sub    %eax,%edx
  802046:	89 d0                	mov    %edx,%eax
  802048:	3b 45 08             	cmp    0x8(%ebp),%eax
  80204b:	73 07                	jae    802054 <malloc+0x1fd>
  80204d:	b8 00 00 00 00       	mov    $0x0,%eax
  802052:	eb 4b                	jmp    80209f <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  802054:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802059:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80205c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80205f:	83 ec 0c             	sub    $0xc,%esp
  802062:	50                   	push   %eax
  802063:	e8 21 fc ff ff       	call   801c89 <ugetindex>
  802068:	83 c4 10             	add    $0x10,%esp
  80206b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80206e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802071:	8b 55 08             	mov    0x8(%ebp),%edx
  802074:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  80207b:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  802081:	8b 45 08             	mov    0x8(%ebp),%eax
  802084:	01 d0                	add    %edx,%eax
  802086:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  80208b:	83 ec 08             	sub    $0x8,%esp
  80208e:	ff 75 08             	pushl  0x8(%ebp)
  802091:	ff 75 d0             	pushl  -0x30(%ebp)
  802094:	e8 81 09 00 00       	call   802a1a <sys_allocate_user_mem>
  802099:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80209c:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  80209f:	c9                   	leave  
  8020a0:	c3                   	ret    

008020a1 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8020a1:	55                   	push   %ebp
  8020a2:	89 e5                	mov    %esp,%ebp
  8020a4:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8020a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8020aa:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8020ad:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020b0:	85 c0                	test   %eax,%eax
  8020b2:	0f 89 fd 01 00 00    	jns    8022b5 <free+0x214>
  8020b8:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8020bd:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8020c0:	0f 83 ef 01 00 00    	jae    8022b5 <free+0x214>
  8020c6:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8020ca:	0f 84 e5 01 00 00    	je     8022b5 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8020d0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020d3:	50                   	push   %eax
  8020d4:	e8 b0 fb ff ff       	call   801c89 <ugetindex>
  8020d9:	83 c4 04             	add    $0x4,%esp
  8020dc:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8020df:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020e2:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  8020e9:	85 c0                	test   %eax,%eax
  8020eb:	74 13                	je     802100 <free+0x5f>
		free_block(virtual_address);
  8020ed:	83 ec 0c             	sub    $0xc,%esp
  8020f0:	ff 75 08             	pushl  0x8(%ebp)
  8020f3:	e8 ae 0e 00 00       	call   802fa6 <free_block>
  8020f8:	83 c4 10             	add    $0x10,%esp
		return;
  8020fb:	e9 b9 01 00 00       	jmp    8022b9 <free+0x218>
	}
	uint32 size = usz[index];
  802100:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802103:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80210a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80210d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802110:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802113:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80211a:	a1 08 50 80 00       	mov    0x805008,%eax
  80211f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802122:	eb 1b                	jmp    80213f <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802124:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802127:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80212a:	73 1e                	jae    80214a <free+0xa9>
  80212c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80212f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802132:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802135:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80213c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80213f:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802146:	75 dc                	jne    802124 <free+0x83>
  802148:	eb 01                	jmp    80214b <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80214a:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80214b:	83 ec 08             	sub    $0x8,%esp
  80214e:	ff 75 e0             	pushl  -0x20(%ebp)
  802151:	ff 75 f0             	pushl  -0x10(%ebp)
  802154:	e8 fb fb ff ff       	call   801d54 <uaddgap>
  802159:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80215c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80215f:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802166:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802169:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80216c:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  802173:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802176:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80217d:	74 55                	je     8021d4 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80217f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802182:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802189:	c1 e8 0c             	shr    $0xc,%eax
  80218c:	89 c2                	mov    %eax,%edx
  80218e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802191:	01 d0                	add    %edx,%eax
  802193:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802196:	75 3c                	jne    8021d4 <free+0x133>
			usz[cur] += usz[nxt];
  802198:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80219b:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  8021a2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021a5:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8021ac:	01 c2                	add    %eax,%edx
  8021ae:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021b1:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  8021b8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021bb:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8021c2:	00 00 00 00 
			uremgap(nxt);
  8021c6:	83 ec 0c             	sub    $0xc,%esp
  8021c9:	ff 75 dc             	pushl  -0x24(%ebp)
  8021cc:	e8 e7 fa ff ff       	call   801cb8 <uremgap>
  8021d1:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8021d4:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8021db:	74 5b                	je     802238 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8021dd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021e0:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8021e7:	c1 e8 0c             	shr    $0xc,%eax
  8021ea:	89 c2                	mov    %eax,%edx
  8021ec:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021ef:	01 d0                	add    %edx,%eax
  8021f1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8021f4:	75 42                	jne    802238 <free+0x197>
			usz[prv] += usz[cur];
  8021f6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021f9:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802200:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802203:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80220a:	01 c2                	add    %eax,%edx
  80220c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80220f:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  802216:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802219:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802220:	00 00 00 00 
			uremgap(cur);
  802224:	83 ec 0c             	sub    $0xc,%esp
  802227:	ff 75 e0             	pushl  -0x20(%ebp)
  80222a:	e8 89 fa ff ff       	call   801cb8 <uremgap>
  80222f:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802232:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802235:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802238:	83 ec 08             	sub    $0x8,%esp
  80223b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80223e:	ff 75 ec             	pushl  -0x14(%ebp)
  802241:	e8 b8 07 00 00       	call   8029fe <sys_free_user_mem>
  802246:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802249:	eb 5c                	jmp    8022a7 <free+0x206>
		uint32 tmp = ULastGap;
  80224b:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802250:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802253:	83 ec 0c             	sub    $0xc,%esp
  802256:	ff 75 d4             	pushl  -0x2c(%ebp)
  802259:	e8 4a fa ff ff       	call   801ca8 <ugetaddr>
  80225e:	83 c4 10             	add    $0x10,%esp
  802261:	89 c2                	mov    %eax,%edx
  802263:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802266:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80226d:	01 c2                	add    %eax,%edx
  80226f:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802274:	39 c2                	cmp    %eax,%edx
  802276:	75 40                	jne    8022b8 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802278:	83 ec 0c             	sub    $0xc,%esp
  80227b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80227e:	e8 25 fa ff ff       	call   801ca8 <ugetaddr>
  802283:	83 c4 10             	add    $0x10,%esp
  802286:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  80228b:	83 ec 0c             	sub    $0xc,%esp
  80228e:	ff 75 d4             	pushl  -0x2c(%ebp)
  802291:	e8 22 fa ff ff       	call   801cb8 <uremgap>
  802296:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802299:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80229c:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8022a3:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8022a7:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8022ac:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8022b1:	75 98                	jne    80224b <free+0x1aa>
  8022b3:	eb 04                	jmp    8022b9 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8022b5:	90                   	nop
  8022b6:	eb 01                	jmp    8022b9 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8022b8:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8022b9:	c9                   	leave  
  8022ba:	c3                   	ret    

008022bb <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8022bb:	55                   	push   %ebp
  8022bc:	89 e5                	mov    %esp,%ebp
  8022be:	83 ec 38             	sub    $0x38,%esp
  8022c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8022c4:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022c7:	e8 7e f9 ff ff       	call   801c4a <uheap_init>
	if (size == 0) return NULL ;
  8022cc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022d0:	75 0a                	jne    8022dc <smalloc+0x21>
  8022d2:	b8 00 00 00 00       	mov    $0x0,%eax
  8022d7:	e9 93 00 00 00       	jmp    80236f <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8022dc:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8022e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022e9:	01 d0                	add    %edx,%eax
  8022eb:	48                   	dec    %eax
  8022ec:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8022ef:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022f2:	ba 00 00 00 00       	mov    $0x0,%edx
  8022f7:	f7 75 f4             	divl   -0xc(%ebp)
  8022fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022fd:	29 d0                	sub    %edx,%eax
  8022ff:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802302:	83 ec 0c             	sub    $0xc,%esp
  802305:	ff 75 ec             	pushl  -0x14(%ebp)
  802308:	e8 4a fb ff ff       	call   801e57 <malloc>
  80230d:	83 c4 10             	add    $0x10,%esp
  802310:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802313:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802317:	75 07                	jne    802320 <smalloc+0x65>
  802319:	b8 00 00 00 00       	mov    $0x0,%eax
  80231e:	eb 4f                	jmp    80236f <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802320:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802324:	ff 75 e8             	pushl  -0x18(%ebp)
  802327:	50                   	push   %eax
  802328:	ff 75 0c             	pushl  0xc(%ebp)
  80232b:	ff 75 08             	pushl  0x8(%ebp)
  80232e:	e8 87 03 00 00       	call   8026ba <sys_create_shared_object>
  802333:	83 c4 10             	add    $0x10,%esp
  802336:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  802339:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80233d:	7f 15                	jg     802354 <smalloc+0x99>
		free(va);
  80233f:	83 ec 0c             	sub    $0xc,%esp
  802342:	ff 75 e8             	pushl  -0x18(%ebp)
  802345:	e8 57 fd ff ff       	call   8020a1 <free>
  80234a:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80234d:	b8 00 00 00 00       	mov    $0x0,%eax
  802352:	eb 1b                	jmp    80236f <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  802354:	83 ec 0c             	sub    $0xc,%esp
  802357:	ff 75 e8             	pushl  -0x18(%ebp)
  80235a:	e8 2a f9 ff ff       	call   801c89 <ugetindex>
  80235f:	83 c4 10             	add    $0x10,%esp
  802362:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802365:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  80236c:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80236f:	c9                   	leave  
  802370:	c3                   	ret    

00802371 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802371:	55                   	push   %ebp
  802372:	89 e5                	mov    %esp,%ebp
  802374:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802377:	e8 ce f8 ff ff       	call   801c4a <uheap_init>
	//==============================================================
	int size = 0;
  80237c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802383:	8b 45 08             	mov    0x8(%ebp),%eax
  802386:	83 ec 04             	sub    $0x4,%esp
  802389:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80238c:	52                   	push   %edx
  80238d:	ff 75 0c             	pushl  0xc(%ebp)
  802390:	50                   	push   %eax
  802391:	e8 4e 03 00 00       	call   8026e4 <sys_get_share_info>
  802396:	83 c4 10             	add    $0x10,%esp
  802399:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  80239c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8023a0:	7f 0a                	jg     8023ac <sget+0x3b>
  8023a2:	b8 00 00 00 00       	mov    $0x0,%eax
  8023a7:	e9 91 00 00 00       	jmp    80243d <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  8023ac:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8023b3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023b6:	89 c2                	mov    %eax,%edx
  8023b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023bb:	01 d0                	add    %edx,%eax
  8023bd:	48                   	dec    %eax
  8023be:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8023c1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023c4:	ba 00 00 00 00       	mov    $0x0,%edx
  8023c9:	f7 75 f0             	divl   -0x10(%ebp)
  8023cc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023cf:	29 d0                	sub    %edx,%eax
  8023d1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8023d4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023d7:	83 ec 0c             	sub    $0xc,%esp
  8023da:	50                   	push   %eax
  8023db:	e8 77 fa ff ff       	call   801e57 <malloc>
  8023e0:	83 c4 10             	add    $0x10,%esp
  8023e3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8023e6:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8023ea:	75 07                	jne    8023f3 <sget+0x82>
  8023ec:	b8 00 00 00 00       	mov    $0x0,%eax
  8023f1:	eb 4a                	jmp    80243d <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  8023f3:	83 ec 08             	sub    $0x8,%esp
  8023f6:	ff 75 e8             	pushl  -0x18(%ebp)
  8023f9:	ff 75 f4             	pushl  -0xc(%ebp)
  8023fc:	e8 01 03 00 00       	call   802702 <sys_get_shared_object>
  802401:	83 c4 10             	add    $0x10,%esp
  802404:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  802407:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80240b:	74 15                	je     802422 <sget+0xb1>
		free(va);
  80240d:	83 ec 0c             	sub    $0xc,%esp
  802410:	ff 75 e8             	pushl  -0x18(%ebp)
  802413:	e8 89 fc ff ff       	call   8020a1 <free>
  802418:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80241b:	b8 00 00 00 00       	mov    $0x0,%eax
  802420:	eb 1b                	jmp    80243d <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  802422:	83 ec 0c             	sub    $0xc,%esp
  802425:	ff 75 e8             	pushl  -0x18(%ebp)
  802428:	e8 5c f8 ff ff       	call   801c89 <ugetindex>
  80242d:	83 c4 10             	add    $0x10,%esp
  802430:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802433:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  80243a:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80243d:	c9                   	leave  
  80243e:	c3                   	ret    

0080243f <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80243f:	55                   	push   %ebp
  802440:	89 e5                	mov    %esp,%ebp
  802442:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  802445:	8b 45 08             	mov    0x8(%ebp),%eax
  802448:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80244b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80244e:	85 c0                	test   %eax,%eax
  802450:	79 6b                	jns    8024bd <sfree+0x7e>
  802452:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802457:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  80245a:	73 61                	jae    8024bd <sfree+0x7e>
  80245c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80245f:	25 ff 0f 00 00       	and    $0xfff,%eax
  802464:	85 c0                	test   %eax,%eax
  802466:	75 55                	jne    8024bd <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  802468:	ff 75 08             	pushl  0x8(%ebp)
  80246b:	e8 19 f8 ff ff       	call   801c89 <ugetindex>
  802470:	83 c4 04             	add    $0x4,%esp
  802473:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  802476:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802479:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802480:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  802483:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802487:	74 37                	je     8024c0 <sfree+0x81>
  802489:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80248c:	83 ec 08             	sub    $0x8,%esp
  80248f:	ff 75 08             	pushl  0x8(%ebp)
  802492:	50                   	push   %eax
  802493:	e8 87 02 00 00       	call   80271f <sys_delete_shared_object>
  802498:	83 c4 10             	add    $0x10,%esp
  80249b:	85 c0                	test   %eax,%eax
  80249d:	75 21                	jne    8024c0 <sfree+0x81>
	Shared_ID[i]=0;
  80249f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024a2:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8024a9:	00 00 00 00 
	free(virtual_address);
  8024ad:	83 ec 0c             	sub    $0xc,%esp
  8024b0:	ff 75 08             	pushl  0x8(%ebp)
  8024b3:	e8 e9 fb ff ff       	call   8020a1 <free>
  8024b8:	83 c4 10             	add    $0x10,%esp
  8024bb:	eb 04                	jmp    8024c1 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8024bd:	90                   	nop
  8024be:	eb 01                	jmp    8024c1 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8024c0:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  8024c1:	c9                   	leave  
  8024c2:	c3                   	ret    

008024c3 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8024c3:	55                   	push   %ebp
  8024c4:	89 e5                	mov    %esp,%ebp
  8024c6:	57                   	push   %edi
  8024c7:	56                   	push   %esi
  8024c8:	53                   	push   %ebx
  8024c9:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8024cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8024cf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024d2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024d5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8024d8:	8b 7d 18             	mov    0x18(%ebp),%edi
  8024db:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8024de:	cd 30                	int    $0x30
  8024e0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8024e3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8024e6:	83 c4 10             	add    $0x10,%esp
  8024e9:	5b                   	pop    %ebx
  8024ea:	5e                   	pop    %esi
  8024eb:	5f                   	pop    %edi
  8024ec:	5d                   	pop    %ebp
  8024ed:	c3                   	ret    

008024ee <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8024ee:	55                   	push   %ebp
  8024ef:	89 e5                	mov    %esp,%ebp
  8024f1:	83 ec 04             	sub    $0x4,%esp
  8024f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8024f7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8024fa:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8024fd:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802501:	8b 45 08             	mov    0x8(%ebp),%eax
  802504:	6a 00                	push   $0x0
  802506:	51                   	push   %ecx
  802507:	52                   	push   %edx
  802508:	ff 75 0c             	pushl  0xc(%ebp)
  80250b:	50                   	push   %eax
  80250c:	6a 00                	push   $0x0
  80250e:	e8 b0 ff ff ff       	call   8024c3 <syscall>
  802513:	83 c4 18             	add    $0x18,%esp
}
  802516:	90                   	nop
  802517:	c9                   	leave  
  802518:	c3                   	ret    

00802519 <sys_cgetc>:

int
sys_cgetc(void)
{
  802519:	55                   	push   %ebp
  80251a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80251c:	6a 00                	push   $0x0
  80251e:	6a 00                	push   $0x0
  802520:	6a 00                	push   $0x0
  802522:	6a 00                	push   $0x0
  802524:	6a 00                	push   $0x0
  802526:	6a 02                	push   $0x2
  802528:	e8 96 ff ff ff       	call   8024c3 <syscall>
  80252d:	83 c4 18             	add    $0x18,%esp
}
  802530:	c9                   	leave  
  802531:	c3                   	ret    

00802532 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802532:	55                   	push   %ebp
  802533:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802535:	6a 00                	push   $0x0
  802537:	6a 00                	push   $0x0
  802539:	6a 00                	push   $0x0
  80253b:	6a 00                	push   $0x0
  80253d:	6a 00                	push   $0x0
  80253f:	6a 03                	push   $0x3
  802541:	e8 7d ff ff ff       	call   8024c3 <syscall>
  802546:	83 c4 18             	add    $0x18,%esp
}
  802549:	90                   	nop
  80254a:	c9                   	leave  
  80254b:	c3                   	ret    

0080254c <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80254c:	55                   	push   %ebp
  80254d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80254f:	6a 00                	push   $0x0
  802551:	6a 00                	push   $0x0
  802553:	6a 00                	push   $0x0
  802555:	6a 00                	push   $0x0
  802557:	6a 00                	push   $0x0
  802559:	6a 04                	push   $0x4
  80255b:	e8 63 ff ff ff       	call   8024c3 <syscall>
  802560:	83 c4 18             	add    $0x18,%esp
}
  802563:	90                   	nop
  802564:	c9                   	leave  
  802565:	c3                   	ret    

00802566 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802566:	55                   	push   %ebp
  802567:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802569:	8b 55 0c             	mov    0xc(%ebp),%edx
  80256c:	8b 45 08             	mov    0x8(%ebp),%eax
  80256f:	6a 00                	push   $0x0
  802571:	6a 00                	push   $0x0
  802573:	6a 00                	push   $0x0
  802575:	52                   	push   %edx
  802576:	50                   	push   %eax
  802577:	6a 08                	push   $0x8
  802579:	e8 45 ff ff ff       	call   8024c3 <syscall>
  80257e:	83 c4 18             	add    $0x18,%esp
}
  802581:	c9                   	leave  
  802582:	c3                   	ret    

00802583 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802583:	55                   	push   %ebp
  802584:	89 e5                	mov    %esp,%ebp
  802586:	56                   	push   %esi
  802587:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802588:	8b 75 18             	mov    0x18(%ebp),%esi
  80258b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80258e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802591:	8b 55 0c             	mov    0xc(%ebp),%edx
  802594:	8b 45 08             	mov    0x8(%ebp),%eax
  802597:	56                   	push   %esi
  802598:	53                   	push   %ebx
  802599:	51                   	push   %ecx
  80259a:	52                   	push   %edx
  80259b:	50                   	push   %eax
  80259c:	6a 09                	push   $0x9
  80259e:	e8 20 ff ff ff       	call   8024c3 <syscall>
  8025a3:	83 c4 18             	add    $0x18,%esp
}
  8025a6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8025a9:	5b                   	pop    %ebx
  8025aa:	5e                   	pop    %esi
  8025ab:	5d                   	pop    %ebp
  8025ac:	c3                   	ret    

008025ad <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8025ad:	55                   	push   %ebp
  8025ae:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8025b0:	6a 00                	push   $0x0
  8025b2:	6a 00                	push   $0x0
  8025b4:	6a 00                	push   $0x0
  8025b6:	6a 00                	push   $0x0
  8025b8:	ff 75 08             	pushl  0x8(%ebp)
  8025bb:	6a 0a                	push   $0xa
  8025bd:	e8 01 ff ff ff       	call   8024c3 <syscall>
  8025c2:	83 c4 18             	add    $0x18,%esp
}
  8025c5:	c9                   	leave  
  8025c6:	c3                   	ret    

008025c7 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8025c7:	55                   	push   %ebp
  8025c8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8025ca:	6a 00                	push   $0x0
  8025cc:	6a 00                	push   $0x0
  8025ce:	6a 00                	push   $0x0
  8025d0:	ff 75 0c             	pushl  0xc(%ebp)
  8025d3:	ff 75 08             	pushl  0x8(%ebp)
  8025d6:	6a 0b                	push   $0xb
  8025d8:	e8 e6 fe ff ff       	call   8024c3 <syscall>
  8025dd:	83 c4 18             	add    $0x18,%esp
}
  8025e0:	c9                   	leave  
  8025e1:	c3                   	ret    

008025e2 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8025e2:	55                   	push   %ebp
  8025e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8025e5:	6a 00                	push   $0x0
  8025e7:	6a 00                	push   $0x0
  8025e9:	6a 00                	push   $0x0
  8025eb:	6a 00                	push   $0x0
  8025ed:	6a 00                	push   $0x0
  8025ef:	6a 0c                	push   $0xc
  8025f1:	e8 cd fe ff ff       	call   8024c3 <syscall>
  8025f6:	83 c4 18             	add    $0x18,%esp
}
  8025f9:	c9                   	leave  
  8025fa:	c3                   	ret    

008025fb <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8025fb:	55                   	push   %ebp
  8025fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8025fe:	6a 00                	push   $0x0
  802600:	6a 00                	push   $0x0
  802602:	6a 00                	push   $0x0
  802604:	6a 00                	push   $0x0
  802606:	6a 00                	push   $0x0
  802608:	6a 0d                	push   $0xd
  80260a:	e8 b4 fe ff ff       	call   8024c3 <syscall>
  80260f:	83 c4 18             	add    $0x18,%esp
}
  802612:	c9                   	leave  
  802613:	c3                   	ret    

00802614 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802614:	55                   	push   %ebp
  802615:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802617:	6a 00                	push   $0x0
  802619:	6a 00                	push   $0x0
  80261b:	6a 00                	push   $0x0
  80261d:	6a 00                	push   $0x0
  80261f:	6a 00                	push   $0x0
  802621:	6a 0e                	push   $0xe
  802623:	e8 9b fe ff ff       	call   8024c3 <syscall>
  802628:	83 c4 18             	add    $0x18,%esp
}
  80262b:	c9                   	leave  
  80262c:	c3                   	ret    

0080262d <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80262d:	55                   	push   %ebp
  80262e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802630:	6a 00                	push   $0x0
  802632:	6a 00                	push   $0x0
  802634:	6a 00                	push   $0x0
  802636:	6a 00                	push   $0x0
  802638:	6a 00                	push   $0x0
  80263a:	6a 0f                	push   $0xf
  80263c:	e8 82 fe ff ff       	call   8024c3 <syscall>
  802641:	83 c4 18             	add    $0x18,%esp
}
  802644:	c9                   	leave  
  802645:	c3                   	ret    

00802646 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802646:	55                   	push   %ebp
  802647:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802649:	6a 00                	push   $0x0
  80264b:	6a 00                	push   $0x0
  80264d:	6a 00                	push   $0x0
  80264f:	6a 00                	push   $0x0
  802651:	ff 75 08             	pushl  0x8(%ebp)
  802654:	6a 10                	push   $0x10
  802656:	e8 68 fe ff ff       	call   8024c3 <syscall>
  80265b:	83 c4 18             	add    $0x18,%esp
}
  80265e:	c9                   	leave  
  80265f:	c3                   	ret    

00802660 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802660:	55                   	push   %ebp
  802661:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802663:	6a 00                	push   $0x0
  802665:	6a 00                	push   $0x0
  802667:	6a 00                	push   $0x0
  802669:	6a 00                	push   $0x0
  80266b:	6a 00                	push   $0x0
  80266d:	6a 11                	push   $0x11
  80266f:	e8 4f fe ff ff       	call   8024c3 <syscall>
  802674:	83 c4 18             	add    $0x18,%esp
}
  802677:	90                   	nop
  802678:	c9                   	leave  
  802679:	c3                   	ret    

0080267a <sys_cputc>:

void
sys_cputc(const char c)
{
  80267a:	55                   	push   %ebp
  80267b:	89 e5                	mov    %esp,%ebp
  80267d:	83 ec 04             	sub    $0x4,%esp
  802680:	8b 45 08             	mov    0x8(%ebp),%eax
  802683:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802686:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80268a:	6a 00                	push   $0x0
  80268c:	6a 00                	push   $0x0
  80268e:	6a 00                	push   $0x0
  802690:	6a 00                	push   $0x0
  802692:	50                   	push   %eax
  802693:	6a 01                	push   $0x1
  802695:	e8 29 fe ff ff       	call   8024c3 <syscall>
  80269a:	83 c4 18             	add    $0x18,%esp
}
  80269d:	90                   	nop
  80269e:	c9                   	leave  
  80269f:	c3                   	ret    

008026a0 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8026a0:	55                   	push   %ebp
  8026a1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8026a3:	6a 00                	push   $0x0
  8026a5:	6a 00                	push   $0x0
  8026a7:	6a 00                	push   $0x0
  8026a9:	6a 00                	push   $0x0
  8026ab:	6a 00                	push   $0x0
  8026ad:	6a 14                	push   $0x14
  8026af:	e8 0f fe ff ff       	call   8024c3 <syscall>
  8026b4:	83 c4 18             	add    $0x18,%esp
}
  8026b7:	90                   	nop
  8026b8:	c9                   	leave  
  8026b9:	c3                   	ret    

008026ba <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8026ba:	55                   	push   %ebp
  8026bb:	89 e5                	mov    %esp,%ebp
  8026bd:	83 ec 04             	sub    $0x4,%esp
  8026c0:	8b 45 10             	mov    0x10(%ebp),%eax
  8026c3:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8026c6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8026c9:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8026cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d0:	6a 00                	push   $0x0
  8026d2:	51                   	push   %ecx
  8026d3:	52                   	push   %edx
  8026d4:	ff 75 0c             	pushl  0xc(%ebp)
  8026d7:	50                   	push   %eax
  8026d8:	6a 15                	push   $0x15
  8026da:	e8 e4 fd ff ff       	call   8024c3 <syscall>
  8026df:	83 c4 18             	add    $0x18,%esp
}
  8026e2:	c9                   	leave  
  8026e3:	c3                   	ret    

008026e4 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8026e4:	55                   	push   %ebp
  8026e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8026e7:	8b 55 10             	mov    0x10(%ebp),%edx
  8026ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026ed:	6a 00                	push   $0x0
  8026ef:	6a 00                	push   $0x0
  8026f1:	52                   	push   %edx
  8026f2:	50                   	push   %eax
  8026f3:	ff 75 08             	pushl  0x8(%ebp)
  8026f6:	6a 16                	push   $0x16
  8026f8:	e8 c6 fd ff ff       	call   8024c3 <syscall>
  8026fd:	83 c4 18             	add    $0x18,%esp
}
  802700:	c9                   	leave  
  802701:	c3                   	ret    

00802702 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802702:	55                   	push   %ebp
  802703:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802705:	8b 55 0c             	mov    0xc(%ebp),%edx
  802708:	8b 45 08             	mov    0x8(%ebp),%eax
  80270b:	6a 00                	push   $0x0
  80270d:	6a 00                	push   $0x0
  80270f:	6a 00                	push   $0x0
  802711:	52                   	push   %edx
  802712:	50                   	push   %eax
  802713:	6a 17                	push   $0x17
  802715:	e8 a9 fd ff ff       	call   8024c3 <syscall>
  80271a:	83 c4 18             	add    $0x18,%esp
}
  80271d:	c9                   	leave  
  80271e:	c3                   	ret    

0080271f <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80271f:	55                   	push   %ebp
  802720:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802722:	8b 55 0c             	mov    0xc(%ebp),%edx
  802725:	8b 45 08             	mov    0x8(%ebp),%eax
  802728:	6a 00                	push   $0x0
  80272a:	6a 00                	push   $0x0
  80272c:	6a 00                	push   $0x0
  80272e:	52                   	push   %edx
  80272f:	50                   	push   %eax
  802730:	6a 18                	push   $0x18
  802732:	e8 8c fd ff ff       	call   8024c3 <syscall>
  802737:	83 c4 18             	add    $0x18,%esp
}
  80273a:	c9                   	leave  
  80273b:	c3                   	ret    

0080273c <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80273c:	55                   	push   %ebp
  80273d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80273f:	8b 45 08             	mov    0x8(%ebp),%eax
  802742:	6a 00                	push   $0x0
  802744:	ff 75 14             	pushl  0x14(%ebp)
  802747:	ff 75 10             	pushl  0x10(%ebp)
  80274a:	ff 75 0c             	pushl  0xc(%ebp)
  80274d:	50                   	push   %eax
  80274e:	6a 19                	push   $0x19
  802750:	e8 6e fd ff ff       	call   8024c3 <syscall>
  802755:	83 c4 18             	add    $0x18,%esp
}
  802758:	c9                   	leave  
  802759:	c3                   	ret    

0080275a <sys_run_env>:

void sys_run_env(int32 envId)
{
  80275a:	55                   	push   %ebp
  80275b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80275d:	8b 45 08             	mov    0x8(%ebp),%eax
  802760:	6a 00                	push   $0x0
  802762:	6a 00                	push   $0x0
  802764:	6a 00                	push   $0x0
  802766:	6a 00                	push   $0x0
  802768:	50                   	push   %eax
  802769:	6a 1a                	push   $0x1a
  80276b:	e8 53 fd ff ff       	call   8024c3 <syscall>
  802770:	83 c4 18             	add    $0x18,%esp
}
  802773:	90                   	nop
  802774:	c9                   	leave  
  802775:	c3                   	ret    

00802776 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802776:	55                   	push   %ebp
  802777:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802779:	8b 45 08             	mov    0x8(%ebp),%eax
  80277c:	6a 00                	push   $0x0
  80277e:	6a 00                	push   $0x0
  802780:	6a 00                	push   $0x0
  802782:	6a 00                	push   $0x0
  802784:	50                   	push   %eax
  802785:	6a 1b                	push   $0x1b
  802787:	e8 37 fd ff ff       	call   8024c3 <syscall>
  80278c:	83 c4 18             	add    $0x18,%esp
}
  80278f:	c9                   	leave  
  802790:	c3                   	ret    

00802791 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802791:	55                   	push   %ebp
  802792:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802794:	6a 00                	push   $0x0
  802796:	6a 00                	push   $0x0
  802798:	6a 00                	push   $0x0
  80279a:	6a 00                	push   $0x0
  80279c:	6a 00                	push   $0x0
  80279e:	6a 05                	push   $0x5
  8027a0:	e8 1e fd ff ff       	call   8024c3 <syscall>
  8027a5:	83 c4 18             	add    $0x18,%esp
}
  8027a8:	c9                   	leave  
  8027a9:	c3                   	ret    

008027aa <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8027aa:	55                   	push   %ebp
  8027ab:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8027ad:	6a 00                	push   $0x0
  8027af:	6a 00                	push   $0x0
  8027b1:	6a 00                	push   $0x0
  8027b3:	6a 00                	push   $0x0
  8027b5:	6a 00                	push   $0x0
  8027b7:	6a 06                	push   $0x6
  8027b9:	e8 05 fd ff ff       	call   8024c3 <syscall>
  8027be:	83 c4 18             	add    $0x18,%esp
}
  8027c1:	c9                   	leave  
  8027c2:	c3                   	ret    

008027c3 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8027c3:	55                   	push   %ebp
  8027c4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8027c6:	6a 00                	push   $0x0
  8027c8:	6a 00                	push   $0x0
  8027ca:	6a 00                	push   $0x0
  8027cc:	6a 00                	push   $0x0
  8027ce:	6a 00                	push   $0x0
  8027d0:	6a 07                	push   $0x7
  8027d2:	e8 ec fc ff ff       	call   8024c3 <syscall>
  8027d7:	83 c4 18             	add    $0x18,%esp
}
  8027da:	c9                   	leave  
  8027db:	c3                   	ret    

008027dc <sys_exit_env>:


void sys_exit_env(void)
{
  8027dc:	55                   	push   %ebp
  8027dd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8027df:	6a 00                	push   $0x0
  8027e1:	6a 00                	push   $0x0
  8027e3:	6a 00                	push   $0x0
  8027e5:	6a 00                	push   $0x0
  8027e7:	6a 00                	push   $0x0
  8027e9:	6a 1c                	push   $0x1c
  8027eb:	e8 d3 fc ff ff       	call   8024c3 <syscall>
  8027f0:	83 c4 18             	add    $0x18,%esp
}
  8027f3:	90                   	nop
  8027f4:	c9                   	leave  
  8027f5:	c3                   	ret    

008027f6 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8027f6:	55                   	push   %ebp
  8027f7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8027f9:	6a 00                	push   $0x0
  8027fb:	6a 00                	push   $0x0
  8027fd:	ff 75 10             	pushl  0x10(%ebp)
  802800:	ff 75 0c             	pushl  0xc(%ebp)
  802803:	ff 75 08             	pushl  0x8(%ebp)
  802806:	6a 13                	push   $0x13
  802808:	e8 b6 fc ff ff       	call   8024c3 <syscall>
  80280d:	83 c4 18             	add    $0x18,%esp
	return ;
  802810:	90                   	nop
}
  802811:	c9                   	leave  
  802812:	c3                   	ret    

00802813 <sys_rcr2>:
uint32 sys_rcr2()
{
  802813:	55                   	push   %ebp
  802814:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802816:	6a 00                	push   $0x0
  802818:	6a 00                	push   $0x0
  80281a:	6a 00                	push   $0x0
  80281c:	6a 00                	push   $0x0
  80281e:	6a 00                	push   $0x0
  802820:	6a 1e                	push   $0x1e
  802822:	e8 9c fc ff ff       	call   8024c3 <syscall>
  802827:	83 c4 18             	add    $0x18,%esp
}
  80282a:	c9                   	leave  
  80282b:	c3                   	ret    

0080282c <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80282c:	55                   	push   %ebp
  80282d:	89 e5                	mov    %esp,%ebp
  80282f:	83 ec 04             	sub    $0x4,%esp
  802832:	8b 45 08             	mov    0x8(%ebp),%eax
  802835:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802838:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80283c:	6a 00                	push   $0x0
  80283e:	6a 00                	push   $0x0
  802840:	6a 00                	push   $0x0
  802842:	6a 00                	push   $0x0
  802844:	50                   	push   %eax
  802845:	6a 1f                	push   $0x1f
  802847:	e8 77 fc ff ff       	call   8024c3 <syscall>
  80284c:	83 c4 18             	add    $0x18,%esp
	return ;
  80284f:	90                   	nop
}
  802850:	c9                   	leave  
  802851:	c3                   	ret    

00802852 <rsttst>:
void rsttst()
{
  802852:	55                   	push   %ebp
  802853:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802855:	6a 00                	push   $0x0
  802857:	6a 00                	push   $0x0
  802859:	6a 00                	push   $0x0
  80285b:	6a 00                	push   $0x0
  80285d:	6a 00                	push   $0x0
  80285f:	6a 21                	push   $0x21
  802861:	e8 5d fc ff ff       	call   8024c3 <syscall>
  802866:	83 c4 18             	add    $0x18,%esp
	return ;
  802869:	90                   	nop
}
  80286a:	c9                   	leave  
  80286b:	c3                   	ret    

0080286c <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80286c:	55                   	push   %ebp
  80286d:	89 e5                	mov    %esp,%ebp
  80286f:	83 ec 04             	sub    $0x4,%esp
  802872:	8b 45 14             	mov    0x14(%ebp),%eax
  802875:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802878:	8b 55 18             	mov    0x18(%ebp),%edx
  80287b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80287f:	52                   	push   %edx
  802880:	50                   	push   %eax
  802881:	ff 75 10             	pushl  0x10(%ebp)
  802884:	ff 75 0c             	pushl  0xc(%ebp)
  802887:	ff 75 08             	pushl  0x8(%ebp)
  80288a:	6a 20                	push   $0x20
  80288c:	e8 32 fc ff ff       	call   8024c3 <syscall>
  802891:	83 c4 18             	add    $0x18,%esp
	return ;
  802894:	90                   	nop
}
  802895:	c9                   	leave  
  802896:	c3                   	ret    

00802897 <chktst>:
void chktst(uint32 n)
{
  802897:	55                   	push   %ebp
  802898:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80289a:	6a 00                	push   $0x0
  80289c:	6a 00                	push   $0x0
  80289e:	6a 00                	push   $0x0
  8028a0:	6a 00                	push   $0x0
  8028a2:	ff 75 08             	pushl  0x8(%ebp)
  8028a5:	6a 22                	push   $0x22
  8028a7:	e8 17 fc ff ff       	call   8024c3 <syscall>
  8028ac:	83 c4 18             	add    $0x18,%esp
	return ;
  8028af:	90                   	nop
}
  8028b0:	c9                   	leave  
  8028b1:	c3                   	ret    

008028b2 <inctst>:

void inctst()
{
  8028b2:	55                   	push   %ebp
  8028b3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8028b5:	6a 00                	push   $0x0
  8028b7:	6a 00                	push   $0x0
  8028b9:	6a 00                	push   $0x0
  8028bb:	6a 00                	push   $0x0
  8028bd:	6a 00                	push   $0x0
  8028bf:	6a 23                	push   $0x23
  8028c1:	e8 fd fb ff ff       	call   8024c3 <syscall>
  8028c6:	83 c4 18             	add    $0x18,%esp
	return ;
  8028c9:	90                   	nop
}
  8028ca:	c9                   	leave  
  8028cb:	c3                   	ret    

008028cc <gettst>:
uint32 gettst()
{
  8028cc:	55                   	push   %ebp
  8028cd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8028cf:	6a 00                	push   $0x0
  8028d1:	6a 00                	push   $0x0
  8028d3:	6a 00                	push   $0x0
  8028d5:	6a 00                	push   $0x0
  8028d7:	6a 00                	push   $0x0
  8028d9:	6a 24                	push   $0x24
  8028db:	e8 e3 fb ff ff       	call   8024c3 <syscall>
  8028e0:	83 c4 18             	add    $0x18,%esp
}
  8028e3:	c9                   	leave  
  8028e4:	c3                   	ret    

008028e5 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8028e5:	55                   	push   %ebp
  8028e6:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8028e8:	6a 00                	push   $0x0
  8028ea:	6a 00                	push   $0x0
  8028ec:	6a 00                	push   $0x0
  8028ee:	6a 00                	push   $0x0
  8028f0:	6a 00                	push   $0x0
  8028f2:	6a 25                	push   $0x25
  8028f4:	e8 ca fb ff ff       	call   8024c3 <syscall>
  8028f9:	83 c4 18             	add    $0x18,%esp
  8028fc:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802901:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802906:	c9                   	leave  
  802907:	c3                   	ret    

00802908 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802908:	55                   	push   %ebp
  802909:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80290b:	8b 45 08             	mov    0x8(%ebp),%eax
  80290e:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802913:	6a 00                	push   $0x0
  802915:	6a 00                	push   $0x0
  802917:	6a 00                	push   $0x0
  802919:	6a 00                	push   $0x0
  80291b:	ff 75 08             	pushl  0x8(%ebp)
  80291e:	6a 26                	push   $0x26
  802920:	e8 9e fb ff ff       	call   8024c3 <syscall>
  802925:	83 c4 18             	add    $0x18,%esp
	return ;
  802928:	90                   	nop
}
  802929:	c9                   	leave  
  80292a:	c3                   	ret    

0080292b <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80292b:	55                   	push   %ebp
  80292c:	89 e5                	mov    %esp,%ebp
  80292e:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80292f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802932:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802935:	8b 55 0c             	mov    0xc(%ebp),%edx
  802938:	8b 45 08             	mov    0x8(%ebp),%eax
  80293b:	6a 00                	push   $0x0
  80293d:	53                   	push   %ebx
  80293e:	51                   	push   %ecx
  80293f:	52                   	push   %edx
  802940:	50                   	push   %eax
  802941:	6a 27                	push   $0x27
  802943:	e8 7b fb ff ff       	call   8024c3 <syscall>
  802948:	83 c4 18             	add    $0x18,%esp
}
  80294b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80294e:	c9                   	leave  
  80294f:	c3                   	ret    

00802950 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802950:	55                   	push   %ebp
  802951:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802953:	8b 55 0c             	mov    0xc(%ebp),%edx
  802956:	8b 45 08             	mov    0x8(%ebp),%eax
  802959:	6a 00                	push   $0x0
  80295b:	6a 00                	push   $0x0
  80295d:	6a 00                	push   $0x0
  80295f:	52                   	push   %edx
  802960:	50                   	push   %eax
  802961:	6a 28                	push   $0x28
  802963:	e8 5b fb ff ff       	call   8024c3 <syscall>
  802968:	83 c4 18             	add    $0x18,%esp
}
  80296b:	c9                   	leave  
  80296c:	c3                   	ret    

0080296d <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80296d:	55                   	push   %ebp
  80296e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802970:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802973:	8b 55 0c             	mov    0xc(%ebp),%edx
  802976:	8b 45 08             	mov    0x8(%ebp),%eax
  802979:	6a 00                	push   $0x0
  80297b:	51                   	push   %ecx
  80297c:	ff 75 10             	pushl  0x10(%ebp)
  80297f:	52                   	push   %edx
  802980:	50                   	push   %eax
  802981:	6a 29                	push   $0x29
  802983:	e8 3b fb ff ff       	call   8024c3 <syscall>
  802988:	83 c4 18             	add    $0x18,%esp
}
  80298b:	c9                   	leave  
  80298c:	c3                   	ret    

0080298d <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80298d:	55                   	push   %ebp
  80298e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802990:	6a 00                	push   $0x0
  802992:	6a 00                	push   $0x0
  802994:	ff 75 10             	pushl  0x10(%ebp)
  802997:	ff 75 0c             	pushl  0xc(%ebp)
  80299a:	ff 75 08             	pushl  0x8(%ebp)
  80299d:	6a 12                	push   $0x12
  80299f:	e8 1f fb ff ff       	call   8024c3 <syscall>
  8029a4:	83 c4 18             	add    $0x18,%esp
	return ;
  8029a7:	90                   	nop
}
  8029a8:	c9                   	leave  
  8029a9:	c3                   	ret    

008029aa <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8029aa:	55                   	push   %ebp
  8029ab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8029ad:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8029b3:	6a 00                	push   $0x0
  8029b5:	6a 00                	push   $0x0
  8029b7:	6a 00                	push   $0x0
  8029b9:	52                   	push   %edx
  8029ba:	50                   	push   %eax
  8029bb:	6a 2a                	push   $0x2a
  8029bd:	e8 01 fb ff ff       	call   8024c3 <syscall>
  8029c2:	83 c4 18             	add    $0x18,%esp
	return;
  8029c5:	90                   	nop
}
  8029c6:	c9                   	leave  
  8029c7:	c3                   	ret    

008029c8 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8029c8:	55                   	push   %ebp
  8029c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8029cb:	6a 00                	push   $0x0
  8029cd:	6a 00                	push   $0x0
  8029cf:	6a 00                	push   $0x0
  8029d1:	6a 00                	push   $0x0
  8029d3:	6a 00                	push   $0x0
  8029d5:	6a 2b                	push   $0x2b
  8029d7:	e8 e7 fa ff ff       	call   8024c3 <syscall>
  8029dc:	83 c4 18             	add    $0x18,%esp
}
  8029df:	c9                   	leave  
  8029e0:	c3                   	ret    

008029e1 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8029e1:	55                   	push   %ebp
  8029e2:	89 e5                	mov    %esp,%ebp
  8029e4:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8029e7:	83 ec 04             	sub    $0x4,%esp
  8029ea:	68 1b 41 80 00       	push   $0x80411b
  8029ef:	68 0a 01 00 00       	push   $0x10a
  8029f4:	68 2b 41 80 00       	push   $0x80412b
  8029f9:	e8 91 de ff ff       	call   80088f <_panic>

008029fe <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8029fe:	55                   	push   %ebp
  8029ff:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802a01:	6a 00                	push   $0x0
  802a03:	6a 00                	push   $0x0
  802a05:	6a 00                	push   $0x0
  802a07:	ff 75 0c             	pushl  0xc(%ebp)
  802a0a:	ff 75 08             	pushl  0x8(%ebp)
  802a0d:	6a 33                	push   $0x33
  802a0f:	e8 af fa ff ff       	call   8024c3 <syscall>
  802a14:	83 c4 18             	add    $0x18,%esp
	return;
  802a17:	90                   	nop
}
  802a18:	c9                   	leave  
  802a19:	c3                   	ret    

00802a1a <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802a1a:	55                   	push   %ebp
  802a1b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802a1d:	6a 00                	push   $0x0
  802a1f:	6a 00                	push   $0x0
  802a21:	6a 00                	push   $0x0
  802a23:	ff 75 0c             	pushl  0xc(%ebp)
  802a26:	ff 75 08             	pushl  0x8(%ebp)
  802a29:	6a 34                	push   $0x34
  802a2b:	e8 93 fa ff ff       	call   8024c3 <syscall>
  802a30:	83 c4 18             	add    $0x18,%esp
	return ;
  802a33:	90                   	nop
}
  802a34:	c9                   	leave  
  802a35:	c3                   	ret    

00802a36 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802a36:	55                   	push   %ebp
  802a37:	89 e5                	mov    %esp,%ebp
  802a39:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802a3c:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802a43:	eb 36                	jmp    802a7b <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802a45:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a48:	c1 e0 04             	shl    $0x4,%eax
  802a4b:	05 60 50 80 00       	add    $0x805060,%eax
  802a50:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802a56:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a59:	c1 e0 04             	shl    $0x4,%eax
  802a5c:	05 64 50 80 00       	add    $0x805064,%eax
  802a61:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802a67:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a6a:	c1 e0 04             	shl    $0x4,%eax
  802a6d:	05 6c 50 80 00       	add    $0x80506c,%eax
  802a72:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802a78:	ff 45 fc             	incl   -0x4(%ebp)
  802a7b:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802a7f:	7e c4                	jle    802a45 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802a81:	90                   	nop
  802a82:	c9                   	leave  
  802a83:	c3                   	ret    

00802a84 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802a84:	55                   	push   %ebp
  802a85:	89 e5                	mov    %esp,%ebp
  802a87:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802a8a:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802a91:	eb 24                	jmp    802ab7 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802a93:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a96:	c1 e0 04             	shl    $0x4,%eax
  802a99:	05 6c 50 80 00       	add    $0x80506c,%eax
  802a9e:	8b 00                	mov    (%eax),%eax
  802aa0:	83 ec 04             	sub    $0x4,%esp
  802aa3:	50                   	push   %eax
  802aa4:	ff 75 f4             	pushl  -0xc(%ebp)
  802aa7:	68 3c 41 80 00       	push   $0x80413c
  802aac:	e8 ac e0 ff ff       	call   800b5d <cprintf>
  802ab1:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802ab4:	ff 45 f4             	incl   -0xc(%ebp)
  802ab7:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802abb:	7e d6                	jle    802a93 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802abd:	90                   	nop
  802abe:	c9                   	leave  
  802abf:	c3                   	ret    

00802ac0 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802ac0:	55                   	push   %ebp
  802ac1:	89 e5                	mov    %esp,%ebp
  802ac3:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802ac6:	8b 45 08             	mov    0x8(%ebp),%eax
  802ac9:	83 e8 0a             	sub    $0xa,%eax
  802acc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802acf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ad2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802ad5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802ad8:	8a 00                	mov    (%eax),%al
  802ada:	0f b6 c0             	movzbl %al,%eax
  802add:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802ae0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ae3:	ba 01 00 00 00       	mov    $0x1,%edx
  802ae8:	88 c1                	mov    %al,%cl
  802aea:	d3 e2                	shl    %cl,%edx
  802aec:	89 d0                	mov    %edx,%eax

}
  802aee:	c9                   	leave  
  802aef:	c3                   	ret    

00802af0 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802af0:	55                   	push   %ebp
  802af1:	89 e5                	mov    %esp,%ebp
  802af3:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802af6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802afa:	75 0a                	jne    802b06 <alloc_block+0x16>
  802afc:	b8 00 00 00 00       	mov    $0x0,%eax
  802b01:	e9 9e 04 00 00       	jmp    802fa4 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802b06:	8b 45 08             	mov    0x8(%ebp),%eax
  802b09:	83 c0 0a             	add    $0xa,%eax
  802b0c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802b0f:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802b16:	eb 1e                	jmp    802b36 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802b18:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b1b:	ba 01 00 00 00       	mov    $0x1,%edx
  802b20:	88 c1                	mov    %al,%cl
  802b22:	d3 e2                	shl    %cl,%edx
  802b24:	89 d0                	mov    %edx,%eax
  802b26:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802b29:	72 08                	jb     802b33 <alloc_block+0x43>
			level=i;
  802b2b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b2e:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802b31:	eb 09                	jmp    802b3c <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802b33:	ff 45 f0             	incl   -0x10(%ebp)
  802b36:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802b3a:	7e dc                	jle    802b18 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802b3c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802b43:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b46:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802b49:	eb 23                	jmp    802b6e <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802b4b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b4e:	c1 e0 04             	shl    $0x4,%eax
  802b51:	05 6c 50 80 00       	add    $0x80506c,%eax
  802b56:	8b 00                	mov    (%eax),%eax
  802b58:	85 c0                	test   %eax,%eax
  802b5a:	74 0f                	je     802b6b <alloc_block+0x7b>
			found = 1;
  802b5c:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802b63:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b66:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802b69:	eb 09                	jmp    802b74 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802b6b:	ff 45 e4             	incl   -0x1c(%ebp)
  802b6e:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802b72:	7e d7                	jle    802b4b <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802b74:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802b78:	0f 85 4e 03 00 00    	jne    802ecc <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802b7e:	e8 57 f2 ff ff       	call   801dda <create_buddy_space>
  802b83:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802b86:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802b8a:	75 0a                	jne    802b96 <alloc_block+0xa6>
  802b8c:	b8 00 00 00 00       	mov    $0x0,%eax
  802b91:	e9 0e 04 00 00       	jmp    802fa4 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802b96:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b99:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802b9c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b9f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802ba2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ba5:	05 00 08 00 00       	add    $0x800,%eax
  802baa:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802bad:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802bb0:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802bb3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802bba:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bbd:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802bc0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802bc3:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802bc7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802bca:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802bcd:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802bd1:	75 14                	jne    802be7 <alloc_block+0xf7>
  802bd3:	83 ec 04             	sub    $0x4,%esp
  802bd6:	68 4c 41 80 00       	push   $0x80414c
  802bdb:	6a 5a                	push   $0x5a
  802bdd:	68 6f 41 80 00       	push   $0x80416f
  802be2:	e8 a8 dc ff ff       	call   80088f <_panic>
  802be7:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802bed:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802bf0:	89 50 02             	mov    %edx,0x2(%eax)
  802bf3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802bf6:	8b 40 02             	mov    0x2(%eax),%eax
  802bf9:	85 c0                	test   %eax,%eax
  802bfb:	74 0d                	je     802c0a <alloc_block+0x11a>
  802bfd:	a1 10 51 80 00       	mov    0x805110,%eax
  802c02:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802c05:	89 50 06             	mov    %edx,0x6(%eax)
  802c08:	eb 08                	jmp    802c12 <alloc_block+0x122>
  802c0a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c0d:	a3 14 51 80 00       	mov    %eax,0x805114
  802c12:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c15:	a3 10 51 80 00       	mov    %eax,0x805110
  802c1a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c1d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c24:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802c29:	40                   	inc    %eax
  802c2a:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802c2f:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802c33:	75 14                	jne    802c49 <alloc_block+0x159>
  802c35:	83 ec 04             	sub    $0x4,%esp
  802c38:	68 4c 41 80 00       	push   $0x80414c
  802c3d:	6a 5b                	push   $0x5b
  802c3f:	68 6f 41 80 00       	push   $0x80416f
  802c44:	e8 46 dc ff ff       	call   80088f <_panic>
  802c49:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802c4f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c52:	89 50 02             	mov    %edx,0x2(%eax)
  802c55:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c58:	8b 40 02             	mov    0x2(%eax),%eax
  802c5b:	85 c0                	test   %eax,%eax
  802c5d:	74 0d                	je     802c6c <alloc_block+0x17c>
  802c5f:	a1 10 51 80 00       	mov    0x805110,%eax
  802c64:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802c67:	89 50 06             	mov    %edx,0x6(%eax)
  802c6a:	eb 08                	jmp    802c74 <alloc_block+0x184>
  802c6c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c6f:	a3 14 51 80 00       	mov    %eax,0x805114
  802c74:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c77:	a3 10 51 80 00       	mov    %eax,0x805110
  802c7c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c7f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c86:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802c8b:	40                   	inc    %eax
  802c8c:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802c91:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802c98:	e9 2f 02 00 00       	jmp    802ecc <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802c9d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ca0:	c1 e0 04             	shl    $0x4,%eax
  802ca3:	05 60 50 80 00       	add    $0x805060,%eax
  802ca8:	8b 00                	mov    (%eax),%eax
  802caa:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802cad:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802cb1:	75 14                	jne    802cc7 <alloc_block+0x1d7>
  802cb3:	83 ec 04             	sub    $0x4,%esp
  802cb6:	68 87 41 80 00       	push   $0x804187
  802cbb:	6a 62                	push   $0x62
  802cbd:	68 6f 41 80 00       	push   $0x80416f
  802cc2:	e8 c8 db ff ff       	call   80088f <_panic>
  802cc7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cca:	8b 40 02             	mov    0x2(%eax),%eax
  802ccd:	85 c0                	test   %eax,%eax
  802ccf:	74 11                	je     802ce2 <alloc_block+0x1f2>
  802cd1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cd4:	8b 40 02             	mov    0x2(%eax),%eax
  802cd7:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802cda:	8b 52 06             	mov    0x6(%edx),%edx
  802cdd:	89 50 06             	mov    %edx,0x6(%eax)
  802ce0:	eb 14                	jmp    802cf6 <alloc_block+0x206>
  802ce2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ce5:	8b 40 06             	mov    0x6(%eax),%eax
  802ce8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802ceb:	c1 e2 04             	shl    $0x4,%edx
  802cee:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802cf4:	89 02                	mov    %eax,(%edx)
  802cf6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cf9:	8b 40 06             	mov    0x6(%eax),%eax
  802cfc:	85 c0                	test   %eax,%eax
  802cfe:	74 11                	je     802d11 <alloc_block+0x221>
  802d00:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d03:	8b 40 06             	mov    0x6(%eax),%eax
  802d06:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d09:	8b 52 02             	mov    0x2(%edx),%edx
  802d0c:	89 50 02             	mov    %edx,0x2(%eax)
  802d0f:	eb 14                	jmp    802d25 <alloc_block+0x235>
  802d11:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d14:	8b 40 02             	mov    0x2(%eax),%eax
  802d17:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d1a:	c1 e2 04             	shl    $0x4,%edx
  802d1d:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802d23:	89 02                	mov    %eax,(%edx)
  802d25:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d28:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d2f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d32:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d39:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d3c:	c1 e0 04             	shl    $0x4,%eax
  802d3f:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d44:	8b 00                	mov    (%eax),%eax
  802d46:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d49:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d4c:	c1 e0 04             	shl    $0x4,%eax
  802d4f:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d54:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802d56:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d59:	48                   	dec    %eax
  802d5a:	ba 01 00 00 00       	mov    $0x1,%edx
  802d5f:	88 c1                	mov    %al,%cl
  802d61:	d3 e2                	shl    %cl,%edx
  802d63:	89 d0                	mov    %edx,%eax
  802d65:	89 c2                	mov    %eax,%edx
  802d67:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d6a:	31 d0                	xor    %edx,%eax
  802d6c:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802d6f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d72:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802d75:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d78:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d7b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d7e:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802d80:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d83:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802d87:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d8a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802d8e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d91:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d94:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d97:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802d99:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802d9d:	75 14                	jne    802db3 <alloc_block+0x2c3>
  802d9f:	83 ec 04             	sub    $0x4,%esp
  802da2:	68 4c 41 80 00       	push   $0x80414c
  802da7:	6a 69                	push   $0x69
  802da9:	68 6f 41 80 00       	push   $0x80416f
  802dae:	e8 dc da ff ff       	call   80088f <_panic>
  802db3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802db6:	48                   	dec    %eax
  802db7:	c1 e0 04             	shl    $0x4,%eax
  802dba:	05 60 50 80 00       	add    $0x805060,%eax
  802dbf:	8b 10                	mov    (%eax),%edx
  802dc1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802dc4:	89 50 02             	mov    %edx,0x2(%eax)
  802dc7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802dca:	8b 40 02             	mov    0x2(%eax),%eax
  802dcd:	85 c0                	test   %eax,%eax
  802dcf:	74 16                	je     802de7 <alloc_block+0x2f7>
  802dd1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dd4:	48                   	dec    %eax
  802dd5:	c1 e0 04             	shl    $0x4,%eax
  802dd8:	05 60 50 80 00       	add    $0x805060,%eax
  802ddd:	8b 00                	mov    (%eax),%eax
  802ddf:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802de2:	89 50 06             	mov    %edx,0x6(%eax)
  802de5:	eb 12                	jmp    802df9 <alloc_block+0x309>
  802de7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dea:	48                   	dec    %eax
  802deb:	c1 e0 04             	shl    $0x4,%eax
  802dee:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802df4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802df7:	89 02                	mov    %eax,(%edx)
  802df9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dfc:	48                   	dec    %eax
  802dfd:	c1 e0 04             	shl    $0x4,%eax
  802e00:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802e06:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e09:	89 02                	mov    %eax,(%edx)
  802e0b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e0e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e15:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e18:	48                   	dec    %eax
  802e19:	89 c2                	mov    %eax,%edx
  802e1b:	c1 e2 04             	shl    $0x4,%edx
  802e1e:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802e24:	8b 12                	mov    (%edx),%edx
  802e26:	42                   	inc    %edx
  802e27:	c1 e0 04             	shl    $0x4,%eax
  802e2a:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e2f:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802e31:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802e35:	75 14                	jne    802e4b <alloc_block+0x35b>
  802e37:	83 ec 04             	sub    $0x4,%esp
  802e3a:	68 4c 41 80 00       	push   $0x80414c
  802e3f:	6a 6a                	push   $0x6a
  802e41:	68 6f 41 80 00       	push   $0x80416f
  802e46:	e8 44 da ff ff       	call   80088f <_panic>
  802e4b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e4e:	48                   	dec    %eax
  802e4f:	c1 e0 04             	shl    $0x4,%eax
  802e52:	05 60 50 80 00       	add    $0x805060,%eax
  802e57:	8b 10                	mov    (%eax),%edx
  802e59:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e5c:	89 50 02             	mov    %edx,0x2(%eax)
  802e5f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e62:	8b 40 02             	mov    0x2(%eax),%eax
  802e65:	85 c0                	test   %eax,%eax
  802e67:	74 16                	je     802e7f <alloc_block+0x38f>
  802e69:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e6c:	48                   	dec    %eax
  802e6d:	c1 e0 04             	shl    $0x4,%eax
  802e70:	05 60 50 80 00       	add    $0x805060,%eax
  802e75:	8b 00                	mov    (%eax),%eax
  802e77:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802e7a:	89 50 06             	mov    %edx,0x6(%eax)
  802e7d:	eb 12                	jmp    802e91 <alloc_block+0x3a1>
  802e7f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e82:	48                   	dec    %eax
  802e83:	c1 e0 04             	shl    $0x4,%eax
  802e86:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802e8c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e8f:	89 02                	mov    %eax,(%edx)
  802e91:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e94:	48                   	dec    %eax
  802e95:	c1 e0 04             	shl    $0x4,%eax
  802e98:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802e9e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ea1:	89 02                	mov    %eax,(%edx)
  802ea3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ea6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ead:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eb0:	48                   	dec    %eax
  802eb1:	89 c2                	mov    %eax,%edx
  802eb3:	c1 e2 04             	shl    $0x4,%edx
  802eb6:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802ebc:	8b 12                	mov    (%edx),%edx
  802ebe:	42                   	inc    %edx
  802ebf:	c1 e0 04             	shl    $0x4,%eax
  802ec2:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ec7:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802ec9:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802ecc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ecf:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ed2:	0f 87 c5 fd ff ff    	ja     802c9d <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802ed8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802edb:	c1 e0 04             	shl    $0x4,%eax
  802ede:	05 60 50 80 00       	add    $0x805060,%eax
  802ee3:	8b 00                	mov    (%eax),%eax
  802ee5:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802ee8:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802eec:	75 14                	jne    802f02 <alloc_block+0x412>
  802eee:	83 ec 04             	sub    $0x4,%esp
  802ef1:	68 87 41 80 00       	push   $0x804187
  802ef6:	6a 6e                	push   $0x6e
  802ef8:	68 6f 41 80 00       	push   $0x80416f
  802efd:	e8 8d d9 ff ff       	call   80088f <_panic>
  802f02:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f05:	8b 40 02             	mov    0x2(%eax),%eax
  802f08:	85 c0                	test   %eax,%eax
  802f0a:	74 11                	je     802f1d <alloc_block+0x42d>
  802f0c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f0f:	8b 40 02             	mov    0x2(%eax),%eax
  802f12:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802f15:	8b 52 06             	mov    0x6(%edx),%edx
  802f18:	89 50 06             	mov    %edx,0x6(%eax)
  802f1b:	eb 14                	jmp    802f31 <alloc_block+0x441>
  802f1d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f20:	8b 40 06             	mov    0x6(%eax),%eax
  802f23:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f26:	c1 e2 04             	shl    $0x4,%edx
  802f29:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802f2f:	89 02                	mov    %eax,(%edx)
  802f31:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f34:	8b 40 06             	mov    0x6(%eax),%eax
  802f37:	85 c0                	test   %eax,%eax
  802f39:	74 11                	je     802f4c <alloc_block+0x45c>
  802f3b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f3e:	8b 40 06             	mov    0x6(%eax),%eax
  802f41:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802f44:	8b 52 02             	mov    0x2(%edx),%edx
  802f47:	89 50 02             	mov    %edx,0x2(%eax)
  802f4a:	eb 14                	jmp    802f60 <alloc_block+0x470>
  802f4c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f4f:	8b 40 02             	mov    0x2(%eax),%eax
  802f52:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f55:	c1 e2 04             	shl    $0x4,%edx
  802f58:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802f5e:	89 02                	mov    %eax,(%edx)
  802f60:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f63:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f6a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f6d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f74:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f77:	c1 e0 04             	shl    $0x4,%eax
  802f7a:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f7f:	8b 00                	mov    (%eax),%eax
  802f81:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f84:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f87:	c1 e0 04             	shl    $0x4,%eax
  802f8a:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f8f:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802f91:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f94:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802f98:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f9b:	83 c0 0a             	add    $0xa,%eax
  802f9e:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802fa1:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802fa4:	c9                   	leave  
  802fa5:	c3                   	ret    

00802fa6 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802fa6:	55                   	push   %ebp
  802fa7:	89 e5                	mov    %esp,%ebp
  802fa9:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802fac:	8b 45 08             	mov    0x8(%ebp),%eax
  802faf:	83 e8 0a             	sub    $0xa,%eax
  802fb2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802fb5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fb8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802fbb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fbe:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802fc2:	e9 1a 01 00 00       	jmp    8030e1 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802fc7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fca:	83 c0 0a             	add    $0xa,%eax
  802fcd:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802fd0:	ff 75 ec             	pushl  -0x14(%ebp)
  802fd3:	e8 e8 fa ff ff       	call   802ac0 <get_block_size>
  802fd8:	83 c4 04             	add    $0x4,%esp
  802fdb:	33 45 f4             	xor    -0xc(%ebp),%eax
  802fde:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802fe1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fe4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802fe7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fea:	8a 40 01             	mov    0x1(%eax),%al
  802fed:	3c 01                	cmp    $0x1,%al
  802fef:	0f 85 f9 00 00 00    	jne    8030ee <free_block+0x148>
  802ff5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ff8:	8a 10                	mov    (%eax),%dl
  802ffa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ffd:	8a 00                	mov    (%eax),%al
  802fff:	38 c2                	cmp    %al,%dl
  803001:	0f 85 e7 00 00 00    	jne    8030ee <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  803007:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80300a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80300d:	73 06                	jae    803015 <free_block+0x6f>
  80300f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803012:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803015:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803019:	75 17                	jne    803032 <free_block+0x8c>
  80301b:	83 ec 04             	sub    $0x4,%esp
  80301e:	68 87 41 80 00       	push   $0x804187
  803023:	68 83 00 00 00       	push   $0x83
  803028:	68 6f 41 80 00       	push   $0x80416f
  80302d:	e8 5d d8 ff ff       	call   80088f <_panic>
  803032:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803035:	8b 40 02             	mov    0x2(%eax),%eax
  803038:	85 c0                	test   %eax,%eax
  80303a:	74 11                	je     80304d <free_block+0xa7>
  80303c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80303f:	8b 40 02             	mov    0x2(%eax),%eax
  803042:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803045:	8b 52 06             	mov    0x6(%edx),%edx
  803048:	89 50 06             	mov    %edx,0x6(%eax)
  80304b:	eb 19                	jmp    803066 <free_block+0xc0>
  80304d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803050:	8a 00                	mov    (%eax),%al
  803052:	0f b6 d0             	movzbl %al,%edx
  803055:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803058:	8b 40 06             	mov    0x6(%eax),%eax
  80305b:	c1 e2 04             	shl    $0x4,%edx
  80305e:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803064:	89 02                	mov    %eax,(%edx)
  803066:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803069:	8b 40 06             	mov    0x6(%eax),%eax
  80306c:	85 c0                	test   %eax,%eax
  80306e:	74 11                	je     803081 <free_block+0xdb>
  803070:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803073:	8b 40 06             	mov    0x6(%eax),%eax
  803076:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803079:	8b 52 02             	mov    0x2(%edx),%edx
  80307c:	89 50 02             	mov    %edx,0x2(%eax)
  80307f:	eb 19                	jmp    80309a <free_block+0xf4>
  803081:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803084:	8a 00                	mov    (%eax),%al
  803086:	0f b6 d0             	movzbl %al,%edx
  803089:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80308c:	8b 40 02             	mov    0x2(%eax),%eax
  80308f:	c1 e2 04             	shl    $0x4,%edx
  803092:	81 c2 60 50 80 00    	add    $0x805060,%edx
  803098:	89 02                	mov    %eax,(%edx)
  80309a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80309d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8030a4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030a7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030ae:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030b1:	8a 00                	mov    (%eax),%al
  8030b3:	0f b6 c0             	movzbl %al,%eax
  8030b6:	89 c2                	mov    %eax,%edx
  8030b8:	c1 e2 04             	shl    $0x4,%edx
  8030bb:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8030c1:	8b 12                	mov    (%edx),%edx
  8030c3:	4a                   	dec    %edx
  8030c4:	c1 e0 04             	shl    $0x4,%eax
  8030c7:	05 6c 50 80 00       	add    $0x80506c,%eax
  8030cc:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8030ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8030d4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030d7:	8a 00                	mov    (%eax),%al
  8030d9:	8d 50 01             	lea    0x1(%eax),%edx
  8030dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030df:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8030e1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030e4:	8a 00                	mov    (%eax),%al
  8030e6:	3c 0b                	cmp    $0xb,%al
  8030e8:	0f 86 d9 fe ff ff    	jbe    802fc7 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8030ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030f1:	8a 00                	mov    (%eax),%al
  8030f3:	3c 0b                	cmp    $0xb,%al
  8030f5:	76 1c                	jbe    803113 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8030f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030fa:	83 c0 0a             	add    $0xa,%eax
  8030fd:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803100:	83 ec 0c             	sub    $0xc,%esp
  803103:	ff 75 e0             	pushl  -0x20(%ebp)
  803106:	e8 19 ed ff ff       	call   801e24 <delete_buddy_space>
  80310b:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80310e:	e9 af 00 00 00       	jmp    8031c2 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803113:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803117:	75 17                	jne    803130 <free_block+0x18a>
  803119:	83 ec 04             	sub    $0x4,%esp
  80311c:	68 4c 41 80 00       	push   $0x80414c
  803121:	68 8d 00 00 00       	push   $0x8d
  803126:	68 6f 41 80 00       	push   $0x80416f
  80312b:	e8 5f d7 ff ff       	call   80088f <_panic>
  803130:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803133:	8a 00                	mov    (%eax),%al
  803135:	0f b6 c0             	movzbl %al,%eax
  803138:	c1 e0 04             	shl    $0x4,%eax
  80313b:	05 60 50 80 00       	add    $0x805060,%eax
  803140:	8b 10                	mov    (%eax),%edx
  803142:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803145:	89 50 02             	mov    %edx,0x2(%eax)
  803148:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80314b:	8b 40 02             	mov    0x2(%eax),%eax
  80314e:	85 c0                	test   %eax,%eax
  803150:	74 1a                	je     80316c <free_block+0x1c6>
  803152:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803155:	8a 00                	mov    (%eax),%al
  803157:	0f b6 c0             	movzbl %al,%eax
  80315a:	c1 e0 04             	shl    $0x4,%eax
  80315d:	05 60 50 80 00       	add    $0x805060,%eax
  803162:	8b 00                	mov    (%eax),%eax
  803164:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803167:	89 50 06             	mov    %edx,0x6(%eax)
  80316a:	eb 16                	jmp    803182 <free_block+0x1dc>
  80316c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80316f:	8a 00                	mov    (%eax),%al
  803171:	0f b6 c0             	movzbl %al,%eax
  803174:	c1 e0 04             	shl    $0x4,%eax
  803177:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80317d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803180:	89 02                	mov    %eax,(%edx)
  803182:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803185:	8a 00                	mov    (%eax),%al
  803187:	0f b6 c0             	movzbl %al,%eax
  80318a:	c1 e0 04             	shl    $0x4,%eax
  80318d:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803193:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803196:	89 02                	mov    %eax,(%edx)
  803198:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80319b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8031a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031a5:	8a 00                	mov    (%eax),%al
  8031a7:	0f b6 c0             	movzbl %al,%eax
  8031aa:	89 c2                	mov    %eax,%edx
  8031ac:	c1 e2 04             	shl    $0x4,%edx
  8031af:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8031b5:	8b 12                	mov    (%edx),%edx
  8031b7:	42                   	inc    %edx
  8031b8:	c1 e0 04             	shl    $0x4,%eax
  8031bb:	05 6c 50 80 00       	add    $0x80506c,%eax
  8031c0:	89 10                	mov    %edx,(%eax)
}
  8031c2:	90                   	nop
  8031c3:	c9                   	leave  
  8031c4:	c3                   	ret    

008031c5 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8031c5:	55                   	push   %ebp
  8031c6:	89 e5                	mov    %esp,%ebp
  8031c8:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  8031cb:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8031cf:	75 13                	jne    8031e4 <realloc_block+0x1f>
  8031d1:	83 ec 0c             	sub    $0xc,%esp
  8031d4:	ff 75 0c             	pushl  0xc(%ebp)
  8031d7:	e8 14 f9 ff ff       	call   802af0 <alloc_block>
  8031dc:	83 c4 10             	add    $0x10,%esp
  8031df:	e9 a7 03 00 00       	jmp    80358b <realloc_block+0x3c6>
	if(newSize==0){
  8031e4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8031e8:	75 18                	jne    803202 <realloc_block+0x3d>
		free_block(va);
  8031ea:	83 ec 0c             	sub    $0xc,%esp
  8031ed:	ff 75 08             	pushl  0x8(%ebp)
  8031f0:	e8 b1 fd ff ff       	call   802fa6 <free_block>
  8031f5:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8031f8:	b8 00 00 00 00       	mov    $0x0,%eax
  8031fd:	e9 89 03 00 00       	jmp    80358b <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  803202:	8b 45 08             	mov    0x8(%ebp),%eax
  803205:	83 e8 0a             	sub    $0xa,%eax
  803208:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80320b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80320e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803211:	8b 45 0c             	mov    0xc(%ebp),%eax
  803214:	83 c0 0a             	add    $0xa,%eax
  803217:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  80321a:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803221:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803228:	eb 1e                	jmp    803248 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  80322a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80322d:	ba 01 00 00 00       	mov    $0x1,%edx
  803232:	88 c1                	mov    %al,%cl
  803234:	d3 e2                	shl    %cl,%edx
  803236:	89 d0                	mov    %edx,%eax
  803238:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80323b:	72 08                	jb     803245 <realloc_block+0x80>
			needed_level=i;
  80323d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803240:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803243:	eb 09                	jmp    80324e <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803245:	ff 45 f0             	incl   -0x10(%ebp)
  803248:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80324c:	7e dc                	jle    80322a <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  80324e:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803252:	75 0a                	jne    80325e <realloc_block+0x99>
  803254:	b8 00 00 00 00       	mov    $0x0,%eax
  803259:	e9 2d 03 00 00       	jmp    80358b <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  80325e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803261:	8a 00                	mov    (%eax),%al
  803263:	0f b6 c0             	movzbl %al,%eax
  803266:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803269:	0f 8c 0b 01 00 00    	jl     80337a <realloc_block+0x1b5>
		while(cur->level>needed_level){
  80326f:	e9 ed 00 00 00       	jmp    803361 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  803274:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803277:	8a 00                	mov    (%eax),%al
  803279:	0f b6 c0             	movzbl %al,%eax
  80327c:	48                   	dec    %eax
  80327d:	ba 01 00 00 00       	mov    $0x1,%edx
  803282:	88 c1                	mov    %al,%cl
  803284:	d3 e2                	shl    %cl,%edx
  803286:	89 d0                	mov    %edx,%eax
  803288:	33 45 e4             	xor    -0x1c(%ebp),%eax
  80328b:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  80328e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803291:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  803294:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803297:	8a 00                	mov    (%eax),%al
  803299:	8d 50 ff             	lea    -0x1(%eax),%edx
  80329c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80329f:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8032a1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032a4:	8a 10                	mov    (%eax),%dl
  8032a6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032a9:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8032ab:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032ae:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8032b2:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8032b6:	75 17                	jne    8032cf <realloc_block+0x10a>
  8032b8:	83 ec 04             	sub    $0x4,%esp
  8032bb:	68 4c 41 80 00       	push   $0x80414c
  8032c0:	68 b4 00 00 00       	push   $0xb4
  8032c5:	68 6f 41 80 00       	push   $0x80416f
  8032ca:	e8 c0 d5 ff ff       	call   80088f <_panic>
  8032cf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032d2:	8a 00                	mov    (%eax),%al
  8032d4:	0f b6 c0             	movzbl %al,%eax
  8032d7:	c1 e0 04             	shl    $0x4,%eax
  8032da:	05 60 50 80 00       	add    $0x805060,%eax
  8032df:	8b 10                	mov    (%eax),%edx
  8032e1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032e4:	89 50 02             	mov    %edx,0x2(%eax)
  8032e7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032ea:	8b 40 02             	mov    0x2(%eax),%eax
  8032ed:	85 c0                	test   %eax,%eax
  8032ef:	74 1a                	je     80330b <realloc_block+0x146>
  8032f1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032f4:	8a 00                	mov    (%eax),%al
  8032f6:	0f b6 c0             	movzbl %al,%eax
  8032f9:	c1 e0 04             	shl    $0x4,%eax
  8032fc:	05 60 50 80 00       	add    $0x805060,%eax
  803301:	8b 00                	mov    (%eax),%eax
  803303:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803306:	89 50 06             	mov    %edx,0x6(%eax)
  803309:	eb 16                	jmp    803321 <realloc_block+0x15c>
  80330b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80330e:	8a 00                	mov    (%eax),%al
  803310:	0f b6 c0             	movzbl %al,%eax
  803313:	c1 e0 04             	shl    $0x4,%eax
  803316:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80331c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80331f:	89 02                	mov    %eax,(%edx)
  803321:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803324:	8a 00                	mov    (%eax),%al
  803326:	0f b6 c0             	movzbl %al,%eax
  803329:	c1 e0 04             	shl    $0x4,%eax
  80332c:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803332:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803335:	89 02                	mov    %eax,(%edx)
  803337:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80333a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803341:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803344:	8a 00                	mov    (%eax),%al
  803346:	0f b6 c0             	movzbl %al,%eax
  803349:	89 c2                	mov    %eax,%edx
  80334b:	c1 e2 04             	shl    $0x4,%edx
  80334e:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803354:	8b 12                	mov    (%edx),%edx
  803356:	42                   	inc    %edx
  803357:	c1 e0 04             	shl    $0x4,%eax
  80335a:	05 6c 50 80 00       	add    $0x80506c,%eax
  80335f:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803361:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803364:	8a 00                	mov    (%eax),%al
  803366:	0f b6 c0             	movzbl %al,%eax
  803369:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80336c:	0f 8f 02 ff ff ff    	jg     803274 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  803372:	8b 45 08             	mov    0x8(%ebp),%eax
  803375:	e9 11 02 00 00       	jmp    80358b <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  80337a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80337d:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  803380:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803383:	8a 00                	mov    (%eax),%al
  803385:	0f b6 c0             	movzbl %al,%eax
  803388:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  80338b:	eb 42                	jmp    8033cf <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80338d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803390:	ba 01 00 00 00       	mov    $0x1,%edx
  803395:	88 c1                	mov    %al,%cl
  803397:	d3 e2                	shl    %cl,%edx
  803399:	89 d0                	mov    %edx,%eax
  80339b:	33 45 ec             	xor    -0x14(%ebp),%eax
  80339e:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8033a1:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8033a4:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8033a7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8033aa:	8a 40 01             	mov    0x1(%eax),%al
  8033ad:	3c 01                	cmp    $0x1,%al
  8033af:	75 26                	jne    8033d7 <realloc_block+0x212>
  8033b1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8033b4:	8a 00                	mov    (%eax),%al
  8033b6:	0f b6 c0             	movzbl %al,%eax
  8033b9:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8033bc:	75 19                	jne    8033d7 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  8033be:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8033c1:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8033c4:	73 06                	jae    8033cc <realloc_block+0x207>
  8033c6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8033c9:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8033cc:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  8033cf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033d2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8033d5:	7c b6                	jl     80338d <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  8033d7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033da:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8033dd:	0f 85 56 01 00 00    	jne    803539 <realloc_block+0x374>
		check_address=address;
  8033e3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8033e6:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  8033e9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033ec:	8a 00                	mov    (%eax),%al
  8033ee:	0f b6 c0             	movzbl %al,%eax
  8033f1:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  8033f4:	e9 e4 00 00 00       	jmp    8034dd <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8033f9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033fc:	ba 01 00 00 00       	mov    $0x1,%edx
  803401:	88 c1                	mov    %al,%cl
  803403:	d3 e2                	shl    %cl,%edx
  803405:	89 d0                	mov    %edx,%eax
  803407:	33 45 ec             	xor    -0x14(%ebp),%eax
  80340a:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80340d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803410:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803413:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803417:	75 17                	jne    803430 <realloc_block+0x26b>
  803419:	83 ec 04             	sub    $0x4,%esp
  80341c:	68 87 41 80 00       	push   $0x804187
  803421:	68 ca 00 00 00       	push   $0xca
  803426:	68 6f 41 80 00       	push   $0x80416f
  80342b:	e8 5f d4 ff ff       	call   80088f <_panic>
  803430:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803433:	8b 40 02             	mov    0x2(%eax),%eax
  803436:	85 c0                	test   %eax,%eax
  803438:	74 11                	je     80344b <realloc_block+0x286>
  80343a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80343d:	8b 40 02             	mov    0x2(%eax),%eax
  803440:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803443:	8b 52 06             	mov    0x6(%edx),%edx
  803446:	89 50 06             	mov    %edx,0x6(%eax)
  803449:	eb 19                	jmp    803464 <realloc_block+0x29f>
  80344b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80344e:	8a 00                	mov    (%eax),%al
  803450:	0f b6 d0             	movzbl %al,%edx
  803453:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803456:	8b 40 06             	mov    0x6(%eax),%eax
  803459:	c1 e2 04             	shl    $0x4,%edx
  80345c:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803462:	89 02                	mov    %eax,(%edx)
  803464:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803467:	8b 40 06             	mov    0x6(%eax),%eax
  80346a:	85 c0                	test   %eax,%eax
  80346c:	74 11                	je     80347f <realloc_block+0x2ba>
  80346e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803471:	8b 40 06             	mov    0x6(%eax),%eax
  803474:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803477:	8b 52 02             	mov    0x2(%edx),%edx
  80347a:	89 50 02             	mov    %edx,0x2(%eax)
  80347d:	eb 19                	jmp    803498 <realloc_block+0x2d3>
  80347f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803482:	8a 00                	mov    (%eax),%al
  803484:	0f b6 d0             	movzbl %al,%edx
  803487:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80348a:	8b 40 02             	mov    0x2(%eax),%eax
  80348d:	c1 e2 04             	shl    $0x4,%edx
  803490:	81 c2 60 50 80 00    	add    $0x805060,%edx
  803496:	89 02                	mov    %eax,(%edx)
  803498:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80349b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8034a2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034a5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8034ac:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034af:	8a 00                	mov    (%eax),%al
  8034b1:	0f b6 c0             	movzbl %al,%eax
  8034b4:	89 c2                	mov    %eax,%edx
  8034b6:	c1 e2 04             	shl    $0x4,%edx
  8034b9:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8034bf:	8b 12                	mov    (%edx),%edx
  8034c1:	4a                   	dec    %edx
  8034c2:	c1 e0 04             	shl    $0x4,%eax
  8034c5:	05 6c 50 80 00       	add    $0x80506c,%eax
  8034ca:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8034cc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8034cf:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8034d2:	73 06                	jae    8034da <realloc_block+0x315>
  8034d4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8034d7:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8034da:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  8034dd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034e0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8034e3:	0f 8c 10 ff ff ff    	jl     8033f9 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  8034e9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034ec:	83 c0 0a             	add    $0xa,%eax
  8034ef:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8034f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8034f5:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  8034f8:	74 23                	je     80351d <realloc_block+0x358>
  8034fa:	83 ec 0c             	sub    $0xc,%esp
  8034fd:	ff 75 08             	pushl  0x8(%ebp)
  803500:	e8 bb f5 ff ff       	call   802ac0 <get_block_size>
  803505:	83 c4 10             	add    $0x10,%esp
  803508:	83 e8 0a             	sub    $0xa,%eax
  80350b:	83 ec 04             	sub    $0x4,%esp
  80350e:	50                   	push   %eax
  80350f:	ff 75 08             	pushl  0x8(%ebp)
  803512:	ff 75 c0             	pushl  -0x40(%ebp)
  803515:	e8 2d e2 ff ff       	call   801747 <memmove>
  80351a:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  80351d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803520:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  803523:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803526:	88 c2                	mov    %al,%dl
  803528:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80352b:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  80352d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803530:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803534:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803537:	eb 52                	jmp    80358b <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  803539:	83 ec 0c             	sub    $0xc,%esp
  80353c:	ff 75 0c             	pushl  0xc(%ebp)
  80353f:	e8 ac f5 ff ff       	call   802af0 <alloc_block>
  803544:	83 c4 10             	add    $0x10,%esp
  803547:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  80354a:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  80354e:	74 36                	je     803586 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803550:	83 ec 0c             	sub    $0xc,%esp
  803553:	ff 75 08             	pushl  0x8(%ebp)
  803556:	e8 65 f5 ff ff       	call   802ac0 <get_block_size>
  80355b:	83 c4 10             	add    $0x10,%esp
  80355e:	83 e8 0a             	sub    $0xa,%eax
  803561:	83 ec 04             	sub    $0x4,%esp
  803564:	50                   	push   %eax
  803565:	ff 75 08             	pushl  0x8(%ebp)
  803568:	ff 75 b8             	pushl  -0x48(%ebp)
  80356b:	e8 5f e1 ff ff       	call   8016cf <memcpy>
  803570:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  803573:	83 ec 0c             	sub    $0xc,%esp
  803576:	ff 75 08             	pushl  0x8(%ebp)
  803579:	e8 28 fa ff ff       	call   802fa6 <free_block>
  80357e:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  803581:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803584:	eb 05                	jmp    80358b <realloc_block+0x3c6>
	}
	return NULL;
  803586:	b8 00 00 00 00       	mov    $0x0,%eax

}
  80358b:	c9                   	leave  
  80358c:	c3                   	ret    
  80358d:	66 90                	xchg   %ax,%ax
  80358f:	90                   	nop

00803590 <__udivdi3>:
  803590:	55                   	push   %ebp
  803591:	57                   	push   %edi
  803592:	56                   	push   %esi
  803593:	53                   	push   %ebx
  803594:	83 ec 1c             	sub    $0x1c,%esp
  803597:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80359b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80359f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8035a3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8035a7:	89 ca                	mov    %ecx,%edx
  8035a9:	89 f8                	mov    %edi,%eax
  8035ab:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8035af:	85 f6                	test   %esi,%esi
  8035b1:	75 2d                	jne    8035e0 <__udivdi3+0x50>
  8035b3:	39 cf                	cmp    %ecx,%edi
  8035b5:	77 65                	ja     80361c <__udivdi3+0x8c>
  8035b7:	89 fd                	mov    %edi,%ebp
  8035b9:	85 ff                	test   %edi,%edi
  8035bb:	75 0b                	jne    8035c8 <__udivdi3+0x38>
  8035bd:	b8 01 00 00 00       	mov    $0x1,%eax
  8035c2:	31 d2                	xor    %edx,%edx
  8035c4:	f7 f7                	div    %edi
  8035c6:	89 c5                	mov    %eax,%ebp
  8035c8:	31 d2                	xor    %edx,%edx
  8035ca:	89 c8                	mov    %ecx,%eax
  8035cc:	f7 f5                	div    %ebp
  8035ce:	89 c1                	mov    %eax,%ecx
  8035d0:	89 d8                	mov    %ebx,%eax
  8035d2:	f7 f5                	div    %ebp
  8035d4:	89 cf                	mov    %ecx,%edi
  8035d6:	89 fa                	mov    %edi,%edx
  8035d8:	83 c4 1c             	add    $0x1c,%esp
  8035db:	5b                   	pop    %ebx
  8035dc:	5e                   	pop    %esi
  8035dd:	5f                   	pop    %edi
  8035de:	5d                   	pop    %ebp
  8035df:	c3                   	ret    
  8035e0:	39 ce                	cmp    %ecx,%esi
  8035e2:	77 28                	ja     80360c <__udivdi3+0x7c>
  8035e4:	0f bd fe             	bsr    %esi,%edi
  8035e7:	83 f7 1f             	xor    $0x1f,%edi
  8035ea:	75 40                	jne    80362c <__udivdi3+0x9c>
  8035ec:	39 ce                	cmp    %ecx,%esi
  8035ee:	72 0a                	jb     8035fa <__udivdi3+0x6a>
  8035f0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8035f4:	0f 87 9e 00 00 00    	ja     803698 <__udivdi3+0x108>
  8035fa:	b8 01 00 00 00       	mov    $0x1,%eax
  8035ff:	89 fa                	mov    %edi,%edx
  803601:	83 c4 1c             	add    $0x1c,%esp
  803604:	5b                   	pop    %ebx
  803605:	5e                   	pop    %esi
  803606:	5f                   	pop    %edi
  803607:	5d                   	pop    %ebp
  803608:	c3                   	ret    
  803609:	8d 76 00             	lea    0x0(%esi),%esi
  80360c:	31 ff                	xor    %edi,%edi
  80360e:	31 c0                	xor    %eax,%eax
  803610:	89 fa                	mov    %edi,%edx
  803612:	83 c4 1c             	add    $0x1c,%esp
  803615:	5b                   	pop    %ebx
  803616:	5e                   	pop    %esi
  803617:	5f                   	pop    %edi
  803618:	5d                   	pop    %ebp
  803619:	c3                   	ret    
  80361a:	66 90                	xchg   %ax,%ax
  80361c:	89 d8                	mov    %ebx,%eax
  80361e:	f7 f7                	div    %edi
  803620:	31 ff                	xor    %edi,%edi
  803622:	89 fa                	mov    %edi,%edx
  803624:	83 c4 1c             	add    $0x1c,%esp
  803627:	5b                   	pop    %ebx
  803628:	5e                   	pop    %esi
  803629:	5f                   	pop    %edi
  80362a:	5d                   	pop    %ebp
  80362b:	c3                   	ret    
  80362c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803631:	89 eb                	mov    %ebp,%ebx
  803633:	29 fb                	sub    %edi,%ebx
  803635:	89 f9                	mov    %edi,%ecx
  803637:	d3 e6                	shl    %cl,%esi
  803639:	89 c5                	mov    %eax,%ebp
  80363b:	88 d9                	mov    %bl,%cl
  80363d:	d3 ed                	shr    %cl,%ebp
  80363f:	89 e9                	mov    %ebp,%ecx
  803641:	09 f1                	or     %esi,%ecx
  803643:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803647:	89 f9                	mov    %edi,%ecx
  803649:	d3 e0                	shl    %cl,%eax
  80364b:	89 c5                	mov    %eax,%ebp
  80364d:	89 d6                	mov    %edx,%esi
  80364f:	88 d9                	mov    %bl,%cl
  803651:	d3 ee                	shr    %cl,%esi
  803653:	89 f9                	mov    %edi,%ecx
  803655:	d3 e2                	shl    %cl,%edx
  803657:	8b 44 24 08          	mov    0x8(%esp),%eax
  80365b:	88 d9                	mov    %bl,%cl
  80365d:	d3 e8                	shr    %cl,%eax
  80365f:	09 c2                	or     %eax,%edx
  803661:	89 d0                	mov    %edx,%eax
  803663:	89 f2                	mov    %esi,%edx
  803665:	f7 74 24 0c          	divl   0xc(%esp)
  803669:	89 d6                	mov    %edx,%esi
  80366b:	89 c3                	mov    %eax,%ebx
  80366d:	f7 e5                	mul    %ebp
  80366f:	39 d6                	cmp    %edx,%esi
  803671:	72 19                	jb     80368c <__udivdi3+0xfc>
  803673:	74 0b                	je     803680 <__udivdi3+0xf0>
  803675:	89 d8                	mov    %ebx,%eax
  803677:	31 ff                	xor    %edi,%edi
  803679:	e9 58 ff ff ff       	jmp    8035d6 <__udivdi3+0x46>
  80367e:	66 90                	xchg   %ax,%ax
  803680:	8b 54 24 08          	mov    0x8(%esp),%edx
  803684:	89 f9                	mov    %edi,%ecx
  803686:	d3 e2                	shl    %cl,%edx
  803688:	39 c2                	cmp    %eax,%edx
  80368a:	73 e9                	jae    803675 <__udivdi3+0xe5>
  80368c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80368f:	31 ff                	xor    %edi,%edi
  803691:	e9 40 ff ff ff       	jmp    8035d6 <__udivdi3+0x46>
  803696:	66 90                	xchg   %ax,%ax
  803698:	31 c0                	xor    %eax,%eax
  80369a:	e9 37 ff ff ff       	jmp    8035d6 <__udivdi3+0x46>
  80369f:	90                   	nop

008036a0 <__umoddi3>:
  8036a0:	55                   	push   %ebp
  8036a1:	57                   	push   %edi
  8036a2:	56                   	push   %esi
  8036a3:	53                   	push   %ebx
  8036a4:	83 ec 1c             	sub    $0x1c,%esp
  8036a7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8036ab:	8b 74 24 34          	mov    0x34(%esp),%esi
  8036af:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8036b3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8036b7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8036bb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8036bf:	89 f3                	mov    %esi,%ebx
  8036c1:	89 fa                	mov    %edi,%edx
  8036c3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8036c7:	89 34 24             	mov    %esi,(%esp)
  8036ca:	85 c0                	test   %eax,%eax
  8036cc:	75 1a                	jne    8036e8 <__umoddi3+0x48>
  8036ce:	39 f7                	cmp    %esi,%edi
  8036d0:	0f 86 a2 00 00 00    	jbe    803778 <__umoddi3+0xd8>
  8036d6:	89 c8                	mov    %ecx,%eax
  8036d8:	89 f2                	mov    %esi,%edx
  8036da:	f7 f7                	div    %edi
  8036dc:	89 d0                	mov    %edx,%eax
  8036de:	31 d2                	xor    %edx,%edx
  8036e0:	83 c4 1c             	add    $0x1c,%esp
  8036e3:	5b                   	pop    %ebx
  8036e4:	5e                   	pop    %esi
  8036e5:	5f                   	pop    %edi
  8036e6:	5d                   	pop    %ebp
  8036e7:	c3                   	ret    
  8036e8:	39 f0                	cmp    %esi,%eax
  8036ea:	0f 87 ac 00 00 00    	ja     80379c <__umoddi3+0xfc>
  8036f0:	0f bd e8             	bsr    %eax,%ebp
  8036f3:	83 f5 1f             	xor    $0x1f,%ebp
  8036f6:	0f 84 ac 00 00 00    	je     8037a8 <__umoddi3+0x108>
  8036fc:	bf 20 00 00 00       	mov    $0x20,%edi
  803701:	29 ef                	sub    %ebp,%edi
  803703:	89 fe                	mov    %edi,%esi
  803705:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803709:	89 e9                	mov    %ebp,%ecx
  80370b:	d3 e0                	shl    %cl,%eax
  80370d:	89 d7                	mov    %edx,%edi
  80370f:	89 f1                	mov    %esi,%ecx
  803711:	d3 ef                	shr    %cl,%edi
  803713:	09 c7                	or     %eax,%edi
  803715:	89 e9                	mov    %ebp,%ecx
  803717:	d3 e2                	shl    %cl,%edx
  803719:	89 14 24             	mov    %edx,(%esp)
  80371c:	89 d8                	mov    %ebx,%eax
  80371e:	d3 e0                	shl    %cl,%eax
  803720:	89 c2                	mov    %eax,%edx
  803722:	8b 44 24 08          	mov    0x8(%esp),%eax
  803726:	d3 e0                	shl    %cl,%eax
  803728:	89 44 24 04          	mov    %eax,0x4(%esp)
  80372c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803730:	89 f1                	mov    %esi,%ecx
  803732:	d3 e8                	shr    %cl,%eax
  803734:	09 d0                	or     %edx,%eax
  803736:	d3 eb                	shr    %cl,%ebx
  803738:	89 da                	mov    %ebx,%edx
  80373a:	f7 f7                	div    %edi
  80373c:	89 d3                	mov    %edx,%ebx
  80373e:	f7 24 24             	mull   (%esp)
  803741:	89 c6                	mov    %eax,%esi
  803743:	89 d1                	mov    %edx,%ecx
  803745:	39 d3                	cmp    %edx,%ebx
  803747:	0f 82 87 00 00 00    	jb     8037d4 <__umoddi3+0x134>
  80374d:	0f 84 91 00 00 00    	je     8037e4 <__umoddi3+0x144>
  803753:	8b 54 24 04          	mov    0x4(%esp),%edx
  803757:	29 f2                	sub    %esi,%edx
  803759:	19 cb                	sbb    %ecx,%ebx
  80375b:	89 d8                	mov    %ebx,%eax
  80375d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803761:	d3 e0                	shl    %cl,%eax
  803763:	89 e9                	mov    %ebp,%ecx
  803765:	d3 ea                	shr    %cl,%edx
  803767:	09 d0                	or     %edx,%eax
  803769:	89 e9                	mov    %ebp,%ecx
  80376b:	d3 eb                	shr    %cl,%ebx
  80376d:	89 da                	mov    %ebx,%edx
  80376f:	83 c4 1c             	add    $0x1c,%esp
  803772:	5b                   	pop    %ebx
  803773:	5e                   	pop    %esi
  803774:	5f                   	pop    %edi
  803775:	5d                   	pop    %ebp
  803776:	c3                   	ret    
  803777:	90                   	nop
  803778:	89 fd                	mov    %edi,%ebp
  80377a:	85 ff                	test   %edi,%edi
  80377c:	75 0b                	jne    803789 <__umoddi3+0xe9>
  80377e:	b8 01 00 00 00       	mov    $0x1,%eax
  803783:	31 d2                	xor    %edx,%edx
  803785:	f7 f7                	div    %edi
  803787:	89 c5                	mov    %eax,%ebp
  803789:	89 f0                	mov    %esi,%eax
  80378b:	31 d2                	xor    %edx,%edx
  80378d:	f7 f5                	div    %ebp
  80378f:	89 c8                	mov    %ecx,%eax
  803791:	f7 f5                	div    %ebp
  803793:	89 d0                	mov    %edx,%eax
  803795:	e9 44 ff ff ff       	jmp    8036de <__umoddi3+0x3e>
  80379a:	66 90                	xchg   %ax,%ax
  80379c:	89 c8                	mov    %ecx,%eax
  80379e:	89 f2                	mov    %esi,%edx
  8037a0:	83 c4 1c             	add    $0x1c,%esp
  8037a3:	5b                   	pop    %ebx
  8037a4:	5e                   	pop    %esi
  8037a5:	5f                   	pop    %edi
  8037a6:	5d                   	pop    %ebp
  8037a7:	c3                   	ret    
  8037a8:	3b 04 24             	cmp    (%esp),%eax
  8037ab:	72 06                	jb     8037b3 <__umoddi3+0x113>
  8037ad:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8037b1:	77 0f                	ja     8037c2 <__umoddi3+0x122>
  8037b3:	89 f2                	mov    %esi,%edx
  8037b5:	29 f9                	sub    %edi,%ecx
  8037b7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8037bb:	89 14 24             	mov    %edx,(%esp)
  8037be:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8037c2:	8b 44 24 04          	mov    0x4(%esp),%eax
  8037c6:	8b 14 24             	mov    (%esp),%edx
  8037c9:	83 c4 1c             	add    $0x1c,%esp
  8037cc:	5b                   	pop    %ebx
  8037cd:	5e                   	pop    %esi
  8037ce:	5f                   	pop    %edi
  8037cf:	5d                   	pop    %ebp
  8037d0:	c3                   	ret    
  8037d1:	8d 76 00             	lea    0x0(%esi),%esi
  8037d4:	2b 04 24             	sub    (%esp),%eax
  8037d7:	19 fa                	sbb    %edi,%edx
  8037d9:	89 d1                	mov    %edx,%ecx
  8037db:	89 c6                	mov    %eax,%esi
  8037dd:	e9 71 ff ff ff       	jmp    803753 <__umoddi3+0xb3>
  8037e2:	66 90                	xchg   %ax,%ax
  8037e4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8037e8:	72 ea                	jb     8037d4 <__umoddi3+0x134>
  8037ea:	89 d9                	mov    %ebx,%ecx
  8037ec:	e9 62 ff ff ff       	jmp    803753 <__umoddi3+0xb3>
