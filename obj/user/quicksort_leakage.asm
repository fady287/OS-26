
obj/user/quicksort_leakage:     file format elf32-i386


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
  800031:	e8 ce 05 00 00       	call   800604 <libmain>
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
  800041:	e8 22 24 00 00       	call   802468 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 80 33 80 00       	push   $0x803380
  80004e:	e8 e0 0a 00 00       	call   800b33 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 82 33 80 00       	push   $0x803382
  80005e:	e8 d0 0a 00 00       	call   800b33 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 9b 33 80 00       	push   $0x80339b
  80006e:	e8 c0 0a 00 00       	call   800b33 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 82 33 80 00       	push   $0x803382
  80007e:	e8 b0 0a 00 00       	call   800b33 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 80 33 80 00       	push   $0x803380
  80008e:	e8 a0 0a 00 00       	call   800b33 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp

			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 b4 33 80 00       	push   $0x8033b4
  8000a5:	e8 62 11 00 00       	call   80120c <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			NumOfElements = strtol(Line, NULL, 10) ;
  8000ad:	83 ec 04             	sub    $0x4,%esp
  8000b0:	6a 0a                	push   $0xa
  8000b2:	6a 00                	push   $0x0
  8000b4:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  8000ba:	50                   	push   %eax
  8000bb:	e8 63 17 00 00       	call   801823 <strtol>
  8000c0:	83 c4 10             	add    $0x10,%esp
  8000c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cprintf("Chose the initialization method:\n") ;
  8000c6:	83 ec 0c             	sub    $0xc,%esp
  8000c9:	68 d4 33 80 00       	push   $0x8033d4
  8000ce:	e8 60 0a 00 00       	call   800b33 <cprintf>
  8000d3:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000d6:	83 ec 0c             	sub    $0xc,%esp
  8000d9:	68 f6 33 80 00       	push   $0x8033f6
  8000de:	e8 50 0a 00 00       	call   800b33 <cprintf>
  8000e3:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	68 04 34 80 00       	push   $0x803404
  8000ee:	e8 40 0a 00 00       	call   800b33 <cprintf>
  8000f3:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000f6:	83 ec 0c             	sub    $0xc,%esp
  8000f9:	68 13 34 80 00       	push   $0x803413
  8000fe:	e8 30 0a 00 00       	call   800b33 <cprintf>
  800103:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  800106:	83 ec 0c             	sub    $0xc,%esp
  800109:	68 23 34 80 00       	push   $0x803423
  80010e:	e8 20 0a 00 00       	call   800b33 <cprintf>
  800113:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  800116:	e8 c6 04 00 00       	call   8005e1 <getchar>
  80011b:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  80011e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800122:	83 ec 0c             	sub    $0xc,%esp
  800125:	50                   	push   %eax
  800126:	e8 97 04 00 00       	call   8005c2 <cputchar>
  80012b:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80012e:	83 ec 0c             	sub    $0xc,%esp
  800131:	6a 0a                	push   $0xa
  800133:	e8 8a 04 00 00       	call   8005c2 <cputchar>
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
  80014d:	e8 30 23 00 00       	call   802482 <sys_unlock_cons>

		Elements = malloc(sizeof(int) * NumOfElements) ;
  800152:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800155:	c1 e0 02             	shl    $0x2,%eax
  800158:	83 ec 0c             	sub    $0xc,%esp
  80015b:	50                   	push   %eax
  80015c:	e8 cc 1c 00 00       	call   801e2d <malloc>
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
  800183:	e8 f5 02 00 00       	call   80047d <InitializeAscending>
  800188:	83 c4 10             	add    $0x10,%esp
			break ;
  80018b:	eb 37                	jmp    8001c4 <_main+0x18c>
		case 'b':
			InitializeDescending(Elements, NumOfElements);
  80018d:	83 ec 08             	sub    $0x8,%esp
  800190:	ff 75 f0             	pushl  -0x10(%ebp)
  800193:	ff 75 ec             	pushl  -0x14(%ebp)
  800196:	e8 13 03 00 00       	call   8004ae <InitializeDescending>
  80019b:	83 c4 10             	add    $0x10,%esp
			break ;
  80019e:	eb 24                	jmp    8001c4 <_main+0x18c>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  8001a0:	83 ec 08             	sub    $0x8,%esp
  8001a3:	ff 75 f0             	pushl  -0x10(%ebp)
  8001a6:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a9:	e8 35 03 00 00       	call   8004e3 <InitializeSemiRandom>
  8001ae:	83 c4 10             	add    $0x10,%esp
			break ;
  8001b1:	eb 11                	jmp    8001c4 <_main+0x18c>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001b3:	83 ec 08             	sub    $0x8,%esp
  8001b6:	ff 75 f0             	pushl  -0x10(%ebp)
  8001b9:	ff 75 ec             	pushl  -0x14(%ebp)
  8001bc:	e8 22 03 00 00       	call   8004e3 <InitializeSemiRandom>
  8001c1:	83 c4 10             	add    $0x10,%esp
		}

		QuickSort(Elements, NumOfElements);
  8001c4:	83 ec 08             	sub    $0x8,%esp
  8001c7:	ff 75 f0             	pushl  -0x10(%ebp)
  8001ca:	ff 75 ec             	pushl  -0x14(%ebp)
  8001cd:	e8 f0 00 00 00       	call   8002c2 <QuickSort>
  8001d2:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001d5:	e8 8e 22 00 00       	call   802468 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001da:	83 ec 0c             	sub    $0xc,%esp
  8001dd:	68 2c 34 80 00       	push   $0x80342c
  8001e2:	e8 4c 09 00 00       	call   800b33 <cprintf>
  8001e7:	83 c4 10             	add    $0x10,%esp
			//		PrintElements(Elements, NumOfElements);
		}
		sys_unlock_cons();
  8001ea:	e8 93 22 00 00       	call   802482 <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001ef:	83 ec 08             	sub    $0x8,%esp
  8001f2:	ff 75 f0             	pushl  -0x10(%ebp)
  8001f5:	ff 75 ec             	pushl  -0x14(%ebp)
  8001f8:	e8 d6 01 00 00       	call   8003d3 <CheckSorted>
  8001fd:	83 c4 10             	add    $0x10,%esp
  800200:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  800203:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800207:	75 14                	jne    80021d <_main+0x1e5>
  800209:	83 ec 04             	sub    $0x4,%esp
  80020c:	68 60 34 80 00       	push   $0x803460
  800211:	6a 51                	push   $0x51
  800213:	68 82 34 80 00       	push   $0x803482
  800218:	e8 48 06 00 00       	call   800865 <_panic>
		else
		{
			sys_lock_cons();
  80021d:	e8 46 22 00 00       	call   802468 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800222:	83 ec 0c             	sub    $0xc,%esp
  800225:	68 9c 34 80 00       	push   $0x80349c
  80022a:	e8 04 09 00 00       	call   800b33 <cprintf>
  80022f:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800232:	83 ec 0c             	sub    $0xc,%esp
  800235:	68 d0 34 80 00       	push   $0x8034d0
  80023a:	e8 f4 08 00 00       	call   800b33 <cprintf>
  80023f:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 04 35 80 00       	push   $0x803504
  80024a:	e8 e4 08 00 00       	call   800b33 <cprintf>
  80024f:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800252:	e8 2b 22 00 00       	call   802482 <sys_unlock_cons>
		}

		sys_lock_cons();
  800257:	e8 0c 22 00 00       	call   802468 <sys_lock_cons>
		{
			Chose = 0 ;
  80025c:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800260:	eb 42                	jmp    8002a4 <_main+0x26c>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800262:	83 ec 0c             	sub    $0xc,%esp
  800265:	68 36 35 80 00       	push   $0x803536
  80026a:	e8 c4 08 00 00       	call   800b33 <cprintf>
  80026f:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  800272:	e8 6a 03 00 00       	call   8005e1 <getchar>
  800277:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  80027a:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80027e:	83 ec 0c             	sub    $0xc,%esp
  800281:	50                   	push   %eax
  800282:	e8 3b 03 00 00       	call   8005c2 <cputchar>
  800287:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80028a:	83 ec 0c             	sub    $0xc,%esp
  80028d:	6a 0a                	push   $0xa
  80028f:	e8 2e 03 00 00       	call   8005c2 <cputchar>
  800294:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800297:	83 ec 0c             	sub    $0xc,%esp
  80029a:	6a 0a                	push   $0xa
  80029c:	e8 21 03 00 00       	call   8005c2 <cputchar>
  8002a1:	83 c4 10             	add    $0x10,%esp
		}

		sys_lock_cons();
		{
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  8002a4:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002a8:	74 06                	je     8002b0 <_main+0x278>
  8002aa:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  8002ae:	75 b2                	jne    800262 <_main+0x22a>
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		}
		sys_unlock_cons();
  8002b0:	e8 cd 21 00 00       	call   802482 <sys_unlock_cons>

	} while (Chose == 'y');
  8002b5:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002b9:	0f 84 82 fd ff ff    	je     800041 <_main+0x9>

}
  8002bf:	90                   	nop
  8002c0:	c9                   	leave  
  8002c1:	c3                   	ret    

008002c2 <QuickSort>:

///Quick sort
void QuickSort(int *Elements, int NumOfElements)
{
  8002c2:	55                   	push   %ebp
  8002c3:	89 e5                	mov    %esp,%ebp
  8002c5:	83 ec 08             	sub    $0x8,%esp
	QSort(Elements, NumOfElements, 0, NumOfElements-1) ;
  8002c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002cb:	48                   	dec    %eax
  8002cc:	50                   	push   %eax
  8002cd:	6a 00                	push   $0x0
  8002cf:	ff 75 0c             	pushl  0xc(%ebp)
  8002d2:	ff 75 08             	pushl  0x8(%ebp)
  8002d5:	e8 06 00 00 00       	call   8002e0 <QSort>
  8002da:	83 c4 10             	add    $0x10,%esp
}
  8002dd:	90                   	nop
  8002de:	c9                   	leave  
  8002df:	c3                   	ret    

008002e0 <QSort>:


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
  8002e0:	55                   	push   %ebp
  8002e1:	89 e5                	mov    %esp,%ebp
  8002e3:	83 ec 18             	sub    $0x18,%esp
	if (startIndex >= finalIndex) return;
  8002e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8002e9:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002ec:	0f 8d de 00 00 00    	jge    8003d0 <QSort+0xf0>

	int i = startIndex+1, j = finalIndex;
  8002f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8002f5:	40                   	inc    %eax
  8002f6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8002f9:	8b 45 14             	mov    0x14(%ebp),%eax
  8002fc:	89 45 f0             	mov    %eax,-0x10(%ebp)

	while (i <= j)
  8002ff:	e9 80 00 00 00       	jmp    800384 <QSort+0xa4>
	{
		while (i <= finalIndex && Elements[startIndex] >= Elements[i]) i++;
  800304:	ff 45 f4             	incl   -0xc(%ebp)
  800307:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80030a:	3b 45 14             	cmp    0x14(%ebp),%eax
  80030d:	7f 2b                	jg     80033a <QSort+0x5a>
  80030f:	8b 45 10             	mov    0x10(%ebp),%eax
  800312:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800319:	8b 45 08             	mov    0x8(%ebp),%eax
  80031c:	01 d0                	add    %edx,%eax
  80031e:	8b 10                	mov    (%eax),%edx
  800320:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800323:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80032a:	8b 45 08             	mov    0x8(%ebp),%eax
  80032d:	01 c8                	add    %ecx,%eax
  80032f:	8b 00                	mov    (%eax),%eax
  800331:	39 c2                	cmp    %eax,%edx
  800333:	7d cf                	jge    800304 <QSort+0x24>
		while (j > startIndex && Elements[startIndex] <= Elements[j]) j--;
  800335:	eb 03                	jmp    80033a <QSort+0x5a>
  800337:	ff 4d f0             	decl   -0x10(%ebp)
  80033a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80033d:	3b 45 10             	cmp    0x10(%ebp),%eax
  800340:	7e 26                	jle    800368 <QSort+0x88>
  800342:	8b 45 10             	mov    0x10(%ebp),%eax
  800345:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80034c:	8b 45 08             	mov    0x8(%ebp),%eax
  80034f:	01 d0                	add    %edx,%eax
  800351:	8b 10                	mov    (%eax),%edx
  800353:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800356:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80035d:	8b 45 08             	mov    0x8(%ebp),%eax
  800360:	01 c8                	add    %ecx,%eax
  800362:	8b 00                	mov    (%eax),%eax
  800364:	39 c2                	cmp    %eax,%edx
  800366:	7e cf                	jle    800337 <QSort+0x57>

		if (i <= j)
  800368:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80036b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80036e:	7f 14                	jg     800384 <QSort+0xa4>
		{
			Swap(Elements, i, j);
  800370:	83 ec 04             	sub    $0x4,%esp
  800373:	ff 75 f0             	pushl  -0x10(%ebp)
  800376:	ff 75 f4             	pushl  -0xc(%ebp)
  800379:	ff 75 08             	pushl  0x8(%ebp)
  80037c:	e8 a9 00 00 00       	call   80042a <Swap>
  800381:	83 c4 10             	add    $0x10,%esp
{
	if (startIndex >= finalIndex) return;

	int i = startIndex+1, j = finalIndex;

	while (i <= j)
  800384:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800387:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80038a:	0f 8e 77 ff ff ff    	jle    800307 <QSort+0x27>
		{
			Swap(Elements, i, j);
		}
	}

	Swap( Elements, startIndex, j);
  800390:	83 ec 04             	sub    $0x4,%esp
  800393:	ff 75 f0             	pushl  -0x10(%ebp)
  800396:	ff 75 10             	pushl  0x10(%ebp)
  800399:	ff 75 08             	pushl  0x8(%ebp)
  80039c:	e8 89 00 00 00       	call   80042a <Swap>
  8003a1:	83 c4 10             	add    $0x10,%esp

	QSort(Elements, NumOfElements, startIndex, j - 1);
  8003a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8003a7:	48                   	dec    %eax
  8003a8:	50                   	push   %eax
  8003a9:	ff 75 10             	pushl  0x10(%ebp)
  8003ac:	ff 75 0c             	pushl  0xc(%ebp)
  8003af:	ff 75 08             	pushl  0x8(%ebp)
  8003b2:	e8 29 ff ff ff       	call   8002e0 <QSort>
  8003b7:	83 c4 10             	add    $0x10,%esp
	QSort(Elements, NumOfElements, i, finalIndex);
  8003ba:	ff 75 14             	pushl  0x14(%ebp)
  8003bd:	ff 75 f4             	pushl  -0xc(%ebp)
  8003c0:	ff 75 0c             	pushl  0xc(%ebp)
  8003c3:	ff 75 08             	pushl  0x8(%ebp)
  8003c6:	e8 15 ff ff ff       	call   8002e0 <QSort>
  8003cb:	83 c4 10             	add    $0x10,%esp
  8003ce:	eb 01                	jmp    8003d1 <QSort+0xf1>
}


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
	if (startIndex >= finalIndex) return;
  8003d0:	90                   	nop
	QSort(Elements, NumOfElements, startIndex, j - 1);
	QSort(Elements, NumOfElements, i, finalIndex);

	//cprintf("qs,after sorting: start = %d, end = %d\n", startIndex, finalIndex);

}
  8003d1:	c9                   	leave  
  8003d2:	c3                   	ret    

008003d3 <CheckSorted>:

uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8003d3:	55                   	push   %ebp
  8003d4:	89 e5                	mov    %esp,%ebp
  8003d6:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8003d9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003e0:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8003e7:	eb 33                	jmp    80041c <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8003e9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003ec:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8003f6:	01 d0                	add    %edx,%eax
  8003f8:	8b 10                	mov    (%eax),%edx
  8003fa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003fd:	40                   	inc    %eax
  8003fe:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800405:	8b 45 08             	mov    0x8(%ebp),%eax
  800408:	01 c8                	add    %ecx,%eax
  80040a:	8b 00                	mov    (%eax),%eax
  80040c:	39 c2                	cmp    %eax,%edx
  80040e:	7e 09                	jle    800419 <CheckSorted+0x46>
		{
			Sorted = 0 ;
  800410:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  800417:	eb 0c                	jmp    800425 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  800419:	ff 45 f8             	incl   -0x8(%ebp)
  80041c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80041f:	48                   	dec    %eax
  800420:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800423:	7f c4                	jg     8003e9 <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800425:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800428:	c9                   	leave  
  800429:	c3                   	ret    

0080042a <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  80042a:	55                   	push   %ebp
  80042b:	89 e5                	mov    %esp,%ebp
  80042d:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800430:	8b 45 0c             	mov    0xc(%ebp),%eax
  800433:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80043a:	8b 45 08             	mov    0x8(%ebp),%eax
  80043d:	01 d0                	add    %edx,%eax
  80043f:	8b 00                	mov    (%eax),%eax
  800441:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800444:	8b 45 0c             	mov    0xc(%ebp),%eax
  800447:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80044e:	8b 45 08             	mov    0x8(%ebp),%eax
  800451:	01 c2                	add    %eax,%edx
  800453:	8b 45 10             	mov    0x10(%ebp),%eax
  800456:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80045d:	8b 45 08             	mov    0x8(%ebp),%eax
  800460:	01 c8                	add    %ecx,%eax
  800462:	8b 00                	mov    (%eax),%eax
  800464:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800466:	8b 45 10             	mov    0x10(%ebp),%eax
  800469:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800470:	8b 45 08             	mov    0x8(%ebp),%eax
  800473:	01 c2                	add    %eax,%edx
  800475:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800478:	89 02                	mov    %eax,(%edx)
}
  80047a:	90                   	nop
  80047b:	c9                   	leave  
  80047c:	c3                   	ret    

0080047d <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  80047d:	55                   	push   %ebp
  80047e:	89 e5                	mov    %esp,%ebp
  800480:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800483:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80048a:	eb 17                	jmp    8004a3 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  80048c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80048f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800496:	8b 45 08             	mov    0x8(%ebp),%eax
  800499:	01 c2                	add    %eax,%edx
  80049b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80049e:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004a0:	ff 45 fc             	incl   -0x4(%ebp)
  8004a3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004a6:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004a9:	7c e1                	jl     80048c <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  8004ab:	90                   	nop
  8004ac:	c9                   	leave  
  8004ad:	c3                   	ret    

008004ae <InitializeDescending>:

void InitializeDescending(int *Elements, int NumOfElements)
{
  8004ae:	55                   	push   %ebp
  8004af:	89 e5                	mov    %esp,%ebp
  8004b1:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004b4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8004bb:	eb 1b                	jmp    8004d8 <InitializeDescending+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8004bd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004c0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ca:	01 c2                	add    %eax,%edx
  8004cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004cf:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8004d2:	48                   	dec    %eax
  8004d3:	89 02                	mov    %eax,(%edx)
}

void InitializeDescending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8004d5:	ff 45 fc             	incl   -0x4(%ebp)
  8004d8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004db:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004de:	7c dd                	jl     8004bd <InitializeDescending+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8004e0:	90                   	nop
  8004e1:	c9                   	leave  
  8004e2:	c3                   	ret    

008004e3 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8004e3:	55                   	push   %ebp
  8004e4:	89 e5                	mov    %esp,%ebp
  8004e6:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8004e9:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004ec:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8004f1:	f7 e9                	imul   %ecx
  8004f3:	c1 f9 1f             	sar    $0x1f,%ecx
  8004f6:	89 d0                	mov    %edx,%eax
  8004f8:	29 c8                	sub    %ecx,%eax
  8004fa:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8004fd:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  800501:	75 07                	jne    80050a <InitializeSemiRandom+0x27>
			Repetition = 3;
  800503:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  80050a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800511:	eb 1e                	jmp    800531 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  800513:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800516:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80051d:	8b 45 08             	mov    0x8(%ebp),%eax
  800520:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800523:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800526:	99                   	cltd   
  800527:	f7 7d f8             	idivl  -0x8(%ebp)
  80052a:	89 d0                	mov    %edx,%eax
  80052c:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  80052e:	ff 45 fc             	incl   -0x4(%ebp)
  800531:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800534:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800537:	7c da                	jl     800513 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  800539:	90                   	nop
  80053a:	c9                   	leave  
  80053b:	c3                   	ret    

0080053c <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  80053c:	55                   	push   %ebp
  80053d:	89 e5                	mov    %esp,%ebp
  80053f:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800542:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800549:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800550:	eb 42                	jmp    800594 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800552:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800555:	99                   	cltd   
  800556:	f7 7d f0             	idivl  -0x10(%ebp)
  800559:	89 d0                	mov    %edx,%eax
  80055b:	85 c0                	test   %eax,%eax
  80055d:	75 10                	jne    80056f <PrintElements+0x33>
			cprintf("\n");
  80055f:	83 ec 0c             	sub    $0xc,%esp
  800562:	68 80 33 80 00       	push   $0x803380
  800567:	e8 c7 05 00 00       	call   800b33 <cprintf>
  80056c:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  80056f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800572:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800579:	8b 45 08             	mov    0x8(%ebp),%eax
  80057c:	01 d0                	add    %edx,%eax
  80057e:	8b 00                	mov    (%eax),%eax
  800580:	83 ec 08             	sub    $0x8,%esp
  800583:	50                   	push   %eax
  800584:	68 54 35 80 00       	push   $0x803554
  800589:	e8 a5 05 00 00       	call   800b33 <cprintf>
  80058e:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800591:	ff 45 f4             	incl   -0xc(%ebp)
  800594:	8b 45 0c             	mov    0xc(%ebp),%eax
  800597:	48                   	dec    %eax
  800598:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80059b:	7f b5                	jg     800552 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  80059d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005a0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005aa:	01 d0                	add    %edx,%eax
  8005ac:	8b 00                	mov    (%eax),%eax
  8005ae:	83 ec 08             	sub    $0x8,%esp
  8005b1:	50                   	push   %eax
  8005b2:	68 59 35 80 00       	push   $0x803559
  8005b7:	e8 77 05 00 00       	call   800b33 <cprintf>
  8005bc:	83 c4 10             	add    $0x10,%esp

}
  8005bf:	90                   	nop
  8005c0:	c9                   	leave  
  8005c1:	c3                   	ret    

008005c2 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8005c2:	55                   	push   %ebp
  8005c3:	89 e5                	mov    %esp,%ebp
  8005c5:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8005c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8005cb:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8005ce:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8005d2:	83 ec 0c             	sub    $0xc,%esp
  8005d5:	50                   	push   %eax
  8005d6:	e8 d5 1f 00 00       	call   8025b0 <sys_cputc>
  8005db:	83 c4 10             	add    $0x10,%esp
}
  8005de:	90                   	nop
  8005df:	c9                   	leave  
  8005e0:	c3                   	ret    

008005e1 <getchar>:


int
getchar(void)
{
  8005e1:	55                   	push   %ebp
  8005e2:	89 e5                	mov    %esp,%ebp
  8005e4:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8005e7:	e8 63 1e 00 00       	call   80244f <sys_cgetc>
  8005ec:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8005ef:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8005f3:	74 f2                	je     8005e7 <getchar+0x6>
	return c;
  8005f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8005f8:	c9                   	leave  
  8005f9:	c3                   	ret    

008005fa <iscons>:

int iscons(int fdnum)
{
  8005fa:	55                   	push   %ebp
  8005fb:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  8005fd:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800602:	5d                   	pop    %ebp
  800603:	c3                   	ret    

00800604 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800604:	55                   	push   %ebp
  800605:	89 e5                	mov    %esp,%ebp
  800607:	57                   	push   %edi
  800608:	56                   	push   %esi
  800609:	53                   	push   %ebx
  80060a:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800610:	e8 cb 20 00 00       	call   8026e0 <sys_getenvindex>
  800615:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800618:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80061b:	89 d0                	mov    %edx,%eax
  80061d:	c1 e0 03             	shl    $0x3,%eax
  800620:	01 d0                	add    %edx,%eax
  800622:	c1 e0 07             	shl    $0x7,%eax
  800625:	01 d0                	add    %edx,%eax
  800627:	c1 e0 02             	shl    $0x2,%eax
  80062a:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80062f:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800634:	a1 24 40 80 00       	mov    0x804024,%eax
  800639:	8a 40 18             	mov    0x18(%eax),%al
  80063c:	84 c0                	test   %al,%al
  80063e:	74 0d                	je     80064d <libmain+0x49>
		binaryname = myEnv->prog_name;
  800640:	a1 24 40 80 00       	mov    0x804024,%eax
  800645:	83 c0 18             	add    $0x18,%eax
  800648:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80064d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800651:	7e 0a                	jle    80065d <libmain+0x59>
		binaryname = argv[0];
  800653:	8b 45 0c             	mov    0xc(%ebp),%eax
  800656:	8b 00                	mov    (%eax),%eax
  800658:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  80065d:	83 ec 08             	sub    $0x8,%esp
  800660:	ff 75 0c             	pushl  0xc(%ebp)
  800663:	ff 75 08             	pushl  0x8(%ebp)
  800666:	e8 cd f9 ff ff       	call   800038 <_main>
  80066b:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80066e:	a1 00 40 80 00       	mov    0x804000,%eax
  800673:	85 c0                	test   %eax,%eax
  800675:	0f 84 b8 01 00 00    	je     800833 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80067b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800681:	bb 9c 36 80 00       	mov    $0x80369c,%ebx
  800686:	ba 0e 00 00 00       	mov    $0xe,%edx
  80068b:	89 c7                	mov    %eax,%edi
  80068d:	89 de                	mov    %ebx,%esi
  80068f:	89 d1                	mov    %edx,%ecx
  800691:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800693:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800699:	b9 56 00 00 00       	mov    $0x56,%ecx
  80069e:	b0 00                	mov    $0x0,%al
  8006a0:	89 d7                	mov    %edx,%edi
  8006a2:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8006a4:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8006ab:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8006ae:	83 ec 08             	sub    $0x8,%esp
  8006b1:	50                   	push   %eax
  8006b2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8006b8:	50                   	push   %eax
  8006b9:	e8 22 22 00 00       	call   8028e0 <sys_utilities>
  8006be:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006c1:	e8 a2 1d 00 00       	call   802468 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006c6:	83 ec 0c             	sub    $0xc,%esp
  8006c9:	68 78 35 80 00       	push   $0x803578
  8006ce:	e8 60 04 00 00       	call   800b33 <cprintf>
  8006d3:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006d6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006d9:	85 c0                	test   %eax,%eax
  8006db:	74 58                	je     800735 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006dd:	e8 1c 22 00 00       	call   8028fe <sys_get_optimal_num_faults>
  8006e2:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006e5:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006eb:	bb 00 37 80 00       	mov    $0x803700,%ebx
  8006f0:	ba 11 00 00 00       	mov    $0x11,%edx
  8006f5:	89 c7                	mov    %eax,%edi
  8006f7:	89 de                	mov    %ebx,%esi
  8006f9:	89 d1                	mov    %edx,%ecx
  8006fb:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8006fd:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800700:	b9 53 00 00 00       	mov    $0x53,%ecx
  800705:	b0 00                	mov    $0x0,%al
  800707:	89 d7                	mov    %edx,%edi
  800709:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80070b:	83 ec 08             	sub    $0x8,%esp
  80070e:	ff 75 dc             	pushl  -0x24(%ebp)
  800711:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800717:	50                   	push   %eax
  800718:	e8 c3 21 00 00       	call   8028e0 <sys_utilities>
  80071d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800720:	83 ec 08             	sub    $0x8,%esp
  800723:	ff 75 dc             	pushl  -0x24(%ebp)
  800726:	68 a0 35 80 00       	push   $0x8035a0
  80072b:	e8 03 04 00 00       	call   800b33 <cprintf>
  800730:	83 c4 10             	add    $0x10,%esp
  800733:	eb 59                	jmp    80078e <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800735:	a1 24 40 80 00       	mov    0x804024,%eax
  80073a:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800740:	a1 24 40 80 00       	mov    0x804024,%eax
  800745:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80074b:	83 ec 04             	sub    $0x4,%esp
  80074e:	52                   	push   %edx
  80074f:	50                   	push   %eax
  800750:	68 c4 35 80 00       	push   $0x8035c4
  800755:	e8 d9 03 00 00       	call   800b33 <cprintf>
  80075a:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80075d:	a1 24 40 80 00       	mov    0x804024,%eax
  800762:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800768:	a1 24 40 80 00       	mov    0x804024,%eax
  80076d:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800773:	a1 24 40 80 00       	mov    0x804024,%eax
  800778:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80077e:	51                   	push   %ecx
  80077f:	52                   	push   %edx
  800780:	50                   	push   %eax
  800781:	68 ec 35 80 00       	push   $0x8035ec
  800786:	e8 a8 03 00 00       	call   800b33 <cprintf>
  80078b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80078e:	a1 24 40 80 00       	mov    0x804024,%eax
  800793:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800799:	83 ec 08             	sub    $0x8,%esp
  80079c:	50                   	push   %eax
  80079d:	68 44 36 80 00       	push   $0x803644
  8007a2:	e8 8c 03 00 00       	call   800b33 <cprintf>
  8007a7:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8007aa:	83 ec 0c             	sub    $0xc,%esp
  8007ad:	68 58 36 80 00       	push   $0x803658
  8007b2:	e8 7c 03 00 00       	call   800b33 <cprintf>
  8007b7:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007ba:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8007c1:	eb 29                	jmp    8007ec <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8007c3:	a1 24 40 80 00       	mov    0x804024,%eax
  8007c8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007cb:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007d1:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8007d5:	83 ec 04             	sub    $0x4,%esp
  8007d8:	50                   	push   %eax
  8007d9:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007dc:	68 6f 36 80 00       	push   $0x80366f
  8007e1:	e8 4d 03 00 00       	call   800b33 <cprintf>
  8007e6:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007e9:	ff 45 e4             	incl   -0x1c(%ebp)
  8007ec:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007f0:	7e d1                	jle    8007c3 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007f2:	83 ec 0c             	sub    $0xc,%esp
  8007f5:	68 7e 36 80 00       	push   $0x80367e
  8007fa:	e8 34 03 00 00       	call   800b33 <cprintf>
  8007ff:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800802:	a1 24 40 80 00       	mov    0x804024,%eax
  800807:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80080d:	83 ec 08             	sub    $0x8,%esp
  800810:	50                   	push   %eax
  800811:	68 82 36 80 00       	push   $0x803682
  800816:	e8 18 03 00 00       	call   800b33 <cprintf>
  80081b:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80081e:	83 ec 0c             	sub    $0xc,%esp
  800821:	68 78 35 80 00       	push   $0x803578
  800826:	e8 08 03 00 00       	call   800b33 <cprintf>
  80082b:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80082e:	e8 4f 1c 00 00       	call   802482 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800833:	e8 1f 00 00 00       	call   800857 <exit>
}
  800838:	90                   	nop
  800839:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80083c:	5b                   	pop    %ebx
  80083d:	5e                   	pop    %esi
  80083e:	5f                   	pop    %edi
  80083f:	5d                   	pop    %ebp
  800840:	c3                   	ret    

00800841 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800841:	55                   	push   %ebp
  800842:	89 e5                	mov    %esp,%ebp
  800844:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800847:	83 ec 0c             	sub    $0xc,%esp
  80084a:	6a 00                	push   $0x0
  80084c:	e8 5b 1e 00 00       	call   8026ac <sys_destroy_env>
  800851:	83 c4 10             	add    $0x10,%esp
}
  800854:	90                   	nop
  800855:	c9                   	leave  
  800856:	c3                   	ret    

00800857 <exit>:

void
exit(void)
{
  800857:	55                   	push   %ebp
  800858:	89 e5                	mov    %esp,%ebp
  80085a:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80085d:	e8 b0 1e 00 00       	call   802712 <sys_exit_env>
}
  800862:	90                   	nop
  800863:	c9                   	leave  
  800864:	c3                   	ret    

00800865 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800865:	55                   	push   %ebp
  800866:	89 e5                	mov    %esp,%ebp
  800868:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80086b:	8d 45 10             	lea    0x10(%ebp),%eax
  80086e:	83 c0 04             	add    $0x4,%eax
  800871:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800874:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800879:	85 c0                	test   %eax,%eax
  80087b:	74 16                	je     800893 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80087d:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800882:	83 ec 08             	sub    $0x8,%esp
  800885:	50                   	push   %eax
  800886:	68 64 37 80 00       	push   $0x803764
  80088b:	e8 a3 02 00 00       	call   800b33 <cprintf>
  800890:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800893:	a1 04 40 80 00       	mov    0x804004,%eax
  800898:	83 ec 0c             	sub    $0xc,%esp
  80089b:	ff 75 0c             	pushl  0xc(%ebp)
  80089e:	ff 75 08             	pushl  0x8(%ebp)
  8008a1:	50                   	push   %eax
  8008a2:	68 6c 37 80 00       	push   $0x80376c
  8008a7:	6a 74                	push   $0x74
  8008a9:	e8 b2 02 00 00       	call   800b60 <cprintf_colored>
  8008ae:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8008b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8008b4:	83 ec 08             	sub    $0x8,%esp
  8008b7:	ff 75 f4             	pushl  -0xc(%ebp)
  8008ba:	50                   	push   %eax
  8008bb:	e8 04 02 00 00       	call   800ac4 <vcprintf>
  8008c0:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008c3:	83 ec 08             	sub    $0x8,%esp
  8008c6:	6a 00                	push   $0x0
  8008c8:	68 94 37 80 00       	push   $0x803794
  8008cd:	e8 f2 01 00 00       	call   800ac4 <vcprintf>
  8008d2:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008d5:	e8 7d ff ff ff       	call   800857 <exit>

	// should not return here
	while (1) ;
  8008da:	eb fe                	jmp    8008da <_panic+0x75>

008008dc <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008dc:	55                   	push   %ebp
  8008dd:	89 e5                	mov    %esp,%ebp
  8008df:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008e2:	a1 24 40 80 00       	mov    0x804024,%eax
  8008e7:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8008ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008f0:	39 c2                	cmp    %eax,%edx
  8008f2:	74 14                	je     800908 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8008f4:	83 ec 04             	sub    $0x4,%esp
  8008f7:	68 98 37 80 00       	push   $0x803798
  8008fc:	6a 26                	push   $0x26
  8008fe:	68 e4 37 80 00       	push   $0x8037e4
  800903:	e8 5d ff ff ff       	call   800865 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800908:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80090f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800916:	e9 c5 00 00 00       	jmp    8009e0 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  80091b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80091e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800925:	8b 45 08             	mov    0x8(%ebp),%eax
  800928:	01 d0                	add    %edx,%eax
  80092a:	8b 00                	mov    (%eax),%eax
  80092c:	85 c0                	test   %eax,%eax
  80092e:	75 08                	jne    800938 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800930:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800933:	e9 a5 00 00 00       	jmp    8009dd <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800938:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80093f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800946:	eb 69                	jmp    8009b1 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800948:	a1 24 40 80 00       	mov    0x804024,%eax
  80094d:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800953:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800956:	89 d0                	mov    %edx,%eax
  800958:	01 c0                	add    %eax,%eax
  80095a:	01 d0                	add    %edx,%eax
  80095c:	c1 e0 03             	shl    $0x3,%eax
  80095f:	01 c8                	add    %ecx,%eax
  800961:	8a 40 04             	mov    0x4(%eax),%al
  800964:	84 c0                	test   %al,%al
  800966:	75 46                	jne    8009ae <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800968:	a1 24 40 80 00       	mov    0x804024,%eax
  80096d:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800973:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800976:	89 d0                	mov    %edx,%eax
  800978:	01 c0                	add    %eax,%eax
  80097a:	01 d0                	add    %edx,%eax
  80097c:	c1 e0 03             	shl    $0x3,%eax
  80097f:	01 c8                	add    %ecx,%eax
  800981:	8b 00                	mov    (%eax),%eax
  800983:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800986:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800989:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  80098e:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800990:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800993:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80099a:	8b 45 08             	mov    0x8(%ebp),%eax
  80099d:	01 c8                	add    %ecx,%eax
  80099f:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8009a1:	39 c2                	cmp    %eax,%edx
  8009a3:	75 09                	jne    8009ae <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8009a5:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8009ac:	eb 15                	jmp    8009c3 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009ae:	ff 45 e8             	incl   -0x18(%ebp)
  8009b1:	a1 24 40 80 00       	mov    0x804024,%eax
  8009b6:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8009bc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009bf:	39 c2                	cmp    %eax,%edx
  8009c1:	77 85                	ja     800948 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009c3:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009c7:	75 14                	jne    8009dd <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009c9:	83 ec 04             	sub    $0x4,%esp
  8009cc:	68 f0 37 80 00       	push   $0x8037f0
  8009d1:	6a 3a                	push   $0x3a
  8009d3:	68 e4 37 80 00       	push   $0x8037e4
  8009d8:	e8 88 fe ff ff       	call   800865 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009dd:	ff 45 f0             	incl   -0x10(%ebp)
  8009e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009e3:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009e6:	0f 8c 2f ff ff ff    	jl     80091b <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8009ec:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009f3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8009fa:	eb 26                	jmp    800a22 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8009fc:	a1 24 40 80 00       	mov    0x804024,%eax
  800a01:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800a07:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a0a:	89 d0                	mov    %edx,%eax
  800a0c:	01 c0                	add    %eax,%eax
  800a0e:	01 d0                	add    %edx,%eax
  800a10:	c1 e0 03             	shl    $0x3,%eax
  800a13:	01 c8                	add    %ecx,%eax
  800a15:	8a 40 04             	mov    0x4(%eax),%al
  800a18:	3c 01                	cmp    $0x1,%al
  800a1a:	75 03                	jne    800a1f <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a1c:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a1f:	ff 45 e0             	incl   -0x20(%ebp)
  800a22:	a1 24 40 80 00       	mov    0x804024,%eax
  800a27:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a2d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a30:	39 c2                	cmp    %eax,%edx
  800a32:	77 c8                	ja     8009fc <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a34:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a37:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a3a:	74 14                	je     800a50 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a3c:	83 ec 04             	sub    $0x4,%esp
  800a3f:	68 44 38 80 00       	push   $0x803844
  800a44:	6a 44                	push   $0x44
  800a46:	68 e4 37 80 00       	push   $0x8037e4
  800a4b:	e8 15 fe ff ff       	call   800865 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a50:	90                   	nop
  800a51:	c9                   	leave  
  800a52:	c3                   	ret    

00800a53 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a53:	55                   	push   %ebp
  800a54:	89 e5                	mov    %esp,%ebp
  800a56:	53                   	push   %ebx
  800a57:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a5a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a5d:	8b 00                	mov    (%eax),%eax
  800a5f:	8d 48 01             	lea    0x1(%eax),%ecx
  800a62:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a65:	89 0a                	mov    %ecx,(%edx)
  800a67:	8b 55 08             	mov    0x8(%ebp),%edx
  800a6a:	88 d1                	mov    %dl,%cl
  800a6c:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a6f:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a73:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a76:	8b 00                	mov    (%eax),%eax
  800a78:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a7d:	75 30                	jne    800aaf <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a7f:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800a85:	a0 40 40 80 00       	mov    0x804040,%al
  800a8a:	0f b6 c0             	movzbl %al,%eax
  800a8d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a90:	8b 09                	mov    (%ecx),%ecx
  800a92:	89 cb                	mov    %ecx,%ebx
  800a94:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a97:	83 c1 08             	add    $0x8,%ecx
  800a9a:	52                   	push   %edx
  800a9b:	50                   	push   %eax
  800a9c:	53                   	push   %ebx
  800a9d:	51                   	push   %ecx
  800a9e:	e8 81 19 00 00       	call   802424 <sys_cputs>
  800aa3:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800aa6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aa9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800aaf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ab2:	8b 40 04             	mov    0x4(%eax),%eax
  800ab5:	8d 50 01             	lea    0x1(%eax),%edx
  800ab8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800abb:	89 50 04             	mov    %edx,0x4(%eax)
}
  800abe:	90                   	nop
  800abf:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ac2:	c9                   	leave  
  800ac3:	c3                   	ret    

00800ac4 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800ac4:	55                   	push   %ebp
  800ac5:	89 e5                	mov    %esp,%ebp
  800ac7:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800acd:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800ad4:	00 00 00 
	b.cnt = 0;
  800ad7:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800ade:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800ae1:	ff 75 0c             	pushl  0xc(%ebp)
  800ae4:	ff 75 08             	pushl  0x8(%ebp)
  800ae7:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800aed:	50                   	push   %eax
  800aee:	68 53 0a 80 00       	push   $0x800a53
  800af3:	e8 5a 02 00 00       	call   800d52 <vprintfmt>
  800af8:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800afb:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800b01:	a0 40 40 80 00       	mov    0x804040,%al
  800b06:	0f b6 c0             	movzbl %al,%eax
  800b09:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800b0f:	52                   	push   %edx
  800b10:	50                   	push   %eax
  800b11:	51                   	push   %ecx
  800b12:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b18:	83 c0 08             	add    $0x8,%eax
  800b1b:	50                   	push   %eax
  800b1c:	e8 03 19 00 00       	call   802424 <sys_cputs>
  800b21:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b24:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800b2b:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b31:	c9                   	leave  
  800b32:	c3                   	ret    

00800b33 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b33:	55                   	push   %ebp
  800b34:	89 e5                	mov    %esp,%ebp
  800b36:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b39:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800b40:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b43:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b46:	8b 45 08             	mov    0x8(%ebp),%eax
  800b49:	83 ec 08             	sub    $0x8,%esp
  800b4c:	ff 75 f4             	pushl  -0xc(%ebp)
  800b4f:	50                   	push   %eax
  800b50:	e8 6f ff ff ff       	call   800ac4 <vcprintf>
  800b55:	83 c4 10             	add    $0x10,%esp
  800b58:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b5b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b5e:	c9                   	leave  
  800b5f:	c3                   	ret    

00800b60 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b60:	55                   	push   %ebp
  800b61:	89 e5                	mov    %esp,%ebp
  800b63:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b66:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b70:	c1 e0 08             	shl    $0x8,%eax
  800b73:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800b78:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b7b:	83 c0 04             	add    $0x4,%eax
  800b7e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b81:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b84:	83 ec 08             	sub    $0x8,%esp
  800b87:	ff 75 f4             	pushl  -0xc(%ebp)
  800b8a:	50                   	push   %eax
  800b8b:	e8 34 ff ff ff       	call   800ac4 <vcprintf>
  800b90:	83 c4 10             	add    $0x10,%esp
  800b93:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800b96:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800b9d:	07 00 00 

	return cnt;
  800ba0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ba3:	c9                   	leave  
  800ba4:	c3                   	ret    

00800ba5 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800ba5:	55                   	push   %ebp
  800ba6:	89 e5                	mov    %esp,%ebp
  800ba8:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800bab:	e8 b8 18 00 00       	call   802468 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800bb0:	8d 45 0c             	lea    0xc(%ebp),%eax
  800bb3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800bb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800bb9:	83 ec 08             	sub    $0x8,%esp
  800bbc:	ff 75 f4             	pushl  -0xc(%ebp)
  800bbf:	50                   	push   %eax
  800bc0:	e8 ff fe ff ff       	call   800ac4 <vcprintf>
  800bc5:	83 c4 10             	add    $0x10,%esp
  800bc8:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800bcb:	e8 b2 18 00 00       	call   802482 <sys_unlock_cons>
	return cnt;
  800bd0:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bd3:	c9                   	leave  
  800bd4:	c3                   	ret    

00800bd5 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800bd5:	55                   	push   %ebp
  800bd6:	89 e5                	mov    %esp,%ebp
  800bd8:	53                   	push   %ebx
  800bd9:	83 ec 14             	sub    $0x14,%esp
  800bdc:	8b 45 10             	mov    0x10(%ebp),%eax
  800bdf:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800be2:	8b 45 14             	mov    0x14(%ebp),%eax
  800be5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800be8:	8b 45 18             	mov    0x18(%ebp),%eax
  800beb:	ba 00 00 00 00       	mov    $0x0,%edx
  800bf0:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800bf3:	77 55                	ja     800c4a <printnum+0x75>
  800bf5:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800bf8:	72 05                	jb     800bff <printnum+0x2a>
  800bfa:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800bfd:	77 4b                	ja     800c4a <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800bff:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800c02:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800c05:	8b 45 18             	mov    0x18(%ebp),%eax
  800c08:	ba 00 00 00 00       	mov    $0x0,%edx
  800c0d:	52                   	push   %edx
  800c0e:	50                   	push   %eax
  800c0f:	ff 75 f4             	pushl  -0xc(%ebp)
  800c12:	ff 75 f0             	pushl  -0x10(%ebp)
  800c15:	e8 fe 24 00 00       	call   803118 <__udivdi3>
  800c1a:	83 c4 10             	add    $0x10,%esp
  800c1d:	83 ec 04             	sub    $0x4,%esp
  800c20:	ff 75 20             	pushl  0x20(%ebp)
  800c23:	53                   	push   %ebx
  800c24:	ff 75 18             	pushl  0x18(%ebp)
  800c27:	52                   	push   %edx
  800c28:	50                   	push   %eax
  800c29:	ff 75 0c             	pushl  0xc(%ebp)
  800c2c:	ff 75 08             	pushl  0x8(%ebp)
  800c2f:	e8 a1 ff ff ff       	call   800bd5 <printnum>
  800c34:	83 c4 20             	add    $0x20,%esp
  800c37:	eb 1a                	jmp    800c53 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c39:	83 ec 08             	sub    $0x8,%esp
  800c3c:	ff 75 0c             	pushl  0xc(%ebp)
  800c3f:	ff 75 20             	pushl  0x20(%ebp)
  800c42:	8b 45 08             	mov    0x8(%ebp),%eax
  800c45:	ff d0                	call   *%eax
  800c47:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c4a:	ff 4d 1c             	decl   0x1c(%ebp)
  800c4d:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c51:	7f e6                	jg     800c39 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c53:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c56:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c5b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c5e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c61:	53                   	push   %ebx
  800c62:	51                   	push   %ecx
  800c63:	52                   	push   %edx
  800c64:	50                   	push   %eax
  800c65:	e8 be 25 00 00       	call   803228 <__umoddi3>
  800c6a:	83 c4 10             	add    $0x10,%esp
  800c6d:	05 b4 3a 80 00       	add    $0x803ab4,%eax
  800c72:	8a 00                	mov    (%eax),%al
  800c74:	0f be c0             	movsbl %al,%eax
  800c77:	83 ec 08             	sub    $0x8,%esp
  800c7a:	ff 75 0c             	pushl  0xc(%ebp)
  800c7d:	50                   	push   %eax
  800c7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c81:	ff d0                	call   *%eax
  800c83:	83 c4 10             	add    $0x10,%esp
}
  800c86:	90                   	nop
  800c87:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c8a:	c9                   	leave  
  800c8b:	c3                   	ret    

00800c8c <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800c8c:	55                   	push   %ebp
  800c8d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800c8f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800c93:	7e 1c                	jle    800cb1 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800c95:	8b 45 08             	mov    0x8(%ebp),%eax
  800c98:	8b 00                	mov    (%eax),%eax
  800c9a:	8d 50 08             	lea    0x8(%eax),%edx
  800c9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca0:	89 10                	mov    %edx,(%eax)
  800ca2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca5:	8b 00                	mov    (%eax),%eax
  800ca7:	83 e8 08             	sub    $0x8,%eax
  800caa:	8b 50 04             	mov    0x4(%eax),%edx
  800cad:	8b 00                	mov    (%eax),%eax
  800caf:	eb 40                	jmp    800cf1 <getuint+0x65>
	else if (lflag)
  800cb1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cb5:	74 1e                	je     800cd5 <getuint+0x49>
		return va_arg(*ap, unsigned long);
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
  800cd3:	eb 1c                	jmp    800cf1 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800cd5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd8:	8b 00                	mov    (%eax),%eax
  800cda:	8d 50 04             	lea    0x4(%eax),%edx
  800cdd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce0:	89 10                	mov    %edx,(%eax)
  800ce2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce5:	8b 00                	mov    (%eax),%eax
  800ce7:	83 e8 04             	sub    $0x4,%eax
  800cea:	8b 00                	mov    (%eax),%eax
  800cec:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800cf1:	5d                   	pop    %ebp
  800cf2:	c3                   	ret    

00800cf3 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800cf3:	55                   	push   %ebp
  800cf4:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800cf6:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800cfa:	7e 1c                	jle    800d18 <getint+0x25>
		return va_arg(*ap, long long);
  800cfc:	8b 45 08             	mov    0x8(%ebp),%eax
  800cff:	8b 00                	mov    (%eax),%eax
  800d01:	8d 50 08             	lea    0x8(%eax),%edx
  800d04:	8b 45 08             	mov    0x8(%ebp),%eax
  800d07:	89 10                	mov    %edx,(%eax)
  800d09:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0c:	8b 00                	mov    (%eax),%eax
  800d0e:	83 e8 08             	sub    $0x8,%eax
  800d11:	8b 50 04             	mov    0x4(%eax),%edx
  800d14:	8b 00                	mov    (%eax),%eax
  800d16:	eb 38                	jmp    800d50 <getint+0x5d>
	else if (lflag)
  800d18:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d1c:	74 1a                	je     800d38 <getint+0x45>
		return va_arg(*ap, long);
  800d1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d21:	8b 00                	mov    (%eax),%eax
  800d23:	8d 50 04             	lea    0x4(%eax),%edx
  800d26:	8b 45 08             	mov    0x8(%ebp),%eax
  800d29:	89 10                	mov    %edx,(%eax)
  800d2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2e:	8b 00                	mov    (%eax),%eax
  800d30:	83 e8 04             	sub    $0x4,%eax
  800d33:	8b 00                	mov    (%eax),%eax
  800d35:	99                   	cltd   
  800d36:	eb 18                	jmp    800d50 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d38:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3b:	8b 00                	mov    (%eax),%eax
  800d3d:	8d 50 04             	lea    0x4(%eax),%edx
  800d40:	8b 45 08             	mov    0x8(%ebp),%eax
  800d43:	89 10                	mov    %edx,(%eax)
  800d45:	8b 45 08             	mov    0x8(%ebp),%eax
  800d48:	8b 00                	mov    (%eax),%eax
  800d4a:	83 e8 04             	sub    $0x4,%eax
  800d4d:	8b 00                	mov    (%eax),%eax
  800d4f:	99                   	cltd   
}
  800d50:	5d                   	pop    %ebp
  800d51:	c3                   	ret    

00800d52 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d52:	55                   	push   %ebp
  800d53:	89 e5                	mov    %esp,%ebp
  800d55:	56                   	push   %esi
  800d56:	53                   	push   %ebx
  800d57:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d5a:	eb 17                	jmp    800d73 <vprintfmt+0x21>
			if (ch == '\0')
  800d5c:	85 db                	test   %ebx,%ebx
  800d5e:	0f 84 c1 03 00 00    	je     801125 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d64:	83 ec 08             	sub    $0x8,%esp
  800d67:	ff 75 0c             	pushl  0xc(%ebp)
  800d6a:	53                   	push   %ebx
  800d6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6e:	ff d0                	call   *%eax
  800d70:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d73:	8b 45 10             	mov    0x10(%ebp),%eax
  800d76:	8d 50 01             	lea    0x1(%eax),%edx
  800d79:	89 55 10             	mov    %edx,0x10(%ebp)
  800d7c:	8a 00                	mov    (%eax),%al
  800d7e:	0f b6 d8             	movzbl %al,%ebx
  800d81:	83 fb 25             	cmp    $0x25,%ebx
  800d84:	75 d6                	jne    800d5c <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800d86:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800d8a:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800d91:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800d98:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800d9f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800da6:	8b 45 10             	mov    0x10(%ebp),%eax
  800da9:	8d 50 01             	lea    0x1(%eax),%edx
  800dac:	89 55 10             	mov    %edx,0x10(%ebp)
  800daf:	8a 00                	mov    (%eax),%al
  800db1:	0f b6 d8             	movzbl %al,%ebx
  800db4:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800db7:	83 f8 5b             	cmp    $0x5b,%eax
  800dba:	0f 87 3d 03 00 00    	ja     8010fd <vprintfmt+0x3ab>
  800dc0:	8b 04 85 d8 3a 80 00 	mov    0x803ad8(,%eax,4),%eax
  800dc7:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800dc9:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800dcd:	eb d7                	jmp    800da6 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800dcf:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800dd3:	eb d1                	jmp    800da6 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800dd5:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800ddc:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800ddf:	89 d0                	mov    %edx,%eax
  800de1:	c1 e0 02             	shl    $0x2,%eax
  800de4:	01 d0                	add    %edx,%eax
  800de6:	01 c0                	add    %eax,%eax
  800de8:	01 d8                	add    %ebx,%eax
  800dea:	83 e8 30             	sub    $0x30,%eax
  800ded:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800df0:	8b 45 10             	mov    0x10(%ebp),%eax
  800df3:	8a 00                	mov    (%eax),%al
  800df5:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800df8:	83 fb 2f             	cmp    $0x2f,%ebx
  800dfb:	7e 3e                	jle    800e3b <vprintfmt+0xe9>
  800dfd:	83 fb 39             	cmp    $0x39,%ebx
  800e00:	7f 39                	jg     800e3b <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800e02:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800e05:	eb d5                	jmp    800ddc <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800e07:	8b 45 14             	mov    0x14(%ebp),%eax
  800e0a:	83 c0 04             	add    $0x4,%eax
  800e0d:	89 45 14             	mov    %eax,0x14(%ebp)
  800e10:	8b 45 14             	mov    0x14(%ebp),%eax
  800e13:	83 e8 04             	sub    $0x4,%eax
  800e16:	8b 00                	mov    (%eax),%eax
  800e18:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800e1b:	eb 1f                	jmp    800e3c <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e1d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e21:	79 83                	jns    800da6 <vprintfmt+0x54>
				width = 0;
  800e23:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e2a:	e9 77 ff ff ff       	jmp    800da6 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e2f:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e36:	e9 6b ff ff ff       	jmp    800da6 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e3b:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e3c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e40:	0f 89 60 ff ff ff    	jns    800da6 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e46:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e49:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e4c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e53:	e9 4e ff ff ff       	jmp    800da6 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e58:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e5b:	e9 46 ff ff ff       	jmp    800da6 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e60:	8b 45 14             	mov    0x14(%ebp),%eax
  800e63:	83 c0 04             	add    $0x4,%eax
  800e66:	89 45 14             	mov    %eax,0x14(%ebp)
  800e69:	8b 45 14             	mov    0x14(%ebp),%eax
  800e6c:	83 e8 04             	sub    $0x4,%eax
  800e6f:	8b 00                	mov    (%eax),%eax
  800e71:	83 ec 08             	sub    $0x8,%esp
  800e74:	ff 75 0c             	pushl  0xc(%ebp)
  800e77:	50                   	push   %eax
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7b:	ff d0                	call   *%eax
  800e7d:	83 c4 10             	add    $0x10,%esp
			break;
  800e80:	e9 9b 02 00 00       	jmp    801120 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800e85:	8b 45 14             	mov    0x14(%ebp),%eax
  800e88:	83 c0 04             	add    $0x4,%eax
  800e8b:	89 45 14             	mov    %eax,0x14(%ebp)
  800e8e:	8b 45 14             	mov    0x14(%ebp),%eax
  800e91:	83 e8 04             	sub    $0x4,%eax
  800e94:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800e96:	85 db                	test   %ebx,%ebx
  800e98:	79 02                	jns    800e9c <vprintfmt+0x14a>
				err = -err;
  800e9a:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800e9c:	83 fb 64             	cmp    $0x64,%ebx
  800e9f:	7f 0b                	jg     800eac <vprintfmt+0x15a>
  800ea1:	8b 34 9d 20 39 80 00 	mov    0x803920(,%ebx,4),%esi
  800ea8:	85 f6                	test   %esi,%esi
  800eaa:	75 19                	jne    800ec5 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800eac:	53                   	push   %ebx
  800ead:	68 c5 3a 80 00       	push   $0x803ac5
  800eb2:	ff 75 0c             	pushl  0xc(%ebp)
  800eb5:	ff 75 08             	pushl  0x8(%ebp)
  800eb8:	e8 70 02 00 00       	call   80112d <printfmt>
  800ebd:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ec0:	e9 5b 02 00 00       	jmp    801120 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ec5:	56                   	push   %esi
  800ec6:	68 ce 3a 80 00       	push   $0x803ace
  800ecb:	ff 75 0c             	pushl  0xc(%ebp)
  800ece:	ff 75 08             	pushl  0x8(%ebp)
  800ed1:	e8 57 02 00 00       	call   80112d <printfmt>
  800ed6:	83 c4 10             	add    $0x10,%esp
			break;
  800ed9:	e9 42 02 00 00       	jmp    801120 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800ede:	8b 45 14             	mov    0x14(%ebp),%eax
  800ee1:	83 c0 04             	add    $0x4,%eax
  800ee4:	89 45 14             	mov    %eax,0x14(%ebp)
  800ee7:	8b 45 14             	mov    0x14(%ebp),%eax
  800eea:	83 e8 04             	sub    $0x4,%eax
  800eed:	8b 30                	mov    (%eax),%esi
  800eef:	85 f6                	test   %esi,%esi
  800ef1:	75 05                	jne    800ef8 <vprintfmt+0x1a6>
				p = "(null)";
  800ef3:	be d1 3a 80 00       	mov    $0x803ad1,%esi
			if (width > 0 && padc != '-')
  800ef8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800efc:	7e 6d                	jle    800f6b <vprintfmt+0x219>
  800efe:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800f02:	74 67                	je     800f6b <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800f04:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f07:	83 ec 08             	sub    $0x8,%esp
  800f0a:	50                   	push   %eax
  800f0b:	56                   	push   %esi
  800f0c:	e8 26 05 00 00       	call   801437 <strnlen>
  800f11:	83 c4 10             	add    $0x10,%esp
  800f14:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800f17:	eb 16                	jmp    800f2f <vprintfmt+0x1dd>
					putch(padc, putdat);
  800f19:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f1d:	83 ec 08             	sub    $0x8,%esp
  800f20:	ff 75 0c             	pushl  0xc(%ebp)
  800f23:	50                   	push   %eax
  800f24:	8b 45 08             	mov    0x8(%ebp),%eax
  800f27:	ff d0                	call   *%eax
  800f29:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f2c:	ff 4d e4             	decl   -0x1c(%ebp)
  800f2f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f33:	7f e4                	jg     800f19 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f35:	eb 34                	jmp    800f6b <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f37:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f3b:	74 1c                	je     800f59 <vprintfmt+0x207>
  800f3d:	83 fb 1f             	cmp    $0x1f,%ebx
  800f40:	7e 05                	jle    800f47 <vprintfmt+0x1f5>
  800f42:	83 fb 7e             	cmp    $0x7e,%ebx
  800f45:	7e 12                	jle    800f59 <vprintfmt+0x207>
					putch('?', putdat);
  800f47:	83 ec 08             	sub    $0x8,%esp
  800f4a:	ff 75 0c             	pushl  0xc(%ebp)
  800f4d:	6a 3f                	push   $0x3f
  800f4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f52:	ff d0                	call   *%eax
  800f54:	83 c4 10             	add    $0x10,%esp
  800f57:	eb 0f                	jmp    800f68 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f59:	83 ec 08             	sub    $0x8,%esp
  800f5c:	ff 75 0c             	pushl  0xc(%ebp)
  800f5f:	53                   	push   %ebx
  800f60:	8b 45 08             	mov    0x8(%ebp),%eax
  800f63:	ff d0                	call   *%eax
  800f65:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f68:	ff 4d e4             	decl   -0x1c(%ebp)
  800f6b:	89 f0                	mov    %esi,%eax
  800f6d:	8d 70 01             	lea    0x1(%eax),%esi
  800f70:	8a 00                	mov    (%eax),%al
  800f72:	0f be d8             	movsbl %al,%ebx
  800f75:	85 db                	test   %ebx,%ebx
  800f77:	74 24                	je     800f9d <vprintfmt+0x24b>
  800f79:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f7d:	78 b8                	js     800f37 <vprintfmt+0x1e5>
  800f7f:	ff 4d e0             	decl   -0x20(%ebp)
  800f82:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f86:	79 af                	jns    800f37 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f88:	eb 13                	jmp    800f9d <vprintfmt+0x24b>
				putch(' ', putdat);
  800f8a:	83 ec 08             	sub    $0x8,%esp
  800f8d:	ff 75 0c             	pushl  0xc(%ebp)
  800f90:	6a 20                	push   $0x20
  800f92:	8b 45 08             	mov    0x8(%ebp),%eax
  800f95:	ff d0                	call   *%eax
  800f97:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f9a:	ff 4d e4             	decl   -0x1c(%ebp)
  800f9d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fa1:	7f e7                	jg     800f8a <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800fa3:	e9 78 01 00 00       	jmp    801120 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800fa8:	83 ec 08             	sub    $0x8,%esp
  800fab:	ff 75 e8             	pushl  -0x18(%ebp)
  800fae:	8d 45 14             	lea    0x14(%ebp),%eax
  800fb1:	50                   	push   %eax
  800fb2:	e8 3c fd ff ff       	call   800cf3 <getint>
  800fb7:	83 c4 10             	add    $0x10,%esp
  800fba:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fbd:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fc0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc6:	85 d2                	test   %edx,%edx
  800fc8:	79 23                	jns    800fed <vprintfmt+0x29b>
				putch('-', putdat);
  800fca:	83 ec 08             	sub    $0x8,%esp
  800fcd:	ff 75 0c             	pushl  0xc(%ebp)
  800fd0:	6a 2d                	push   $0x2d
  800fd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd5:	ff d0                	call   *%eax
  800fd7:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800fda:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fdd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fe0:	f7 d8                	neg    %eax
  800fe2:	83 d2 00             	adc    $0x0,%edx
  800fe5:	f7 da                	neg    %edx
  800fe7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fea:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800fed:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ff4:	e9 bc 00 00 00       	jmp    8010b5 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800ff9:	83 ec 08             	sub    $0x8,%esp
  800ffc:	ff 75 e8             	pushl  -0x18(%ebp)
  800fff:	8d 45 14             	lea    0x14(%ebp),%eax
  801002:	50                   	push   %eax
  801003:	e8 84 fc ff ff       	call   800c8c <getuint>
  801008:	83 c4 10             	add    $0x10,%esp
  80100b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80100e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801011:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801018:	e9 98 00 00 00       	jmp    8010b5 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80101d:	83 ec 08             	sub    $0x8,%esp
  801020:	ff 75 0c             	pushl  0xc(%ebp)
  801023:	6a 58                	push   $0x58
  801025:	8b 45 08             	mov    0x8(%ebp),%eax
  801028:	ff d0                	call   *%eax
  80102a:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80102d:	83 ec 08             	sub    $0x8,%esp
  801030:	ff 75 0c             	pushl  0xc(%ebp)
  801033:	6a 58                	push   $0x58
  801035:	8b 45 08             	mov    0x8(%ebp),%eax
  801038:	ff d0                	call   *%eax
  80103a:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80103d:	83 ec 08             	sub    $0x8,%esp
  801040:	ff 75 0c             	pushl  0xc(%ebp)
  801043:	6a 58                	push   $0x58
  801045:	8b 45 08             	mov    0x8(%ebp),%eax
  801048:	ff d0                	call   *%eax
  80104a:	83 c4 10             	add    $0x10,%esp
			break;
  80104d:	e9 ce 00 00 00       	jmp    801120 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801052:	83 ec 08             	sub    $0x8,%esp
  801055:	ff 75 0c             	pushl  0xc(%ebp)
  801058:	6a 30                	push   $0x30
  80105a:	8b 45 08             	mov    0x8(%ebp),%eax
  80105d:	ff d0                	call   *%eax
  80105f:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801062:	83 ec 08             	sub    $0x8,%esp
  801065:	ff 75 0c             	pushl  0xc(%ebp)
  801068:	6a 78                	push   $0x78
  80106a:	8b 45 08             	mov    0x8(%ebp),%eax
  80106d:	ff d0                	call   *%eax
  80106f:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801072:	8b 45 14             	mov    0x14(%ebp),%eax
  801075:	83 c0 04             	add    $0x4,%eax
  801078:	89 45 14             	mov    %eax,0x14(%ebp)
  80107b:	8b 45 14             	mov    0x14(%ebp),%eax
  80107e:	83 e8 04             	sub    $0x4,%eax
  801081:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801083:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801086:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80108d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801094:	eb 1f                	jmp    8010b5 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801096:	83 ec 08             	sub    $0x8,%esp
  801099:	ff 75 e8             	pushl  -0x18(%ebp)
  80109c:	8d 45 14             	lea    0x14(%ebp),%eax
  80109f:	50                   	push   %eax
  8010a0:	e8 e7 fb ff ff       	call   800c8c <getuint>
  8010a5:	83 c4 10             	add    $0x10,%esp
  8010a8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010ab:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8010ae:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8010b5:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8010b9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8010bc:	83 ec 04             	sub    $0x4,%esp
  8010bf:	52                   	push   %edx
  8010c0:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010c3:	50                   	push   %eax
  8010c4:	ff 75 f4             	pushl  -0xc(%ebp)
  8010c7:	ff 75 f0             	pushl  -0x10(%ebp)
  8010ca:	ff 75 0c             	pushl  0xc(%ebp)
  8010cd:	ff 75 08             	pushl  0x8(%ebp)
  8010d0:	e8 00 fb ff ff       	call   800bd5 <printnum>
  8010d5:	83 c4 20             	add    $0x20,%esp
			break;
  8010d8:	eb 46                	jmp    801120 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8010da:	83 ec 08             	sub    $0x8,%esp
  8010dd:	ff 75 0c             	pushl  0xc(%ebp)
  8010e0:	53                   	push   %ebx
  8010e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e4:	ff d0                	call   *%eax
  8010e6:	83 c4 10             	add    $0x10,%esp
			break;
  8010e9:	eb 35                	jmp    801120 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8010eb:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  8010f2:	eb 2c                	jmp    801120 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8010f4:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  8010fb:	eb 23                	jmp    801120 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8010fd:	83 ec 08             	sub    $0x8,%esp
  801100:	ff 75 0c             	pushl  0xc(%ebp)
  801103:	6a 25                	push   $0x25
  801105:	8b 45 08             	mov    0x8(%ebp),%eax
  801108:	ff d0                	call   *%eax
  80110a:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80110d:	ff 4d 10             	decl   0x10(%ebp)
  801110:	eb 03                	jmp    801115 <vprintfmt+0x3c3>
  801112:	ff 4d 10             	decl   0x10(%ebp)
  801115:	8b 45 10             	mov    0x10(%ebp),%eax
  801118:	48                   	dec    %eax
  801119:	8a 00                	mov    (%eax),%al
  80111b:	3c 25                	cmp    $0x25,%al
  80111d:	75 f3                	jne    801112 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80111f:	90                   	nop
		}
	}
  801120:	e9 35 fc ff ff       	jmp    800d5a <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801125:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801126:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801129:	5b                   	pop    %ebx
  80112a:	5e                   	pop    %esi
  80112b:	5d                   	pop    %ebp
  80112c:	c3                   	ret    

0080112d <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80112d:	55                   	push   %ebp
  80112e:	89 e5                	mov    %esp,%ebp
  801130:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801133:	8d 45 10             	lea    0x10(%ebp),%eax
  801136:	83 c0 04             	add    $0x4,%eax
  801139:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80113c:	8b 45 10             	mov    0x10(%ebp),%eax
  80113f:	ff 75 f4             	pushl  -0xc(%ebp)
  801142:	50                   	push   %eax
  801143:	ff 75 0c             	pushl  0xc(%ebp)
  801146:	ff 75 08             	pushl  0x8(%ebp)
  801149:	e8 04 fc ff ff       	call   800d52 <vprintfmt>
  80114e:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801151:	90                   	nop
  801152:	c9                   	leave  
  801153:	c3                   	ret    

00801154 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801154:	55                   	push   %ebp
  801155:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801157:	8b 45 0c             	mov    0xc(%ebp),%eax
  80115a:	8b 40 08             	mov    0x8(%eax),%eax
  80115d:	8d 50 01             	lea    0x1(%eax),%edx
  801160:	8b 45 0c             	mov    0xc(%ebp),%eax
  801163:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801166:	8b 45 0c             	mov    0xc(%ebp),%eax
  801169:	8b 10                	mov    (%eax),%edx
  80116b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80116e:	8b 40 04             	mov    0x4(%eax),%eax
  801171:	39 c2                	cmp    %eax,%edx
  801173:	73 12                	jae    801187 <sprintputch+0x33>
		*b->buf++ = ch;
  801175:	8b 45 0c             	mov    0xc(%ebp),%eax
  801178:	8b 00                	mov    (%eax),%eax
  80117a:	8d 48 01             	lea    0x1(%eax),%ecx
  80117d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801180:	89 0a                	mov    %ecx,(%edx)
  801182:	8b 55 08             	mov    0x8(%ebp),%edx
  801185:	88 10                	mov    %dl,(%eax)
}
  801187:	90                   	nop
  801188:	5d                   	pop    %ebp
  801189:	c3                   	ret    

0080118a <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80118a:	55                   	push   %ebp
  80118b:	89 e5                	mov    %esp,%ebp
  80118d:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801190:	8b 45 08             	mov    0x8(%ebp),%eax
  801193:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801196:	8b 45 0c             	mov    0xc(%ebp),%eax
  801199:	8d 50 ff             	lea    -0x1(%eax),%edx
  80119c:	8b 45 08             	mov    0x8(%ebp),%eax
  80119f:	01 d0                	add    %edx,%eax
  8011a1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011a4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8011ab:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011af:	74 06                	je     8011b7 <vsnprintf+0x2d>
  8011b1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011b5:	7f 07                	jg     8011be <vsnprintf+0x34>
		return -E_INVAL;
  8011b7:	b8 03 00 00 00       	mov    $0x3,%eax
  8011bc:	eb 20                	jmp    8011de <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011be:	ff 75 14             	pushl  0x14(%ebp)
  8011c1:	ff 75 10             	pushl  0x10(%ebp)
  8011c4:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011c7:	50                   	push   %eax
  8011c8:	68 54 11 80 00       	push   $0x801154
  8011cd:	e8 80 fb ff ff       	call   800d52 <vprintfmt>
  8011d2:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011d5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011d8:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8011db:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8011de:	c9                   	leave  
  8011df:	c3                   	ret    

008011e0 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8011e0:	55                   	push   %ebp
  8011e1:	89 e5                	mov    %esp,%ebp
  8011e3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8011e6:	8d 45 10             	lea    0x10(%ebp),%eax
  8011e9:	83 c0 04             	add    $0x4,%eax
  8011ec:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8011ef:	8b 45 10             	mov    0x10(%ebp),%eax
  8011f2:	ff 75 f4             	pushl  -0xc(%ebp)
  8011f5:	50                   	push   %eax
  8011f6:	ff 75 0c             	pushl  0xc(%ebp)
  8011f9:	ff 75 08             	pushl  0x8(%ebp)
  8011fc:	e8 89 ff ff ff       	call   80118a <vsnprintf>
  801201:	83 c4 10             	add    $0x10,%esp
  801204:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801207:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80120a:	c9                   	leave  
  80120b:	c3                   	ret    

0080120c <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  80120c:	55                   	push   %ebp
  80120d:	89 e5                	mov    %esp,%ebp
  80120f:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  801212:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801216:	74 13                	je     80122b <readline+0x1f>
		cprintf("%s", prompt);
  801218:	83 ec 08             	sub    $0x8,%esp
  80121b:	ff 75 08             	pushl  0x8(%ebp)
  80121e:	68 48 3c 80 00       	push   $0x803c48
  801223:	e8 0b f9 ff ff       	call   800b33 <cprintf>
  801228:	83 c4 10             	add    $0x10,%esp

	i = 0;
  80122b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  801232:	83 ec 0c             	sub    $0xc,%esp
  801235:	6a 00                	push   $0x0
  801237:	e8 be f3 ff ff       	call   8005fa <iscons>
  80123c:	83 c4 10             	add    $0x10,%esp
  80123f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  801242:	e8 9a f3 ff ff       	call   8005e1 <getchar>
  801247:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  80124a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80124e:	79 22                	jns    801272 <readline+0x66>
			if (c != -E_EOF)
  801250:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801254:	0f 84 ad 00 00 00    	je     801307 <readline+0xfb>
				cprintf("read error: %e\n", c);
  80125a:	83 ec 08             	sub    $0x8,%esp
  80125d:	ff 75 ec             	pushl  -0x14(%ebp)
  801260:	68 4b 3c 80 00       	push   $0x803c4b
  801265:	e8 c9 f8 ff ff       	call   800b33 <cprintf>
  80126a:	83 c4 10             	add    $0x10,%esp
			break;
  80126d:	e9 95 00 00 00       	jmp    801307 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  801272:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801276:	7e 34                	jle    8012ac <readline+0xa0>
  801278:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  80127f:	7f 2b                	jg     8012ac <readline+0xa0>
			if (echoing)
  801281:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801285:	74 0e                	je     801295 <readline+0x89>
				cputchar(c);
  801287:	83 ec 0c             	sub    $0xc,%esp
  80128a:	ff 75 ec             	pushl  -0x14(%ebp)
  80128d:	e8 30 f3 ff ff       	call   8005c2 <cputchar>
  801292:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  801295:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801298:	8d 50 01             	lea    0x1(%eax),%edx
  80129b:	89 55 f4             	mov    %edx,-0xc(%ebp)
  80129e:	89 c2                	mov    %eax,%edx
  8012a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a3:	01 d0                	add    %edx,%eax
  8012a5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012a8:	88 10                	mov    %dl,(%eax)
  8012aa:	eb 56                	jmp    801302 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  8012ac:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8012b0:	75 1f                	jne    8012d1 <readline+0xc5>
  8012b2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8012b6:	7e 19                	jle    8012d1 <readline+0xc5>
			if (echoing)
  8012b8:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012bc:	74 0e                	je     8012cc <readline+0xc0>
				cputchar(c);
  8012be:	83 ec 0c             	sub    $0xc,%esp
  8012c1:	ff 75 ec             	pushl  -0x14(%ebp)
  8012c4:	e8 f9 f2 ff ff       	call   8005c2 <cputchar>
  8012c9:	83 c4 10             	add    $0x10,%esp

			i--;
  8012cc:	ff 4d f4             	decl   -0xc(%ebp)
  8012cf:	eb 31                	jmp    801302 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  8012d1:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8012d5:	74 0a                	je     8012e1 <readline+0xd5>
  8012d7:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8012db:	0f 85 61 ff ff ff    	jne    801242 <readline+0x36>
			if (echoing)
  8012e1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012e5:	74 0e                	je     8012f5 <readline+0xe9>
				cputchar(c);
  8012e7:	83 ec 0c             	sub    $0xc,%esp
  8012ea:	ff 75 ec             	pushl  -0x14(%ebp)
  8012ed:	e8 d0 f2 ff ff       	call   8005c2 <cputchar>
  8012f2:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  8012f5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fb:	01 d0                	add    %edx,%eax
  8012fd:	c6 00 00             	movb   $0x0,(%eax)
			break;
  801300:	eb 06                	jmp    801308 <readline+0xfc>
		}
	}
  801302:	e9 3b ff ff ff       	jmp    801242 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  801307:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  801308:	90                   	nop
  801309:	c9                   	leave  
  80130a:	c3                   	ret    

0080130b <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  80130b:	55                   	push   %ebp
  80130c:	89 e5                	mov    %esp,%ebp
  80130e:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  801311:	e8 52 11 00 00       	call   802468 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  801316:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80131a:	74 13                	je     80132f <atomic_readline+0x24>
			cprintf("%s", prompt);
  80131c:	83 ec 08             	sub    $0x8,%esp
  80131f:	ff 75 08             	pushl  0x8(%ebp)
  801322:	68 48 3c 80 00       	push   $0x803c48
  801327:	e8 07 f8 ff ff       	call   800b33 <cprintf>
  80132c:	83 c4 10             	add    $0x10,%esp

		i = 0;
  80132f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  801336:	83 ec 0c             	sub    $0xc,%esp
  801339:	6a 00                	push   $0x0
  80133b:	e8 ba f2 ff ff       	call   8005fa <iscons>
  801340:	83 c4 10             	add    $0x10,%esp
  801343:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  801346:	e8 96 f2 ff ff       	call   8005e1 <getchar>
  80134b:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  80134e:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801352:	79 22                	jns    801376 <atomic_readline+0x6b>
				if (c != -E_EOF)
  801354:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801358:	0f 84 ad 00 00 00    	je     80140b <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  80135e:	83 ec 08             	sub    $0x8,%esp
  801361:	ff 75 ec             	pushl  -0x14(%ebp)
  801364:	68 4b 3c 80 00       	push   $0x803c4b
  801369:	e8 c5 f7 ff ff       	call   800b33 <cprintf>
  80136e:	83 c4 10             	add    $0x10,%esp
				break;
  801371:	e9 95 00 00 00       	jmp    80140b <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  801376:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  80137a:	7e 34                	jle    8013b0 <atomic_readline+0xa5>
  80137c:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  801383:	7f 2b                	jg     8013b0 <atomic_readline+0xa5>
				if (echoing)
  801385:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801389:	74 0e                	je     801399 <atomic_readline+0x8e>
					cputchar(c);
  80138b:	83 ec 0c             	sub    $0xc,%esp
  80138e:	ff 75 ec             	pushl  -0x14(%ebp)
  801391:	e8 2c f2 ff ff       	call   8005c2 <cputchar>
  801396:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  801399:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80139c:	8d 50 01             	lea    0x1(%eax),%edx
  80139f:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8013a2:	89 c2                	mov    %eax,%edx
  8013a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a7:	01 d0                	add    %edx,%eax
  8013a9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013ac:	88 10                	mov    %dl,(%eax)
  8013ae:	eb 56                	jmp    801406 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  8013b0:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8013b4:	75 1f                	jne    8013d5 <atomic_readline+0xca>
  8013b6:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8013ba:	7e 19                	jle    8013d5 <atomic_readline+0xca>
				if (echoing)
  8013bc:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013c0:	74 0e                	je     8013d0 <atomic_readline+0xc5>
					cputchar(c);
  8013c2:	83 ec 0c             	sub    $0xc,%esp
  8013c5:	ff 75 ec             	pushl  -0x14(%ebp)
  8013c8:	e8 f5 f1 ff ff       	call   8005c2 <cputchar>
  8013cd:	83 c4 10             	add    $0x10,%esp
				i--;
  8013d0:	ff 4d f4             	decl   -0xc(%ebp)
  8013d3:	eb 31                	jmp    801406 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  8013d5:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8013d9:	74 0a                	je     8013e5 <atomic_readline+0xda>
  8013db:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8013df:	0f 85 61 ff ff ff    	jne    801346 <atomic_readline+0x3b>
				if (echoing)
  8013e5:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013e9:	74 0e                	je     8013f9 <atomic_readline+0xee>
					cputchar(c);
  8013eb:	83 ec 0c             	sub    $0xc,%esp
  8013ee:	ff 75 ec             	pushl  -0x14(%ebp)
  8013f1:	e8 cc f1 ff ff       	call   8005c2 <cputchar>
  8013f6:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  8013f9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ff:	01 d0                	add    %edx,%eax
  801401:	c6 00 00             	movb   $0x0,(%eax)
				break;
  801404:	eb 06                	jmp    80140c <atomic_readline+0x101>
			}
		}
  801406:	e9 3b ff ff ff       	jmp    801346 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  80140b:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  80140c:	e8 71 10 00 00       	call   802482 <sys_unlock_cons>
}
  801411:	90                   	nop
  801412:	c9                   	leave  
  801413:	c3                   	ret    

00801414 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801414:	55                   	push   %ebp
  801415:	89 e5                	mov    %esp,%ebp
  801417:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80141a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801421:	eb 06                	jmp    801429 <strlen+0x15>
		n++;
  801423:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801426:	ff 45 08             	incl   0x8(%ebp)
  801429:	8b 45 08             	mov    0x8(%ebp),%eax
  80142c:	8a 00                	mov    (%eax),%al
  80142e:	84 c0                	test   %al,%al
  801430:	75 f1                	jne    801423 <strlen+0xf>
		n++;
	return n;
  801432:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801435:	c9                   	leave  
  801436:	c3                   	ret    

00801437 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801437:	55                   	push   %ebp
  801438:	89 e5                	mov    %esp,%ebp
  80143a:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80143d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801444:	eb 09                	jmp    80144f <strnlen+0x18>
		n++;
  801446:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801449:	ff 45 08             	incl   0x8(%ebp)
  80144c:	ff 4d 0c             	decl   0xc(%ebp)
  80144f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801453:	74 09                	je     80145e <strnlen+0x27>
  801455:	8b 45 08             	mov    0x8(%ebp),%eax
  801458:	8a 00                	mov    (%eax),%al
  80145a:	84 c0                	test   %al,%al
  80145c:	75 e8                	jne    801446 <strnlen+0xf>
		n++;
	return n;
  80145e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801461:	c9                   	leave  
  801462:	c3                   	ret    

00801463 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801463:	55                   	push   %ebp
  801464:	89 e5                	mov    %esp,%ebp
  801466:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801469:	8b 45 08             	mov    0x8(%ebp),%eax
  80146c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80146f:	90                   	nop
  801470:	8b 45 08             	mov    0x8(%ebp),%eax
  801473:	8d 50 01             	lea    0x1(%eax),%edx
  801476:	89 55 08             	mov    %edx,0x8(%ebp)
  801479:	8b 55 0c             	mov    0xc(%ebp),%edx
  80147c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80147f:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801482:	8a 12                	mov    (%edx),%dl
  801484:	88 10                	mov    %dl,(%eax)
  801486:	8a 00                	mov    (%eax),%al
  801488:	84 c0                	test   %al,%al
  80148a:	75 e4                	jne    801470 <strcpy+0xd>
		/* do nothing */;
	return ret;
  80148c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80148f:	c9                   	leave  
  801490:	c3                   	ret    

00801491 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801491:	55                   	push   %ebp
  801492:	89 e5                	mov    %esp,%ebp
  801494:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801497:	8b 45 08             	mov    0x8(%ebp),%eax
  80149a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80149d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014a4:	eb 1f                	jmp    8014c5 <strncpy+0x34>
		*dst++ = *src;
  8014a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a9:	8d 50 01             	lea    0x1(%eax),%edx
  8014ac:	89 55 08             	mov    %edx,0x8(%ebp)
  8014af:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014b2:	8a 12                	mov    (%edx),%dl
  8014b4:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8014b6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b9:	8a 00                	mov    (%eax),%al
  8014bb:	84 c0                	test   %al,%al
  8014bd:	74 03                	je     8014c2 <strncpy+0x31>
			src++;
  8014bf:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8014c2:	ff 45 fc             	incl   -0x4(%ebp)
  8014c5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014c8:	3b 45 10             	cmp    0x10(%ebp),%eax
  8014cb:	72 d9                	jb     8014a6 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8014cd:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014d0:	c9                   	leave  
  8014d1:	c3                   	ret    

008014d2 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8014d2:	55                   	push   %ebp
  8014d3:	89 e5                	mov    %esp,%ebp
  8014d5:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8014d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014db:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8014de:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014e2:	74 30                	je     801514 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8014e4:	eb 16                	jmp    8014fc <strlcpy+0x2a>
			*dst++ = *src++;
  8014e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e9:	8d 50 01             	lea    0x1(%eax),%edx
  8014ec:	89 55 08             	mov    %edx,0x8(%ebp)
  8014ef:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014f2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014f5:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8014f8:	8a 12                	mov    (%edx),%dl
  8014fa:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8014fc:	ff 4d 10             	decl   0x10(%ebp)
  8014ff:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801503:	74 09                	je     80150e <strlcpy+0x3c>
  801505:	8b 45 0c             	mov    0xc(%ebp),%eax
  801508:	8a 00                	mov    (%eax),%al
  80150a:	84 c0                	test   %al,%al
  80150c:	75 d8                	jne    8014e6 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80150e:	8b 45 08             	mov    0x8(%ebp),%eax
  801511:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801514:	8b 55 08             	mov    0x8(%ebp),%edx
  801517:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80151a:	29 c2                	sub    %eax,%edx
  80151c:	89 d0                	mov    %edx,%eax
}
  80151e:	c9                   	leave  
  80151f:	c3                   	ret    

00801520 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801520:	55                   	push   %ebp
  801521:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801523:	eb 06                	jmp    80152b <strcmp+0xb>
		p++, q++;
  801525:	ff 45 08             	incl   0x8(%ebp)
  801528:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80152b:	8b 45 08             	mov    0x8(%ebp),%eax
  80152e:	8a 00                	mov    (%eax),%al
  801530:	84 c0                	test   %al,%al
  801532:	74 0e                	je     801542 <strcmp+0x22>
  801534:	8b 45 08             	mov    0x8(%ebp),%eax
  801537:	8a 10                	mov    (%eax),%dl
  801539:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153c:	8a 00                	mov    (%eax),%al
  80153e:	38 c2                	cmp    %al,%dl
  801540:	74 e3                	je     801525 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801542:	8b 45 08             	mov    0x8(%ebp),%eax
  801545:	8a 00                	mov    (%eax),%al
  801547:	0f b6 d0             	movzbl %al,%edx
  80154a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154d:	8a 00                	mov    (%eax),%al
  80154f:	0f b6 c0             	movzbl %al,%eax
  801552:	29 c2                	sub    %eax,%edx
  801554:	89 d0                	mov    %edx,%eax
}
  801556:	5d                   	pop    %ebp
  801557:	c3                   	ret    

00801558 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801558:	55                   	push   %ebp
  801559:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80155b:	eb 09                	jmp    801566 <strncmp+0xe>
		n--, p++, q++;
  80155d:	ff 4d 10             	decl   0x10(%ebp)
  801560:	ff 45 08             	incl   0x8(%ebp)
  801563:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801566:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80156a:	74 17                	je     801583 <strncmp+0x2b>
  80156c:	8b 45 08             	mov    0x8(%ebp),%eax
  80156f:	8a 00                	mov    (%eax),%al
  801571:	84 c0                	test   %al,%al
  801573:	74 0e                	je     801583 <strncmp+0x2b>
  801575:	8b 45 08             	mov    0x8(%ebp),%eax
  801578:	8a 10                	mov    (%eax),%dl
  80157a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80157d:	8a 00                	mov    (%eax),%al
  80157f:	38 c2                	cmp    %al,%dl
  801581:	74 da                	je     80155d <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801583:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801587:	75 07                	jne    801590 <strncmp+0x38>
		return 0;
  801589:	b8 00 00 00 00       	mov    $0x0,%eax
  80158e:	eb 14                	jmp    8015a4 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801590:	8b 45 08             	mov    0x8(%ebp),%eax
  801593:	8a 00                	mov    (%eax),%al
  801595:	0f b6 d0             	movzbl %al,%edx
  801598:	8b 45 0c             	mov    0xc(%ebp),%eax
  80159b:	8a 00                	mov    (%eax),%al
  80159d:	0f b6 c0             	movzbl %al,%eax
  8015a0:	29 c2                	sub    %eax,%edx
  8015a2:	89 d0                	mov    %edx,%eax
}
  8015a4:	5d                   	pop    %ebp
  8015a5:	c3                   	ret    

008015a6 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8015a6:	55                   	push   %ebp
  8015a7:	89 e5                	mov    %esp,%ebp
  8015a9:	83 ec 04             	sub    $0x4,%esp
  8015ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015af:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015b2:	eb 12                	jmp    8015c6 <strchr+0x20>
		if (*s == c)
  8015b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b7:	8a 00                	mov    (%eax),%al
  8015b9:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015bc:	75 05                	jne    8015c3 <strchr+0x1d>
			return (char *) s;
  8015be:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c1:	eb 11                	jmp    8015d4 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8015c3:	ff 45 08             	incl   0x8(%ebp)
  8015c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c9:	8a 00                	mov    (%eax),%al
  8015cb:	84 c0                	test   %al,%al
  8015cd:	75 e5                	jne    8015b4 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8015cf:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015d4:	c9                   	leave  
  8015d5:	c3                   	ret    

008015d6 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8015d6:	55                   	push   %ebp
  8015d7:	89 e5                	mov    %esp,%ebp
  8015d9:	83 ec 04             	sub    $0x4,%esp
  8015dc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015df:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015e2:	eb 0d                	jmp    8015f1 <strfind+0x1b>
		if (*s == c)
  8015e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e7:	8a 00                	mov    (%eax),%al
  8015e9:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015ec:	74 0e                	je     8015fc <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8015ee:	ff 45 08             	incl   0x8(%ebp)
  8015f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f4:	8a 00                	mov    (%eax),%al
  8015f6:	84 c0                	test   %al,%al
  8015f8:	75 ea                	jne    8015e4 <strfind+0xe>
  8015fa:	eb 01                	jmp    8015fd <strfind+0x27>
		if (*s == c)
			break;
  8015fc:	90                   	nop
	return (char *) s;
  8015fd:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801600:	c9                   	leave  
  801601:	c3                   	ret    

00801602 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801602:	55                   	push   %ebp
  801603:	89 e5                	mov    %esp,%ebp
  801605:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801608:	8b 45 08             	mov    0x8(%ebp),%eax
  80160b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80160e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801612:	76 63                	jbe    801677 <memset+0x75>
		uint64 data_block = c;
  801614:	8b 45 0c             	mov    0xc(%ebp),%eax
  801617:	99                   	cltd   
  801618:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80161b:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80161e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801621:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801624:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801628:	c1 e0 08             	shl    $0x8,%eax
  80162b:	09 45 f0             	or     %eax,-0x10(%ebp)
  80162e:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801631:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801634:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801637:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80163b:	c1 e0 10             	shl    $0x10,%eax
  80163e:	09 45 f0             	or     %eax,-0x10(%ebp)
  801641:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801644:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801647:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80164a:	89 c2                	mov    %eax,%edx
  80164c:	b8 00 00 00 00       	mov    $0x0,%eax
  801651:	09 45 f0             	or     %eax,-0x10(%ebp)
  801654:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801657:	eb 18                	jmp    801671 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801659:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80165c:	8d 41 08             	lea    0x8(%ecx),%eax
  80165f:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801662:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801665:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801668:	89 01                	mov    %eax,(%ecx)
  80166a:	89 51 04             	mov    %edx,0x4(%ecx)
  80166d:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801671:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801675:	77 e2                	ja     801659 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801677:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80167b:	74 23                	je     8016a0 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80167d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801680:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801683:	eb 0e                	jmp    801693 <memset+0x91>
			*p8++ = (uint8)c;
  801685:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801688:	8d 50 01             	lea    0x1(%eax),%edx
  80168b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80168e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801691:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801693:	8b 45 10             	mov    0x10(%ebp),%eax
  801696:	8d 50 ff             	lea    -0x1(%eax),%edx
  801699:	89 55 10             	mov    %edx,0x10(%ebp)
  80169c:	85 c0                	test   %eax,%eax
  80169e:	75 e5                	jne    801685 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8016a0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016a3:	c9                   	leave  
  8016a4:	c3                   	ret    

008016a5 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8016a5:	55                   	push   %ebp
  8016a6:	89 e5                	mov    %esp,%ebp
  8016a8:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8016ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ae:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8016b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8016b7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016bb:	76 24                	jbe    8016e1 <memcpy+0x3c>
		while(n >= 8){
  8016bd:	eb 1c                	jmp    8016db <memcpy+0x36>
			*d64 = *s64;
  8016bf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016c2:	8b 50 04             	mov    0x4(%eax),%edx
  8016c5:	8b 00                	mov    (%eax),%eax
  8016c7:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8016ca:	89 01                	mov    %eax,(%ecx)
  8016cc:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8016cf:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8016d3:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8016d7:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8016db:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016df:	77 de                	ja     8016bf <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8016e1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016e5:	74 31                	je     801718 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8016e7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016ea:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8016ed:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016f0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8016f3:	eb 16                	jmp    80170b <memcpy+0x66>
			*d8++ = *s8++;
  8016f5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016f8:	8d 50 01             	lea    0x1(%eax),%edx
  8016fb:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8016fe:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801701:	8d 4a 01             	lea    0x1(%edx),%ecx
  801704:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801707:	8a 12                	mov    (%edx),%dl
  801709:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80170b:	8b 45 10             	mov    0x10(%ebp),%eax
  80170e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801711:	89 55 10             	mov    %edx,0x10(%ebp)
  801714:	85 c0                	test   %eax,%eax
  801716:	75 dd                	jne    8016f5 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801718:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80171b:	c9                   	leave  
  80171c:	c3                   	ret    

0080171d <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80171d:	55                   	push   %ebp
  80171e:	89 e5                	mov    %esp,%ebp
  801720:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801723:	8b 45 0c             	mov    0xc(%ebp),%eax
  801726:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801729:	8b 45 08             	mov    0x8(%ebp),%eax
  80172c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80172f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801732:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801735:	73 50                	jae    801787 <memmove+0x6a>
  801737:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80173a:	8b 45 10             	mov    0x10(%ebp),%eax
  80173d:	01 d0                	add    %edx,%eax
  80173f:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801742:	76 43                	jbe    801787 <memmove+0x6a>
		s += n;
  801744:	8b 45 10             	mov    0x10(%ebp),%eax
  801747:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80174a:	8b 45 10             	mov    0x10(%ebp),%eax
  80174d:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801750:	eb 10                	jmp    801762 <memmove+0x45>
			*--d = *--s;
  801752:	ff 4d f8             	decl   -0x8(%ebp)
  801755:	ff 4d fc             	decl   -0x4(%ebp)
  801758:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80175b:	8a 10                	mov    (%eax),%dl
  80175d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801760:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801762:	8b 45 10             	mov    0x10(%ebp),%eax
  801765:	8d 50 ff             	lea    -0x1(%eax),%edx
  801768:	89 55 10             	mov    %edx,0x10(%ebp)
  80176b:	85 c0                	test   %eax,%eax
  80176d:	75 e3                	jne    801752 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80176f:	eb 23                	jmp    801794 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801771:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801774:	8d 50 01             	lea    0x1(%eax),%edx
  801777:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80177a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80177d:	8d 4a 01             	lea    0x1(%edx),%ecx
  801780:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801783:	8a 12                	mov    (%edx),%dl
  801785:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801787:	8b 45 10             	mov    0x10(%ebp),%eax
  80178a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80178d:	89 55 10             	mov    %edx,0x10(%ebp)
  801790:	85 c0                	test   %eax,%eax
  801792:	75 dd                	jne    801771 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801794:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801797:	c9                   	leave  
  801798:	c3                   	ret    

00801799 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801799:	55                   	push   %ebp
  80179a:	89 e5                	mov    %esp,%ebp
  80179c:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80179f:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8017a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017a8:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8017ab:	eb 2a                	jmp    8017d7 <memcmp+0x3e>
		if (*s1 != *s2)
  8017ad:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017b0:	8a 10                	mov    (%eax),%dl
  8017b2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017b5:	8a 00                	mov    (%eax),%al
  8017b7:	38 c2                	cmp    %al,%dl
  8017b9:	74 16                	je     8017d1 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8017bb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017be:	8a 00                	mov    (%eax),%al
  8017c0:	0f b6 d0             	movzbl %al,%edx
  8017c3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017c6:	8a 00                	mov    (%eax),%al
  8017c8:	0f b6 c0             	movzbl %al,%eax
  8017cb:	29 c2                	sub    %eax,%edx
  8017cd:	89 d0                	mov    %edx,%eax
  8017cf:	eb 18                	jmp    8017e9 <memcmp+0x50>
		s1++, s2++;
  8017d1:	ff 45 fc             	incl   -0x4(%ebp)
  8017d4:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8017d7:	8b 45 10             	mov    0x10(%ebp),%eax
  8017da:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017dd:	89 55 10             	mov    %edx,0x10(%ebp)
  8017e0:	85 c0                	test   %eax,%eax
  8017e2:	75 c9                	jne    8017ad <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8017e4:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8017e9:	c9                   	leave  
  8017ea:	c3                   	ret    

008017eb <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8017eb:	55                   	push   %ebp
  8017ec:	89 e5                	mov    %esp,%ebp
  8017ee:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8017f1:	8b 55 08             	mov    0x8(%ebp),%edx
  8017f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8017f7:	01 d0                	add    %edx,%eax
  8017f9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8017fc:	eb 15                	jmp    801813 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8017fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801801:	8a 00                	mov    (%eax),%al
  801803:	0f b6 d0             	movzbl %al,%edx
  801806:	8b 45 0c             	mov    0xc(%ebp),%eax
  801809:	0f b6 c0             	movzbl %al,%eax
  80180c:	39 c2                	cmp    %eax,%edx
  80180e:	74 0d                	je     80181d <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801810:	ff 45 08             	incl   0x8(%ebp)
  801813:	8b 45 08             	mov    0x8(%ebp),%eax
  801816:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801819:	72 e3                	jb     8017fe <memfind+0x13>
  80181b:	eb 01                	jmp    80181e <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80181d:	90                   	nop
	return (void *) s;
  80181e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801821:	c9                   	leave  
  801822:	c3                   	ret    

00801823 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801823:	55                   	push   %ebp
  801824:	89 e5                	mov    %esp,%ebp
  801826:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801829:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801830:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801837:	eb 03                	jmp    80183c <strtol+0x19>
		s++;
  801839:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80183c:	8b 45 08             	mov    0x8(%ebp),%eax
  80183f:	8a 00                	mov    (%eax),%al
  801841:	3c 20                	cmp    $0x20,%al
  801843:	74 f4                	je     801839 <strtol+0x16>
  801845:	8b 45 08             	mov    0x8(%ebp),%eax
  801848:	8a 00                	mov    (%eax),%al
  80184a:	3c 09                	cmp    $0x9,%al
  80184c:	74 eb                	je     801839 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80184e:	8b 45 08             	mov    0x8(%ebp),%eax
  801851:	8a 00                	mov    (%eax),%al
  801853:	3c 2b                	cmp    $0x2b,%al
  801855:	75 05                	jne    80185c <strtol+0x39>
		s++;
  801857:	ff 45 08             	incl   0x8(%ebp)
  80185a:	eb 13                	jmp    80186f <strtol+0x4c>
	else if (*s == '-')
  80185c:	8b 45 08             	mov    0x8(%ebp),%eax
  80185f:	8a 00                	mov    (%eax),%al
  801861:	3c 2d                	cmp    $0x2d,%al
  801863:	75 0a                	jne    80186f <strtol+0x4c>
		s++, neg = 1;
  801865:	ff 45 08             	incl   0x8(%ebp)
  801868:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80186f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801873:	74 06                	je     80187b <strtol+0x58>
  801875:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801879:	75 20                	jne    80189b <strtol+0x78>
  80187b:	8b 45 08             	mov    0x8(%ebp),%eax
  80187e:	8a 00                	mov    (%eax),%al
  801880:	3c 30                	cmp    $0x30,%al
  801882:	75 17                	jne    80189b <strtol+0x78>
  801884:	8b 45 08             	mov    0x8(%ebp),%eax
  801887:	40                   	inc    %eax
  801888:	8a 00                	mov    (%eax),%al
  80188a:	3c 78                	cmp    $0x78,%al
  80188c:	75 0d                	jne    80189b <strtol+0x78>
		s += 2, base = 16;
  80188e:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801892:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801899:	eb 28                	jmp    8018c3 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80189b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80189f:	75 15                	jne    8018b6 <strtol+0x93>
  8018a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a4:	8a 00                	mov    (%eax),%al
  8018a6:	3c 30                	cmp    $0x30,%al
  8018a8:	75 0c                	jne    8018b6 <strtol+0x93>
		s++, base = 8;
  8018aa:	ff 45 08             	incl   0x8(%ebp)
  8018ad:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8018b4:	eb 0d                	jmp    8018c3 <strtol+0xa0>
	else if (base == 0)
  8018b6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018ba:	75 07                	jne    8018c3 <strtol+0xa0>
		base = 10;
  8018bc:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8018c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c6:	8a 00                	mov    (%eax),%al
  8018c8:	3c 2f                	cmp    $0x2f,%al
  8018ca:	7e 19                	jle    8018e5 <strtol+0xc2>
  8018cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8018cf:	8a 00                	mov    (%eax),%al
  8018d1:	3c 39                	cmp    $0x39,%al
  8018d3:	7f 10                	jg     8018e5 <strtol+0xc2>
			dig = *s - '0';
  8018d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d8:	8a 00                	mov    (%eax),%al
  8018da:	0f be c0             	movsbl %al,%eax
  8018dd:	83 e8 30             	sub    $0x30,%eax
  8018e0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018e3:	eb 42                	jmp    801927 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8018e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e8:	8a 00                	mov    (%eax),%al
  8018ea:	3c 60                	cmp    $0x60,%al
  8018ec:	7e 19                	jle    801907 <strtol+0xe4>
  8018ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f1:	8a 00                	mov    (%eax),%al
  8018f3:	3c 7a                	cmp    $0x7a,%al
  8018f5:	7f 10                	jg     801907 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8018f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8018fa:	8a 00                	mov    (%eax),%al
  8018fc:	0f be c0             	movsbl %al,%eax
  8018ff:	83 e8 57             	sub    $0x57,%eax
  801902:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801905:	eb 20                	jmp    801927 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801907:	8b 45 08             	mov    0x8(%ebp),%eax
  80190a:	8a 00                	mov    (%eax),%al
  80190c:	3c 40                	cmp    $0x40,%al
  80190e:	7e 39                	jle    801949 <strtol+0x126>
  801910:	8b 45 08             	mov    0x8(%ebp),%eax
  801913:	8a 00                	mov    (%eax),%al
  801915:	3c 5a                	cmp    $0x5a,%al
  801917:	7f 30                	jg     801949 <strtol+0x126>
			dig = *s - 'A' + 10;
  801919:	8b 45 08             	mov    0x8(%ebp),%eax
  80191c:	8a 00                	mov    (%eax),%al
  80191e:	0f be c0             	movsbl %al,%eax
  801921:	83 e8 37             	sub    $0x37,%eax
  801924:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801927:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80192a:	3b 45 10             	cmp    0x10(%ebp),%eax
  80192d:	7d 19                	jge    801948 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80192f:	ff 45 08             	incl   0x8(%ebp)
  801932:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801935:	0f af 45 10          	imul   0x10(%ebp),%eax
  801939:	89 c2                	mov    %eax,%edx
  80193b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80193e:	01 d0                	add    %edx,%eax
  801940:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801943:	e9 7b ff ff ff       	jmp    8018c3 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801948:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801949:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80194d:	74 08                	je     801957 <strtol+0x134>
		*endptr = (char *) s;
  80194f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801952:	8b 55 08             	mov    0x8(%ebp),%edx
  801955:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801957:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80195b:	74 07                	je     801964 <strtol+0x141>
  80195d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801960:	f7 d8                	neg    %eax
  801962:	eb 03                	jmp    801967 <strtol+0x144>
  801964:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801967:	c9                   	leave  
  801968:	c3                   	ret    

00801969 <ltostr>:

void
ltostr(long value, char *str)
{
  801969:	55                   	push   %ebp
  80196a:	89 e5                	mov    %esp,%ebp
  80196c:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80196f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801976:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80197d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801981:	79 13                	jns    801996 <ltostr+0x2d>
	{
		neg = 1;
  801983:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80198a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80198d:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801990:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801993:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801996:	8b 45 08             	mov    0x8(%ebp),%eax
  801999:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80199e:	99                   	cltd   
  80199f:	f7 f9                	idiv   %ecx
  8019a1:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8019a4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019a7:	8d 50 01             	lea    0x1(%eax),%edx
  8019aa:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019ad:	89 c2                	mov    %eax,%edx
  8019af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b2:	01 d0                	add    %edx,%eax
  8019b4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8019b7:	83 c2 30             	add    $0x30,%edx
  8019ba:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8019bc:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8019bf:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8019c4:	f7 e9                	imul   %ecx
  8019c6:	c1 fa 02             	sar    $0x2,%edx
  8019c9:	89 c8                	mov    %ecx,%eax
  8019cb:	c1 f8 1f             	sar    $0x1f,%eax
  8019ce:	29 c2                	sub    %eax,%edx
  8019d0:	89 d0                	mov    %edx,%eax
  8019d2:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8019d5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8019d9:	75 bb                	jne    801996 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8019db:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8019e2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019e5:	48                   	dec    %eax
  8019e6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8019e9:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8019ed:	74 3d                	je     801a2c <ltostr+0xc3>
		start = 1 ;
  8019ef:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8019f6:	eb 34                	jmp    801a2c <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8019f8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8019fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019fe:	01 d0                	add    %edx,%eax
  801a00:	8a 00                	mov    (%eax),%al
  801a02:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801a05:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a08:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a0b:	01 c2                	add    %eax,%edx
  801a0d:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801a10:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a13:	01 c8                	add    %ecx,%eax
  801a15:	8a 00                	mov    (%eax),%al
  801a17:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801a19:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a1f:	01 c2                	add    %eax,%edx
  801a21:	8a 45 eb             	mov    -0x15(%ebp),%al
  801a24:	88 02                	mov    %al,(%edx)
		start++ ;
  801a26:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801a29:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801a2c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a2f:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a32:	7c c4                	jl     8019f8 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801a34:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801a37:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a3a:	01 d0                	add    %edx,%eax
  801a3c:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801a3f:	90                   	nop
  801a40:	c9                   	leave  
  801a41:	c3                   	ret    

00801a42 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801a42:	55                   	push   %ebp
  801a43:	89 e5                	mov    %esp,%ebp
  801a45:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801a48:	ff 75 08             	pushl  0x8(%ebp)
  801a4b:	e8 c4 f9 ff ff       	call   801414 <strlen>
  801a50:	83 c4 04             	add    $0x4,%esp
  801a53:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801a56:	ff 75 0c             	pushl  0xc(%ebp)
  801a59:	e8 b6 f9 ff ff       	call   801414 <strlen>
  801a5e:	83 c4 04             	add    $0x4,%esp
  801a61:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801a64:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801a6b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a72:	eb 17                	jmp    801a8b <strcconcat+0x49>
		final[s] = str1[s] ;
  801a74:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a77:	8b 45 10             	mov    0x10(%ebp),%eax
  801a7a:	01 c2                	add    %eax,%edx
  801a7c:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801a7f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a82:	01 c8                	add    %ecx,%eax
  801a84:	8a 00                	mov    (%eax),%al
  801a86:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801a88:	ff 45 fc             	incl   -0x4(%ebp)
  801a8b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a8e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801a91:	7c e1                	jl     801a74 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801a93:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801a9a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801aa1:	eb 1f                	jmp    801ac2 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801aa3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801aa6:	8d 50 01             	lea    0x1(%eax),%edx
  801aa9:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801aac:	89 c2                	mov    %eax,%edx
  801aae:	8b 45 10             	mov    0x10(%ebp),%eax
  801ab1:	01 c2                	add    %eax,%edx
  801ab3:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801ab6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ab9:	01 c8                	add    %ecx,%eax
  801abb:	8a 00                	mov    (%eax),%al
  801abd:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801abf:	ff 45 f8             	incl   -0x8(%ebp)
  801ac2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ac5:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801ac8:	7c d9                	jl     801aa3 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801aca:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801acd:	8b 45 10             	mov    0x10(%ebp),%eax
  801ad0:	01 d0                	add    %edx,%eax
  801ad2:	c6 00 00             	movb   $0x0,(%eax)
}
  801ad5:	90                   	nop
  801ad6:	c9                   	leave  
  801ad7:	c3                   	ret    

00801ad8 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801ad8:	55                   	push   %ebp
  801ad9:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801adb:	8b 45 14             	mov    0x14(%ebp),%eax
  801ade:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801ae4:	8b 45 14             	mov    0x14(%ebp),%eax
  801ae7:	8b 00                	mov    (%eax),%eax
  801ae9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801af0:	8b 45 10             	mov    0x10(%ebp),%eax
  801af3:	01 d0                	add    %edx,%eax
  801af5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801afb:	eb 0c                	jmp    801b09 <strsplit+0x31>
			*string++ = 0;
  801afd:	8b 45 08             	mov    0x8(%ebp),%eax
  801b00:	8d 50 01             	lea    0x1(%eax),%edx
  801b03:	89 55 08             	mov    %edx,0x8(%ebp)
  801b06:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b09:	8b 45 08             	mov    0x8(%ebp),%eax
  801b0c:	8a 00                	mov    (%eax),%al
  801b0e:	84 c0                	test   %al,%al
  801b10:	74 18                	je     801b2a <strsplit+0x52>
  801b12:	8b 45 08             	mov    0x8(%ebp),%eax
  801b15:	8a 00                	mov    (%eax),%al
  801b17:	0f be c0             	movsbl %al,%eax
  801b1a:	50                   	push   %eax
  801b1b:	ff 75 0c             	pushl  0xc(%ebp)
  801b1e:	e8 83 fa ff ff       	call   8015a6 <strchr>
  801b23:	83 c4 08             	add    $0x8,%esp
  801b26:	85 c0                	test   %eax,%eax
  801b28:	75 d3                	jne    801afd <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801b2a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b2d:	8a 00                	mov    (%eax),%al
  801b2f:	84 c0                	test   %al,%al
  801b31:	74 5a                	je     801b8d <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801b33:	8b 45 14             	mov    0x14(%ebp),%eax
  801b36:	8b 00                	mov    (%eax),%eax
  801b38:	83 f8 0f             	cmp    $0xf,%eax
  801b3b:	75 07                	jne    801b44 <strsplit+0x6c>
		{
			return 0;
  801b3d:	b8 00 00 00 00       	mov    $0x0,%eax
  801b42:	eb 66                	jmp    801baa <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801b44:	8b 45 14             	mov    0x14(%ebp),%eax
  801b47:	8b 00                	mov    (%eax),%eax
  801b49:	8d 48 01             	lea    0x1(%eax),%ecx
  801b4c:	8b 55 14             	mov    0x14(%ebp),%edx
  801b4f:	89 0a                	mov    %ecx,(%edx)
  801b51:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b58:	8b 45 10             	mov    0x10(%ebp),%eax
  801b5b:	01 c2                	add    %eax,%edx
  801b5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801b60:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b62:	eb 03                	jmp    801b67 <strsplit+0x8f>
			string++;
  801b64:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b67:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6a:	8a 00                	mov    (%eax),%al
  801b6c:	84 c0                	test   %al,%al
  801b6e:	74 8b                	je     801afb <strsplit+0x23>
  801b70:	8b 45 08             	mov    0x8(%ebp),%eax
  801b73:	8a 00                	mov    (%eax),%al
  801b75:	0f be c0             	movsbl %al,%eax
  801b78:	50                   	push   %eax
  801b79:	ff 75 0c             	pushl  0xc(%ebp)
  801b7c:	e8 25 fa ff ff       	call   8015a6 <strchr>
  801b81:	83 c4 08             	add    $0x8,%esp
  801b84:	85 c0                	test   %eax,%eax
  801b86:	74 dc                	je     801b64 <strsplit+0x8c>
			string++;
	}
  801b88:	e9 6e ff ff ff       	jmp    801afb <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801b8d:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801b8e:	8b 45 14             	mov    0x14(%ebp),%eax
  801b91:	8b 00                	mov    (%eax),%eax
  801b93:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b9a:	8b 45 10             	mov    0x10(%ebp),%eax
  801b9d:	01 d0                	add    %edx,%eax
  801b9f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801ba5:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801baa:	c9                   	leave  
  801bab:	c3                   	ret    

00801bac <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801bac:	55                   	push   %ebp
  801bad:	89 e5                	mov    %esp,%ebp
  801baf:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801bb2:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801bb8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801bbf:	eb 4a                	jmp    801c0b <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801bc1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bc4:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc7:	01 c2                	add    %eax,%edx
  801bc9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801bcc:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bcf:	01 c8                	add    %ecx,%eax
  801bd1:	8a 00                	mov    (%eax),%al
  801bd3:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801bd5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bd8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bdb:	01 d0                	add    %edx,%eax
  801bdd:	8a 00                	mov    (%eax),%al
  801bdf:	3c 40                	cmp    $0x40,%al
  801be1:	7e 25                	jle    801c08 <str2lower+0x5c>
  801be3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801be6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801be9:	01 d0                	add    %edx,%eax
  801beb:	8a 00                	mov    (%eax),%al
  801bed:	3c 5a                	cmp    $0x5a,%al
  801bef:	7f 17                	jg     801c08 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801bf1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bf4:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf7:	01 d0                	add    %edx,%eax
  801bf9:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801bfc:	8b 55 08             	mov    0x8(%ebp),%edx
  801bff:	01 ca                	add    %ecx,%edx
  801c01:	8a 12                	mov    (%edx),%dl
  801c03:	83 c2 20             	add    $0x20,%edx
  801c06:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801c08:	ff 45 fc             	incl   -0x4(%ebp)
  801c0b:	ff 75 0c             	pushl  0xc(%ebp)
  801c0e:	e8 01 f8 ff ff       	call   801414 <strlen>
  801c13:	83 c4 04             	add    $0x4,%esp
  801c16:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801c19:	7f a6                	jg     801bc1 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801c1b:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c1e:	c9                   	leave  
  801c1f:	c3                   	ret    

00801c20 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801c20:	55                   	push   %ebp
  801c21:	89 e5                	mov    %esp,%ebp
  801c23:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801c26:	a1 10 40 80 00       	mov    0x804010,%eax
  801c2b:	85 c0                	test   %eax,%eax
  801c2d:	74 2d                	je     801c5c <uheap_init+0x3c>
	{
		buddy_init();
  801c2f:	e8 38 0d 00 00       	call   80296c <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801c34:	e8 e2 0b 00 00       	call   80281b <sys_get_uheap_strategy>
  801c39:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801c3e:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801c45:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801c48:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801c4f:	00 00 80 
		__firstTimeFlag = 0;
  801c52:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801c59:	00 00 00 
	}
}
  801c5c:	90                   	nop
  801c5d:	c9                   	leave  
  801c5e:	c3                   	ret    

00801c5f <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801c5f:	55                   	push   %ebp
  801c60:	89 e5                	mov    %esp,%ebp
  801c62:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801c65:	8b 45 08             	mov    0x8(%ebp),%eax
  801c68:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801c6b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c6e:	05 00 00 00 80       	add    $0x80000000,%eax
  801c73:	c1 e8 0c             	shr    $0xc,%eax
  801c76:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801c79:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c7c:	c9                   	leave  
  801c7d:	c3                   	ret    

00801c7e <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801c7e:	55                   	push   %ebp
  801c7f:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801c81:	8b 45 08             	mov    0x8(%ebp),%eax
  801c84:	05 00 00 08 00       	add    $0x80000,%eax
  801c89:	c1 e0 0c             	shl    $0xc,%eax
}
  801c8c:	5d                   	pop    %ebp
  801c8d:	c3                   	ret    

00801c8e <uremgap>:

void uremgap(uint32 curgap)
{
  801c8e:	55                   	push   %ebp
  801c8f:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801c91:	8b 45 08             	mov    0x8(%ebp),%eax
  801c94:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801c9b:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ca0:	74 1d                	je     801cbf <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801ca2:	8b 45 08             	mov    0x8(%ebp),%eax
  801ca5:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cac:	8b 55 08             	mov    0x8(%ebp),%edx
  801caf:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801cb6:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801cbd:	eb 0f                	jmp    801cce <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801cbf:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc2:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801cc9:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801cce:	8b 45 08             	mov    0x8(%ebp),%eax
  801cd1:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801cd8:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cdd:	74 1d                	je     801cfc <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce2:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801ce9:	8b 55 08             	mov    0x8(%ebp),%edx
  801cec:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801cf3:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801cfa:	eb 0f                	jmp    801d0b <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801cfc:	8b 45 08             	mov    0x8(%ebp),%eax
  801cff:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801d06:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801d0b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d0e:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801d15:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801d19:	8b 45 08             	mov    0x8(%ebp),%eax
  801d1c:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801d23:	00 00 00 a0 
}
  801d27:	90                   	nop
  801d28:	5d                   	pop    %ebp
  801d29:	c3                   	ret    

00801d2a <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801d2a:	55                   	push   %ebp
  801d2b:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801d2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d30:	8b 55 08             	mov    0x8(%ebp),%edx
  801d33:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801d3a:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801d41:	75 1a                	jne    801d5d <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801d43:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801d49:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d4c:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801d53:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d56:	a3 08 40 80 00       	mov    %eax,0x804008
  801d5b:	eb 21                	jmp    801d7e <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801d5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801d60:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801d67:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d6a:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801d71:	8b 45 08             	mov    0x8(%ebp),%eax
  801d74:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d77:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801d7e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d81:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801d88:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d8d:	74 16                	je     801da5 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801d8f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d92:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801d99:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d9c:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801da3:	eb 08                	jmp    801dad <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801da5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801da8:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801dad:	90                   	nop
  801dae:	5d                   	pop    %ebp
  801daf:	c3                   	ret    

00801db0 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801db0:	55                   	push   %ebp
  801db1:	89 e5                	mov    %esp,%ebp
  801db3:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801db6:	83 ec 0c             	sub    $0xc,%esp
  801db9:	68 00 10 00 00       	push   $0x1000
  801dbe:	e8 6a 00 00 00       	call   801e2d <malloc>
  801dc3:	83 c4 10             	add    $0x10,%esp
  801dc6:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801dc9:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801dcd:	75 07                	jne    801dd6 <create_buddy_space+0x26>
  801dcf:	b8 00 00 00 00       	mov    $0x0,%eax
  801dd4:	eb 22                	jmp    801df8 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801dd6:	83 ec 0c             	sub    $0xc,%esp
  801dd9:	ff 75 f4             	pushl  -0xc(%ebp)
  801ddc:	e8 7e fe ff ff       	call   801c5f <ugetindex>
  801de1:	83 c4 10             	add    $0x10,%esp
  801de4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801de7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dea:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801df1:	01 00 00 00 
	return va;
  801df5:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801df8:	c9                   	leave  
  801df9:	c3                   	ret    

00801dfa <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801dfa:	55                   	push   %ebp
  801dfb:	89 e5                	mov    %esp,%ebp
  801dfd:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801e00:	ff 75 08             	pushl  0x8(%ebp)
  801e03:	e8 57 fe ff ff       	call   801c5f <ugetindex>
  801e08:	83 c4 04             	add    $0x4,%esp
  801e0b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801e0e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e11:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801e18:	00 00 00 00 
	free(va);
  801e1c:	83 ec 0c             	sub    $0xc,%esp
  801e1f:	ff 75 08             	pushl  0x8(%ebp)
  801e22:	e8 4c 02 00 00       	call   802073 <free>
  801e27:	83 c4 10             	add    $0x10,%esp
}
  801e2a:	90                   	nop
  801e2b:	c9                   	leave  
  801e2c:	c3                   	ret    

00801e2d <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801e2d:	55                   	push   %ebp
  801e2e:	89 e5                	mov    %esp,%ebp
  801e30:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e33:	e8 e8 fd ff ff       	call   801c20 <uheap_init>
	if (size == 0) return NULL ;
  801e38:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e3c:	75 0a                	jne    801e48 <malloc+0x1b>
  801e3e:	b8 00 00 00 00       	mov    $0x0,%eax
  801e43:	e9 29 02 00 00       	jmp    802071 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801e48:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801e4f:	77 13                	ja     801e64 <malloc+0x37>
  801e51:	83 ec 0c             	sub    $0xc,%esp
  801e54:	ff 75 08             	pushl  0x8(%ebp)
  801e57:	e8 ca 0b 00 00       	call   802a26 <alloc_block>
  801e5c:	83 c4 10             	add    $0x10,%esp
  801e5f:	e9 0d 02 00 00       	jmp    802071 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801e64:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801e6b:	76 0a                	jbe    801e77 <malloc+0x4a>
  801e6d:	b8 00 00 00 00       	mov    $0x0,%eax
  801e72:	e9 fa 01 00 00       	jmp    802071 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801e77:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801e7e:	8b 55 08             	mov    0x8(%ebp),%edx
  801e81:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e84:	01 d0                	add    %edx,%eax
  801e86:	48                   	dec    %eax
  801e87:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801e8a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e8d:	ba 00 00 00 00       	mov    $0x0,%edx
  801e92:	f7 75 ec             	divl   -0x14(%ebp)
  801e95:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e98:	29 d0                	sub    %edx,%eax
  801e9a:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801e9d:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801ea4:	a1 08 40 80 00       	mov    0x804008,%eax
  801ea9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801eac:	eb 4b                	jmp    801ef9 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801eae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eb1:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801eb8:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ebb:	75 08                	jne    801ec5 <malloc+0x98>
			mx = cur;
  801ebd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ec0:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801ec3:	eb 3d                	jmp    801f02 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801ec5:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801ecc:	74 18                	je     801ee6 <malloc+0xb9>
  801ece:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ed1:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801ed8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801edb:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ee2:	39 c2                	cmp    %eax,%edx
  801ee4:	73 06                	jae    801eec <malloc+0xbf>
  801ee6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ee9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801eec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eef:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801ef6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ef9:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801f00:	75 ac                	jne    801eae <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801f02:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f09:	0f 84 a3 00 00 00    	je     801fb2 <malloc+0x185>
  801f0f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f12:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f19:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f1c:	0f 86 90 00 00 00    	jbe    801fb2 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801f22:	83 ec 0c             	sub    $0xc,%esp
  801f25:	ff 75 f0             	pushl  -0x10(%ebp)
  801f28:	e8 51 fd ff ff       	call   801c7e <ugetaddr>
  801f2d:	83 c4 10             	add    $0x10,%esp
  801f30:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801f33:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f36:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f3d:	2b 45 08             	sub    0x8(%ebp),%eax
  801f40:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801f43:	8b 45 08             	mov    0x8(%ebp),%eax
  801f46:	c1 e8 0c             	shr    $0xc,%eax
  801f49:	89 c2                	mov    %eax,%edx
  801f4b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f4e:	01 d0                	add    %edx,%eax
  801f50:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801f53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f56:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801f5d:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801f60:	83 ec 0c             	sub    $0xc,%esp
  801f63:	ff 75 f0             	pushl  -0x10(%ebp)
  801f66:	e8 23 fd ff ff       	call   801c8e <uremgap>
  801f6b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f71:	8b 55 08             	mov    0x8(%ebp),%edx
  801f74:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801f7b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f7e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801f81:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801f88:	83 ec 08             	sub    $0x8,%esp
  801f8b:	ff 75 dc             	pushl  -0x24(%ebp)
  801f8e:	ff 75 d8             	pushl  -0x28(%ebp)
  801f91:	e8 94 fd ff ff       	call   801d2a <uaddgap>
  801f96:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801f99:	83 ec 08             	sub    $0x8,%esp
  801f9c:	ff 75 08             	pushl  0x8(%ebp)
  801f9f:	ff 75 e4             	pushl  -0x1c(%ebp)
  801fa2:	e8 a9 09 00 00       	call   802950 <sys_allocate_user_mem>
  801fa7:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801faa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801fad:	e9 bf 00 00 00       	jmp    802071 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801fb2:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801fb9:	74 51                	je     80200c <malloc+0x1df>
  801fbb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fbe:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801fc5:	3b 45 08             	cmp    0x8(%ebp),%eax
  801fc8:	75 42                	jne    80200c <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801fca:	83 ec 0c             	sub    $0xc,%esp
  801fcd:	ff 75 f0             	pushl  -0x10(%ebp)
  801fd0:	e8 a9 fc ff ff       	call   801c7e <ugetaddr>
  801fd5:	83 c4 10             	add    $0x10,%esp
  801fd8:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801fdb:	83 ec 0c             	sub    $0xc,%esp
  801fde:	ff 75 f0             	pushl  -0x10(%ebp)
  801fe1:	e8 a8 fc ff ff       	call   801c8e <uremgap>
  801fe6:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801fe9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fec:	8b 55 08             	mov    0x8(%ebp),%edx
  801fef:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801ff6:	83 ec 08             	sub    $0x8,%esp
  801ff9:	ff 75 08             	pushl  0x8(%ebp)
  801ffc:	ff 75 d4             	pushl  -0x2c(%ebp)
  801fff:	e8 4c 09 00 00       	call   802950 <sys_allocate_user_mem>
  802004:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802007:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80200a:	eb 65                	jmp    802071 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80200c:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802011:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802016:	29 c2                	sub    %eax,%edx
  802018:	89 d0                	mov    %edx,%eax
  80201a:	3b 45 08             	cmp    0x8(%ebp),%eax
  80201d:	73 07                	jae    802026 <malloc+0x1f9>
  80201f:	b8 00 00 00 00       	mov    $0x0,%eax
  802024:	eb 4b                	jmp    802071 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  802026:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80202b:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80202e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802031:	83 ec 0c             	sub    $0xc,%esp
  802034:	50                   	push   %eax
  802035:	e8 25 fc ff ff       	call   801c5f <ugetindex>
  80203a:	83 c4 10             	add    $0x10,%esp
  80203d:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  802040:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802043:	8b 55 08             	mov    0x8(%ebp),%edx
  802046:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  80204d:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  802053:	8b 45 08             	mov    0x8(%ebp),%eax
  802056:	01 d0                	add    %edx,%eax
  802058:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  80205d:	83 ec 08             	sub    $0x8,%esp
  802060:	ff 75 08             	pushl  0x8(%ebp)
  802063:	ff 75 d0             	pushl  -0x30(%ebp)
  802066:	e8 e5 08 00 00       	call   802950 <sys_allocate_user_mem>
  80206b:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80206e:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  802071:	c9                   	leave  
  802072:	c3                   	ret    

00802073 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  802073:	55                   	push   %ebp
  802074:	89 e5                	mov    %esp,%ebp
  802076:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  802079:	8b 45 08             	mov    0x8(%ebp),%eax
  80207c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80207f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802082:	85 c0                	test   %eax,%eax
  802084:	0f 89 fd 01 00 00    	jns    802287 <free+0x214>
  80208a:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80208f:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  802092:	0f 83 ef 01 00 00    	jae    802287 <free+0x214>
  802098:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80209c:	0f 84 e5 01 00 00    	je     802287 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8020a2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020a5:	50                   	push   %eax
  8020a6:	e8 b4 fb ff ff       	call   801c5f <ugetindex>
  8020ab:	83 c4 04             	add    $0x4,%esp
  8020ae:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8020b1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020b4:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  8020bb:	85 c0                	test   %eax,%eax
  8020bd:	74 13                	je     8020d2 <free+0x5f>
		free_block(virtual_address);
  8020bf:	83 ec 0c             	sub    $0xc,%esp
  8020c2:	ff 75 08             	pushl  0x8(%ebp)
  8020c5:	e8 12 0e 00 00       	call   802edc <free_block>
  8020ca:	83 c4 10             	add    $0x10,%esp
		return;
  8020cd:	e9 b9 01 00 00       	jmp    80228b <free+0x218>
	}
	uint32 size = usz[index];
  8020d2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020d5:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020dc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8020df:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020e2:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8020e5:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8020ec:	a1 08 40 80 00       	mov    0x804008,%eax
  8020f1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8020f4:	eb 1b                	jmp    802111 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8020f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020f9:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8020fc:	73 1e                	jae    80211c <free+0xa9>
  8020fe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802101:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802104:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802107:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80210e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802111:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802118:	75 dc                	jne    8020f6 <free+0x83>
  80211a:	eb 01                	jmp    80211d <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80211c:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80211d:	83 ec 08             	sub    $0x8,%esp
  802120:	ff 75 e0             	pushl  -0x20(%ebp)
  802123:	ff 75 f0             	pushl  -0x10(%ebp)
  802126:	e8 ff fb ff ff       	call   801d2a <uaddgap>
  80212b:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80212e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802131:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802138:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80213b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80213e:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  802145:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802148:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80214f:	74 55                	je     8021a6 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802151:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802154:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80215b:	c1 e8 0c             	shr    $0xc,%eax
  80215e:	89 c2                	mov    %eax,%edx
  802160:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802163:	01 d0                	add    %edx,%eax
  802165:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802168:	75 3c                	jne    8021a6 <free+0x133>
			usz[cur] += usz[nxt];
  80216a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80216d:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802174:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802177:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80217e:	01 c2                	add    %eax,%edx
  802180:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802183:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  80218a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80218d:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802194:	00 00 00 00 
			uremgap(nxt);
  802198:	83 ec 0c             	sub    $0xc,%esp
  80219b:	ff 75 dc             	pushl  -0x24(%ebp)
  80219e:	e8 eb fa ff ff       	call   801c8e <uremgap>
  8021a3:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8021a6:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8021ad:	74 5b                	je     80220a <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8021af:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021b2:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8021b9:	c1 e8 0c             	shr    $0xc,%eax
  8021bc:	89 c2                	mov    %eax,%edx
  8021be:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021c1:	01 d0                	add    %edx,%eax
  8021c3:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8021c6:	75 42                	jne    80220a <free+0x197>
			usz[prv] += usz[cur];
  8021c8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021cb:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8021d2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021d5:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8021dc:	01 c2                	add    %eax,%edx
  8021de:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021e1:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  8021e8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021eb:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8021f2:	00 00 00 00 
			uremgap(cur);
  8021f6:	83 ec 0c             	sub    $0xc,%esp
  8021f9:	ff 75 e0             	pushl  -0x20(%ebp)
  8021fc:	e8 8d fa ff ff       	call   801c8e <uremgap>
  802201:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802204:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802207:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80220a:	83 ec 08             	sub    $0x8,%esp
  80220d:	ff 75 e4             	pushl  -0x1c(%ebp)
  802210:	ff 75 ec             	pushl  -0x14(%ebp)
  802213:	e8 1c 07 00 00       	call   802934 <sys_free_user_mem>
  802218:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80221b:	eb 5c                	jmp    802279 <free+0x206>
		uint32 tmp = ULastGap;
  80221d:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802222:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802225:	83 ec 0c             	sub    $0xc,%esp
  802228:	ff 75 d4             	pushl  -0x2c(%ebp)
  80222b:	e8 4e fa ff ff       	call   801c7e <ugetaddr>
  802230:	83 c4 10             	add    $0x10,%esp
  802233:	89 c2                	mov    %eax,%edx
  802235:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802238:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80223f:	01 c2                	add    %eax,%edx
  802241:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802246:	39 c2                	cmp    %eax,%edx
  802248:	75 40                	jne    80228a <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  80224a:	83 ec 0c             	sub    $0xc,%esp
  80224d:	ff 75 d4             	pushl  -0x2c(%ebp)
  802250:	e8 29 fa ff ff       	call   801c7e <ugetaddr>
  802255:	83 c4 10             	add    $0x10,%esp
  802258:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  80225d:	83 ec 0c             	sub    $0xc,%esp
  802260:	ff 75 d4             	pushl  -0x2c(%ebp)
  802263:	e8 26 fa ff ff       	call   801c8e <uremgap>
  802268:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  80226b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80226e:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802275:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802279:	a1 0c 40 80 00       	mov    0x80400c,%eax
  80227e:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802283:	75 98                	jne    80221d <free+0x1aa>
  802285:	eb 04                	jmp    80228b <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802287:	90                   	nop
  802288:	eb 01                	jmp    80228b <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80228a:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  80228b:	c9                   	leave  
  80228c:	c3                   	ret    

0080228d <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80228d:	55                   	push   %ebp
  80228e:	89 e5                	mov    %esp,%ebp
  802290:	83 ec 38             	sub    $0x38,%esp
  802293:	8b 45 10             	mov    0x10(%ebp),%eax
  802296:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802299:	e8 82 f9 ff ff       	call   801c20 <uheap_init>
	if (size == 0) return NULL ;
  80229e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022a2:	75 0a                	jne    8022ae <smalloc+0x21>
  8022a4:	b8 00 00 00 00       	mov    $0x0,%eax
  8022a9:	e9 87 00 00 00       	jmp    802335 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8022ae:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8022b5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022b8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022bb:	01 d0                	add    %edx,%eax
  8022bd:	48                   	dec    %eax
  8022be:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8022c1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022c4:	ba 00 00 00 00       	mov    $0x0,%edx
  8022c9:	f7 75 f4             	divl   -0xc(%ebp)
  8022cc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022cf:	29 d0                	sub    %edx,%eax
  8022d1:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8022d4:	83 ec 0c             	sub    $0xc,%esp
  8022d7:	ff 75 ec             	pushl  -0x14(%ebp)
  8022da:	e8 4e fb ff ff       	call   801e2d <malloc>
  8022df:	83 c4 10             	add    $0x10,%esp
  8022e2:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8022e5:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8022e9:	75 07                	jne    8022f2 <smalloc+0x65>
  8022eb:	b8 00 00 00 00       	mov    $0x0,%eax
  8022f0:	eb 43                	jmp    802335 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8022f2:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8022f6:	ff 75 e8             	pushl  -0x18(%ebp)
  8022f9:	50                   	push   %eax
  8022fa:	ff 75 0c             	pushl  0xc(%ebp)
  8022fd:	ff 75 08             	pushl  0x8(%ebp)
  802300:	e8 eb 02 00 00       	call   8025f0 <sys_create_shared_object>
  802305:	83 c4 10             	add    $0x10,%esp
  802308:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  80230b:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  80230f:	74 0c                	je     80231d <smalloc+0x90>
  802311:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  802315:	74 06                	je     80231d <smalloc+0x90>
  802317:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  80231b:	75 15                	jne    802332 <smalloc+0xa5>
		free(va);
  80231d:	83 ec 0c             	sub    $0xc,%esp
  802320:	ff 75 e8             	pushl  -0x18(%ebp)
  802323:	e8 4b fd ff ff       	call   802073 <free>
  802328:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80232b:	b8 00 00 00 00       	mov    $0x0,%eax
  802330:	eb 03                	jmp    802335 <smalloc+0xa8>
	}
	return va;
  802332:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802335:	c9                   	leave  
  802336:	c3                   	ret    

00802337 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802337:	55                   	push   %ebp
  802338:	89 e5                	mov    %esp,%ebp
  80233a:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80233d:	e8 de f8 ff ff       	call   801c20 <uheap_init>
	//==============================================================
	int size = 0;
  802342:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802349:	8b 45 08             	mov    0x8(%ebp),%eax
  80234c:	83 ec 04             	sub    $0x4,%esp
  80234f:	8d 55 e0             	lea    -0x20(%ebp),%edx
  802352:	52                   	push   %edx
  802353:	ff 75 0c             	pushl  0xc(%ebp)
  802356:	50                   	push   %eax
  802357:	e8 be 02 00 00       	call   80261a <sys_get_share_info>
  80235c:	83 c4 10             	add    $0x10,%esp
  80235f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  802362:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  802366:	75 07                	jne    80236f <sget+0x38>
  802368:	b8 00 00 00 00       	mov    $0x0,%eax
  80236d:	eb 6b                	jmp    8023da <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80236f:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802376:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802379:	89 c2                	mov    %eax,%edx
  80237b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80237e:	01 d0                	add    %edx,%eax
  802380:	48                   	dec    %eax
  802381:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802384:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802387:	ba 00 00 00 00       	mov    $0x0,%edx
  80238c:	f7 75 f0             	divl   -0x10(%ebp)
  80238f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802392:	29 d0                	sub    %edx,%eax
  802394:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802397:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80239a:	83 ec 0c             	sub    $0xc,%esp
  80239d:	50                   	push   %eax
  80239e:	e8 8a fa ff ff       	call   801e2d <malloc>
  8023a3:	83 c4 10             	add    $0x10,%esp
  8023a6:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8023a9:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8023ad:	75 07                	jne    8023b6 <sget+0x7f>
  8023af:	b8 00 00 00 00       	mov    $0x0,%eax
  8023b4:	eb 24                	jmp    8023da <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8023b6:	83 ec 08             	sub    $0x8,%esp
  8023b9:	ff 75 e8             	pushl  -0x18(%ebp)
  8023bc:	ff 75 f4             	pushl  -0xc(%ebp)
  8023bf:	e8 74 02 00 00       	call   802638 <sys_get_shared_object>
  8023c4:	83 c4 10             	add    $0x10,%esp
  8023c7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8023ca:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023ce:	75 05                	jne    8023d5 <sget+0x9e>
  8023d0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023d3:	eb 05                	jmp    8023da <sget+0xa3>
	else return NULL;
  8023d5:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8023da:	c9                   	leave  
  8023db:	c3                   	ret    

008023dc <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8023dc:	55                   	push   %ebp
  8023dd:	89 e5                	mov    %esp,%ebp
  8023df:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8023e2:	83 ec 04             	sub    $0x4,%esp
  8023e5:	68 5c 3c 80 00       	push   $0x803c5c
  8023ea:	68 0b 01 00 00       	push   $0x10b
  8023ef:	68 80 3c 80 00       	push   $0x803c80
  8023f4:	e8 6c e4 ff ff       	call   800865 <_panic>

008023f9 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8023f9:	55                   	push   %ebp
  8023fa:	89 e5                	mov    %esp,%ebp
  8023fc:	57                   	push   %edi
  8023fd:	56                   	push   %esi
  8023fe:	53                   	push   %ebx
  8023ff:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802402:	8b 45 08             	mov    0x8(%ebp),%eax
  802405:	8b 55 0c             	mov    0xc(%ebp),%edx
  802408:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80240b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80240e:	8b 7d 18             	mov    0x18(%ebp),%edi
  802411:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802414:	cd 30                	int    $0x30
  802416:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802419:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80241c:	83 c4 10             	add    $0x10,%esp
  80241f:	5b                   	pop    %ebx
  802420:	5e                   	pop    %esi
  802421:	5f                   	pop    %edi
  802422:	5d                   	pop    %ebp
  802423:	c3                   	ret    

00802424 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802424:	55                   	push   %ebp
  802425:	89 e5                	mov    %esp,%ebp
  802427:	83 ec 04             	sub    $0x4,%esp
  80242a:	8b 45 10             	mov    0x10(%ebp),%eax
  80242d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802430:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802433:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802437:	8b 45 08             	mov    0x8(%ebp),%eax
  80243a:	6a 00                	push   $0x0
  80243c:	51                   	push   %ecx
  80243d:	52                   	push   %edx
  80243e:	ff 75 0c             	pushl  0xc(%ebp)
  802441:	50                   	push   %eax
  802442:	6a 00                	push   $0x0
  802444:	e8 b0 ff ff ff       	call   8023f9 <syscall>
  802449:	83 c4 18             	add    $0x18,%esp
}
  80244c:	90                   	nop
  80244d:	c9                   	leave  
  80244e:	c3                   	ret    

0080244f <sys_cgetc>:

int
sys_cgetc(void)
{
  80244f:	55                   	push   %ebp
  802450:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802452:	6a 00                	push   $0x0
  802454:	6a 00                	push   $0x0
  802456:	6a 00                	push   $0x0
  802458:	6a 00                	push   $0x0
  80245a:	6a 00                	push   $0x0
  80245c:	6a 02                	push   $0x2
  80245e:	e8 96 ff ff ff       	call   8023f9 <syscall>
  802463:	83 c4 18             	add    $0x18,%esp
}
  802466:	c9                   	leave  
  802467:	c3                   	ret    

00802468 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802468:	55                   	push   %ebp
  802469:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80246b:	6a 00                	push   $0x0
  80246d:	6a 00                	push   $0x0
  80246f:	6a 00                	push   $0x0
  802471:	6a 00                	push   $0x0
  802473:	6a 00                	push   $0x0
  802475:	6a 03                	push   $0x3
  802477:	e8 7d ff ff ff       	call   8023f9 <syscall>
  80247c:	83 c4 18             	add    $0x18,%esp
}
  80247f:	90                   	nop
  802480:	c9                   	leave  
  802481:	c3                   	ret    

00802482 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802482:	55                   	push   %ebp
  802483:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802485:	6a 00                	push   $0x0
  802487:	6a 00                	push   $0x0
  802489:	6a 00                	push   $0x0
  80248b:	6a 00                	push   $0x0
  80248d:	6a 00                	push   $0x0
  80248f:	6a 04                	push   $0x4
  802491:	e8 63 ff ff ff       	call   8023f9 <syscall>
  802496:	83 c4 18             	add    $0x18,%esp
}
  802499:	90                   	nop
  80249a:	c9                   	leave  
  80249b:	c3                   	ret    

0080249c <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80249c:	55                   	push   %ebp
  80249d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80249f:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a5:	6a 00                	push   $0x0
  8024a7:	6a 00                	push   $0x0
  8024a9:	6a 00                	push   $0x0
  8024ab:	52                   	push   %edx
  8024ac:	50                   	push   %eax
  8024ad:	6a 08                	push   $0x8
  8024af:	e8 45 ff ff ff       	call   8023f9 <syscall>
  8024b4:	83 c4 18             	add    $0x18,%esp
}
  8024b7:	c9                   	leave  
  8024b8:	c3                   	ret    

008024b9 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8024b9:	55                   	push   %ebp
  8024ba:	89 e5                	mov    %esp,%ebp
  8024bc:	56                   	push   %esi
  8024bd:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8024be:	8b 75 18             	mov    0x18(%ebp),%esi
  8024c1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8024c4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024c7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8024cd:	56                   	push   %esi
  8024ce:	53                   	push   %ebx
  8024cf:	51                   	push   %ecx
  8024d0:	52                   	push   %edx
  8024d1:	50                   	push   %eax
  8024d2:	6a 09                	push   $0x9
  8024d4:	e8 20 ff ff ff       	call   8023f9 <syscall>
  8024d9:	83 c4 18             	add    $0x18,%esp
}
  8024dc:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8024df:	5b                   	pop    %ebx
  8024e0:	5e                   	pop    %esi
  8024e1:	5d                   	pop    %ebp
  8024e2:	c3                   	ret    

008024e3 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8024e3:	55                   	push   %ebp
  8024e4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8024e6:	6a 00                	push   $0x0
  8024e8:	6a 00                	push   $0x0
  8024ea:	6a 00                	push   $0x0
  8024ec:	6a 00                	push   $0x0
  8024ee:	ff 75 08             	pushl  0x8(%ebp)
  8024f1:	6a 0a                	push   $0xa
  8024f3:	e8 01 ff ff ff       	call   8023f9 <syscall>
  8024f8:	83 c4 18             	add    $0x18,%esp
}
  8024fb:	c9                   	leave  
  8024fc:	c3                   	ret    

008024fd <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8024fd:	55                   	push   %ebp
  8024fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802500:	6a 00                	push   $0x0
  802502:	6a 00                	push   $0x0
  802504:	6a 00                	push   $0x0
  802506:	ff 75 0c             	pushl  0xc(%ebp)
  802509:	ff 75 08             	pushl  0x8(%ebp)
  80250c:	6a 0b                	push   $0xb
  80250e:	e8 e6 fe ff ff       	call   8023f9 <syscall>
  802513:	83 c4 18             	add    $0x18,%esp
}
  802516:	c9                   	leave  
  802517:	c3                   	ret    

00802518 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802518:	55                   	push   %ebp
  802519:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80251b:	6a 00                	push   $0x0
  80251d:	6a 00                	push   $0x0
  80251f:	6a 00                	push   $0x0
  802521:	6a 00                	push   $0x0
  802523:	6a 00                	push   $0x0
  802525:	6a 0c                	push   $0xc
  802527:	e8 cd fe ff ff       	call   8023f9 <syscall>
  80252c:	83 c4 18             	add    $0x18,%esp
}
  80252f:	c9                   	leave  
  802530:	c3                   	ret    

00802531 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802531:	55                   	push   %ebp
  802532:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802534:	6a 00                	push   $0x0
  802536:	6a 00                	push   $0x0
  802538:	6a 00                	push   $0x0
  80253a:	6a 00                	push   $0x0
  80253c:	6a 00                	push   $0x0
  80253e:	6a 0d                	push   $0xd
  802540:	e8 b4 fe ff ff       	call   8023f9 <syscall>
  802545:	83 c4 18             	add    $0x18,%esp
}
  802548:	c9                   	leave  
  802549:	c3                   	ret    

0080254a <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80254a:	55                   	push   %ebp
  80254b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80254d:	6a 00                	push   $0x0
  80254f:	6a 00                	push   $0x0
  802551:	6a 00                	push   $0x0
  802553:	6a 00                	push   $0x0
  802555:	6a 00                	push   $0x0
  802557:	6a 0e                	push   $0xe
  802559:	e8 9b fe ff ff       	call   8023f9 <syscall>
  80255e:	83 c4 18             	add    $0x18,%esp
}
  802561:	c9                   	leave  
  802562:	c3                   	ret    

00802563 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802563:	55                   	push   %ebp
  802564:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802566:	6a 00                	push   $0x0
  802568:	6a 00                	push   $0x0
  80256a:	6a 00                	push   $0x0
  80256c:	6a 00                	push   $0x0
  80256e:	6a 00                	push   $0x0
  802570:	6a 0f                	push   $0xf
  802572:	e8 82 fe ff ff       	call   8023f9 <syscall>
  802577:	83 c4 18             	add    $0x18,%esp
}
  80257a:	c9                   	leave  
  80257b:	c3                   	ret    

0080257c <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80257c:	55                   	push   %ebp
  80257d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80257f:	6a 00                	push   $0x0
  802581:	6a 00                	push   $0x0
  802583:	6a 00                	push   $0x0
  802585:	6a 00                	push   $0x0
  802587:	ff 75 08             	pushl  0x8(%ebp)
  80258a:	6a 10                	push   $0x10
  80258c:	e8 68 fe ff ff       	call   8023f9 <syscall>
  802591:	83 c4 18             	add    $0x18,%esp
}
  802594:	c9                   	leave  
  802595:	c3                   	ret    

00802596 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802596:	55                   	push   %ebp
  802597:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802599:	6a 00                	push   $0x0
  80259b:	6a 00                	push   $0x0
  80259d:	6a 00                	push   $0x0
  80259f:	6a 00                	push   $0x0
  8025a1:	6a 00                	push   $0x0
  8025a3:	6a 11                	push   $0x11
  8025a5:	e8 4f fe ff ff       	call   8023f9 <syscall>
  8025aa:	83 c4 18             	add    $0x18,%esp
}
  8025ad:	90                   	nop
  8025ae:	c9                   	leave  
  8025af:	c3                   	ret    

008025b0 <sys_cputc>:

void
sys_cputc(const char c)
{
  8025b0:	55                   	push   %ebp
  8025b1:	89 e5                	mov    %esp,%ebp
  8025b3:	83 ec 04             	sub    $0x4,%esp
  8025b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8025bc:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025c0:	6a 00                	push   $0x0
  8025c2:	6a 00                	push   $0x0
  8025c4:	6a 00                	push   $0x0
  8025c6:	6a 00                	push   $0x0
  8025c8:	50                   	push   %eax
  8025c9:	6a 01                	push   $0x1
  8025cb:	e8 29 fe ff ff       	call   8023f9 <syscall>
  8025d0:	83 c4 18             	add    $0x18,%esp
}
  8025d3:	90                   	nop
  8025d4:	c9                   	leave  
  8025d5:	c3                   	ret    

008025d6 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8025d6:	55                   	push   %ebp
  8025d7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8025d9:	6a 00                	push   $0x0
  8025db:	6a 00                	push   $0x0
  8025dd:	6a 00                	push   $0x0
  8025df:	6a 00                	push   $0x0
  8025e1:	6a 00                	push   $0x0
  8025e3:	6a 14                	push   $0x14
  8025e5:	e8 0f fe ff ff       	call   8023f9 <syscall>
  8025ea:	83 c4 18             	add    $0x18,%esp
}
  8025ed:	90                   	nop
  8025ee:	c9                   	leave  
  8025ef:	c3                   	ret    

008025f0 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8025f0:	55                   	push   %ebp
  8025f1:	89 e5                	mov    %esp,%ebp
  8025f3:	83 ec 04             	sub    $0x4,%esp
  8025f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8025f9:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8025fc:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8025ff:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802603:	8b 45 08             	mov    0x8(%ebp),%eax
  802606:	6a 00                	push   $0x0
  802608:	51                   	push   %ecx
  802609:	52                   	push   %edx
  80260a:	ff 75 0c             	pushl  0xc(%ebp)
  80260d:	50                   	push   %eax
  80260e:	6a 15                	push   $0x15
  802610:	e8 e4 fd ff ff       	call   8023f9 <syscall>
  802615:	83 c4 18             	add    $0x18,%esp
}
  802618:	c9                   	leave  
  802619:	c3                   	ret    

0080261a <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80261a:	55                   	push   %ebp
  80261b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80261d:	8b 55 10             	mov    0x10(%ebp),%edx
  802620:	8b 45 0c             	mov    0xc(%ebp),%eax
  802623:	6a 00                	push   $0x0
  802625:	6a 00                	push   $0x0
  802627:	52                   	push   %edx
  802628:	50                   	push   %eax
  802629:	ff 75 08             	pushl  0x8(%ebp)
  80262c:	6a 16                	push   $0x16
  80262e:	e8 c6 fd ff ff       	call   8023f9 <syscall>
  802633:	83 c4 18             	add    $0x18,%esp
}
  802636:	c9                   	leave  
  802637:	c3                   	ret    

00802638 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802638:	55                   	push   %ebp
  802639:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80263b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80263e:	8b 45 08             	mov    0x8(%ebp),%eax
  802641:	6a 00                	push   $0x0
  802643:	6a 00                	push   $0x0
  802645:	6a 00                	push   $0x0
  802647:	52                   	push   %edx
  802648:	50                   	push   %eax
  802649:	6a 17                	push   $0x17
  80264b:	e8 a9 fd ff ff       	call   8023f9 <syscall>
  802650:	83 c4 18             	add    $0x18,%esp
}
  802653:	c9                   	leave  
  802654:	c3                   	ret    

00802655 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802655:	55                   	push   %ebp
  802656:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802658:	8b 55 0c             	mov    0xc(%ebp),%edx
  80265b:	8b 45 08             	mov    0x8(%ebp),%eax
  80265e:	6a 00                	push   $0x0
  802660:	6a 00                	push   $0x0
  802662:	6a 00                	push   $0x0
  802664:	52                   	push   %edx
  802665:	50                   	push   %eax
  802666:	6a 18                	push   $0x18
  802668:	e8 8c fd ff ff       	call   8023f9 <syscall>
  80266d:	83 c4 18             	add    $0x18,%esp
}
  802670:	c9                   	leave  
  802671:	c3                   	ret    

00802672 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802672:	55                   	push   %ebp
  802673:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802675:	8b 45 08             	mov    0x8(%ebp),%eax
  802678:	6a 00                	push   $0x0
  80267a:	ff 75 14             	pushl  0x14(%ebp)
  80267d:	ff 75 10             	pushl  0x10(%ebp)
  802680:	ff 75 0c             	pushl  0xc(%ebp)
  802683:	50                   	push   %eax
  802684:	6a 19                	push   $0x19
  802686:	e8 6e fd ff ff       	call   8023f9 <syscall>
  80268b:	83 c4 18             	add    $0x18,%esp
}
  80268e:	c9                   	leave  
  80268f:	c3                   	ret    

00802690 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802690:	55                   	push   %ebp
  802691:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802693:	8b 45 08             	mov    0x8(%ebp),%eax
  802696:	6a 00                	push   $0x0
  802698:	6a 00                	push   $0x0
  80269a:	6a 00                	push   $0x0
  80269c:	6a 00                	push   $0x0
  80269e:	50                   	push   %eax
  80269f:	6a 1a                	push   $0x1a
  8026a1:	e8 53 fd ff ff       	call   8023f9 <syscall>
  8026a6:	83 c4 18             	add    $0x18,%esp
}
  8026a9:	90                   	nop
  8026aa:	c9                   	leave  
  8026ab:	c3                   	ret    

008026ac <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8026ac:	55                   	push   %ebp
  8026ad:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8026af:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b2:	6a 00                	push   $0x0
  8026b4:	6a 00                	push   $0x0
  8026b6:	6a 00                	push   $0x0
  8026b8:	6a 00                	push   $0x0
  8026ba:	50                   	push   %eax
  8026bb:	6a 1b                	push   $0x1b
  8026bd:	e8 37 fd ff ff       	call   8023f9 <syscall>
  8026c2:	83 c4 18             	add    $0x18,%esp
}
  8026c5:	c9                   	leave  
  8026c6:	c3                   	ret    

008026c7 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8026c7:	55                   	push   %ebp
  8026c8:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8026ca:	6a 00                	push   $0x0
  8026cc:	6a 00                	push   $0x0
  8026ce:	6a 00                	push   $0x0
  8026d0:	6a 00                	push   $0x0
  8026d2:	6a 00                	push   $0x0
  8026d4:	6a 05                	push   $0x5
  8026d6:	e8 1e fd ff ff       	call   8023f9 <syscall>
  8026db:	83 c4 18             	add    $0x18,%esp
}
  8026de:	c9                   	leave  
  8026df:	c3                   	ret    

008026e0 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8026e0:	55                   	push   %ebp
  8026e1:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8026e3:	6a 00                	push   $0x0
  8026e5:	6a 00                	push   $0x0
  8026e7:	6a 00                	push   $0x0
  8026e9:	6a 00                	push   $0x0
  8026eb:	6a 00                	push   $0x0
  8026ed:	6a 06                	push   $0x6
  8026ef:	e8 05 fd ff ff       	call   8023f9 <syscall>
  8026f4:	83 c4 18             	add    $0x18,%esp
}
  8026f7:	c9                   	leave  
  8026f8:	c3                   	ret    

008026f9 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8026f9:	55                   	push   %ebp
  8026fa:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8026fc:	6a 00                	push   $0x0
  8026fe:	6a 00                	push   $0x0
  802700:	6a 00                	push   $0x0
  802702:	6a 00                	push   $0x0
  802704:	6a 00                	push   $0x0
  802706:	6a 07                	push   $0x7
  802708:	e8 ec fc ff ff       	call   8023f9 <syscall>
  80270d:	83 c4 18             	add    $0x18,%esp
}
  802710:	c9                   	leave  
  802711:	c3                   	ret    

00802712 <sys_exit_env>:


void sys_exit_env(void)
{
  802712:	55                   	push   %ebp
  802713:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802715:	6a 00                	push   $0x0
  802717:	6a 00                	push   $0x0
  802719:	6a 00                	push   $0x0
  80271b:	6a 00                	push   $0x0
  80271d:	6a 00                	push   $0x0
  80271f:	6a 1c                	push   $0x1c
  802721:	e8 d3 fc ff ff       	call   8023f9 <syscall>
  802726:	83 c4 18             	add    $0x18,%esp
}
  802729:	90                   	nop
  80272a:	c9                   	leave  
  80272b:	c3                   	ret    

0080272c <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80272c:	55                   	push   %ebp
  80272d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80272f:	6a 00                	push   $0x0
  802731:	6a 00                	push   $0x0
  802733:	ff 75 10             	pushl  0x10(%ebp)
  802736:	ff 75 0c             	pushl  0xc(%ebp)
  802739:	ff 75 08             	pushl  0x8(%ebp)
  80273c:	6a 13                	push   $0x13
  80273e:	e8 b6 fc ff ff       	call   8023f9 <syscall>
  802743:	83 c4 18             	add    $0x18,%esp
	return ;
  802746:	90                   	nop
}
  802747:	c9                   	leave  
  802748:	c3                   	ret    

00802749 <sys_rcr2>:
uint32 sys_rcr2()
{
  802749:	55                   	push   %ebp
  80274a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80274c:	6a 00                	push   $0x0
  80274e:	6a 00                	push   $0x0
  802750:	6a 00                	push   $0x0
  802752:	6a 00                	push   $0x0
  802754:	6a 00                	push   $0x0
  802756:	6a 1e                	push   $0x1e
  802758:	e8 9c fc ff ff       	call   8023f9 <syscall>
  80275d:	83 c4 18             	add    $0x18,%esp
}
  802760:	c9                   	leave  
  802761:	c3                   	ret    

00802762 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802762:	55                   	push   %ebp
  802763:	89 e5                	mov    %esp,%ebp
  802765:	83 ec 04             	sub    $0x4,%esp
  802768:	8b 45 08             	mov    0x8(%ebp),%eax
  80276b:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80276e:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802772:	6a 00                	push   $0x0
  802774:	6a 00                	push   $0x0
  802776:	6a 00                	push   $0x0
  802778:	6a 00                	push   $0x0
  80277a:	50                   	push   %eax
  80277b:	6a 1f                	push   $0x1f
  80277d:	e8 77 fc ff ff       	call   8023f9 <syscall>
  802782:	83 c4 18             	add    $0x18,%esp
	return ;
  802785:	90                   	nop
}
  802786:	c9                   	leave  
  802787:	c3                   	ret    

00802788 <rsttst>:
void rsttst()
{
  802788:	55                   	push   %ebp
  802789:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80278b:	6a 00                	push   $0x0
  80278d:	6a 00                	push   $0x0
  80278f:	6a 00                	push   $0x0
  802791:	6a 00                	push   $0x0
  802793:	6a 00                	push   $0x0
  802795:	6a 21                	push   $0x21
  802797:	e8 5d fc ff ff       	call   8023f9 <syscall>
  80279c:	83 c4 18             	add    $0x18,%esp
	return ;
  80279f:	90                   	nop
}
  8027a0:	c9                   	leave  
  8027a1:	c3                   	ret    

008027a2 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8027a2:	55                   	push   %ebp
  8027a3:	89 e5                	mov    %esp,%ebp
  8027a5:	83 ec 04             	sub    $0x4,%esp
  8027a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8027ab:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8027ae:	8b 55 18             	mov    0x18(%ebp),%edx
  8027b1:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027b5:	52                   	push   %edx
  8027b6:	50                   	push   %eax
  8027b7:	ff 75 10             	pushl  0x10(%ebp)
  8027ba:	ff 75 0c             	pushl  0xc(%ebp)
  8027bd:	ff 75 08             	pushl  0x8(%ebp)
  8027c0:	6a 20                	push   $0x20
  8027c2:	e8 32 fc ff ff       	call   8023f9 <syscall>
  8027c7:	83 c4 18             	add    $0x18,%esp
	return ;
  8027ca:	90                   	nop
}
  8027cb:	c9                   	leave  
  8027cc:	c3                   	ret    

008027cd <chktst>:
void chktst(uint32 n)
{
  8027cd:	55                   	push   %ebp
  8027ce:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8027d0:	6a 00                	push   $0x0
  8027d2:	6a 00                	push   $0x0
  8027d4:	6a 00                	push   $0x0
  8027d6:	6a 00                	push   $0x0
  8027d8:	ff 75 08             	pushl  0x8(%ebp)
  8027db:	6a 22                	push   $0x22
  8027dd:	e8 17 fc ff ff       	call   8023f9 <syscall>
  8027e2:	83 c4 18             	add    $0x18,%esp
	return ;
  8027e5:	90                   	nop
}
  8027e6:	c9                   	leave  
  8027e7:	c3                   	ret    

008027e8 <inctst>:

void inctst()
{
  8027e8:	55                   	push   %ebp
  8027e9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8027eb:	6a 00                	push   $0x0
  8027ed:	6a 00                	push   $0x0
  8027ef:	6a 00                	push   $0x0
  8027f1:	6a 00                	push   $0x0
  8027f3:	6a 00                	push   $0x0
  8027f5:	6a 23                	push   $0x23
  8027f7:	e8 fd fb ff ff       	call   8023f9 <syscall>
  8027fc:	83 c4 18             	add    $0x18,%esp
	return ;
  8027ff:	90                   	nop
}
  802800:	c9                   	leave  
  802801:	c3                   	ret    

00802802 <gettst>:
uint32 gettst()
{
  802802:	55                   	push   %ebp
  802803:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802805:	6a 00                	push   $0x0
  802807:	6a 00                	push   $0x0
  802809:	6a 00                	push   $0x0
  80280b:	6a 00                	push   $0x0
  80280d:	6a 00                	push   $0x0
  80280f:	6a 24                	push   $0x24
  802811:	e8 e3 fb ff ff       	call   8023f9 <syscall>
  802816:	83 c4 18             	add    $0x18,%esp
}
  802819:	c9                   	leave  
  80281a:	c3                   	ret    

0080281b <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80281b:	55                   	push   %ebp
  80281c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80281e:	6a 00                	push   $0x0
  802820:	6a 00                	push   $0x0
  802822:	6a 00                	push   $0x0
  802824:	6a 00                	push   $0x0
  802826:	6a 00                	push   $0x0
  802828:	6a 25                	push   $0x25
  80282a:	e8 ca fb ff ff       	call   8023f9 <syscall>
  80282f:	83 c4 18             	add    $0x18,%esp
  802832:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  802837:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  80283c:	c9                   	leave  
  80283d:	c3                   	ret    

0080283e <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80283e:	55                   	push   %ebp
  80283f:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802841:	8b 45 08             	mov    0x8(%ebp),%eax
  802844:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802849:	6a 00                	push   $0x0
  80284b:	6a 00                	push   $0x0
  80284d:	6a 00                	push   $0x0
  80284f:	6a 00                	push   $0x0
  802851:	ff 75 08             	pushl  0x8(%ebp)
  802854:	6a 26                	push   $0x26
  802856:	e8 9e fb ff ff       	call   8023f9 <syscall>
  80285b:	83 c4 18             	add    $0x18,%esp
	return ;
  80285e:	90                   	nop
}
  80285f:	c9                   	leave  
  802860:	c3                   	ret    

00802861 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802861:	55                   	push   %ebp
  802862:	89 e5                	mov    %esp,%ebp
  802864:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802865:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802868:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80286b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80286e:	8b 45 08             	mov    0x8(%ebp),%eax
  802871:	6a 00                	push   $0x0
  802873:	53                   	push   %ebx
  802874:	51                   	push   %ecx
  802875:	52                   	push   %edx
  802876:	50                   	push   %eax
  802877:	6a 27                	push   $0x27
  802879:	e8 7b fb ff ff       	call   8023f9 <syscall>
  80287e:	83 c4 18             	add    $0x18,%esp
}
  802881:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802884:	c9                   	leave  
  802885:	c3                   	ret    

00802886 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802886:	55                   	push   %ebp
  802887:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802889:	8b 55 0c             	mov    0xc(%ebp),%edx
  80288c:	8b 45 08             	mov    0x8(%ebp),%eax
  80288f:	6a 00                	push   $0x0
  802891:	6a 00                	push   $0x0
  802893:	6a 00                	push   $0x0
  802895:	52                   	push   %edx
  802896:	50                   	push   %eax
  802897:	6a 28                	push   $0x28
  802899:	e8 5b fb ff ff       	call   8023f9 <syscall>
  80289e:	83 c4 18             	add    $0x18,%esp
}
  8028a1:	c9                   	leave  
  8028a2:	c3                   	ret    

008028a3 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8028a3:	55                   	push   %ebp
  8028a4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8028a6:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8028a9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8028af:	6a 00                	push   $0x0
  8028b1:	51                   	push   %ecx
  8028b2:	ff 75 10             	pushl  0x10(%ebp)
  8028b5:	52                   	push   %edx
  8028b6:	50                   	push   %eax
  8028b7:	6a 29                	push   $0x29
  8028b9:	e8 3b fb ff ff       	call   8023f9 <syscall>
  8028be:	83 c4 18             	add    $0x18,%esp
}
  8028c1:	c9                   	leave  
  8028c2:	c3                   	ret    

008028c3 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8028c3:	55                   	push   %ebp
  8028c4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8028c6:	6a 00                	push   $0x0
  8028c8:	6a 00                	push   $0x0
  8028ca:	ff 75 10             	pushl  0x10(%ebp)
  8028cd:	ff 75 0c             	pushl  0xc(%ebp)
  8028d0:	ff 75 08             	pushl  0x8(%ebp)
  8028d3:	6a 12                	push   $0x12
  8028d5:	e8 1f fb ff ff       	call   8023f9 <syscall>
  8028da:	83 c4 18             	add    $0x18,%esp
	return ;
  8028dd:	90                   	nop
}
  8028de:	c9                   	leave  
  8028df:	c3                   	ret    

008028e0 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8028e0:	55                   	push   %ebp
  8028e1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8028e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e9:	6a 00                	push   $0x0
  8028eb:	6a 00                	push   $0x0
  8028ed:	6a 00                	push   $0x0
  8028ef:	52                   	push   %edx
  8028f0:	50                   	push   %eax
  8028f1:	6a 2a                	push   $0x2a
  8028f3:	e8 01 fb ff ff       	call   8023f9 <syscall>
  8028f8:	83 c4 18             	add    $0x18,%esp
	return;
  8028fb:	90                   	nop
}
  8028fc:	c9                   	leave  
  8028fd:	c3                   	ret    

008028fe <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8028fe:	55                   	push   %ebp
  8028ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802901:	6a 00                	push   $0x0
  802903:	6a 00                	push   $0x0
  802905:	6a 00                	push   $0x0
  802907:	6a 00                	push   $0x0
  802909:	6a 00                	push   $0x0
  80290b:	6a 2b                	push   $0x2b
  80290d:	e8 e7 fa ff ff       	call   8023f9 <syscall>
  802912:	83 c4 18             	add    $0x18,%esp
}
  802915:	c9                   	leave  
  802916:	c3                   	ret    

00802917 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802917:	55                   	push   %ebp
  802918:	89 e5                	mov    %esp,%ebp
  80291a:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80291d:	83 ec 04             	sub    $0x4,%esp
  802920:	68 8c 3c 80 00       	push   $0x803c8c
  802925:	68 0a 01 00 00       	push   $0x10a
  80292a:	68 9c 3c 80 00       	push   $0x803c9c
  80292f:	e8 31 df ff ff       	call   800865 <_panic>

00802934 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802934:	55                   	push   %ebp
  802935:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802937:	6a 00                	push   $0x0
  802939:	6a 00                	push   $0x0
  80293b:	6a 00                	push   $0x0
  80293d:	ff 75 0c             	pushl  0xc(%ebp)
  802940:	ff 75 08             	pushl  0x8(%ebp)
  802943:	6a 33                	push   $0x33
  802945:	e8 af fa ff ff       	call   8023f9 <syscall>
  80294a:	83 c4 18             	add    $0x18,%esp
	return;
  80294d:	90                   	nop
}
  80294e:	c9                   	leave  
  80294f:	c3                   	ret    

00802950 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802950:	55                   	push   %ebp
  802951:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802953:	6a 00                	push   $0x0
  802955:	6a 00                	push   $0x0
  802957:	6a 00                	push   $0x0
  802959:	ff 75 0c             	pushl  0xc(%ebp)
  80295c:	ff 75 08             	pushl  0x8(%ebp)
  80295f:	6a 34                	push   $0x34
  802961:	e8 93 fa ff ff       	call   8023f9 <syscall>
  802966:	83 c4 18             	add    $0x18,%esp
	return ;
  802969:	90                   	nop
}
  80296a:	c9                   	leave  
  80296b:	c3                   	ret    

0080296c <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80296c:	55                   	push   %ebp
  80296d:	89 e5                	mov    %esp,%ebp
  80296f:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802972:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802979:	eb 36                	jmp    8029b1 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80297b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80297e:	c1 e0 04             	shl    $0x4,%eax
  802981:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802986:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80298c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80298f:	c1 e0 04             	shl    $0x4,%eax
  802992:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  802997:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80299d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029a0:	c1 e0 04             	shl    $0x4,%eax
  8029a3:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8029a8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8029ae:	ff 45 fc             	incl   -0x4(%ebp)
  8029b1:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8029b5:	7e c4                	jle    80297b <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8029b7:	90                   	nop
  8029b8:	c9                   	leave  
  8029b9:	c3                   	ret    

008029ba <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8029ba:	55                   	push   %ebp
  8029bb:	89 e5                	mov    %esp,%ebp
  8029bd:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029c0:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8029c7:	eb 24                	jmp    8029ed <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8029c9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029cc:	c1 e0 04             	shl    $0x4,%eax
  8029cf:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8029d4:	8b 00                	mov    (%eax),%eax
  8029d6:	83 ec 04             	sub    $0x4,%esp
  8029d9:	50                   	push   %eax
  8029da:	ff 75 f4             	pushl  -0xc(%ebp)
  8029dd:	68 ac 3c 80 00       	push   $0x803cac
  8029e2:	e8 4c e1 ff ff       	call   800b33 <cprintf>
  8029e7:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029ea:	ff 45 f4             	incl   -0xc(%ebp)
  8029ed:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8029f1:	7e d6                	jle    8029c9 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8029f3:	90                   	nop
  8029f4:	c9                   	leave  
  8029f5:	c3                   	ret    

008029f6 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8029f6:	55                   	push   %ebp
  8029f7:	89 e5                	mov    %esp,%ebp
  8029f9:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8029fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ff:	83 e8 0a             	sub    $0xa,%eax
  802a02:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802a05:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a08:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802a0b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a0e:	8a 00                	mov    (%eax),%al
  802a10:	0f b6 c0             	movzbl %al,%eax
  802a13:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802a16:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a19:	ba 01 00 00 00       	mov    $0x1,%edx
  802a1e:	88 c1                	mov    %al,%cl
  802a20:	d3 e2                	shl    %cl,%edx
  802a22:	89 d0                	mov    %edx,%eax

}
  802a24:	c9                   	leave  
  802a25:	c3                   	ret    

00802a26 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802a26:	55                   	push   %ebp
  802a27:	89 e5                	mov    %esp,%ebp
  802a29:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802a2c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a30:	75 0a                	jne    802a3c <alloc_block+0x16>
  802a32:	b8 00 00 00 00       	mov    $0x0,%eax
  802a37:	e9 9e 04 00 00       	jmp    802eda <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802a3c:	8b 45 08             	mov    0x8(%ebp),%eax
  802a3f:	83 c0 0a             	add    $0xa,%eax
  802a42:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a45:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802a4c:	eb 1e                	jmp    802a6c <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802a4e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a51:	ba 01 00 00 00       	mov    $0x1,%edx
  802a56:	88 c1                	mov    %al,%cl
  802a58:	d3 e2                	shl    %cl,%edx
  802a5a:	89 d0                	mov    %edx,%eax
  802a5c:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802a5f:	72 08                	jb     802a69 <alloc_block+0x43>
			level=i;
  802a61:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a64:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802a67:	eb 09                	jmp    802a72 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a69:	ff 45 f0             	incl   -0x10(%ebp)
  802a6c:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a70:	7e dc                	jle    802a4e <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802a72:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a79:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a7c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802a7f:	eb 23                	jmp    802aa4 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802a81:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a84:	c1 e0 04             	shl    $0x4,%eax
  802a87:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802a8c:	8b 00                	mov    (%eax),%eax
  802a8e:	85 c0                	test   %eax,%eax
  802a90:	74 0f                	je     802aa1 <alloc_block+0x7b>
			found = 1;
  802a92:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802a99:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a9c:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802a9f:	eb 09                	jmp    802aaa <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802aa1:	ff 45 e4             	incl   -0x1c(%ebp)
  802aa4:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802aa8:	7e d7                	jle    802a81 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802aaa:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802aae:	0f 85 4e 03 00 00    	jne    802e02 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802ab4:	e8 f7 f2 ff ff       	call   801db0 <create_buddy_space>
  802ab9:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802abc:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802ac0:	75 0a                	jne    802acc <alloc_block+0xa6>
  802ac2:	b8 00 00 00 00       	mov    $0x0,%eax
  802ac7:	e9 0e 04 00 00       	jmp    802eda <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802acc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802acf:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802ad2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ad5:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802ad8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802adb:	05 00 08 00 00       	add    $0x800,%eax
  802ae0:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802ae3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802ae6:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802ae9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802aec:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802af0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802af3:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802af6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802af9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802afd:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b00:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802b03:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802b07:	75 14                	jne    802b1d <alloc_block+0xf7>
  802b09:	83 ec 04             	sub    $0x4,%esp
  802b0c:	68 bc 3c 80 00       	push   $0x803cbc
  802b11:	6a 5a                	push   $0x5a
  802b13:	68 df 3c 80 00       	push   $0x803cdf
  802b18:	e8 48 dd ff ff       	call   800865 <_panic>
  802b1d:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802b23:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b26:	89 50 02             	mov    %edx,0x2(%eax)
  802b29:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b2c:	8b 40 02             	mov    0x2(%eax),%eax
  802b2f:	85 c0                	test   %eax,%eax
  802b31:	74 0d                	je     802b40 <alloc_block+0x11a>
  802b33:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802b38:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802b3b:	89 50 06             	mov    %edx,0x6(%eax)
  802b3e:	eb 08                	jmp    802b48 <alloc_block+0x122>
  802b40:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b43:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802b48:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b4b:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802b50:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b53:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b5a:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802b5f:	40                   	inc    %eax
  802b60:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802b65:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b69:	75 14                	jne    802b7f <alloc_block+0x159>
  802b6b:	83 ec 04             	sub    $0x4,%esp
  802b6e:	68 bc 3c 80 00       	push   $0x803cbc
  802b73:	6a 5b                	push   $0x5b
  802b75:	68 df 3c 80 00       	push   $0x803cdf
  802b7a:	e8 e6 dc ff ff       	call   800865 <_panic>
  802b7f:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802b85:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b88:	89 50 02             	mov    %edx,0x2(%eax)
  802b8b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b8e:	8b 40 02             	mov    0x2(%eax),%eax
  802b91:	85 c0                	test   %eax,%eax
  802b93:	74 0d                	je     802ba2 <alloc_block+0x17c>
  802b95:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802b9a:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802b9d:	89 50 06             	mov    %edx,0x6(%eax)
  802ba0:	eb 08                	jmp    802baa <alloc_block+0x184>
  802ba2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba5:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802baa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bad:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802bb2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bbc:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802bc1:	40                   	inc    %eax
  802bc2:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802bc7:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802bce:	e9 2f 02 00 00       	jmp    802e02 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802bd3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bd6:	c1 e0 04             	shl    $0x4,%eax
  802bd9:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802bde:	8b 00                	mov    (%eax),%eax
  802be0:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802be3:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802be7:	75 14                	jne    802bfd <alloc_block+0x1d7>
  802be9:	83 ec 04             	sub    $0x4,%esp
  802bec:	68 f7 3c 80 00       	push   $0x803cf7
  802bf1:	6a 62                	push   $0x62
  802bf3:	68 df 3c 80 00       	push   $0x803cdf
  802bf8:	e8 68 dc ff ff       	call   800865 <_panic>
  802bfd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c00:	8b 40 02             	mov    0x2(%eax),%eax
  802c03:	85 c0                	test   %eax,%eax
  802c05:	74 11                	je     802c18 <alloc_block+0x1f2>
  802c07:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c0a:	8b 40 02             	mov    0x2(%eax),%eax
  802c0d:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c10:	8b 52 06             	mov    0x6(%edx),%edx
  802c13:	89 50 06             	mov    %edx,0x6(%eax)
  802c16:	eb 14                	jmp    802c2c <alloc_block+0x206>
  802c18:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c1b:	8b 40 06             	mov    0x6(%eax),%eax
  802c1e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c21:	c1 e2 04             	shl    $0x4,%edx
  802c24:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802c2a:	89 02                	mov    %eax,(%edx)
  802c2c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c2f:	8b 40 06             	mov    0x6(%eax),%eax
  802c32:	85 c0                	test   %eax,%eax
  802c34:	74 11                	je     802c47 <alloc_block+0x221>
  802c36:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c39:	8b 40 06             	mov    0x6(%eax),%eax
  802c3c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c3f:	8b 52 02             	mov    0x2(%edx),%edx
  802c42:	89 50 02             	mov    %edx,0x2(%eax)
  802c45:	eb 14                	jmp    802c5b <alloc_block+0x235>
  802c47:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c4a:	8b 40 02             	mov    0x2(%eax),%eax
  802c4d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c50:	c1 e2 04             	shl    $0x4,%edx
  802c53:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802c59:	89 02                	mov    %eax,(%edx)
  802c5b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c5e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c65:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c68:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c6f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c72:	c1 e0 04             	shl    $0x4,%eax
  802c75:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c7a:	8b 00                	mov    (%eax),%eax
  802c7c:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c7f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c82:	c1 e0 04             	shl    $0x4,%eax
  802c85:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c8a:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802c8c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c8f:	48                   	dec    %eax
  802c90:	ba 01 00 00 00       	mov    $0x1,%edx
  802c95:	88 c1                	mov    %al,%cl
  802c97:	d3 e2                	shl    %cl,%edx
  802c99:	89 d0                	mov    %edx,%eax
  802c9b:	89 c2                	mov    %eax,%edx
  802c9d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ca0:	31 d0                	xor    %edx,%eax
  802ca2:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802ca5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ca8:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802cab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cae:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cb1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cb4:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802cb6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cb9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802cbd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cc0:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802cc4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cc7:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cca:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ccd:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802ccf:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802cd3:	75 14                	jne    802ce9 <alloc_block+0x2c3>
  802cd5:	83 ec 04             	sub    $0x4,%esp
  802cd8:	68 bc 3c 80 00       	push   $0x803cbc
  802cdd:	6a 69                	push   $0x69
  802cdf:	68 df 3c 80 00       	push   $0x803cdf
  802ce4:	e8 7c db ff ff       	call   800865 <_panic>
  802ce9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cec:	48                   	dec    %eax
  802ced:	c1 e0 04             	shl    $0x4,%eax
  802cf0:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802cf5:	8b 10                	mov    (%eax),%edx
  802cf7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cfa:	89 50 02             	mov    %edx,0x2(%eax)
  802cfd:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d00:	8b 40 02             	mov    0x2(%eax),%eax
  802d03:	85 c0                	test   %eax,%eax
  802d05:	74 16                	je     802d1d <alloc_block+0x2f7>
  802d07:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d0a:	48                   	dec    %eax
  802d0b:	c1 e0 04             	shl    $0x4,%eax
  802d0e:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d13:	8b 00                	mov    (%eax),%eax
  802d15:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802d18:	89 50 06             	mov    %edx,0x6(%eax)
  802d1b:	eb 12                	jmp    802d2f <alloc_block+0x309>
  802d1d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d20:	48                   	dec    %eax
  802d21:	c1 e0 04             	shl    $0x4,%eax
  802d24:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802d2a:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d2d:	89 02                	mov    %eax,(%edx)
  802d2f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d32:	48                   	dec    %eax
  802d33:	c1 e0 04             	shl    $0x4,%eax
  802d36:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802d3c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d3f:	89 02                	mov    %eax,(%edx)
  802d41:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d44:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d4b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d4e:	48                   	dec    %eax
  802d4f:	89 c2                	mov    %eax,%edx
  802d51:	c1 e2 04             	shl    $0x4,%edx
  802d54:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802d5a:	8b 12                	mov    (%edx),%edx
  802d5c:	42                   	inc    %edx
  802d5d:	c1 e0 04             	shl    $0x4,%eax
  802d60:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802d65:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802d67:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d6b:	75 14                	jne    802d81 <alloc_block+0x35b>
  802d6d:	83 ec 04             	sub    $0x4,%esp
  802d70:	68 bc 3c 80 00       	push   $0x803cbc
  802d75:	6a 6a                	push   $0x6a
  802d77:	68 df 3c 80 00       	push   $0x803cdf
  802d7c:	e8 e4 da ff ff       	call   800865 <_panic>
  802d81:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d84:	48                   	dec    %eax
  802d85:	c1 e0 04             	shl    $0x4,%eax
  802d88:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d8d:	8b 10                	mov    (%eax),%edx
  802d8f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d92:	89 50 02             	mov    %edx,0x2(%eax)
  802d95:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d98:	8b 40 02             	mov    0x2(%eax),%eax
  802d9b:	85 c0                	test   %eax,%eax
  802d9d:	74 16                	je     802db5 <alloc_block+0x38f>
  802d9f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802da2:	48                   	dec    %eax
  802da3:	c1 e0 04             	shl    $0x4,%eax
  802da6:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802dab:	8b 00                	mov    (%eax),%eax
  802dad:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802db0:	89 50 06             	mov    %edx,0x6(%eax)
  802db3:	eb 12                	jmp    802dc7 <alloc_block+0x3a1>
  802db5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802db8:	48                   	dec    %eax
  802db9:	c1 e0 04             	shl    $0x4,%eax
  802dbc:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802dc2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dc5:	89 02                	mov    %eax,(%edx)
  802dc7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dca:	48                   	dec    %eax
  802dcb:	c1 e0 04             	shl    $0x4,%eax
  802dce:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802dd4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dd7:	89 02                	mov    %eax,(%edx)
  802dd9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ddc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802de3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802de6:	48                   	dec    %eax
  802de7:	89 c2                	mov    %eax,%edx
  802de9:	c1 e2 04             	shl    $0x4,%edx
  802dec:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802df2:	8b 12                	mov    (%edx),%edx
  802df4:	42                   	inc    %edx
  802df5:	c1 e0 04             	shl    $0x4,%eax
  802df8:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802dfd:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802dff:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802e02:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e05:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e08:	0f 87 c5 fd ff ff    	ja     802bd3 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802e0e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e11:	c1 e0 04             	shl    $0x4,%eax
  802e14:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802e19:	8b 00                	mov    (%eax),%eax
  802e1b:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802e1e:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802e22:	75 14                	jne    802e38 <alloc_block+0x412>
  802e24:	83 ec 04             	sub    $0x4,%esp
  802e27:	68 f7 3c 80 00       	push   $0x803cf7
  802e2c:	6a 6e                	push   $0x6e
  802e2e:	68 df 3c 80 00       	push   $0x803cdf
  802e33:	e8 2d da ff ff       	call   800865 <_panic>
  802e38:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e3b:	8b 40 02             	mov    0x2(%eax),%eax
  802e3e:	85 c0                	test   %eax,%eax
  802e40:	74 11                	je     802e53 <alloc_block+0x42d>
  802e42:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e45:	8b 40 02             	mov    0x2(%eax),%eax
  802e48:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e4b:	8b 52 06             	mov    0x6(%edx),%edx
  802e4e:	89 50 06             	mov    %edx,0x6(%eax)
  802e51:	eb 14                	jmp    802e67 <alloc_block+0x441>
  802e53:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e56:	8b 40 06             	mov    0x6(%eax),%eax
  802e59:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e5c:	c1 e2 04             	shl    $0x4,%edx
  802e5f:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802e65:	89 02                	mov    %eax,(%edx)
  802e67:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e6a:	8b 40 06             	mov    0x6(%eax),%eax
  802e6d:	85 c0                	test   %eax,%eax
  802e6f:	74 11                	je     802e82 <alloc_block+0x45c>
  802e71:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e74:	8b 40 06             	mov    0x6(%eax),%eax
  802e77:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e7a:	8b 52 02             	mov    0x2(%edx),%edx
  802e7d:	89 50 02             	mov    %edx,0x2(%eax)
  802e80:	eb 14                	jmp    802e96 <alloc_block+0x470>
  802e82:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e85:	8b 40 02             	mov    0x2(%eax),%eax
  802e88:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e8b:	c1 e2 04             	shl    $0x4,%edx
  802e8e:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802e94:	89 02                	mov    %eax,(%edx)
  802e96:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e99:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ea0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ea3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802eaa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ead:	c1 e0 04             	shl    $0x4,%eax
  802eb0:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802eb5:	8b 00                	mov    (%eax),%eax
  802eb7:	8d 50 ff             	lea    -0x1(%eax),%edx
  802eba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ebd:	c1 e0 04             	shl    $0x4,%eax
  802ec0:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ec5:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802ec7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eca:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802ece:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ed1:	83 c0 0a             	add    $0xa,%eax
  802ed4:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802ed7:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802eda:	c9                   	leave  
  802edb:	c3                   	ret    

00802edc <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802edc:	55                   	push   %ebp
  802edd:	89 e5                	mov    %esp,%ebp
  802edf:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802ee2:	8b 45 08             	mov    0x8(%ebp),%eax
  802ee5:	83 e8 0a             	sub    $0xa,%eax
  802ee8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802eeb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eee:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802ef1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ef4:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802ef8:	e9 1a 01 00 00       	jmp    803017 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802efd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f00:	83 c0 0a             	add    $0xa,%eax
  802f03:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802f06:	ff 75 ec             	pushl  -0x14(%ebp)
  802f09:	e8 e8 fa ff ff       	call   8029f6 <get_block_size>
  802f0e:	83 c4 04             	add    $0x4,%esp
  802f11:	33 45 f4             	xor    -0xc(%ebp),%eax
  802f14:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802f17:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f1a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802f1d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f20:	8a 40 01             	mov    0x1(%eax),%al
  802f23:	3c 01                	cmp    $0x1,%al
  802f25:	0f 85 f9 00 00 00    	jne    803024 <free_block+0x148>
  802f2b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f2e:	8a 10                	mov    (%eax),%dl
  802f30:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f33:	8a 00                	mov    (%eax),%al
  802f35:	38 c2                	cmp    %al,%dl
  802f37:	0f 85 e7 00 00 00    	jne    803024 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802f3d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f40:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f43:	73 06                	jae    802f4b <free_block+0x6f>
  802f45:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f48:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802f4b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f4f:	75 17                	jne    802f68 <free_block+0x8c>
  802f51:	83 ec 04             	sub    $0x4,%esp
  802f54:	68 f7 3c 80 00       	push   $0x803cf7
  802f59:	68 83 00 00 00       	push   $0x83
  802f5e:	68 df 3c 80 00       	push   $0x803cdf
  802f63:	e8 fd d8 ff ff       	call   800865 <_panic>
  802f68:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f6b:	8b 40 02             	mov    0x2(%eax),%eax
  802f6e:	85 c0                	test   %eax,%eax
  802f70:	74 11                	je     802f83 <free_block+0xa7>
  802f72:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f75:	8b 40 02             	mov    0x2(%eax),%eax
  802f78:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f7b:	8b 52 06             	mov    0x6(%edx),%edx
  802f7e:	89 50 06             	mov    %edx,0x6(%eax)
  802f81:	eb 19                	jmp    802f9c <free_block+0xc0>
  802f83:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f86:	8a 00                	mov    (%eax),%al
  802f88:	0f b6 d0             	movzbl %al,%edx
  802f8b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f8e:	8b 40 06             	mov    0x6(%eax),%eax
  802f91:	c1 e2 04             	shl    $0x4,%edx
  802f94:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802f9a:	89 02                	mov    %eax,(%edx)
  802f9c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f9f:	8b 40 06             	mov    0x6(%eax),%eax
  802fa2:	85 c0                	test   %eax,%eax
  802fa4:	74 11                	je     802fb7 <free_block+0xdb>
  802fa6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fa9:	8b 40 06             	mov    0x6(%eax),%eax
  802fac:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802faf:	8b 52 02             	mov    0x2(%edx),%edx
  802fb2:	89 50 02             	mov    %edx,0x2(%eax)
  802fb5:	eb 19                	jmp    802fd0 <free_block+0xf4>
  802fb7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fba:	8a 00                	mov    (%eax),%al
  802fbc:	0f b6 d0             	movzbl %al,%edx
  802fbf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fc2:	8b 40 02             	mov    0x2(%eax),%eax
  802fc5:	c1 e2 04             	shl    $0x4,%edx
  802fc8:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802fce:	89 02                	mov    %eax,(%edx)
  802fd0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fd3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802fda:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fdd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fe4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fe7:	8a 00                	mov    (%eax),%al
  802fe9:	0f b6 c0             	movzbl %al,%eax
  802fec:	89 c2                	mov    %eax,%edx
  802fee:	c1 e2 04             	shl    $0x4,%edx
  802ff1:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802ff7:	8b 12                	mov    (%edx),%edx
  802ff9:	4a                   	dec    %edx
  802ffa:	c1 e0 04             	shl    $0x4,%eax
  802ffd:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  803002:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803004:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803007:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  80300a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80300d:	8a 00                	mov    (%eax),%al
  80300f:	8d 50 01             	lea    0x1(%eax),%edx
  803012:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803015:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803017:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80301a:	8a 00                	mov    (%eax),%al
  80301c:	3c 0b                	cmp    $0xb,%al
  80301e:	0f 86 d9 fe ff ff    	jbe    802efd <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803024:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803027:	8a 00                	mov    (%eax),%al
  803029:	3c 0b                	cmp    $0xb,%al
  80302b:	76 1c                	jbe    803049 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80302d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803030:	83 c0 0a             	add    $0xa,%eax
  803033:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803036:	83 ec 0c             	sub    $0xc,%esp
  803039:	ff 75 e0             	pushl  -0x20(%ebp)
  80303c:	e8 b9 ed ff ff       	call   801dfa <delete_buddy_space>
  803041:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803044:	e9 af 00 00 00       	jmp    8030f8 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803049:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80304d:	75 17                	jne    803066 <free_block+0x18a>
  80304f:	83 ec 04             	sub    $0x4,%esp
  803052:	68 bc 3c 80 00       	push   $0x803cbc
  803057:	68 8d 00 00 00       	push   $0x8d
  80305c:	68 df 3c 80 00       	push   $0x803cdf
  803061:	e8 ff d7 ff ff       	call   800865 <_panic>
  803066:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803069:	8a 00                	mov    (%eax),%al
  80306b:	0f b6 c0             	movzbl %al,%eax
  80306e:	c1 e0 04             	shl    $0x4,%eax
  803071:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  803076:	8b 10                	mov    (%eax),%edx
  803078:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80307b:	89 50 02             	mov    %edx,0x2(%eax)
  80307e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803081:	8b 40 02             	mov    0x2(%eax),%eax
  803084:	85 c0                	test   %eax,%eax
  803086:	74 1a                	je     8030a2 <free_block+0x1c6>
  803088:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80308b:	8a 00                	mov    (%eax),%al
  80308d:	0f b6 c0             	movzbl %al,%eax
  803090:	c1 e0 04             	shl    $0x4,%eax
  803093:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  803098:	8b 00                	mov    (%eax),%eax
  80309a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80309d:	89 50 06             	mov    %edx,0x6(%eax)
  8030a0:	eb 16                	jmp    8030b8 <free_block+0x1dc>
  8030a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a5:	8a 00                	mov    (%eax),%al
  8030a7:	0f b6 c0             	movzbl %al,%eax
  8030aa:	c1 e0 04             	shl    $0x4,%eax
  8030ad:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8030b3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030b6:	89 02                	mov    %eax,(%edx)
  8030b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030bb:	8a 00                	mov    (%eax),%al
  8030bd:	0f b6 c0             	movzbl %al,%eax
  8030c0:	c1 e0 04             	shl    $0x4,%eax
  8030c3:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8030c9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030cc:	89 02                	mov    %eax,(%edx)
  8030ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030d1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030db:	8a 00                	mov    (%eax),%al
  8030dd:	0f b6 c0             	movzbl %al,%eax
  8030e0:	89 c2                	mov    %eax,%edx
  8030e2:	c1 e2 04             	shl    $0x4,%edx
  8030e5:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8030eb:	8b 12                	mov    (%edx),%edx
  8030ed:	42                   	inc    %edx
  8030ee:	c1 e0 04             	shl    $0x4,%eax
  8030f1:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8030f6:	89 10                	mov    %edx,(%eax)
}
  8030f8:	90                   	nop
  8030f9:	c9                   	leave  
  8030fa:	c3                   	ret    

008030fb <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8030fb:	55                   	push   %ebp
  8030fc:	89 e5                	mov    %esp,%ebp
  8030fe:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803101:	83 ec 04             	sub    $0x4,%esp
  803104:	68 18 3d 80 00       	push   $0x803d18
  803109:	68 9c 00 00 00       	push   $0x9c
  80310e:	68 df 3c 80 00       	push   $0x803cdf
  803113:	e8 4d d7 ff ff       	call   800865 <_panic>

00803118 <__udivdi3>:
  803118:	55                   	push   %ebp
  803119:	57                   	push   %edi
  80311a:	56                   	push   %esi
  80311b:	53                   	push   %ebx
  80311c:	83 ec 1c             	sub    $0x1c,%esp
  80311f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803123:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803127:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80312b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80312f:	89 ca                	mov    %ecx,%edx
  803131:	89 f8                	mov    %edi,%eax
  803133:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803137:	85 f6                	test   %esi,%esi
  803139:	75 2d                	jne    803168 <__udivdi3+0x50>
  80313b:	39 cf                	cmp    %ecx,%edi
  80313d:	77 65                	ja     8031a4 <__udivdi3+0x8c>
  80313f:	89 fd                	mov    %edi,%ebp
  803141:	85 ff                	test   %edi,%edi
  803143:	75 0b                	jne    803150 <__udivdi3+0x38>
  803145:	b8 01 00 00 00       	mov    $0x1,%eax
  80314a:	31 d2                	xor    %edx,%edx
  80314c:	f7 f7                	div    %edi
  80314e:	89 c5                	mov    %eax,%ebp
  803150:	31 d2                	xor    %edx,%edx
  803152:	89 c8                	mov    %ecx,%eax
  803154:	f7 f5                	div    %ebp
  803156:	89 c1                	mov    %eax,%ecx
  803158:	89 d8                	mov    %ebx,%eax
  80315a:	f7 f5                	div    %ebp
  80315c:	89 cf                	mov    %ecx,%edi
  80315e:	89 fa                	mov    %edi,%edx
  803160:	83 c4 1c             	add    $0x1c,%esp
  803163:	5b                   	pop    %ebx
  803164:	5e                   	pop    %esi
  803165:	5f                   	pop    %edi
  803166:	5d                   	pop    %ebp
  803167:	c3                   	ret    
  803168:	39 ce                	cmp    %ecx,%esi
  80316a:	77 28                	ja     803194 <__udivdi3+0x7c>
  80316c:	0f bd fe             	bsr    %esi,%edi
  80316f:	83 f7 1f             	xor    $0x1f,%edi
  803172:	75 40                	jne    8031b4 <__udivdi3+0x9c>
  803174:	39 ce                	cmp    %ecx,%esi
  803176:	72 0a                	jb     803182 <__udivdi3+0x6a>
  803178:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80317c:	0f 87 9e 00 00 00    	ja     803220 <__udivdi3+0x108>
  803182:	b8 01 00 00 00       	mov    $0x1,%eax
  803187:	89 fa                	mov    %edi,%edx
  803189:	83 c4 1c             	add    $0x1c,%esp
  80318c:	5b                   	pop    %ebx
  80318d:	5e                   	pop    %esi
  80318e:	5f                   	pop    %edi
  80318f:	5d                   	pop    %ebp
  803190:	c3                   	ret    
  803191:	8d 76 00             	lea    0x0(%esi),%esi
  803194:	31 ff                	xor    %edi,%edi
  803196:	31 c0                	xor    %eax,%eax
  803198:	89 fa                	mov    %edi,%edx
  80319a:	83 c4 1c             	add    $0x1c,%esp
  80319d:	5b                   	pop    %ebx
  80319e:	5e                   	pop    %esi
  80319f:	5f                   	pop    %edi
  8031a0:	5d                   	pop    %ebp
  8031a1:	c3                   	ret    
  8031a2:	66 90                	xchg   %ax,%ax
  8031a4:	89 d8                	mov    %ebx,%eax
  8031a6:	f7 f7                	div    %edi
  8031a8:	31 ff                	xor    %edi,%edi
  8031aa:	89 fa                	mov    %edi,%edx
  8031ac:	83 c4 1c             	add    $0x1c,%esp
  8031af:	5b                   	pop    %ebx
  8031b0:	5e                   	pop    %esi
  8031b1:	5f                   	pop    %edi
  8031b2:	5d                   	pop    %ebp
  8031b3:	c3                   	ret    
  8031b4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8031b9:	89 eb                	mov    %ebp,%ebx
  8031bb:	29 fb                	sub    %edi,%ebx
  8031bd:	89 f9                	mov    %edi,%ecx
  8031bf:	d3 e6                	shl    %cl,%esi
  8031c1:	89 c5                	mov    %eax,%ebp
  8031c3:	88 d9                	mov    %bl,%cl
  8031c5:	d3 ed                	shr    %cl,%ebp
  8031c7:	89 e9                	mov    %ebp,%ecx
  8031c9:	09 f1                	or     %esi,%ecx
  8031cb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8031cf:	89 f9                	mov    %edi,%ecx
  8031d1:	d3 e0                	shl    %cl,%eax
  8031d3:	89 c5                	mov    %eax,%ebp
  8031d5:	89 d6                	mov    %edx,%esi
  8031d7:	88 d9                	mov    %bl,%cl
  8031d9:	d3 ee                	shr    %cl,%esi
  8031db:	89 f9                	mov    %edi,%ecx
  8031dd:	d3 e2                	shl    %cl,%edx
  8031df:	8b 44 24 08          	mov    0x8(%esp),%eax
  8031e3:	88 d9                	mov    %bl,%cl
  8031e5:	d3 e8                	shr    %cl,%eax
  8031e7:	09 c2                	or     %eax,%edx
  8031e9:	89 d0                	mov    %edx,%eax
  8031eb:	89 f2                	mov    %esi,%edx
  8031ed:	f7 74 24 0c          	divl   0xc(%esp)
  8031f1:	89 d6                	mov    %edx,%esi
  8031f3:	89 c3                	mov    %eax,%ebx
  8031f5:	f7 e5                	mul    %ebp
  8031f7:	39 d6                	cmp    %edx,%esi
  8031f9:	72 19                	jb     803214 <__udivdi3+0xfc>
  8031fb:	74 0b                	je     803208 <__udivdi3+0xf0>
  8031fd:	89 d8                	mov    %ebx,%eax
  8031ff:	31 ff                	xor    %edi,%edi
  803201:	e9 58 ff ff ff       	jmp    80315e <__udivdi3+0x46>
  803206:	66 90                	xchg   %ax,%ax
  803208:	8b 54 24 08          	mov    0x8(%esp),%edx
  80320c:	89 f9                	mov    %edi,%ecx
  80320e:	d3 e2                	shl    %cl,%edx
  803210:	39 c2                	cmp    %eax,%edx
  803212:	73 e9                	jae    8031fd <__udivdi3+0xe5>
  803214:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803217:	31 ff                	xor    %edi,%edi
  803219:	e9 40 ff ff ff       	jmp    80315e <__udivdi3+0x46>
  80321e:	66 90                	xchg   %ax,%ax
  803220:	31 c0                	xor    %eax,%eax
  803222:	e9 37 ff ff ff       	jmp    80315e <__udivdi3+0x46>
  803227:	90                   	nop

00803228 <__umoddi3>:
  803228:	55                   	push   %ebp
  803229:	57                   	push   %edi
  80322a:	56                   	push   %esi
  80322b:	53                   	push   %ebx
  80322c:	83 ec 1c             	sub    $0x1c,%esp
  80322f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803233:	8b 74 24 34          	mov    0x34(%esp),%esi
  803237:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80323b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80323f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803243:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803247:	89 f3                	mov    %esi,%ebx
  803249:	89 fa                	mov    %edi,%edx
  80324b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80324f:	89 34 24             	mov    %esi,(%esp)
  803252:	85 c0                	test   %eax,%eax
  803254:	75 1a                	jne    803270 <__umoddi3+0x48>
  803256:	39 f7                	cmp    %esi,%edi
  803258:	0f 86 a2 00 00 00    	jbe    803300 <__umoddi3+0xd8>
  80325e:	89 c8                	mov    %ecx,%eax
  803260:	89 f2                	mov    %esi,%edx
  803262:	f7 f7                	div    %edi
  803264:	89 d0                	mov    %edx,%eax
  803266:	31 d2                	xor    %edx,%edx
  803268:	83 c4 1c             	add    $0x1c,%esp
  80326b:	5b                   	pop    %ebx
  80326c:	5e                   	pop    %esi
  80326d:	5f                   	pop    %edi
  80326e:	5d                   	pop    %ebp
  80326f:	c3                   	ret    
  803270:	39 f0                	cmp    %esi,%eax
  803272:	0f 87 ac 00 00 00    	ja     803324 <__umoddi3+0xfc>
  803278:	0f bd e8             	bsr    %eax,%ebp
  80327b:	83 f5 1f             	xor    $0x1f,%ebp
  80327e:	0f 84 ac 00 00 00    	je     803330 <__umoddi3+0x108>
  803284:	bf 20 00 00 00       	mov    $0x20,%edi
  803289:	29 ef                	sub    %ebp,%edi
  80328b:	89 fe                	mov    %edi,%esi
  80328d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803291:	89 e9                	mov    %ebp,%ecx
  803293:	d3 e0                	shl    %cl,%eax
  803295:	89 d7                	mov    %edx,%edi
  803297:	89 f1                	mov    %esi,%ecx
  803299:	d3 ef                	shr    %cl,%edi
  80329b:	09 c7                	or     %eax,%edi
  80329d:	89 e9                	mov    %ebp,%ecx
  80329f:	d3 e2                	shl    %cl,%edx
  8032a1:	89 14 24             	mov    %edx,(%esp)
  8032a4:	89 d8                	mov    %ebx,%eax
  8032a6:	d3 e0                	shl    %cl,%eax
  8032a8:	89 c2                	mov    %eax,%edx
  8032aa:	8b 44 24 08          	mov    0x8(%esp),%eax
  8032ae:	d3 e0                	shl    %cl,%eax
  8032b0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8032b4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8032b8:	89 f1                	mov    %esi,%ecx
  8032ba:	d3 e8                	shr    %cl,%eax
  8032bc:	09 d0                	or     %edx,%eax
  8032be:	d3 eb                	shr    %cl,%ebx
  8032c0:	89 da                	mov    %ebx,%edx
  8032c2:	f7 f7                	div    %edi
  8032c4:	89 d3                	mov    %edx,%ebx
  8032c6:	f7 24 24             	mull   (%esp)
  8032c9:	89 c6                	mov    %eax,%esi
  8032cb:	89 d1                	mov    %edx,%ecx
  8032cd:	39 d3                	cmp    %edx,%ebx
  8032cf:	0f 82 87 00 00 00    	jb     80335c <__umoddi3+0x134>
  8032d5:	0f 84 91 00 00 00    	je     80336c <__umoddi3+0x144>
  8032db:	8b 54 24 04          	mov    0x4(%esp),%edx
  8032df:	29 f2                	sub    %esi,%edx
  8032e1:	19 cb                	sbb    %ecx,%ebx
  8032e3:	89 d8                	mov    %ebx,%eax
  8032e5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8032e9:	d3 e0                	shl    %cl,%eax
  8032eb:	89 e9                	mov    %ebp,%ecx
  8032ed:	d3 ea                	shr    %cl,%edx
  8032ef:	09 d0                	or     %edx,%eax
  8032f1:	89 e9                	mov    %ebp,%ecx
  8032f3:	d3 eb                	shr    %cl,%ebx
  8032f5:	89 da                	mov    %ebx,%edx
  8032f7:	83 c4 1c             	add    $0x1c,%esp
  8032fa:	5b                   	pop    %ebx
  8032fb:	5e                   	pop    %esi
  8032fc:	5f                   	pop    %edi
  8032fd:	5d                   	pop    %ebp
  8032fe:	c3                   	ret    
  8032ff:	90                   	nop
  803300:	89 fd                	mov    %edi,%ebp
  803302:	85 ff                	test   %edi,%edi
  803304:	75 0b                	jne    803311 <__umoddi3+0xe9>
  803306:	b8 01 00 00 00       	mov    $0x1,%eax
  80330b:	31 d2                	xor    %edx,%edx
  80330d:	f7 f7                	div    %edi
  80330f:	89 c5                	mov    %eax,%ebp
  803311:	89 f0                	mov    %esi,%eax
  803313:	31 d2                	xor    %edx,%edx
  803315:	f7 f5                	div    %ebp
  803317:	89 c8                	mov    %ecx,%eax
  803319:	f7 f5                	div    %ebp
  80331b:	89 d0                	mov    %edx,%eax
  80331d:	e9 44 ff ff ff       	jmp    803266 <__umoddi3+0x3e>
  803322:	66 90                	xchg   %ax,%ax
  803324:	89 c8                	mov    %ecx,%eax
  803326:	89 f2                	mov    %esi,%edx
  803328:	83 c4 1c             	add    $0x1c,%esp
  80332b:	5b                   	pop    %ebx
  80332c:	5e                   	pop    %esi
  80332d:	5f                   	pop    %edi
  80332e:	5d                   	pop    %ebp
  80332f:	c3                   	ret    
  803330:	3b 04 24             	cmp    (%esp),%eax
  803333:	72 06                	jb     80333b <__umoddi3+0x113>
  803335:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803339:	77 0f                	ja     80334a <__umoddi3+0x122>
  80333b:	89 f2                	mov    %esi,%edx
  80333d:	29 f9                	sub    %edi,%ecx
  80333f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803343:	89 14 24             	mov    %edx,(%esp)
  803346:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80334a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80334e:	8b 14 24             	mov    (%esp),%edx
  803351:	83 c4 1c             	add    $0x1c,%esp
  803354:	5b                   	pop    %ebx
  803355:	5e                   	pop    %esi
  803356:	5f                   	pop    %edi
  803357:	5d                   	pop    %ebp
  803358:	c3                   	ret    
  803359:	8d 76 00             	lea    0x0(%esi),%esi
  80335c:	2b 04 24             	sub    (%esp),%eax
  80335f:	19 fa                	sbb    %edi,%edx
  803361:	89 d1                	mov    %edx,%ecx
  803363:	89 c6                	mov    %eax,%esi
  803365:	e9 71 ff ff ff       	jmp    8032db <__umoddi3+0xb3>
  80336a:	66 90                	xchg   %ax,%ax
  80336c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803370:	72 ea                	jb     80335c <__umoddi3+0x134>
  803372:	89 d9                	mov    %ebx,%ecx
  803374:	e9 62 ff ff ff       	jmp    8032db <__umoddi3+0xb3>
