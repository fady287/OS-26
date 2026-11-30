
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
  800041:	e8 21 24 00 00       	call   802467 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 80 33 80 00       	push   $0x803380
  80004e:	e8 df 0a 00 00       	call   800b32 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 82 33 80 00       	push   $0x803382
  80005e:	e8 cf 0a 00 00       	call   800b32 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 9b 33 80 00       	push   $0x80339b
  80006e:	e8 bf 0a 00 00       	call   800b32 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 82 33 80 00       	push   $0x803382
  80007e:	e8 af 0a 00 00       	call   800b32 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 80 33 80 00       	push   $0x803380
  80008e:	e8 9f 0a 00 00       	call   800b32 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp

			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 b4 33 80 00       	push   $0x8033b4
  8000a5:	e8 61 11 00 00       	call   80120b <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			NumOfElements = strtol(Line, NULL, 10) ;
  8000ad:	83 ec 04             	sub    $0x4,%esp
  8000b0:	6a 0a                	push   $0xa
  8000b2:	6a 00                	push   $0x0
  8000b4:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  8000ba:	50                   	push   %eax
  8000bb:	e8 62 17 00 00       	call   801822 <strtol>
  8000c0:	83 c4 10             	add    $0x10,%esp
  8000c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cprintf("Chose the initialization method:\n") ;
  8000c6:	83 ec 0c             	sub    $0xc,%esp
  8000c9:	68 d4 33 80 00       	push   $0x8033d4
  8000ce:	e8 5f 0a 00 00       	call   800b32 <cprintf>
  8000d3:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000d6:	83 ec 0c             	sub    $0xc,%esp
  8000d9:	68 f6 33 80 00       	push   $0x8033f6
  8000de:	e8 4f 0a 00 00       	call   800b32 <cprintf>
  8000e3:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	68 04 34 80 00       	push   $0x803404
  8000ee:	e8 3f 0a 00 00       	call   800b32 <cprintf>
  8000f3:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000f6:	83 ec 0c             	sub    $0xc,%esp
  8000f9:	68 13 34 80 00       	push   $0x803413
  8000fe:	e8 2f 0a 00 00       	call   800b32 <cprintf>
  800103:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  800106:	83 ec 0c             	sub    $0xc,%esp
  800109:	68 23 34 80 00       	push   $0x803423
  80010e:	e8 1f 0a 00 00       	call   800b32 <cprintf>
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
  80014d:	e8 2f 23 00 00       	call   802481 <sys_unlock_cons>

		Elements = malloc(sizeof(int) * NumOfElements) ;
  800152:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800155:	c1 e0 02             	shl    $0x2,%eax
  800158:	83 ec 0c             	sub    $0xc,%esp
  80015b:	50                   	push   %eax
  80015c:	e8 cb 1c 00 00       	call   801e2c <malloc>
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
  8001d5:	e8 8d 22 00 00       	call   802467 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001da:	83 ec 0c             	sub    $0xc,%esp
  8001dd:	68 2c 34 80 00       	push   $0x80342c
  8001e2:	e8 4b 09 00 00       	call   800b32 <cprintf>
  8001e7:	83 c4 10             	add    $0x10,%esp
			//		PrintElements(Elements, NumOfElements);
		}
		sys_unlock_cons();
  8001ea:	e8 92 22 00 00       	call   802481 <sys_unlock_cons>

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
  800218:	e8 47 06 00 00       	call   800864 <_panic>
		else
		{
			sys_lock_cons();
  80021d:	e8 45 22 00 00       	call   802467 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800222:	83 ec 0c             	sub    $0xc,%esp
  800225:	68 9c 34 80 00       	push   $0x80349c
  80022a:	e8 03 09 00 00       	call   800b32 <cprintf>
  80022f:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800232:	83 ec 0c             	sub    $0xc,%esp
  800235:	68 d0 34 80 00       	push   $0x8034d0
  80023a:	e8 f3 08 00 00       	call   800b32 <cprintf>
  80023f:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 04 35 80 00       	push   $0x803504
  80024a:	e8 e3 08 00 00       	call   800b32 <cprintf>
  80024f:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800252:	e8 2a 22 00 00       	call   802481 <sys_unlock_cons>
		}

		sys_lock_cons();
  800257:	e8 0b 22 00 00       	call   802467 <sys_lock_cons>
		{
			Chose = 0 ;
  80025c:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800260:	eb 42                	jmp    8002a4 <_main+0x26c>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800262:	83 ec 0c             	sub    $0xc,%esp
  800265:	68 36 35 80 00       	push   $0x803536
  80026a:	e8 c3 08 00 00       	call   800b32 <cprintf>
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
  8002b0:	e8 cc 21 00 00       	call   802481 <sys_unlock_cons>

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
  800567:	e8 c6 05 00 00       	call   800b32 <cprintf>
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
  800589:	e8 a4 05 00 00       	call   800b32 <cprintf>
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
  8005b7:	e8 76 05 00 00       	call   800b32 <cprintf>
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
  8005d6:	e8 d4 1f 00 00       	call   8025af <sys_cputc>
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
  8005e7:	e8 62 1e 00 00       	call   80244e <sys_cgetc>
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
  800610:	e8 ca 20 00 00       	call   8026df <sys_getenvindex>
  800615:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800618:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80061b:	89 d0                	mov    %edx,%eax
  80061d:	c1 e0 03             	shl    $0x3,%eax
  800620:	01 d0                	add    %edx,%eax
  800622:	c1 e0 07             	shl    $0x7,%eax
  800625:	29 d0                	sub    %edx,%eax
  800627:	c1 e0 02             	shl    $0x2,%eax
  80062a:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80062f:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800634:	a1 24 40 80 00       	mov    0x804024,%eax
  800639:	8a 40 10             	mov    0x10(%eax),%al
  80063c:	84 c0                	test   %al,%al
  80063e:	74 0d                	je     80064d <libmain+0x49>
		binaryname = myEnv->prog_name;
  800640:	a1 24 40 80 00       	mov    0x804024,%eax
  800645:	83 c0 10             	add    $0x10,%eax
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
  800675:	0f 84 b7 01 00 00    	je     800832 <libmain+0x22e>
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
  8006b9:	e8 21 22 00 00       	call   8028df <sys_utilities>
  8006be:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006c1:	e8 a1 1d 00 00       	call   802467 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006c6:	83 ec 0c             	sub    $0xc,%esp
  8006c9:	68 78 35 80 00       	push   $0x803578
  8006ce:	e8 5f 04 00 00       	call   800b32 <cprintf>
  8006d3:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006d6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006d9:	85 c0                	test   %eax,%eax
  8006db:	74 58                	je     800735 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006dd:	e8 1b 22 00 00       	call   8028fd <sys_get_optimal_num_faults>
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
  800718:	e8 c2 21 00 00       	call   8028df <sys_utilities>
  80071d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800720:	83 ec 08             	sub    $0x8,%esp
  800723:	ff 75 dc             	pushl  -0x24(%ebp)
  800726:	68 a0 35 80 00       	push   $0x8035a0
  80072b:	e8 02 04 00 00       	call   800b32 <cprintf>
  800730:	83 c4 10             	add    $0x10,%esp
  800733:	eb 59                	jmp    80078e <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800735:	a1 24 40 80 00       	mov    0x804024,%eax
  80073a:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800740:	a1 24 40 80 00       	mov    0x804024,%eax
  800745:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  80074b:	83 ec 04             	sub    $0x4,%esp
  80074e:	52                   	push   %edx
  80074f:	50                   	push   %eax
  800750:	68 c4 35 80 00       	push   $0x8035c4
  800755:	e8 d8 03 00 00       	call   800b32 <cprintf>
  80075a:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80075d:	a1 24 40 80 00       	mov    0x804024,%eax
  800762:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  800768:	a1 24 40 80 00       	mov    0x804024,%eax
  80076d:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  800773:	a1 24 40 80 00       	mov    0x804024,%eax
  800778:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80077e:	51                   	push   %ecx
  80077f:	52                   	push   %edx
  800780:	50                   	push   %eax
  800781:	68 ec 35 80 00       	push   $0x8035ec
  800786:	e8 a7 03 00 00       	call   800b32 <cprintf>
  80078b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80078e:	a1 24 40 80 00       	mov    0x804024,%eax
  800793:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800799:	83 ec 08             	sub    $0x8,%esp
  80079c:	50                   	push   %eax
  80079d:	68 44 36 80 00       	push   $0x803644
  8007a2:	e8 8b 03 00 00       	call   800b32 <cprintf>
  8007a7:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8007aa:	83 ec 0c             	sub    $0xc,%esp
  8007ad:	68 58 36 80 00       	push   $0x803658
  8007b2:	e8 7b 03 00 00       	call   800b32 <cprintf>
  8007b7:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007ba:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8007c1:	eb 28                	jmp    8007eb <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8007c3:	a1 24 40 80 00       	mov    0x804024,%eax
  8007c8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007cb:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007d1:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8007d4:	83 ec 04             	sub    $0x4,%esp
  8007d7:	50                   	push   %eax
  8007d8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007db:	68 6f 36 80 00       	push   $0x80366f
  8007e0:	e8 4d 03 00 00       	call   800b32 <cprintf>
  8007e5:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007e8:	ff 45 e4             	incl   -0x1c(%ebp)
  8007eb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007ef:	7e d2                	jle    8007c3 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007f1:	83 ec 0c             	sub    $0xc,%esp
  8007f4:	68 7e 36 80 00       	push   $0x80367e
  8007f9:	e8 34 03 00 00       	call   800b32 <cprintf>
  8007fe:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800801:	a1 24 40 80 00       	mov    0x804024,%eax
  800806:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80080c:	83 ec 08             	sub    $0x8,%esp
  80080f:	50                   	push   %eax
  800810:	68 82 36 80 00       	push   $0x803682
  800815:	e8 18 03 00 00       	call   800b32 <cprintf>
  80081a:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80081d:	83 ec 0c             	sub    $0xc,%esp
  800820:	68 78 35 80 00       	push   $0x803578
  800825:	e8 08 03 00 00       	call   800b32 <cprintf>
  80082a:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80082d:	e8 4f 1c 00 00       	call   802481 <sys_unlock_cons>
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
  80084b:	e8 5b 1e 00 00       	call   8026ab <sys_destroy_env>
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
  80085c:	e8 b0 1e 00 00       	call   802711 <sys_exit_env>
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
  800873:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800878:	85 c0                	test   %eax,%eax
  80087a:	74 16                	je     800892 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80087c:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800881:	83 ec 08             	sub    $0x8,%esp
  800884:	50                   	push   %eax
  800885:	68 64 37 80 00       	push   $0x803764
  80088a:	e8 a3 02 00 00       	call   800b32 <cprintf>
  80088f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800892:	a1 04 40 80 00       	mov    0x804004,%eax
  800897:	83 ec 0c             	sub    $0xc,%esp
  80089a:	ff 75 0c             	pushl  0xc(%ebp)
  80089d:	ff 75 08             	pushl  0x8(%ebp)
  8008a0:	50                   	push   %eax
  8008a1:	68 6c 37 80 00       	push   $0x80376c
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
  8008c7:	68 94 37 80 00       	push   $0x803794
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
  8008e6:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  8008ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008ef:	39 c2                	cmp    %eax,%edx
  8008f1:	74 14                	je     800907 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8008f3:	83 ec 04             	sub    $0x4,%esp
  8008f6:	68 98 37 80 00       	push   $0x803798
  8008fb:	6a 26                	push   $0x26
  8008fd:	68 e4 37 80 00       	push   $0x8037e4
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
  80094c:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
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
  80096c:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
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
  8009b5:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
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
  8009cb:	68 f0 37 80 00       	push   $0x8037f0
  8009d0:	6a 3a                	push   $0x3a
  8009d2:	68 e4 37 80 00       	push   $0x8037e4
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
  800a00:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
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
  800a26:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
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
  800a3e:	68 44 38 80 00       	push   $0x803844
  800a43:	6a 44                	push   $0x44
  800a45:	68 e4 37 80 00       	push   $0x8037e4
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
  800a7e:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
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
  800a9d:	e8 81 19 00 00       	call   802423 <sys_cputs>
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
  800afa:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800b00:	a0 40 40 80 00       	mov    0x804040,%al
  800b05:	0f b6 c0             	movzbl %al,%eax
  800b08:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800b0e:	52                   	push   %edx
  800b0f:	50                   	push   %eax
  800b10:	51                   	push   %ecx
  800b11:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b17:	83 c0 08             	add    $0x8,%eax
  800b1a:	50                   	push   %eax
  800b1b:	e8 03 19 00 00       	call   802423 <sys_cputs>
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
  800b72:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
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
  800b95:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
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
  800baa:	e8 b8 18 00 00       	call   802467 <sys_lock_cons>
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
  800bca:	e8 b2 18 00 00       	call   802481 <sys_unlock_cons>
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
  800c14:	e8 ff 24 00 00       	call   803118 <__udivdi3>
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
  800c64:	e8 bf 25 00 00       	call   803228 <__umoddi3>
  800c69:	83 c4 10             	add    $0x10,%esp
  800c6c:	05 b4 3a 80 00       	add    $0x803ab4,%eax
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
  800dbf:	8b 04 85 d8 3a 80 00 	mov    0x803ad8(,%eax,4),%eax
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
  800ea0:	8b 34 9d 20 39 80 00 	mov    0x803920(,%ebx,4),%esi
  800ea7:	85 f6                	test   %esi,%esi
  800ea9:	75 19                	jne    800ec4 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800eab:	53                   	push   %ebx
  800eac:	68 c5 3a 80 00       	push   $0x803ac5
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
  800ec5:	68 ce 3a 80 00       	push   $0x803ace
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
  800ef2:	be d1 3a 80 00       	mov    $0x803ad1,%esi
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
  800f0b:	e8 26 05 00 00       	call   801436 <strnlen>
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

0080120b <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  80120b:	55                   	push   %ebp
  80120c:	89 e5                	mov    %esp,%ebp
  80120e:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  801211:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801215:	74 13                	je     80122a <readline+0x1f>
		cprintf("%s", prompt);
  801217:	83 ec 08             	sub    $0x8,%esp
  80121a:	ff 75 08             	pushl  0x8(%ebp)
  80121d:	68 48 3c 80 00       	push   $0x803c48
  801222:	e8 0b f9 ff ff       	call   800b32 <cprintf>
  801227:	83 c4 10             	add    $0x10,%esp

	i = 0;
  80122a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  801231:	83 ec 0c             	sub    $0xc,%esp
  801234:	6a 00                	push   $0x0
  801236:	e8 bf f3 ff ff       	call   8005fa <iscons>
  80123b:	83 c4 10             	add    $0x10,%esp
  80123e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  801241:	e8 9b f3 ff ff       	call   8005e1 <getchar>
  801246:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  801249:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80124d:	79 22                	jns    801271 <readline+0x66>
			if (c != -E_EOF)
  80124f:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801253:	0f 84 ad 00 00 00    	je     801306 <readline+0xfb>
				cprintf("read error: %e\n", c);
  801259:	83 ec 08             	sub    $0x8,%esp
  80125c:	ff 75 ec             	pushl  -0x14(%ebp)
  80125f:	68 4b 3c 80 00       	push   $0x803c4b
  801264:	e8 c9 f8 ff ff       	call   800b32 <cprintf>
  801269:	83 c4 10             	add    $0x10,%esp
			break;
  80126c:	e9 95 00 00 00       	jmp    801306 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  801271:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801275:	7e 34                	jle    8012ab <readline+0xa0>
  801277:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  80127e:	7f 2b                	jg     8012ab <readline+0xa0>
			if (echoing)
  801280:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801284:	74 0e                	je     801294 <readline+0x89>
				cputchar(c);
  801286:	83 ec 0c             	sub    $0xc,%esp
  801289:	ff 75 ec             	pushl  -0x14(%ebp)
  80128c:	e8 31 f3 ff ff       	call   8005c2 <cputchar>
  801291:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  801294:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801297:	8d 50 01             	lea    0x1(%eax),%edx
  80129a:	89 55 f4             	mov    %edx,-0xc(%ebp)
  80129d:	89 c2                	mov    %eax,%edx
  80129f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a2:	01 d0                	add    %edx,%eax
  8012a4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012a7:	88 10                	mov    %dl,(%eax)
  8012a9:	eb 56                	jmp    801301 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  8012ab:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8012af:	75 1f                	jne    8012d0 <readline+0xc5>
  8012b1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8012b5:	7e 19                	jle    8012d0 <readline+0xc5>
			if (echoing)
  8012b7:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012bb:	74 0e                	je     8012cb <readline+0xc0>
				cputchar(c);
  8012bd:	83 ec 0c             	sub    $0xc,%esp
  8012c0:	ff 75 ec             	pushl  -0x14(%ebp)
  8012c3:	e8 fa f2 ff ff       	call   8005c2 <cputchar>
  8012c8:	83 c4 10             	add    $0x10,%esp

			i--;
  8012cb:	ff 4d f4             	decl   -0xc(%ebp)
  8012ce:	eb 31                	jmp    801301 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  8012d0:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8012d4:	74 0a                	je     8012e0 <readline+0xd5>
  8012d6:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8012da:	0f 85 61 ff ff ff    	jne    801241 <readline+0x36>
			if (echoing)
  8012e0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012e4:	74 0e                	je     8012f4 <readline+0xe9>
				cputchar(c);
  8012e6:	83 ec 0c             	sub    $0xc,%esp
  8012e9:	ff 75 ec             	pushl  -0x14(%ebp)
  8012ec:	e8 d1 f2 ff ff       	call   8005c2 <cputchar>
  8012f1:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  8012f4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8012f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fa:	01 d0                	add    %edx,%eax
  8012fc:	c6 00 00             	movb   $0x0,(%eax)
			break;
  8012ff:	eb 06                	jmp    801307 <readline+0xfc>
		}
	}
  801301:	e9 3b ff ff ff       	jmp    801241 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  801306:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  801307:	90                   	nop
  801308:	c9                   	leave  
  801309:	c3                   	ret    

0080130a <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  80130a:	55                   	push   %ebp
  80130b:	89 e5                	mov    %esp,%ebp
  80130d:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  801310:	e8 52 11 00 00       	call   802467 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  801315:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801319:	74 13                	je     80132e <atomic_readline+0x24>
			cprintf("%s", prompt);
  80131b:	83 ec 08             	sub    $0x8,%esp
  80131e:	ff 75 08             	pushl  0x8(%ebp)
  801321:	68 48 3c 80 00       	push   $0x803c48
  801326:	e8 07 f8 ff ff       	call   800b32 <cprintf>
  80132b:	83 c4 10             	add    $0x10,%esp

		i = 0;
  80132e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  801335:	83 ec 0c             	sub    $0xc,%esp
  801338:	6a 00                	push   $0x0
  80133a:	e8 bb f2 ff ff       	call   8005fa <iscons>
  80133f:	83 c4 10             	add    $0x10,%esp
  801342:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  801345:	e8 97 f2 ff ff       	call   8005e1 <getchar>
  80134a:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  80134d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801351:	79 22                	jns    801375 <atomic_readline+0x6b>
				if (c != -E_EOF)
  801353:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801357:	0f 84 ad 00 00 00    	je     80140a <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  80135d:	83 ec 08             	sub    $0x8,%esp
  801360:	ff 75 ec             	pushl  -0x14(%ebp)
  801363:	68 4b 3c 80 00       	push   $0x803c4b
  801368:	e8 c5 f7 ff ff       	call   800b32 <cprintf>
  80136d:	83 c4 10             	add    $0x10,%esp
				break;
  801370:	e9 95 00 00 00       	jmp    80140a <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  801375:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801379:	7e 34                	jle    8013af <atomic_readline+0xa5>
  80137b:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  801382:	7f 2b                	jg     8013af <atomic_readline+0xa5>
				if (echoing)
  801384:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801388:	74 0e                	je     801398 <atomic_readline+0x8e>
					cputchar(c);
  80138a:	83 ec 0c             	sub    $0xc,%esp
  80138d:	ff 75 ec             	pushl  -0x14(%ebp)
  801390:	e8 2d f2 ff ff       	call   8005c2 <cputchar>
  801395:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  801398:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80139b:	8d 50 01             	lea    0x1(%eax),%edx
  80139e:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8013a1:	89 c2                	mov    %eax,%edx
  8013a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013a6:	01 d0                	add    %edx,%eax
  8013a8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013ab:	88 10                	mov    %dl,(%eax)
  8013ad:	eb 56                	jmp    801405 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  8013af:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8013b3:	75 1f                	jne    8013d4 <atomic_readline+0xca>
  8013b5:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8013b9:	7e 19                	jle    8013d4 <atomic_readline+0xca>
				if (echoing)
  8013bb:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013bf:	74 0e                	je     8013cf <atomic_readline+0xc5>
					cputchar(c);
  8013c1:	83 ec 0c             	sub    $0xc,%esp
  8013c4:	ff 75 ec             	pushl  -0x14(%ebp)
  8013c7:	e8 f6 f1 ff ff       	call   8005c2 <cputchar>
  8013cc:	83 c4 10             	add    $0x10,%esp
				i--;
  8013cf:	ff 4d f4             	decl   -0xc(%ebp)
  8013d2:	eb 31                	jmp    801405 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  8013d4:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8013d8:	74 0a                	je     8013e4 <atomic_readline+0xda>
  8013da:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8013de:	0f 85 61 ff ff ff    	jne    801345 <atomic_readline+0x3b>
				if (echoing)
  8013e4:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013e8:	74 0e                	je     8013f8 <atomic_readline+0xee>
					cputchar(c);
  8013ea:	83 ec 0c             	sub    $0xc,%esp
  8013ed:	ff 75 ec             	pushl  -0x14(%ebp)
  8013f0:	e8 cd f1 ff ff       	call   8005c2 <cputchar>
  8013f5:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  8013f8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013fe:	01 d0                	add    %edx,%eax
  801400:	c6 00 00             	movb   $0x0,(%eax)
				break;
  801403:	eb 06                	jmp    80140b <atomic_readline+0x101>
			}
		}
  801405:	e9 3b ff ff ff       	jmp    801345 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  80140a:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  80140b:	e8 71 10 00 00       	call   802481 <sys_unlock_cons>
}
  801410:	90                   	nop
  801411:	c9                   	leave  
  801412:	c3                   	ret    

00801413 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801413:	55                   	push   %ebp
  801414:	89 e5                	mov    %esp,%ebp
  801416:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801419:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801420:	eb 06                	jmp    801428 <strlen+0x15>
		n++;
  801422:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801425:	ff 45 08             	incl   0x8(%ebp)
  801428:	8b 45 08             	mov    0x8(%ebp),%eax
  80142b:	8a 00                	mov    (%eax),%al
  80142d:	84 c0                	test   %al,%al
  80142f:	75 f1                	jne    801422 <strlen+0xf>
		n++;
	return n;
  801431:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801434:	c9                   	leave  
  801435:	c3                   	ret    

00801436 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801436:	55                   	push   %ebp
  801437:	89 e5                	mov    %esp,%ebp
  801439:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80143c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801443:	eb 09                	jmp    80144e <strnlen+0x18>
		n++;
  801445:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801448:	ff 45 08             	incl   0x8(%ebp)
  80144b:	ff 4d 0c             	decl   0xc(%ebp)
  80144e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801452:	74 09                	je     80145d <strnlen+0x27>
  801454:	8b 45 08             	mov    0x8(%ebp),%eax
  801457:	8a 00                	mov    (%eax),%al
  801459:	84 c0                	test   %al,%al
  80145b:	75 e8                	jne    801445 <strnlen+0xf>
		n++;
	return n;
  80145d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801460:	c9                   	leave  
  801461:	c3                   	ret    

00801462 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801462:	55                   	push   %ebp
  801463:	89 e5                	mov    %esp,%ebp
  801465:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801468:	8b 45 08             	mov    0x8(%ebp),%eax
  80146b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80146e:	90                   	nop
  80146f:	8b 45 08             	mov    0x8(%ebp),%eax
  801472:	8d 50 01             	lea    0x1(%eax),%edx
  801475:	89 55 08             	mov    %edx,0x8(%ebp)
  801478:	8b 55 0c             	mov    0xc(%ebp),%edx
  80147b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80147e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801481:	8a 12                	mov    (%edx),%dl
  801483:	88 10                	mov    %dl,(%eax)
  801485:	8a 00                	mov    (%eax),%al
  801487:	84 c0                	test   %al,%al
  801489:	75 e4                	jne    80146f <strcpy+0xd>
		/* do nothing */;
	return ret;
  80148b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80148e:	c9                   	leave  
  80148f:	c3                   	ret    

00801490 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801490:	55                   	push   %ebp
  801491:	89 e5                	mov    %esp,%ebp
  801493:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801496:	8b 45 08             	mov    0x8(%ebp),%eax
  801499:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80149c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014a3:	eb 1f                	jmp    8014c4 <strncpy+0x34>
		*dst++ = *src;
  8014a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a8:	8d 50 01             	lea    0x1(%eax),%edx
  8014ab:	89 55 08             	mov    %edx,0x8(%ebp)
  8014ae:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014b1:	8a 12                	mov    (%edx),%dl
  8014b3:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8014b5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b8:	8a 00                	mov    (%eax),%al
  8014ba:	84 c0                	test   %al,%al
  8014bc:	74 03                	je     8014c1 <strncpy+0x31>
			src++;
  8014be:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8014c1:	ff 45 fc             	incl   -0x4(%ebp)
  8014c4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014c7:	3b 45 10             	cmp    0x10(%ebp),%eax
  8014ca:	72 d9                	jb     8014a5 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8014cc:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014cf:	c9                   	leave  
  8014d0:	c3                   	ret    

008014d1 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8014d1:	55                   	push   %ebp
  8014d2:	89 e5                	mov    %esp,%ebp
  8014d4:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8014d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014da:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8014dd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014e1:	74 30                	je     801513 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8014e3:	eb 16                	jmp    8014fb <strlcpy+0x2a>
			*dst++ = *src++;
  8014e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e8:	8d 50 01             	lea    0x1(%eax),%edx
  8014eb:	89 55 08             	mov    %edx,0x8(%ebp)
  8014ee:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014f1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014f4:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8014f7:	8a 12                	mov    (%edx),%dl
  8014f9:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8014fb:	ff 4d 10             	decl   0x10(%ebp)
  8014fe:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801502:	74 09                	je     80150d <strlcpy+0x3c>
  801504:	8b 45 0c             	mov    0xc(%ebp),%eax
  801507:	8a 00                	mov    (%eax),%al
  801509:	84 c0                	test   %al,%al
  80150b:	75 d8                	jne    8014e5 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80150d:	8b 45 08             	mov    0x8(%ebp),%eax
  801510:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801513:	8b 55 08             	mov    0x8(%ebp),%edx
  801516:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801519:	29 c2                	sub    %eax,%edx
  80151b:	89 d0                	mov    %edx,%eax
}
  80151d:	c9                   	leave  
  80151e:	c3                   	ret    

0080151f <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80151f:	55                   	push   %ebp
  801520:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801522:	eb 06                	jmp    80152a <strcmp+0xb>
		p++, q++;
  801524:	ff 45 08             	incl   0x8(%ebp)
  801527:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80152a:	8b 45 08             	mov    0x8(%ebp),%eax
  80152d:	8a 00                	mov    (%eax),%al
  80152f:	84 c0                	test   %al,%al
  801531:	74 0e                	je     801541 <strcmp+0x22>
  801533:	8b 45 08             	mov    0x8(%ebp),%eax
  801536:	8a 10                	mov    (%eax),%dl
  801538:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153b:	8a 00                	mov    (%eax),%al
  80153d:	38 c2                	cmp    %al,%dl
  80153f:	74 e3                	je     801524 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801541:	8b 45 08             	mov    0x8(%ebp),%eax
  801544:	8a 00                	mov    (%eax),%al
  801546:	0f b6 d0             	movzbl %al,%edx
  801549:	8b 45 0c             	mov    0xc(%ebp),%eax
  80154c:	8a 00                	mov    (%eax),%al
  80154e:	0f b6 c0             	movzbl %al,%eax
  801551:	29 c2                	sub    %eax,%edx
  801553:	89 d0                	mov    %edx,%eax
}
  801555:	5d                   	pop    %ebp
  801556:	c3                   	ret    

00801557 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801557:	55                   	push   %ebp
  801558:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80155a:	eb 09                	jmp    801565 <strncmp+0xe>
		n--, p++, q++;
  80155c:	ff 4d 10             	decl   0x10(%ebp)
  80155f:	ff 45 08             	incl   0x8(%ebp)
  801562:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801565:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801569:	74 17                	je     801582 <strncmp+0x2b>
  80156b:	8b 45 08             	mov    0x8(%ebp),%eax
  80156e:	8a 00                	mov    (%eax),%al
  801570:	84 c0                	test   %al,%al
  801572:	74 0e                	je     801582 <strncmp+0x2b>
  801574:	8b 45 08             	mov    0x8(%ebp),%eax
  801577:	8a 10                	mov    (%eax),%dl
  801579:	8b 45 0c             	mov    0xc(%ebp),%eax
  80157c:	8a 00                	mov    (%eax),%al
  80157e:	38 c2                	cmp    %al,%dl
  801580:	74 da                	je     80155c <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801582:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801586:	75 07                	jne    80158f <strncmp+0x38>
		return 0;
  801588:	b8 00 00 00 00       	mov    $0x0,%eax
  80158d:	eb 14                	jmp    8015a3 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80158f:	8b 45 08             	mov    0x8(%ebp),%eax
  801592:	8a 00                	mov    (%eax),%al
  801594:	0f b6 d0             	movzbl %al,%edx
  801597:	8b 45 0c             	mov    0xc(%ebp),%eax
  80159a:	8a 00                	mov    (%eax),%al
  80159c:	0f b6 c0             	movzbl %al,%eax
  80159f:	29 c2                	sub    %eax,%edx
  8015a1:	89 d0                	mov    %edx,%eax
}
  8015a3:	5d                   	pop    %ebp
  8015a4:	c3                   	ret    

008015a5 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8015a5:	55                   	push   %ebp
  8015a6:	89 e5                	mov    %esp,%ebp
  8015a8:	83 ec 04             	sub    $0x4,%esp
  8015ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ae:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015b1:	eb 12                	jmp    8015c5 <strchr+0x20>
		if (*s == c)
  8015b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b6:	8a 00                	mov    (%eax),%al
  8015b8:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015bb:	75 05                	jne    8015c2 <strchr+0x1d>
			return (char *) s;
  8015bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c0:	eb 11                	jmp    8015d3 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8015c2:	ff 45 08             	incl   0x8(%ebp)
  8015c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c8:	8a 00                	mov    (%eax),%al
  8015ca:	84 c0                	test   %al,%al
  8015cc:	75 e5                	jne    8015b3 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8015ce:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015d3:	c9                   	leave  
  8015d4:	c3                   	ret    

008015d5 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8015d5:	55                   	push   %ebp
  8015d6:	89 e5                	mov    %esp,%ebp
  8015d8:	83 ec 04             	sub    $0x4,%esp
  8015db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015de:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015e1:	eb 0d                	jmp    8015f0 <strfind+0x1b>
		if (*s == c)
  8015e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e6:	8a 00                	mov    (%eax),%al
  8015e8:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015eb:	74 0e                	je     8015fb <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8015ed:	ff 45 08             	incl   0x8(%ebp)
  8015f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f3:	8a 00                	mov    (%eax),%al
  8015f5:	84 c0                	test   %al,%al
  8015f7:	75 ea                	jne    8015e3 <strfind+0xe>
  8015f9:	eb 01                	jmp    8015fc <strfind+0x27>
		if (*s == c)
			break;
  8015fb:	90                   	nop
	return (char *) s;
  8015fc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015ff:	c9                   	leave  
  801600:	c3                   	ret    

00801601 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801601:	55                   	push   %ebp
  801602:	89 e5                	mov    %esp,%ebp
  801604:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801607:	8b 45 08             	mov    0x8(%ebp),%eax
  80160a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80160d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801611:	76 63                	jbe    801676 <memset+0x75>
		uint64 data_block = c;
  801613:	8b 45 0c             	mov    0xc(%ebp),%eax
  801616:	99                   	cltd   
  801617:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80161a:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80161d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801620:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801623:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801627:	c1 e0 08             	shl    $0x8,%eax
  80162a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80162d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801630:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801633:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801636:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80163a:	c1 e0 10             	shl    $0x10,%eax
  80163d:	09 45 f0             	or     %eax,-0x10(%ebp)
  801640:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801643:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801646:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801649:	89 c2                	mov    %eax,%edx
  80164b:	b8 00 00 00 00       	mov    $0x0,%eax
  801650:	09 45 f0             	or     %eax,-0x10(%ebp)
  801653:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801656:	eb 18                	jmp    801670 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801658:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80165b:	8d 41 08             	lea    0x8(%ecx),%eax
  80165e:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801661:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801664:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801667:	89 01                	mov    %eax,(%ecx)
  801669:	89 51 04             	mov    %edx,0x4(%ecx)
  80166c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801670:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801674:	77 e2                	ja     801658 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801676:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80167a:	74 23                	je     80169f <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80167c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80167f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801682:	eb 0e                	jmp    801692 <memset+0x91>
			*p8++ = (uint8)c;
  801684:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801687:	8d 50 01             	lea    0x1(%eax),%edx
  80168a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80168d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801690:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801692:	8b 45 10             	mov    0x10(%ebp),%eax
  801695:	8d 50 ff             	lea    -0x1(%eax),%edx
  801698:	89 55 10             	mov    %edx,0x10(%ebp)
  80169b:	85 c0                	test   %eax,%eax
  80169d:	75 e5                	jne    801684 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80169f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016a2:	c9                   	leave  
  8016a3:	c3                   	ret    

008016a4 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8016a4:	55                   	push   %ebp
  8016a5:	89 e5                	mov    %esp,%ebp
  8016a7:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8016aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ad:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8016b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8016b6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016ba:	76 24                	jbe    8016e0 <memcpy+0x3c>
		while(n >= 8){
  8016bc:	eb 1c                	jmp    8016da <memcpy+0x36>
			*d64 = *s64;
  8016be:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016c1:	8b 50 04             	mov    0x4(%eax),%edx
  8016c4:	8b 00                	mov    (%eax),%eax
  8016c6:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8016c9:	89 01                	mov    %eax,(%ecx)
  8016cb:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8016ce:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8016d2:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8016d6:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8016da:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016de:	77 de                	ja     8016be <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8016e0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016e4:	74 31                	je     801717 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8016e6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016e9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8016ec:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016ef:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8016f2:	eb 16                	jmp    80170a <memcpy+0x66>
			*d8++ = *s8++;
  8016f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8016f7:	8d 50 01             	lea    0x1(%eax),%edx
  8016fa:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8016fd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801700:	8d 4a 01             	lea    0x1(%edx),%ecx
  801703:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801706:	8a 12                	mov    (%edx),%dl
  801708:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80170a:	8b 45 10             	mov    0x10(%ebp),%eax
  80170d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801710:	89 55 10             	mov    %edx,0x10(%ebp)
  801713:	85 c0                	test   %eax,%eax
  801715:	75 dd                	jne    8016f4 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801717:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80171a:	c9                   	leave  
  80171b:	c3                   	ret    

0080171c <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80171c:	55                   	push   %ebp
  80171d:	89 e5                	mov    %esp,%ebp
  80171f:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801722:	8b 45 0c             	mov    0xc(%ebp),%eax
  801725:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801728:	8b 45 08             	mov    0x8(%ebp),%eax
  80172b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80172e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801731:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801734:	73 50                	jae    801786 <memmove+0x6a>
  801736:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801739:	8b 45 10             	mov    0x10(%ebp),%eax
  80173c:	01 d0                	add    %edx,%eax
  80173e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801741:	76 43                	jbe    801786 <memmove+0x6a>
		s += n;
  801743:	8b 45 10             	mov    0x10(%ebp),%eax
  801746:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801749:	8b 45 10             	mov    0x10(%ebp),%eax
  80174c:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80174f:	eb 10                	jmp    801761 <memmove+0x45>
			*--d = *--s;
  801751:	ff 4d f8             	decl   -0x8(%ebp)
  801754:	ff 4d fc             	decl   -0x4(%ebp)
  801757:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80175a:	8a 10                	mov    (%eax),%dl
  80175c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80175f:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801761:	8b 45 10             	mov    0x10(%ebp),%eax
  801764:	8d 50 ff             	lea    -0x1(%eax),%edx
  801767:	89 55 10             	mov    %edx,0x10(%ebp)
  80176a:	85 c0                	test   %eax,%eax
  80176c:	75 e3                	jne    801751 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80176e:	eb 23                	jmp    801793 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801770:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801773:	8d 50 01             	lea    0x1(%eax),%edx
  801776:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801779:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80177c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80177f:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801782:	8a 12                	mov    (%edx),%dl
  801784:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801786:	8b 45 10             	mov    0x10(%ebp),%eax
  801789:	8d 50 ff             	lea    -0x1(%eax),%edx
  80178c:	89 55 10             	mov    %edx,0x10(%ebp)
  80178f:	85 c0                	test   %eax,%eax
  801791:	75 dd                	jne    801770 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801793:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801796:	c9                   	leave  
  801797:	c3                   	ret    

00801798 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801798:	55                   	push   %ebp
  801799:	89 e5                	mov    %esp,%ebp
  80179b:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80179e:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8017a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017a7:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8017aa:	eb 2a                	jmp    8017d6 <memcmp+0x3e>
		if (*s1 != *s2)
  8017ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017af:	8a 10                	mov    (%eax),%dl
  8017b1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017b4:	8a 00                	mov    (%eax),%al
  8017b6:	38 c2                	cmp    %al,%dl
  8017b8:	74 16                	je     8017d0 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8017ba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017bd:	8a 00                	mov    (%eax),%al
  8017bf:	0f b6 d0             	movzbl %al,%edx
  8017c2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017c5:	8a 00                	mov    (%eax),%al
  8017c7:	0f b6 c0             	movzbl %al,%eax
  8017ca:	29 c2                	sub    %eax,%edx
  8017cc:	89 d0                	mov    %edx,%eax
  8017ce:	eb 18                	jmp    8017e8 <memcmp+0x50>
		s1++, s2++;
  8017d0:	ff 45 fc             	incl   -0x4(%ebp)
  8017d3:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8017d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8017d9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017dc:	89 55 10             	mov    %edx,0x10(%ebp)
  8017df:	85 c0                	test   %eax,%eax
  8017e1:	75 c9                	jne    8017ac <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8017e3:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8017e8:	c9                   	leave  
  8017e9:	c3                   	ret    

008017ea <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8017ea:	55                   	push   %ebp
  8017eb:	89 e5                	mov    %esp,%ebp
  8017ed:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8017f0:	8b 55 08             	mov    0x8(%ebp),%edx
  8017f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8017f6:	01 d0                	add    %edx,%eax
  8017f8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8017fb:	eb 15                	jmp    801812 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8017fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801800:	8a 00                	mov    (%eax),%al
  801802:	0f b6 d0             	movzbl %al,%edx
  801805:	8b 45 0c             	mov    0xc(%ebp),%eax
  801808:	0f b6 c0             	movzbl %al,%eax
  80180b:	39 c2                	cmp    %eax,%edx
  80180d:	74 0d                	je     80181c <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80180f:	ff 45 08             	incl   0x8(%ebp)
  801812:	8b 45 08             	mov    0x8(%ebp),%eax
  801815:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801818:	72 e3                	jb     8017fd <memfind+0x13>
  80181a:	eb 01                	jmp    80181d <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80181c:	90                   	nop
	return (void *) s;
  80181d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801820:	c9                   	leave  
  801821:	c3                   	ret    

00801822 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801822:	55                   	push   %ebp
  801823:	89 e5                	mov    %esp,%ebp
  801825:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801828:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80182f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801836:	eb 03                	jmp    80183b <strtol+0x19>
		s++;
  801838:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80183b:	8b 45 08             	mov    0x8(%ebp),%eax
  80183e:	8a 00                	mov    (%eax),%al
  801840:	3c 20                	cmp    $0x20,%al
  801842:	74 f4                	je     801838 <strtol+0x16>
  801844:	8b 45 08             	mov    0x8(%ebp),%eax
  801847:	8a 00                	mov    (%eax),%al
  801849:	3c 09                	cmp    $0x9,%al
  80184b:	74 eb                	je     801838 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80184d:	8b 45 08             	mov    0x8(%ebp),%eax
  801850:	8a 00                	mov    (%eax),%al
  801852:	3c 2b                	cmp    $0x2b,%al
  801854:	75 05                	jne    80185b <strtol+0x39>
		s++;
  801856:	ff 45 08             	incl   0x8(%ebp)
  801859:	eb 13                	jmp    80186e <strtol+0x4c>
	else if (*s == '-')
  80185b:	8b 45 08             	mov    0x8(%ebp),%eax
  80185e:	8a 00                	mov    (%eax),%al
  801860:	3c 2d                	cmp    $0x2d,%al
  801862:	75 0a                	jne    80186e <strtol+0x4c>
		s++, neg = 1;
  801864:	ff 45 08             	incl   0x8(%ebp)
  801867:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80186e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801872:	74 06                	je     80187a <strtol+0x58>
  801874:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801878:	75 20                	jne    80189a <strtol+0x78>
  80187a:	8b 45 08             	mov    0x8(%ebp),%eax
  80187d:	8a 00                	mov    (%eax),%al
  80187f:	3c 30                	cmp    $0x30,%al
  801881:	75 17                	jne    80189a <strtol+0x78>
  801883:	8b 45 08             	mov    0x8(%ebp),%eax
  801886:	40                   	inc    %eax
  801887:	8a 00                	mov    (%eax),%al
  801889:	3c 78                	cmp    $0x78,%al
  80188b:	75 0d                	jne    80189a <strtol+0x78>
		s += 2, base = 16;
  80188d:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801891:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801898:	eb 28                	jmp    8018c2 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80189a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80189e:	75 15                	jne    8018b5 <strtol+0x93>
  8018a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a3:	8a 00                	mov    (%eax),%al
  8018a5:	3c 30                	cmp    $0x30,%al
  8018a7:	75 0c                	jne    8018b5 <strtol+0x93>
		s++, base = 8;
  8018a9:	ff 45 08             	incl   0x8(%ebp)
  8018ac:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8018b3:	eb 0d                	jmp    8018c2 <strtol+0xa0>
	else if (base == 0)
  8018b5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018b9:	75 07                	jne    8018c2 <strtol+0xa0>
		base = 10;
  8018bb:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8018c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c5:	8a 00                	mov    (%eax),%al
  8018c7:	3c 2f                	cmp    $0x2f,%al
  8018c9:	7e 19                	jle    8018e4 <strtol+0xc2>
  8018cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ce:	8a 00                	mov    (%eax),%al
  8018d0:	3c 39                	cmp    $0x39,%al
  8018d2:	7f 10                	jg     8018e4 <strtol+0xc2>
			dig = *s - '0';
  8018d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d7:	8a 00                	mov    (%eax),%al
  8018d9:	0f be c0             	movsbl %al,%eax
  8018dc:	83 e8 30             	sub    $0x30,%eax
  8018df:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018e2:	eb 42                	jmp    801926 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8018e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e7:	8a 00                	mov    (%eax),%al
  8018e9:	3c 60                	cmp    $0x60,%al
  8018eb:	7e 19                	jle    801906 <strtol+0xe4>
  8018ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f0:	8a 00                	mov    (%eax),%al
  8018f2:	3c 7a                	cmp    $0x7a,%al
  8018f4:	7f 10                	jg     801906 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8018f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f9:	8a 00                	mov    (%eax),%al
  8018fb:	0f be c0             	movsbl %al,%eax
  8018fe:	83 e8 57             	sub    $0x57,%eax
  801901:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801904:	eb 20                	jmp    801926 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801906:	8b 45 08             	mov    0x8(%ebp),%eax
  801909:	8a 00                	mov    (%eax),%al
  80190b:	3c 40                	cmp    $0x40,%al
  80190d:	7e 39                	jle    801948 <strtol+0x126>
  80190f:	8b 45 08             	mov    0x8(%ebp),%eax
  801912:	8a 00                	mov    (%eax),%al
  801914:	3c 5a                	cmp    $0x5a,%al
  801916:	7f 30                	jg     801948 <strtol+0x126>
			dig = *s - 'A' + 10;
  801918:	8b 45 08             	mov    0x8(%ebp),%eax
  80191b:	8a 00                	mov    (%eax),%al
  80191d:	0f be c0             	movsbl %al,%eax
  801920:	83 e8 37             	sub    $0x37,%eax
  801923:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801926:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801929:	3b 45 10             	cmp    0x10(%ebp),%eax
  80192c:	7d 19                	jge    801947 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80192e:	ff 45 08             	incl   0x8(%ebp)
  801931:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801934:	0f af 45 10          	imul   0x10(%ebp),%eax
  801938:	89 c2                	mov    %eax,%edx
  80193a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80193d:	01 d0                	add    %edx,%eax
  80193f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801942:	e9 7b ff ff ff       	jmp    8018c2 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801947:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801948:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80194c:	74 08                	je     801956 <strtol+0x134>
		*endptr = (char *) s;
  80194e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801951:	8b 55 08             	mov    0x8(%ebp),%edx
  801954:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801956:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80195a:	74 07                	je     801963 <strtol+0x141>
  80195c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80195f:	f7 d8                	neg    %eax
  801961:	eb 03                	jmp    801966 <strtol+0x144>
  801963:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801966:	c9                   	leave  
  801967:	c3                   	ret    

00801968 <ltostr>:

void
ltostr(long value, char *str)
{
  801968:	55                   	push   %ebp
  801969:	89 e5                	mov    %esp,%ebp
  80196b:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80196e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801975:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80197c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801980:	79 13                	jns    801995 <ltostr+0x2d>
	{
		neg = 1;
  801982:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801989:	8b 45 0c             	mov    0xc(%ebp),%eax
  80198c:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80198f:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801992:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801995:	8b 45 08             	mov    0x8(%ebp),%eax
  801998:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80199d:	99                   	cltd   
  80199e:	f7 f9                	idiv   %ecx
  8019a0:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8019a3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019a6:	8d 50 01             	lea    0x1(%eax),%edx
  8019a9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019ac:	89 c2                	mov    %eax,%edx
  8019ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b1:	01 d0                	add    %edx,%eax
  8019b3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8019b6:	83 c2 30             	add    $0x30,%edx
  8019b9:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8019bb:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8019be:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8019c3:	f7 e9                	imul   %ecx
  8019c5:	c1 fa 02             	sar    $0x2,%edx
  8019c8:	89 c8                	mov    %ecx,%eax
  8019ca:	c1 f8 1f             	sar    $0x1f,%eax
  8019cd:	29 c2                	sub    %eax,%edx
  8019cf:	89 d0                	mov    %edx,%eax
  8019d1:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8019d4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8019d8:	75 bb                	jne    801995 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8019da:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8019e1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019e4:	48                   	dec    %eax
  8019e5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8019e8:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8019ec:	74 3d                	je     801a2b <ltostr+0xc3>
		start = 1 ;
  8019ee:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8019f5:	eb 34                	jmp    801a2b <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8019f7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8019fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019fd:	01 d0                	add    %edx,%eax
  8019ff:	8a 00                	mov    (%eax),%al
  801a01:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801a04:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a07:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a0a:	01 c2                	add    %eax,%edx
  801a0c:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801a0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a12:	01 c8                	add    %ecx,%eax
  801a14:	8a 00                	mov    (%eax),%al
  801a16:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801a18:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a1e:	01 c2                	add    %eax,%edx
  801a20:	8a 45 eb             	mov    -0x15(%ebp),%al
  801a23:	88 02                	mov    %al,(%edx)
		start++ ;
  801a25:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801a28:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801a2b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a2e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a31:	7c c4                	jl     8019f7 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801a33:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801a36:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a39:	01 d0                	add    %edx,%eax
  801a3b:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801a3e:	90                   	nop
  801a3f:	c9                   	leave  
  801a40:	c3                   	ret    

00801a41 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801a41:	55                   	push   %ebp
  801a42:	89 e5                	mov    %esp,%ebp
  801a44:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801a47:	ff 75 08             	pushl  0x8(%ebp)
  801a4a:	e8 c4 f9 ff ff       	call   801413 <strlen>
  801a4f:	83 c4 04             	add    $0x4,%esp
  801a52:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801a55:	ff 75 0c             	pushl  0xc(%ebp)
  801a58:	e8 b6 f9 ff ff       	call   801413 <strlen>
  801a5d:	83 c4 04             	add    $0x4,%esp
  801a60:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801a63:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801a6a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a71:	eb 17                	jmp    801a8a <strcconcat+0x49>
		final[s] = str1[s] ;
  801a73:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a76:	8b 45 10             	mov    0x10(%ebp),%eax
  801a79:	01 c2                	add    %eax,%edx
  801a7b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801a7e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a81:	01 c8                	add    %ecx,%eax
  801a83:	8a 00                	mov    (%eax),%al
  801a85:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801a87:	ff 45 fc             	incl   -0x4(%ebp)
  801a8a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a8d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801a90:	7c e1                	jl     801a73 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801a92:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801a99:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801aa0:	eb 1f                	jmp    801ac1 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801aa2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801aa5:	8d 50 01             	lea    0x1(%eax),%edx
  801aa8:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801aab:	89 c2                	mov    %eax,%edx
  801aad:	8b 45 10             	mov    0x10(%ebp),%eax
  801ab0:	01 c2                	add    %eax,%edx
  801ab2:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801ab5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ab8:	01 c8                	add    %ecx,%eax
  801aba:	8a 00                	mov    (%eax),%al
  801abc:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801abe:	ff 45 f8             	incl   -0x8(%ebp)
  801ac1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ac4:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801ac7:	7c d9                	jl     801aa2 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801ac9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801acc:	8b 45 10             	mov    0x10(%ebp),%eax
  801acf:	01 d0                	add    %edx,%eax
  801ad1:	c6 00 00             	movb   $0x0,(%eax)
}
  801ad4:	90                   	nop
  801ad5:	c9                   	leave  
  801ad6:	c3                   	ret    

00801ad7 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801ad7:	55                   	push   %ebp
  801ad8:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801ada:	8b 45 14             	mov    0x14(%ebp),%eax
  801add:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801ae3:	8b 45 14             	mov    0x14(%ebp),%eax
  801ae6:	8b 00                	mov    (%eax),%eax
  801ae8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801aef:	8b 45 10             	mov    0x10(%ebp),%eax
  801af2:	01 d0                	add    %edx,%eax
  801af4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801afa:	eb 0c                	jmp    801b08 <strsplit+0x31>
			*string++ = 0;
  801afc:	8b 45 08             	mov    0x8(%ebp),%eax
  801aff:	8d 50 01             	lea    0x1(%eax),%edx
  801b02:	89 55 08             	mov    %edx,0x8(%ebp)
  801b05:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b08:	8b 45 08             	mov    0x8(%ebp),%eax
  801b0b:	8a 00                	mov    (%eax),%al
  801b0d:	84 c0                	test   %al,%al
  801b0f:	74 18                	je     801b29 <strsplit+0x52>
  801b11:	8b 45 08             	mov    0x8(%ebp),%eax
  801b14:	8a 00                	mov    (%eax),%al
  801b16:	0f be c0             	movsbl %al,%eax
  801b19:	50                   	push   %eax
  801b1a:	ff 75 0c             	pushl  0xc(%ebp)
  801b1d:	e8 83 fa ff ff       	call   8015a5 <strchr>
  801b22:	83 c4 08             	add    $0x8,%esp
  801b25:	85 c0                	test   %eax,%eax
  801b27:	75 d3                	jne    801afc <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801b29:	8b 45 08             	mov    0x8(%ebp),%eax
  801b2c:	8a 00                	mov    (%eax),%al
  801b2e:	84 c0                	test   %al,%al
  801b30:	74 5a                	je     801b8c <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801b32:	8b 45 14             	mov    0x14(%ebp),%eax
  801b35:	8b 00                	mov    (%eax),%eax
  801b37:	83 f8 0f             	cmp    $0xf,%eax
  801b3a:	75 07                	jne    801b43 <strsplit+0x6c>
		{
			return 0;
  801b3c:	b8 00 00 00 00       	mov    $0x0,%eax
  801b41:	eb 66                	jmp    801ba9 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801b43:	8b 45 14             	mov    0x14(%ebp),%eax
  801b46:	8b 00                	mov    (%eax),%eax
  801b48:	8d 48 01             	lea    0x1(%eax),%ecx
  801b4b:	8b 55 14             	mov    0x14(%ebp),%edx
  801b4e:	89 0a                	mov    %ecx,(%edx)
  801b50:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b57:	8b 45 10             	mov    0x10(%ebp),%eax
  801b5a:	01 c2                	add    %eax,%edx
  801b5c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b5f:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b61:	eb 03                	jmp    801b66 <strsplit+0x8f>
			string++;
  801b63:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b66:	8b 45 08             	mov    0x8(%ebp),%eax
  801b69:	8a 00                	mov    (%eax),%al
  801b6b:	84 c0                	test   %al,%al
  801b6d:	74 8b                	je     801afa <strsplit+0x23>
  801b6f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b72:	8a 00                	mov    (%eax),%al
  801b74:	0f be c0             	movsbl %al,%eax
  801b77:	50                   	push   %eax
  801b78:	ff 75 0c             	pushl  0xc(%ebp)
  801b7b:	e8 25 fa ff ff       	call   8015a5 <strchr>
  801b80:	83 c4 08             	add    $0x8,%esp
  801b83:	85 c0                	test   %eax,%eax
  801b85:	74 dc                	je     801b63 <strsplit+0x8c>
			string++;
	}
  801b87:	e9 6e ff ff ff       	jmp    801afa <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801b8c:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801b8d:	8b 45 14             	mov    0x14(%ebp),%eax
  801b90:	8b 00                	mov    (%eax),%eax
  801b92:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b99:	8b 45 10             	mov    0x10(%ebp),%eax
  801b9c:	01 d0                	add    %edx,%eax
  801b9e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801ba4:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801ba9:	c9                   	leave  
  801baa:	c3                   	ret    

00801bab <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801bab:	55                   	push   %ebp
  801bac:	89 e5                	mov    %esp,%ebp
  801bae:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801bb1:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801bb7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801bbe:	eb 4a                	jmp    801c0a <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801bc0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bc3:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc6:	01 c2                	add    %eax,%edx
  801bc8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801bcb:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bce:	01 c8                	add    %ecx,%eax
  801bd0:	8a 00                	mov    (%eax),%al
  801bd2:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801bd4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bd7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bda:	01 d0                	add    %edx,%eax
  801bdc:	8a 00                	mov    (%eax),%al
  801bde:	3c 40                	cmp    $0x40,%al
  801be0:	7e 25                	jle    801c07 <str2lower+0x5c>
  801be2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801be5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801be8:	01 d0                	add    %edx,%eax
  801bea:	8a 00                	mov    (%eax),%al
  801bec:	3c 5a                	cmp    $0x5a,%al
  801bee:	7f 17                	jg     801c07 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801bf0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bf3:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf6:	01 d0                	add    %edx,%eax
  801bf8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801bfb:	8b 55 08             	mov    0x8(%ebp),%edx
  801bfe:	01 ca                	add    %ecx,%edx
  801c00:	8a 12                	mov    (%edx),%dl
  801c02:	83 c2 20             	add    $0x20,%edx
  801c05:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801c07:	ff 45 fc             	incl   -0x4(%ebp)
  801c0a:	ff 75 0c             	pushl  0xc(%ebp)
  801c0d:	e8 01 f8 ff ff       	call   801413 <strlen>
  801c12:	83 c4 04             	add    $0x4,%esp
  801c15:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801c18:	7f a6                	jg     801bc0 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801c1a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c1d:	c9                   	leave  
  801c1e:	c3                   	ret    

00801c1f <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801c1f:	55                   	push   %ebp
  801c20:	89 e5                	mov    %esp,%ebp
  801c22:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801c25:	a1 10 40 80 00       	mov    0x804010,%eax
  801c2a:	85 c0                	test   %eax,%eax
  801c2c:	74 2d                	je     801c5b <uheap_init+0x3c>
	{
		buddy_init();
  801c2e:	e8 38 0d 00 00       	call   80296b <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801c33:	e8 e2 0b 00 00       	call   80281a <sys_get_uheap_strategy>
  801c38:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801c3d:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801c44:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801c47:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801c4e:	00 00 80 
		__firstTimeFlag = 0;
  801c51:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801c58:	00 00 00 
	}
}
  801c5b:	90                   	nop
  801c5c:	c9                   	leave  
  801c5d:	c3                   	ret    

00801c5e <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801c5e:	55                   	push   %ebp
  801c5f:	89 e5                	mov    %esp,%ebp
  801c61:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801c64:	8b 45 08             	mov    0x8(%ebp),%eax
  801c67:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801c6a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c6d:	05 00 00 00 80       	add    $0x80000000,%eax
  801c72:	c1 e8 0c             	shr    $0xc,%eax
  801c75:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801c78:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c7b:	c9                   	leave  
  801c7c:	c3                   	ret    

00801c7d <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801c7d:	55                   	push   %ebp
  801c7e:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801c80:	8b 45 08             	mov    0x8(%ebp),%eax
  801c83:	05 00 00 08 00       	add    $0x80000,%eax
  801c88:	c1 e0 0c             	shl    $0xc,%eax
}
  801c8b:	5d                   	pop    %ebp
  801c8c:	c3                   	ret    

00801c8d <uremgap>:

void uremgap(uint32 curgap)
{
  801c8d:	55                   	push   %ebp
  801c8e:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801c90:	8b 45 08             	mov    0x8(%ebp),%eax
  801c93:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801c9a:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c9f:	74 1d                	je     801cbe <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801ca1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ca4:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cab:	8b 55 08             	mov    0x8(%ebp),%edx
  801cae:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801cb5:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801cbc:	eb 0f                	jmp    801ccd <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801cbe:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc1:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801cc8:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801ccd:	8b 45 08             	mov    0x8(%ebp),%eax
  801cd0:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801cd7:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cdc:	74 1d                	je     801cfb <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801cde:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce1:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801ce8:	8b 55 08             	mov    0x8(%ebp),%edx
  801ceb:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801cf2:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801cf9:	eb 0f                	jmp    801d0a <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801cfb:	8b 45 08             	mov    0x8(%ebp),%eax
  801cfe:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801d05:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801d0a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d0d:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801d14:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801d18:	8b 45 08             	mov    0x8(%ebp),%eax
  801d1b:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801d22:	00 00 00 a0 
}
  801d26:	90                   	nop
  801d27:	5d                   	pop    %ebp
  801d28:	c3                   	ret    

00801d29 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801d29:	55                   	push   %ebp
  801d2a:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801d2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d2f:	8b 55 08             	mov    0x8(%ebp),%edx
  801d32:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801d39:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801d40:	75 1a                	jne    801d5c <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801d42:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801d48:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d4b:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801d52:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d55:	a3 08 40 80 00       	mov    %eax,0x804008
  801d5a:	eb 21                	jmp    801d7d <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801d5c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d5f:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801d66:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d69:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801d70:	8b 45 08             	mov    0x8(%ebp),%eax
  801d73:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d76:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801d7d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d80:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801d87:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d8c:	74 16                	je     801da4 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801d8e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d91:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801d98:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d9b:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801da2:	eb 08                	jmp    801dac <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801da4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801da7:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801dac:	90                   	nop
  801dad:	5d                   	pop    %ebp
  801dae:	c3                   	ret    

00801daf <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801daf:	55                   	push   %ebp
  801db0:	89 e5                	mov    %esp,%ebp
  801db2:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801db5:	83 ec 0c             	sub    $0xc,%esp
  801db8:	68 00 10 00 00       	push   $0x1000
  801dbd:	e8 6a 00 00 00       	call   801e2c <malloc>
  801dc2:	83 c4 10             	add    $0x10,%esp
  801dc5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801dc8:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801dcc:	75 07                	jne    801dd5 <create_buddy_space+0x26>
  801dce:	b8 00 00 00 00       	mov    $0x0,%eax
  801dd3:	eb 22                	jmp    801df7 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801dd5:	83 ec 0c             	sub    $0xc,%esp
  801dd8:	ff 75 f4             	pushl  -0xc(%ebp)
  801ddb:	e8 7e fe ff ff       	call   801c5e <ugetindex>
  801de0:	83 c4 10             	add    $0x10,%esp
  801de3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801de6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801de9:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801df0:	01 00 00 00 
	return va;
  801df4:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801df7:	c9                   	leave  
  801df8:	c3                   	ret    

00801df9 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801df9:	55                   	push   %ebp
  801dfa:	89 e5                	mov    %esp,%ebp
  801dfc:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801dff:	ff 75 08             	pushl  0x8(%ebp)
  801e02:	e8 57 fe ff ff       	call   801c5e <ugetindex>
  801e07:	83 c4 04             	add    $0x4,%esp
  801e0a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801e0d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e10:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801e17:	00 00 00 00 
	free(va);
  801e1b:	83 ec 0c             	sub    $0xc,%esp
  801e1e:	ff 75 08             	pushl  0x8(%ebp)
  801e21:	e8 4c 02 00 00       	call   802072 <free>
  801e26:	83 c4 10             	add    $0x10,%esp
}
  801e29:	90                   	nop
  801e2a:	c9                   	leave  
  801e2b:	c3                   	ret    

00801e2c <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801e2c:	55                   	push   %ebp
  801e2d:	89 e5                	mov    %esp,%ebp
  801e2f:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e32:	e8 e8 fd ff ff       	call   801c1f <uheap_init>
	if (size == 0) return NULL ;
  801e37:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e3b:	75 0a                	jne    801e47 <malloc+0x1b>
  801e3d:	b8 00 00 00 00       	mov    $0x0,%eax
  801e42:	e9 29 02 00 00       	jmp    802070 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801e47:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801e4e:	77 13                	ja     801e63 <malloc+0x37>
  801e50:	83 ec 0c             	sub    $0xc,%esp
  801e53:	ff 75 08             	pushl  0x8(%ebp)
  801e56:	e8 ca 0b 00 00       	call   802a25 <alloc_block>
  801e5b:	83 c4 10             	add    $0x10,%esp
  801e5e:	e9 0d 02 00 00       	jmp    802070 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801e63:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801e6a:	76 0a                	jbe    801e76 <malloc+0x4a>
  801e6c:	b8 00 00 00 00       	mov    $0x0,%eax
  801e71:	e9 fa 01 00 00       	jmp    802070 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801e76:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801e7d:	8b 55 08             	mov    0x8(%ebp),%edx
  801e80:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e83:	01 d0                	add    %edx,%eax
  801e85:	48                   	dec    %eax
  801e86:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801e89:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e8c:	ba 00 00 00 00       	mov    $0x0,%edx
  801e91:	f7 75 ec             	divl   -0x14(%ebp)
  801e94:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e97:	29 d0                	sub    %edx,%eax
  801e99:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801e9c:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801ea3:	a1 08 40 80 00       	mov    0x804008,%eax
  801ea8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801eab:	eb 4b                	jmp    801ef8 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801ead:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eb0:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801eb7:	3b 45 08             	cmp    0x8(%ebp),%eax
  801eba:	75 08                	jne    801ec4 <malloc+0x98>
			mx = cur;
  801ebc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ebf:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801ec2:	eb 3d                	jmp    801f01 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801ec4:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801ecb:	74 18                	je     801ee5 <malloc+0xb9>
  801ecd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ed0:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801ed7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eda:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ee1:	39 c2                	cmp    %eax,%edx
  801ee3:	73 06                	jae    801eeb <malloc+0xbf>
  801ee5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ee8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801eeb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801eee:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801ef5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ef8:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801eff:	75 ac                	jne    801ead <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801f01:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f08:	0f 84 a3 00 00 00    	je     801fb1 <malloc+0x185>
  801f0e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f11:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f18:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f1b:	0f 86 90 00 00 00    	jbe    801fb1 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801f21:	83 ec 0c             	sub    $0xc,%esp
  801f24:	ff 75 f0             	pushl  -0x10(%ebp)
  801f27:	e8 51 fd ff ff       	call   801c7d <ugetaddr>
  801f2c:	83 c4 10             	add    $0x10,%esp
  801f2f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801f32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f35:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f3c:	2b 45 08             	sub    0x8(%ebp),%eax
  801f3f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801f42:	8b 45 08             	mov    0x8(%ebp),%eax
  801f45:	c1 e8 0c             	shr    $0xc,%eax
  801f48:	89 c2                	mov    %eax,%edx
  801f4a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f4d:	01 d0                	add    %edx,%eax
  801f4f:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801f52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f55:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801f5c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801f5f:	83 ec 0c             	sub    $0xc,%esp
  801f62:	ff 75 f0             	pushl  -0x10(%ebp)
  801f65:	e8 23 fd ff ff       	call   801c8d <uremgap>
  801f6a:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f6d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f70:	8b 55 08             	mov    0x8(%ebp),%edx
  801f73:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801f7a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f7d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801f80:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801f87:	83 ec 08             	sub    $0x8,%esp
  801f8a:	ff 75 dc             	pushl  -0x24(%ebp)
  801f8d:	ff 75 d8             	pushl  -0x28(%ebp)
  801f90:	e8 94 fd ff ff       	call   801d29 <uaddgap>
  801f95:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801f98:	83 ec 08             	sub    $0x8,%esp
  801f9b:	ff 75 08             	pushl  0x8(%ebp)
  801f9e:	ff 75 e4             	pushl  -0x1c(%ebp)
  801fa1:	e8 a9 09 00 00       	call   80294f <sys_allocate_user_mem>
  801fa6:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fa9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801fac:	e9 bf 00 00 00       	jmp    802070 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801fb1:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801fb8:	74 51                	je     80200b <malloc+0x1df>
  801fba:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fbd:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801fc4:	3b 45 08             	cmp    0x8(%ebp),%eax
  801fc7:	75 42                	jne    80200b <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801fc9:	83 ec 0c             	sub    $0xc,%esp
  801fcc:	ff 75 f0             	pushl  -0x10(%ebp)
  801fcf:	e8 a9 fc ff ff       	call   801c7d <ugetaddr>
  801fd4:	83 c4 10             	add    $0x10,%esp
  801fd7:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801fda:	83 ec 0c             	sub    $0xc,%esp
  801fdd:	ff 75 f0             	pushl  -0x10(%ebp)
  801fe0:	e8 a8 fc ff ff       	call   801c8d <uremgap>
  801fe5:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801fe8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801feb:	8b 55 08             	mov    0x8(%ebp),%edx
  801fee:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801ff5:	83 ec 08             	sub    $0x8,%esp
  801ff8:	ff 75 08             	pushl  0x8(%ebp)
  801ffb:	ff 75 d4             	pushl  -0x2c(%ebp)
  801ffe:	e8 4c 09 00 00       	call   80294f <sys_allocate_user_mem>
  802003:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802006:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802009:	eb 65                	jmp    802070 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80200b:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802010:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802015:	29 c2                	sub    %eax,%edx
  802017:	89 d0                	mov    %edx,%eax
  802019:	3b 45 08             	cmp    0x8(%ebp),%eax
  80201c:	73 07                	jae    802025 <malloc+0x1f9>
  80201e:	b8 00 00 00 00       	mov    $0x0,%eax
  802023:	eb 4b                	jmp    802070 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  802025:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80202a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80202d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802030:	83 ec 0c             	sub    $0xc,%esp
  802033:	50                   	push   %eax
  802034:	e8 25 fc ff ff       	call   801c5e <ugetindex>
  802039:	83 c4 10             	add    $0x10,%esp
  80203c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80203f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802042:	8b 55 08             	mov    0x8(%ebp),%edx
  802045:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  80204c:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  802052:	8b 45 08             	mov    0x8(%ebp),%eax
  802055:	01 d0                	add    %edx,%eax
  802057:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  80205c:	83 ec 08             	sub    $0x8,%esp
  80205f:	ff 75 08             	pushl  0x8(%ebp)
  802062:	ff 75 d0             	pushl  -0x30(%ebp)
  802065:	e8 e5 08 00 00       	call   80294f <sys_allocate_user_mem>
  80206a:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80206d:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  802070:	c9                   	leave  
  802071:	c3                   	ret    

00802072 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  802072:	55                   	push   %ebp
  802073:	89 e5                	mov    %esp,%ebp
  802075:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  802078:	8b 45 08             	mov    0x8(%ebp),%eax
  80207b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80207e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802081:	85 c0                	test   %eax,%eax
  802083:	0f 89 fd 01 00 00    	jns    802286 <free+0x214>
  802089:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80208e:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  802091:	0f 83 ef 01 00 00    	jae    802286 <free+0x214>
  802097:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80209b:	0f 84 e5 01 00 00    	je     802286 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8020a1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020a4:	50                   	push   %eax
  8020a5:	e8 b4 fb ff ff       	call   801c5e <ugetindex>
  8020aa:	83 c4 04             	add    $0x4,%esp
  8020ad:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8020b0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020b3:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  8020ba:	85 c0                	test   %eax,%eax
  8020bc:	74 13                	je     8020d1 <free+0x5f>
		free_block(virtual_address);
  8020be:	83 ec 0c             	sub    $0xc,%esp
  8020c1:	ff 75 08             	pushl  0x8(%ebp)
  8020c4:	e8 12 0e 00 00       	call   802edb <free_block>
  8020c9:	83 c4 10             	add    $0x10,%esp
		return;
  8020cc:	e9 b9 01 00 00       	jmp    80228a <free+0x218>
	}
	uint32 size = usz[index];
  8020d1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020d4:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020db:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8020de:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020e1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8020e4:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8020eb:	a1 08 40 80 00       	mov    0x804008,%eax
  8020f0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8020f3:	eb 1b                	jmp    802110 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8020f5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020f8:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8020fb:	73 1e                	jae    80211b <free+0xa9>
  8020fd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802100:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802103:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802106:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80210d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802110:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802117:	75 dc                	jne    8020f5 <free+0x83>
  802119:	eb 01                	jmp    80211c <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80211b:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80211c:	83 ec 08             	sub    $0x8,%esp
  80211f:	ff 75 e0             	pushl  -0x20(%ebp)
  802122:	ff 75 f0             	pushl  -0x10(%ebp)
  802125:	e8 ff fb ff ff       	call   801d29 <uaddgap>
  80212a:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80212d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802130:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802137:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80213a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80213d:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  802144:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802147:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80214e:	74 55                	je     8021a5 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802150:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802153:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80215a:	c1 e8 0c             	shr    $0xc,%eax
  80215d:	89 c2                	mov    %eax,%edx
  80215f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802162:	01 d0                	add    %edx,%eax
  802164:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802167:	75 3c                	jne    8021a5 <free+0x133>
			usz[cur] += usz[nxt];
  802169:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80216c:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802173:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802176:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80217d:	01 c2                	add    %eax,%edx
  80217f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802182:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  802189:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80218c:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802193:	00 00 00 00 
			uremgap(nxt);
  802197:	83 ec 0c             	sub    $0xc,%esp
  80219a:	ff 75 dc             	pushl  -0x24(%ebp)
  80219d:	e8 eb fa ff ff       	call   801c8d <uremgap>
  8021a2:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8021a5:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8021ac:	74 5b                	je     802209 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8021ae:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021b1:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8021b8:	c1 e8 0c             	shr    $0xc,%eax
  8021bb:	89 c2                	mov    %eax,%edx
  8021bd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021c0:	01 d0                	add    %edx,%eax
  8021c2:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8021c5:	75 42                	jne    802209 <free+0x197>
			usz[prv] += usz[cur];
  8021c7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021ca:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8021d1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021d4:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8021db:	01 c2                	add    %eax,%edx
  8021dd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021e0:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  8021e7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021ea:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8021f1:	00 00 00 00 
			uremgap(cur);
  8021f5:	83 ec 0c             	sub    $0xc,%esp
  8021f8:	ff 75 e0             	pushl  -0x20(%ebp)
  8021fb:	e8 8d fa ff ff       	call   801c8d <uremgap>
  802200:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802203:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802206:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802209:	83 ec 08             	sub    $0x8,%esp
  80220c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80220f:	ff 75 ec             	pushl  -0x14(%ebp)
  802212:	e8 1c 07 00 00       	call   802933 <sys_free_user_mem>
  802217:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80221a:	eb 5c                	jmp    802278 <free+0x206>
		uint32 tmp = ULastGap;
  80221c:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802221:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802224:	83 ec 0c             	sub    $0xc,%esp
  802227:	ff 75 d4             	pushl  -0x2c(%ebp)
  80222a:	e8 4e fa ff ff       	call   801c7d <ugetaddr>
  80222f:	83 c4 10             	add    $0x10,%esp
  802232:	89 c2                	mov    %eax,%edx
  802234:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802237:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80223e:	01 c2                	add    %eax,%edx
  802240:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802245:	39 c2                	cmp    %eax,%edx
  802247:	75 40                	jne    802289 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802249:	83 ec 0c             	sub    $0xc,%esp
  80224c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80224f:	e8 29 fa ff ff       	call   801c7d <ugetaddr>
  802254:	83 c4 10             	add    $0x10,%esp
  802257:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  80225c:	83 ec 0c             	sub    $0xc,%esp
  80225f:	ff 75 d4             	pushl  -0x2c(%ebp)
  802262:	e8 26 fa ff ff       	call   801c8d <uremgap>
  802267:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  80226a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80226d:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802274:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802278:	a1 0c 40 80 00       	mov    0x80400c,%eax
  80227d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802282:	75 98                	jne    80221c <free+0x1aa>
  802284:	eb 04                	jmp    80228a <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802286:	90                   	nop
  802287:	eb 01                	jmp    80228a <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802289:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  80228a:	c9                   	leave  
  80228b:	c3                   	ret    

0080228c <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80228c:	55                   	push   %ebp
  80228d:	89 e5                	mov    %esp,%ebp
  80228f:	83 ec 38             	sub    $0x38,%esp
  802292:	8b 45 10             	mov    0x10(%ebp),%eax
  802295:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802298:	e8 82 f9 ff ff       	call   801c1f <uheap_init>
	if (size == 0) return NULL ;
  80229d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022a1:	75 0a                	jne    8022ad <smalloc+0x21>
  8022a3:	b8 00 00 00 00       	mov    $0x0,%eax
  8022a8:	e9 87 00 00 00       	jmp    802334 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8022ad:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8022b4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022ba:	01 d0                	add    %edx,%eax
  8022bc:	48                   	dec    %eax
  8022bd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8022c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022c3:	ba 00 00 00 00       	mov    $0x0,%edx
  8022c8:	f7 75 f4             	divl   -0xc(%ebp)
  8022cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022ce:	29 d0                	sub    %edx,%eax
  8022d0:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8022d3:	83 ec 0c             	sub    $0xc,%esp
  8022d6:	ff 75 ec             	pushl  -0x14(%ebp)
  8022d9:	e8 4e fb ff ff       	call   801e2c <malloc>
  8022de:	83 c4 10             	add    $0x10,%esp
  8022e1:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8022e4:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8022e8:	75 07                	jne    8022f1 <smalloc+0x65>
  8022ea:	b8 00 00 00 00       	mov    $0x0,%eax
  8022ef:	eb 43                	jmp    802334 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8022f1:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8022f5:	ff 75 e8             	pushl  -0x18(%ebp)
  8022f8:	50                   	push   %eax
  8022f9:	ff 75 0c             	pushl  0xc(%ebp)
  8022fc:	ff 75 08             	pushl  0x8(%ebp)
  8022ff:	e8 eb 02 00 00       	call   8025ef <sys_create_shared_object>
  802304:	83 c4 10             	add    $0x10,%esp
  802307:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  80230a:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  80230e:	74 0c                	je     80231c <smalloc+0x90>
  802310:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  802314:	74 06                	je     80231c <smalloc+0x90>
  802316:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  80231a:	75 15                	jne    802331 <smalloc+0xa5>
		free(va);
  80231c:	83 ec 0c             	sub    $0xc,%esp
  80231f:	ff 75 e8             	pushl  -0x18(%ebp)
  802322:	e8 4b fd ff ff       	call   802072 <free>
  802327:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80232a:	b8 00 00 00 00       	mov    $0x0,%eax
  80232f:	eb 03                	jmp    802334 <smalloc+0xa8>
	}
	return va;
  802331:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802334:	c9                   	leave  
  802335:	c3                   	ret    

00802336 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802336:	55                   	push   %ebp
  802337:	89 e5                	mov    %esp,%ebp
  802339:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80233c:	e8 de f8 ff ff       	call   801c1f <uheap_init>
	//==============================================================
	int size = 0;
  802341:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802348:	8b 45 08             	mov    0x8(%ebp),%eax
  80234b:	83 ec 04             	sub    $0x4,%esp
  80234e:	8d 55 e0             	lea    -0x20(%ebp),%edx
  802351:	52                   	push   %edx
  802352:	ff 75 0c             	pushl  0xc(%ebp)
  802355:	50                   	push   %eax
  802356:	e8 be 02 00 00       	call   802619 <sys_get_share_info>
  80235b:	83 c4 10             	add    $0x10,%esp
  80235e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  802361:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  802365:	75 07                	jne    80236e <sget+0x38>
  802367:	b8 00 00 00 00       	mov    $0x0,%eax
  80236c:	eb 6b                	jmp    8023d9 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80236e:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802375:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802378:	89 c2                	mov    %eax,%edx
  80237a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80237d:	01 d0                	add    %edx,%eax
  80237f:	48                   	dec    %eax
  802380:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802383:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802386:	ba 00 00 00 00       	mov    $0x0,%edx
  80238b:	f7 75 f0             	divl   -0x10(%ebp)
  80238e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802391:	29 d0                	sub    %edx,%eax
  802393:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802396:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802399:	83 ec 0c             	sub    $0xc,%esp
  80239c:	50                   	push   %eax
  80239d:	e8 8a fa ff ff       	call   801e2c <malloc>
  8023a2:	83 c4 10             	add    $0x10,%esp
  8023a5:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8023a8:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8023ac:	75 07                	jne    8023b5 <sget+0x7f>
  8023ae:	b8 00 00 00 00       	mov    $0x0,%eax
  8023b3:	eb 24                	jmp    8023d9 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8023b5:	83 ec 08             	sub    $0x8,%esp
  8023b8:	ff 75 e8             	pushl  -0x18(%ebp)
  8023bb:	ff 75 f4             	pushl  -0xc(%ebp)
  8023be:	e8 74 02 00 00       	call   802637 <sys_get_shared_object>
  8023c3:	83 c4 10             	add    $0x10,%esp
  8023c6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8023c9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023cd:	75 05                	jne    8023d4 <sget+0x9e>
  8023cf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023d2:	eb 05                	jmp    8023d9 <sget+0xa3>
	else return NULL;
  8023d4:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8023d9:	c9                   	leave  
  8023da:	c3                   	ret    

008023db <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8023db:	55                   	push   %ebp
  8023dc:	89 e5                	mov    %esp,%ebp
  8023de:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8023e1:	83 ec 04             	sub    $0x4,%esp
  8023e4:	68 5c 3c 80 00       	push   $0x803c5c
  8023e9:	68 0b 01 00 00       	push   $0x10b
  8023ee:	68 80 3c 80 00       	push   $0x803c80
  8023f3:	e8 6c e4 ff ff       	call   800864 <_panic>

008023f8 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8023f8:	55                   	push   %ebp
  8023f9:	89 e5                	mov    %esp,%ebp
  8023fb:	57                   	push   %edi
  8023fc:	56                   	push   %esi
  8023fd:	53                   	push   %ebx
  8023fe:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802401:	8b 45 08             	mov    0x8(%ebp),%eax
  802404:	8b 55 0c             	mov    0xc(%ebp),%edx
  802407:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80240a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80240d:	8b 7d 18             	mov    0x18(%ebp),%edi
  802410:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802413:	cd 30                	int    $0x30
  802415:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802418:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80241b:	83 c4 10             	add    $0x10,%esp
  80241e:	5b                   	pop    %ebx
  80241f:	5e                   	pop    %esi
  802420:	5f                   	pop    %edi
  802421:	5d                   	pop    %ebp
  802422:	c3                   	ret    

00802423 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802423:	55                   	push   %ebp
  802424:	89 e5                	mov    %esp,%ebp
  802426:	83 ec 04             	sub    $0x4,%esp
  802429:	8b 45 10             	mov    0x10(%ebp),%eax
  80242c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80242f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802432:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802436:	8b 45 08             	mov    0x8(%ebp),%eax
  802439:	6a 00                	push   $0x0
  80243b:	51                   	push   %ecx
  80243c:	52                   	push   %edx
  80243d:	ff 75 0c             	pushl  0xc(%ebp)
  802440:	50                   	push   %eax
  802441:	6a 00                	push   $0x0
  802443:	e8 b0 ff ff ff       	call   8023f8 <syscall>
  802448:	83 c4 18             	add    $0x18,%esp
}
  80244b:	90                   	nop
  80244c:	c9                   	leave  
  80244d:	c3                   	ret    

0080244e <sys_cgetc>:

int
sys_cgetc(void)
{
  80244e:	55                   	push   %ebp
  80244f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802451:	6a 00                	push   $0x0
  802453:	6a 00                	push   $0x0
  802455:	6a 00                	push   $0x0
  802457:	6a 00                	push   $0x0
  802459:	6a 00                	push   $0x0
  80245b:	6a 02                	push   $0x2
  80245d:	e8 96 ff ff ff       	call   8023f8 <syscall>
  802462:	83 c4 18             	add    $0x18,%esp
}
  802465:	c9                   	leave  
  802466:	c3                   	ret    

00802467 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802467:	55                   	push   %ebp
  802468:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80246a:	6a 00                	push   $0x0
  80246c:	6a 00                	push   $0x0
  80246e:	6a 00                	push   $0x0
  802470:	6a 00                	push   $0x0
  802472:	6a 00                	push   $0x0
  802474:	6a 03                	push   $0x3
  802476:	e8 7d ff ff ff       	call   8023f8 <syscall>
  80247b:	83 c4 18             	add    $0x18,%esp
}
  80247e:	90                   	nop
  80247f:	c9                   	leave  
  802480:	c3                   	ret    

00802481 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802481:	55                   	push   %ebp
  802482:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802484:	6a 00                	push   $0x0
  802486:	6a 00                	push   $0x0
  802488:	6a 00                	push   $0x0
  80248a:	6a 00                	push   $0x0
  80248c:	6a 00                	push   $0x0
  80248e:	6a 04                	push   $0x4
  802490:	e8 63 ff ff ff       	call   8023f8 <syscall>
  802495:	83 c4 18             	add    $0x18,%esp
}
  802498:	90                   	nop
  802499:	c9                   	leave  
  80249a:	c3                   	ret    

0080249b <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80249b:	55                   	push   %ebp
  80249c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80249e:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a4:	6a 00                	push   $0x0
  8024a6:	6a 00                	push   $0x0
  8024a8:	6a 00                	push   $0x0
  8024aa:	52                   	push   %edx
  8024ab:	50                   	push   %eax
  8024ac:	6a 08                	push   $0x8
  8024ae:	e8 45 ff ff ff       	call   8023f8 <syscall>
  8024b3:	83 c4 18             	add    $0x18,%esp
}
  8024b6:	c9                   	leave  
  8024b7:	c3                   	ret    

008024b8 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8024b8:	55                   	push   %ebp
  8024b9:	89 e5                	mov    %esp,%ebp
  8024bb:	56                   	push   %esi
  8024bc:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8024bd:	8b 75 18             	mov    0x18(%ebp),%esi
  8024c0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8024c3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024c6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8024cc:	56                   	push   %esi
  8024cd:	53                   	push   %ebx
  8024ce:	51                   	push   %ecx
  8024cf:	52                   	push   %edx
  8024d0:	50                   	push   %eax
  8024d1:	6a 09                	push   $0x9
  8024d3:	e8 20 ff ff ff       	call   8023f8 <syscall>
  8024d8:	83 c4 18             	add    $0x18,%esp
}
  8024db:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8024de:	5b                   	pop    %ebx
  8024df:	5e                   	pop    %esi
  8024e0:	5d                   	pop    %ebp
  8024e1:	c3                   	ret    

008024e2 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8024e2:	55                   	push   %ebp
  8024e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8024e5:	6a 00                	push   $0x0
  8024e7:	6a 00                	push   $0x0
  8024e9:	6a 00                	push   $0x0
  8024eb:	6a 00                	push   $0x0
  8024ed:	ff 75 08             	pushl  0x8(%ebp)
  8024f0:	6a 0a                	push   $0xa
  8024f2:	e8 01 ff ff ff       	call   8023f8 <syscall>
  8024f7:	83 c4 18             	add    $0x18,%esp
}
  8024fa:	c9                   	leave  
  8024fb:	c3                   	ret    

008024fc <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8024fc:	55                   	push   %ebp
  8024fd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8024ff:	6a 00                	push   $0x0
  802501:	6a 00                	push   $0x0
  802503:	6a 00                	push   $0x0
  802505:	ff 75 0c             	pushl  0xc(%ebp)
  802508:	ff 75 08             	pushl  0x8(%ebp)
  80250b:	6a 0b                	push   $0xb
  80250d:	e8 e6 fe ff ff       	call   8023f8 <syscall>
  802512:	83 c4 18             	add    $0x18,%esp
}
  802515:	c9                   	leave  
  802516:	c3                   	ret    

00802517 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802517:	55                   	push   %ebp
  802518:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80251a:	6a 00                	push   $0x0
  80251c:	6a 00                	push   $0x0
  80251e:	6a 00                	push   $0x0
  802520:	6a 00                	push   $0x0
  802522:	6a 00                	push   $0x0
  802524:	6a 0c                	push   $0xc
  802526:	e8 cd fe ff ff       	call   8023f8 <syscall>
  80252b:	83 c4 18             	add    $0x18,%esp
}
  80252e:	c9                   	leave  
  80252f:	c3                   	ret    

00802530 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802530:	55                   	push   %ebp
  802531:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802533:	6a 00                	push   $0x0
  802535:	6a 00                	push   $0x0
  802537:	6a 00                	push   $0x0
  802539:	6a 00                	push   $0x0
  80253b:	6a 00                	push   $0x0
  80253d:	6a 0d                	push   $0xd
  80253f:	e8 b4 fe ff ff       	call   8023f8 <syscall>
  802544:	83 c4 18             	add    $0x18,%esp
}
  802547:	c9                   	leave  
  802548:	c3                   	ret    

00802549 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802549:	55                   	push   %ebp
  80254a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80254c:	6a 00                	push   $0x0
  80254e:	6a 00                	push   $0x0
  802550:	6a 00                	push   $0x0
  802552:	6a 00                	push   $0x0
  802554:	6a 00                	push   $0x0
  802556:	6a 0e                	push   $0xe
  802558:	e8 9b fe ff ff       	call   8023f8 <syscall>
  80255d:	83 c4 18             	add    $0x18,%esp
}
  802560:	c9                   	leave  
  802561:	c3                   	ret    

00802562 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802562:	55                   	push   %ebp
  802563:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802565:	6a 00                	push   $0x0
  802567:	6a 00                	push   $0x0
  802569:	6a 00                	push   $0x0
  80256b:	6a 00                	push   $0x0
  80256d:	6a 00                	push   $0x0
  80256f:	6a 0f                	push   $0xf
  802571:	e8 82 fe ff ff       	call   8023f8 <syscall>
  802576:	83 c4 18             	add    $0x18,%esp
}
  802579:	c9                   	leave  
  80257a:	c3                   	ret    

0080257b <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80257b:	55                   	push   %ebp
  80257c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80257e:	6a 00                	push   $0x0
  802580:	6a 00                	push   $0x0
  802582:	6a 00                	push   $0x0
  802584:	6a 00                	push   $0x0
  802586:	ff 75 08             	pushl  0x8(%ebp)
  802589:	6a 10                	push   $0x10
  80258b:	e8 68 fe ff ff       	call   8023f8 <syscall>
  802590:	83 c4 18             	add    $0x18,%esp
}
  802593:	c9                   	leave  
  802594:	c3                   	ret    

00802595 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802595:	55                   	push   %ebp
  802596:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802598:	6a 00                	push   $0x0
  80259a:	6a 00                	push   $0x0
  80259c:	6a 00                	push   $0x0
  80259e:	6a 00                	push   $0x0
  8025a0:	6a 00                	push   $0x0
  8025a2:	6a 11                	push   $0x11
  8025a4:	e8 4f fe ff ff       	call   8023f8 <syscall>
  8025a9:	83 c4 18             	add    $0x18,%esp
}
  8025ac:	90                   	nop
  8025ad:	c9                   	leave  
  8025ae:	c3                   	ret    

008025af <sys_cputc>:

void
sys_cputc(const char c)
{
  8025af:	55                   	push   %ebp
  8025b0:	89 e5                	mov    %esp,%ebp
  8025b2:	83 ec 04             	sub    $0x4,%esp
  8025b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8025bb:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025bf:	6a 00                	push   $0x0
  8025c1:	6a 00                	push   $0x0
  8025c3:	6a 00                	push   $0x0
  8025c5:	6a 00                	push   $0x0
  8025c7:	50                   	push   %eax
  8025c8:	6a 01                	push   $0x1
  8025ca:	e8 29 fe ff ff       	call   8023f8 <syscall>
  8025cf:	83 c4 18             	add    $0x18,%esp
}
  8025d2:	90                   	nop
  8025d3:	c9                   	leave  
  8025d4:	c3                   	ret    

008025d5 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8025d5:	55                   	push   %ebp
  8025d6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8025d8:	6a 00                	push   $0x0
  8025da:	6a 00                	push   $0x0
  8025dc:	6a 00                	push   $0x0
  8025de:	6a 00                	push   $0x0
  8025e0:	6a 00                	push   $0x0
  8025e2:	6a 14                	push   $0x14
  8025e4:	e8 0f fe ff ff       	call   8023f8 <syscall>
  8025e9:	83 c4 18             	add    $0x18,%esp
}
  8025ec:	90                   	nop
  8025ed:	c9                   	leave  
  8025ee:	c3                   	ret    

008025ef <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8025ef:	55                   	push   %ebp
  8025f0:	89 e5                	mov    %esp,%ebp
  8025f2:	83 ec 04             	sub    $0x4,%esp
  8025f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8025f8:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8025fb:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8025fe:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802602:	8b 45 08             	mov    0x8(%ebp),%eax
  802605:	6a 00                	push   $0x0
  802607:	51                   	push   %ecx
  802608:	52                   	push   %edx
  802609:	ff 75 0c             	pushl  0xc(%ebp)
  80260c:	50                   	push   %eax
  80260d:	6a 15                	push   $0x15
  80260f:	e8 e4 fd ff ff       	call   8023f8 <syscall>
  802614:	83 c4 18             	add    $0x18,%esp
}
  802617:	c9                   	leave  
  802618:	c3                   	ret    

00802619 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802619:	55                   	push   %ebp
  80261a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80261c:	8b 55 10             	mov    0x10(%ebp),%edx
  80261f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802622:	6a 00                	push   $0x0
  802624:	6a 00                	push   $0x0
  802626:	52                   	push   %edx
  802627:	50                   	push   %eax
  802628:	ff 75 08             	pushl  0x8(%ebp)
  80262b:	6a 16                	push   $0x16
  80262d:	e8 c6 fd ff ff       	call   8023f8 <syscall>
  802632:	83 c4 18             	add    $0x18,%esp
}
  802635:	c9                   	leave  
  802636:	c3                   	ret    

00802637 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802637:	55                   	push   %ebp
  802638:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80263a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80263d:	8b 45 08             	mov    0x8(%ebp),%eax
  802640:	6a 00                	push   $0x0
  802642:	6a 00                	push   $0x0
  802644:	6a 00                	push   $0x0
  802646:	52                   	push   %edx
  802647:	50                   	push   %eax
  802648:	6a 17                	push   $0x17
  80264a:	e8 a9 fd ff ff       	call   8023f8 <syscall>
  80264f:	83 c4 18             	add    $0x18,%esp
}
  802652:	c9                   	leave  
  802653:	c3                   	ret    

00802654 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802654:	55                   	push   %ebp
  802655:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802657:	8b 55 0c             	mov    0xc(%ebp),%edx
  80265a:	8b 45 08             	mov    0x8(%ebp),%eax
  80265d:	6a 00                	push   $0x0
  80265f:	6a 00                	push   $0x0
  802661:	6a 00                	push   $0x0
  802663:	52                   	push   %edx
  802664:	50                   	push   %eax
  802665:	6a 18                	push   $0x18
  802667:	e8 8c fd ff ff       	call   8023f8 <syscall>
  80266c:	83 c4 18             	add    $0x18,%esp
}
  80266f:	c9                   	leave  
  802670:	c3                   	ret    

00802671 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802671:	55                   	push   %ebp
  802672:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802674:	8b 45 08             	mov    0x8(%ebp),%eax
  802677:	6a 00                	push   $0x0
  802679:	ff 75 14             	pushl  0x14(%ebp)
  80267c:	ff 75 10             	pushl  0x10(%ebp)
  80267f:	ff 75 0c             	pushl  0xc(%ebp)
  802682:	50                   	push   %eax
  802683:	6a 19                	push   $0x19
  802685:	e8 6e fd ff ff       	call   8023f8 <syscall>
  80268a:	83 c4 18             	add    $0x18,%esp
}
  80268d:	c9                   	leave  
  80268e:	c3                   	ret    

0080268f <sys_run_env>:

void sys_run_env(int32 envId)
{
  80268f:	55                   	push   %ebp
  802690:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802692:	8b 45 08             	mov    0x8(%ebp),%eax
  802695:	6a 00                	push   $0x0
  802697:	6a 00                	push   $0x0
  802699:	6a 00                	push   $0x0
  80269b:	6a 00                	push   $0x0
  80269d:	50                   	push   %eax
  80269e:	6a 1a                	push   $0x1a
  8026a0:	e8 53 fd ff ff       	call   8023f8 <syscall>
  8026a5:	83 c4 18             	add    $0x18,%esp
}
  8026a8:	90                   	nop
  8026a9:	c9                   	leave  
  8026aa:	c3                   	ret    

008026ab <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8026ab:	55                   	push   %ebp
  8026ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8026ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b1:	6a 00                	push   $0x0
  8026b3:	6a 00                	push   $0x0
  8026b5:	6a 00                	push   $0x0
  8026b7:	6a 00                	push   $0x0
  8026b9:	50                   	push   %eax
  8026ba:	6a 1b                	push   $0x1b
  8026bc:	e8 37 fd ff ff       	call   8023f8 <syscall>
  8026c1:	83 c4 18             	add    $0x18,%esp
}
  8026c4:	c9                   	leave  
  8026c5:	c3                   	ret    

008026c6 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8026c6:	55                   	push   %ebp
  8026c7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8026c9:	6a 00                	push   $0x0
  8026cb:	6a 00                	push   $0x0
  8026cd:	6a 00                	push   $0x0
  8026cf:	6a 00                	push   $0x0
  8026d1:	6a 00                	push   $0x0
  8026d3:	6a 05                	push   $0x5
  8026d5:	e8 1e fd ff ff       	call   8023f8 <syscall>
  8026da:	83 c4 18             	add    $0x18,%esp
}
  8026dd:	c9                   	leave  
  8026de:	c3                   	ret    

008026df <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8026df:	55                   	push   %ebp
  8026e0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8026e2:	6a 00                	push   $0x0
  8026e4:	6a 00                	push   $0x0
  8026e6:	6a 00                	push   $0x0
  8026e8:	6a 00                	push   $0x0
  8026ea:	6a 00                	push   $0x0
  8026ec:	6a 06                	push   $0x6
  8026ee:	e8 05 fd ff ff       	call   8023f8 <syscall>
  8026f3:	83 c4 18             	add    $0x18,%esp
}
  8026f6:	c9                   	leave  
  8026f7:	c3                   	ret    

008026f8 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8026f8:	55                   	push   %ebp
  8026f9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8026fb:	6a 00                	push   $0x0
  8026fd:	6a 00                	push   $0x0
  8026ff:	6a 00                	push   $0x0
  802701:	6a 00                	push   $0x0
  802703:	6a 00                	push   $0x0
  802705:	6a 07                	push   $0x7
  802707:	e8 ec fc ff ff       	call   8023f8 <syscall>
  80270c:	83 c4 18             	add    $0x18,%esp
}
  80270f:	c9                   	leave  
  802710:	c3                   	ret    

00802711 <sys_exit_env>:


void sys_exit_env(void)
{
  802711:	55                   	push   %ebp
  802712:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802714:	6a 00                	push   $0x0
  802716:	6a 00                	push   $0x0
  802718:	6a 00                	push   $0x0
  80271a:	6a 00                	push   $0x0
  80271c:	6a 00                	push   $0x0
  80271e:	6a 1c                	push   $0x1c
  802720:	e8 d3 fc ff ff       	call   8023f8 <syscall>
  802725:	83 c4 18             	add    $0x18,%esp
}
  802728:	90                   	nop
  802729:	c9                   	leave  
  80272a:	c3                   	ret    

0080272b <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80272b:	55                   	push   %ebp
  80272c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80272e:	6a 00                	push   $0x0
  802730:	6a 00                	push   $0x0
  802732:	ff 75 10             	pushl  0x10(%ebp)
  802735:	ff 75 0c             	pushl  0xc(%ebp)
  802738:	ff 75 08             	pushl  0x8(%ebp)
  80273b:	6a 13                	push   $0x13
  80273d:	e8 b6 fc ff ff       	call   8023f8 <syscall>
  802742:	83 c4 18             	add    $0x18,%esp
	return ;
  802745:	90                   	nop
}
  802746:	c9                   	leave  
  802747:	c3                   	ret    

00802748 <sys_rcr2>:
uint32 sys_rcr2()
{
  802748:	55                   	push   %ebp
  802749:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80274b:	6a 00                	push   $0x0
  80274d:	6a 00                	push   $0x0
  80274f:	6a 00                	push   $0x0
  802751:	6a 00                	push   $0x0
  802753:	6a 00                	push   $0x0
  802755:	6a 1e                	push   $0x1e
  802757:	e8 9c fc ff ff       	call   8023f8 <syscall>
  80275c:	83 c4 18             	add    $0x18,%esp
}
  80275f:	c9                   	leave  
  802760:	c3                   	ret    

00802761 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802761:	55                   	push   %ebp
  802762:	89 e5                	mov    %esp,%ebp
  802764:	83 ec 04             	sub    $0x4,%esp
  802767:	8b 45 08             	mov    0x8(%ebp),%eax
  80276a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80276d:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802771:	6a 00                	push   $0x0
  802773:	6a 00                	push   $0x0
  802775:	6a 00                	push   $0x0
  802777:	6a 00                	push   $0x0
  802779:	50                   	push   %eax
  80277a:	6a 1f                	push   $0x1f
  80277c:	e8 77 fc ff ff       	call   8023f8 <syscall>
  802781:	83 c4 18             	add    $0x18,%esp
	return ;
  802784:	90                   	nop
}
  802785:	c9                   	leave  
  802786:	c3                   	ret    

00802787 <rsttst>:
void rsttst()
{
  802787:	55                   	push   %ebp
  802788:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80278a:	6a 00                	push   $0x0
  80278c:	6a 00                	push   $0x0
  80278e:	6a 00                	push   $0x0
  802790:	6a 00                	push   $0x0
  802792:	6a 00                	push   $0x0
  802794:	6a 21                	push   $0x21
  802796:	e8 5d fc ff ff       	call   8023f8 <syscall>
  80279b:	83 c4 18             	add    $0x18,%esp
	return ;
  80279e:	90                   	nop
}
  80279f:	c9                   	leave  
  8027a0:	c3                   	ret    

008027a1 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8027a1:	55                   	push   %ebp
  8027a2:	89 e5                	mov    %esp,%ebp
  8027a4:	83 ec 04             	sub    $0x4,%esp
  8027a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8027aa:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8027ad:	8b 55 18             	mov    0x18(%ebp),%edx
  8027b0:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027b4:	52                   	push   %edx
  8027b5:	50                   	push   %eax
  8027b6:	ff 75 10             	pushl  0x10(%ebp)
  8027b9:	ff 75 0c             	pushl  0xc(%ebp)
  8027bc:	ff 75 08             	pushl  0x8(%ebp)
  8027bf:	6a 20                	push   $0x20
  8027c1:	e8 32 fc ff ff       	call   8023f8 <syscall>
  8027c6:	83 c4 18             	add    $0x18,%esp
	return ;
  8027c9:	90                   	nop
}
  8027ca:	c9                   	leave  
  8027cb:	c3                   	ret    

008027cc <chktst>:
void chktst(uint32 n)
{
  8027cc:	55                   	push   %ebp
  8027cd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8027cf:	6a 00                	push   $0x0
  8027d1:	6a 00                	push   $0x0
  8027d3:	6a 00                	push   $0x0
  8027d5:	6a 00                	push   $0x0
  8027d7:	ff 75 08             	pushl  0x8(%ebp)
  8027da:	6a 22                	push   $0x22
  8027dc:	e8 17 fc ff ff       	call   8023f8 <syscall>
  8027e1:	83 c4 18             	add    $0x18,%esp
	return ;
  8027e4:	90                   	nop
}
  8027e5:	c9                   	leave  
  8027e6:	c3                   	ret    

008027e7 <inctst>:

void inctst()
{
  8027e7:	55                   	push   %ebp
  8027e8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8027ea:	6a 00                	push   $0x0
  8027ec:	6a 00                	push   $0x0
  8027ee:	6a 00                	push   $0x0
  8027f0:	6a 00                	push   $0x0
  8027f2:	6a 00                	push   $0x0
  8027f4:	6a 23                	push   $0x23
  8027f6:	e8 fd fb ff ff       	call   8023f8 <syscall>
  8027fb:	83 c4 18             	add    $0x18,%esp
	return ;
  8027fe:	90                   	nop
}
  8027ff:	c9                   	leave  
  802800:	c3                   	ret    

00802801 <gettst>:
uint32 gettst()
{
  802801:	55                   	push   %ebp
  802802:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802804:	6a 00                	push   $0x0
  802806:	6a 00                	push   $0x0
  802808:	6a 00                	push   $0x0
  80280a:	6a 00                	push   $0x0
  80280c:	6a 00                	push   $0x0
  80280e:	6a 24                	push   $0x24
  802810:	e8 e3 fb ff ff       	call   8023f8 <syscall>
  802815:	83 c4 18             	add    $0x18,%esp
}
  802818:	c9                   	leave  
  802819:	c3                   	ret    

0080281a <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80281a:	55                   	push   %ebp
  80281b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80281d:	6a 00                	push   $0x0
  80281f:	6a 00                	push   $0x0
  802821:	6a 00                	push   $0x0
  802823:	6a 00                	push   $0x0
  802825:	6a 00                	push   $0x0
  802827:	6a 25                	push   $0x25
  802829:	e8 ca fb ff ff       	call   8023f8 <syscall>
  80282e:	83 c4 18             	add    $0x18,%esp
  802831:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  802836:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  80283b:	c9                   	leave  
  80283c:	c3                   	ret    

0080283d <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80283d:	55                   	push   %ebp
  80283e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802840:	8b 45 08             	mov    0x8(%ebp),%eax
  802843:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802848:	6a 00                	push   $0x0
  80284a:	6a 00                	push   $0x0
  80284c:	6a 00                	push   $0x0
  80284e:	6a 00                	push   $0x0
  802850:	ff 75 08             	pushl  0x8(%ebp)
  802853:	6a 26                	push   $0x26
  802855:	e8 9e fb ff ff       	call   8023f8 <syscall>
  80285a:	83 c4 18             	add    $0x18,%esp
	return ;
  80285d:	90                   	nop
}
  80285e:	c9                   	leave  
  80285f:	c3                   	ret    

00802860 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802860:	55                   	push   %ebp
  802861:	89 e5                	mov    %esp,%ebp
  802863:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802864:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802867:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80286a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80286d:	8b 45 08             	mov    0x8(%ebp),%eax
  802870:	6a 00                	push   $0x0
  802872:	53                   	push   %ebx
  802873:	51                   	push   %ecx
  802874:	52                   	push   %edx
  802875:	50                   	push   %eax
  802876:	6a 27                	push   $0x27
  802878:	e8 7b fb ff ff       	call   8023f8 <syscall>
  80287d:	83 c4 18             	add    $0x18,%esp
}
  802880:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802883:	c9                   	leave  
  802884:	c3                   	ret    

00802885 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802885:	55                   	push   %ebp
  802886:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802888:	8b 55 0c             	mov    0xc(%ebp),%edx
  80288b:	8b 45 08             	mov    0x8(%ebp),%eax
  80288e:	6a 00                	push   $0x0
  802890:	6a 00                	push   $0x0
  802892:	6a 00                	push   $0x0
  802894:	52                   	push   %edx
  802895:	50                   	push   %eax
  802896:	6a 28                	push   $0x28
  802898:	e8 5b fb ff ff       	call   8023f8 <syscall>
  80289d:	83 c4 18             	add    $0x18,%esp
}
  8028a0:	c9                   	leave  
  8028a1:	c3                   	ret    

008028a2 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8028a2:	55                   	push   %ebp
  8028a3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8028a5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8028a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ae:	6a 00                	push   $0x0
  8028b0:	51                   	push   %ecx
  8028b1:	ff 75 10             	pushl  0x10(%ebp)
  8028b4:	52                   	push   %edx
  8028b5:	50                   	push   %eax
  8028b6:	6a 29                	push   $0x29
  8028b8:	e8 3b fb ff ff       	call   8023f8 <syscall>
  8028bd:	83 c4 18             	add    $0x18,%esp
}
  8028c0:	c9                   	leave  
  8028c1:	c3                   	ret    

008028c2 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8028c2:	55                   	push   %ebp
  8028c3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8028c5:	6a 00                	push   $0x0
  8028c7:	6a 00                	push   $0x0
  8028c9:	ff 75 10             	pushl  0x10(%ebp)
  8028cc:	ff 75 0c             	pushl  0xc(%ebp)
  8028cf:	ff 75 08             	pushl  0x8(%ebp)
  8028d2:	6a 12                	push   $0x12
  8028d4:	e8 1f fb ff ff       	call   8023f8 <syscall>
  8028d9:	83 c4 18             	add    $0x18,%esp
	return ;
  8028dc:	90                   	nop
}
  8028dd:	c9                   	leave  
  8028de:	c3                   	ret    

008028df <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8028df:	55                   	push   %ebp
  8028e0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8028e2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e8:	6a 00                	push   $0x0
  8028ea:	6a 00                	push   $0x0
  8028ec:	6a 00                	push   $0x0
  8028ee:	52                   	push   %edx
  8028ef:	50                   	push   %eax
  8028f0:	6a 2a                	push   $0x2a
  8028f2:	e8 01 fb ff ff       	call   8023f8 <syscall>
  8028f7:	83 c4 18             	add    $0x18,%esp
	return;
  8028fa:	90                   	nop
}
  8028fb:	c9                   	leave  
  8028fc:	c3                   	ret    

008028fd <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8028fd:	55                   	push   %ebp
  8028fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802900:	6a 00                	push   $0x0
  802902:	6a 00                	push   $0x0
  802904:	6a 00                	push   $0x0
  802906:	6a 00                	push   $0x0
  802908:	6a 00                	push   $0x0
  80290a:	6a 2b                	push   $0x2b
  80290c:	e8 e7 fa ff ff       	call   8023f8 <syscall>
  802911:	83 c4 18             	add    $0x18,%esp
}
  802914:	c9                   	leave  
  802915:	c3                   	ret    

00802916 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802916:	55                   	push   %ebp
  802917:	89 e5                	mov    %esp,%ebp
  802919:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80291c:	83 ec 04             	sub    $0x4,%esp
  80291f:	68 8c 3c 80 00       	push   $0x803c8c
  802924:	68 0a 01 00 00       	push   $0x10a
  802929:	68 9c 3c 80 00       	push   $0x803c9c
  80292e:	e8 31 df ff ff       	call   800864 <_panic>

00802933 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802933:	55                   	push   %ebp
  802934:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802936:	6a 00                	push   $0x0
  802938:	6a 00                	push   $0x0
  80293a:	6a 00                	push   $0x0
  80293c:	ff 75 0c             	pushl  0xc(%ebp)
  80293f:	ff 75 08             	pushl  0x8(%ebp)
  802942:	6a 33                	push   $0x33
  802944:	e8 af fa ff ff       	call   8023f8 <syscall>
  802949:	83 c4 18             	add    $0x18,%esp
	return;
  80294c:	90                   	nop
}
  80294d:	c9                   	leave  
  80294e:	c3                   	ret    

0080294f <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80294f:	55                   	push   %ebp
  802950:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802952:	6a 00                	push   $0x0
  802954:	6a 00                	push   $0x0
  802956:	6a 00                	push   $0x0
  802958:	ff 75 0c             	pushl  0xc(%ebp)
  80295b:	ff 75 08             	pushl  0x8(%ebp)
  80295e:	6a 34                	push   $0x34
  802960:	e8 93 fa ff ff       	call   8023f8 <syscall>
  802965:	83 c4 18             	add    $0x18,%esp
	return ;
  802968:	90                   	nop
}
  802969:	c9                   	leave  
  80296a:	c3                   	ret    

0080296b <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80296b:	55                   	push   %ebp
  80296c:	89 e5                	mov    %esp,%ebp
  80296e:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802971:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802978:	eb 36                	jmp    8029b0 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80297a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80297d:	c1 e0 04             	shl    $0x4,%eax
  802980:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802985:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80298b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80298e:	c1 e0 04             	shl    $0x4,%eax
  802991:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  802996:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80299c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80299f:	c1 e0 04             	shl    $0x4,%eax
  8029a2:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8029a7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8029ad:	ff 45 fc             	incl   -0x4(%ebp)
  8029b0:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8029b4:	7e c4                	jle    80297a <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8029b6:	90                   	nop
  8029b7:	c9                   	leave  
  8029b8:	c3                   	ret    

008029b9 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8029b9:	55                   	push   %ebp
  8029ba:	89 e5                	mov    %esp,%ebp
  8029bc:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029bf:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8029c6:	eb 24                	jmp    8029ec <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8029c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029cb:	c1 e0 04             	shl    $0x4,%eax
  8029ce:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8029d3:	8b 00                	mov    (%eax),%eax
  8029d5:	83 ec 04             	sub    $0x4,%esp
  8029d8:	50                   	push   %eax
  8029d9:	ff 75 f4             	pushl  -0xc(%ebp)
  8029dc:	68 ac 3c 80 00       	push   $0x803cac
  8029e1:	e8 4c e1 ff ff       	call   800b32 <cprintf>
  8029e6:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029e9:	ff 45 f4             	incl   -0xc(%ebp)
  8029ec:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8029f0:	7e d6                	jle    8029c8 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8029f2:	90                   	nop
  8029f3:	c9                   	leave  
  8029f4:	c3                   	ret    

008029f5 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8029f5:	55                   	push   %ebp
  8029f6:	89 e5                	mov    %esp,%ebp
  8029f8:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8029fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8029fe:	83 e8 0a             	sub    $0xa,%eax
  802a01:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802a04:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a07:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802a0a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a0d:	8a 00                	mov    (%eax),%al
  802a0f:	0f b6 c0             	movzbl %al,%eax
  802a12:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802a15:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a18:	ba 01 00 00 00       	mov    $0x1,%edx
  802a1d:	88 c1                	mov    %al,%cl
  802a1f:	d3 e2                	shl    %cl,%edx
  802a21:	89 d0                	mov    %edx,%eax

}
  802a23:	c9                   	leave  
  802a24:	c3                   	ret    

00802a25 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802a25:	55                   	push   %ebp
  802a26:	89 e5                	mov    %esp,%ebp
  802a28:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802a2b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a2f:	75 0a                	jne    802a3b <alloc_block+0x16>
  802a31:	b8 00 00 00 00       	mov    $0x0,%eax
  802a36:	e9 9e 04 00 00       	jmp    802ed9 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802a3b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a3e:	83 c0 0a             	add    $0xa,%eax
  802a41:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a44:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802a4b:	eb 1e                	jmp    802a6b <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802a4d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a50:	ba 01 00 00 00       	mov    $0x1,%edx
  802a55:	88 c1                	mov    %al,%cl
  802a57:	d3 e2                	shl    %cl,%edx
  802a59:	89 d0                	mov    %edx,%eax
  802a5b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802a5e:	72 08                	jb     802a68 <alloc_block+0x43>
			level=i;
  802a60:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a63:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802a66:	eb 09                	jmp    802a71 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a68:	ff 45 f0             	incl   -0x10(%ebp)
  802a6b:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a6f:	7e dc                	jle    802a4d <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802a71:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a78:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a7b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802a7e:	eb 23                	jmp    802aa3 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802a80:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a83:	c1 e0 04             	shl    $0x4,%eax
  802a86:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802a8b:	8b 00                	mov    (%eax),%eax
  802a8d:	85 c0                	test   %eax,%eax
  802a8f:	74 0f                	je     802aa0 <alloc_block+0x7b>
			found = 1;
  802a91:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802a98:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a9b:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802a9e:	eb 09                	jmp    802aa9 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802aa0:	ff 45 e4             	incl   -0x1c(%ebp)
  802aa3:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802aa7:	7e d7                	jle    802a80 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802aa9:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802aad:	0f 85 4e 03 00 00    	jne    802e01 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802ab3:	e8 f7 f2 ff ff       	call   801daf <create_buddy_space>
  802ab8:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802abb:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802abf:	75 0a                	jne    802acb <alloc_block+0xa6>
  802ac1:	b8 00 00 00 00       	mov    $0x0,%eax
  802ac6:	e9 0e 04 00 00       	jmp    802ed9 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802acb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ace:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802ad1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ad4:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802ad7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ada:	05 00 08 00 00       	add    $0x800,%eax
  802adf:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802ae2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802ae5:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802ae8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802aeb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802aef:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802af2:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802af5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802af8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802afc:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802aff:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802b02:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802b06:	75 14                	jne    802b1c <alloc_block+0xf7>
  802b08:	83 ec 04             	sub    $0x4,%esp
  802b0b:	68 bc 3c 80 00       	push   $0x803cbc
  802b10:	6a 5a                	push   $0x5a
  802b12:	68 df 3c 80 00       	push   $0x803cdf
  802b17:	e8 48 dd ff ff       	call   800864 <_panic>
  802b1c:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802b22:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b25:	89 50 02             	mov    %edx,0x2(%eax)
  802b28:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b2b:	8b 40 02             	mov    0x2(%eax),%eax
  802b2e:	85 c0                	test   %eax,%eax
  802b30:	74 0d                	je     802b3f <alloc_block+0x11a>
  802b32:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802b37:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802b3a:	89 50 06             	mov    %edx,0x6(%eax)
  802b3d:	eb 08                	jmp    802b47 <alloc_block+0x122>
  802b3f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b42:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802b47:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b4a:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802b4f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b52:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b59:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802b5e:	40                   	inc    %eax
  802b5f:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802b64:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b68:	75 14                	jne    802b7e <alloc_block+0x159>
  802b6a:	83 ec 04             	sub    $0x4,%esp
  802b6d:	68 bc 3c 80 00       	push   $0x803cbc
  802b72:	6a 5b                	push   $0x5b
  802b74:	68 df 3c 80 00       	push   $0x803cdf
  802b79:	e8 e6 dc ff ff       	call   800864 <_panic>
  802b7e:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802b84:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b87:	89 50 02             	mov    %edx,0x2(%eax)
  802b8a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b8d:	8b 40 02             	mov    0x2(%eax),%eax
  802b90:	85 c0                	test   %eax,%eax
  802b92:	74 0d                	je     802ba1 <alloc_block+0x17c>
  802b94:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802b99:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802b9c:	89 50 06             	mov    %edx,0x6(%eax)
  802b9f:	eb 08                	jmp    802ba9 <alloc_block+0x184>
  802ba1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba4:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802ba9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bac:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802bb1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bbb:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802bc0:	40                   	inc    %eax
  802bc1:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802bc6:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802bcd:	e9 2f 02 00 00       	jmp    802e01 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802bd2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bd5:	c1 e0 04             	shl    $0x4,%eax
  802bd8:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802bdd:	8b 00                	mov    (%eax),%eax
  802bdf:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802be2:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802be6:	75 14                	jne    802bfc <alloc_block+0x1d7>
  802be8:	83 ec 04             	sub    $0x4,%esp
  802beb:	68 f7 3c 80 00       	push   $0x803cf7
  802bf0:	6a 62                	push   $0x62
  802bf2:	68 df 3c 80 00       	push   $0x803cdf
  802bf7:	e8 68 dc ff ff       	call   800864 <_panic>
  802bfc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bff:	8b 40 02             	mov    0x2(%eax),%eax
  802c02:	85 c0                	test   %eax,%eax
  802c04:	74 11                	je     802c17 <alloc_block+0x1f2>
  802c06:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c09:	8b 40 02             	mov    0x2(%eax),%eax
  802c0c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c0f:	8b 52 06             	mov    0x6(%edx),%edx
  802c12:	89 50 06             	mov    %edx,0x6(%eax)
  802c15:	eb 14                	jmp    802c2b <alloc_block+0x206>
  802c17:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c1a:	8b 40 06             	mov    0x6(%eax),%eax
  802c1d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c20:	c1 e2 04             	shl    $0x4,%edx
  802c23:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802c29:	89 02                	mov    %eax,(%edx)
  802c2b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c2e:	8b 40 06             	mov    0x6(%eax),%eax
  802c31:	85 c0                	test   %eax,%eax
  802c33:	74 11                	je     802c46 <alloc_block+0x221>
  802c35:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c38:	8b 40 06             	mov    0x6(%eax),%eax
  802c3b:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c3e:	8b 52 02             	mov    0x2(%edx),%edx
  802c41:	89 50 02             	mov    %edx,0x2(%eax)
  802c44:	eb 14                	jmp    802c5a <alloc_block+0x235>
  802c46:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c49:	8b 40 02             	mov    0x2(%eax),%eax
  802c4c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c4f:	c1 e2 04             	shl    $0x4,%edx
  802c52:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802c58:	89 02                	mov    %eax,(%edx)
  802c5a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c5d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c64:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c67:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c6e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c71:	c1 e0 04             	shl    $0x4,%eax
  802c74:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c79:	8b 00                	mov    (%eax),%eax
  802c7b:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c7e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c81:	c1 e0 04             	shl    $0x4,%eax
  802c84:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c89:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802c8b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c8e:	48                   	dec    %eax
  802c8f:	ba 01 00 00 00       	mov    $0x1,%edx
  802c94:	88 c1                	mov    %al,%cl
  802c96:	d3 e2                	shl    %cl,%edx
  802c98:	89 d0                	mov    %edx,%eax
  802c9a:	89 c2                	mov    %eax,%edx
  802c9c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c9f:	31 d0                	xor    %edx,%eax
  802ca1:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802ca4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ca7:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802caa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cad:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cb0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cb3:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802cb5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cb8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802cbc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cbf:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802cc3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cc6:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cc9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ccc:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802cce:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802cd2:	75 14                	jne    802ce8 <alloc_block+0x2c3>
  802cd4:	83 ec 04             	sub    $0x4,%esp
  802cd7:	68 bc 3c 80 00       	push   $0x803cbc
  802cdc:	6a 69                	push   $0x69
  802cde:	68 df 3c 80 00       	push   $0x803cdf
  802ce3:	e8 7c db ff ff       	call   800864 <_panic>
  802ce8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ceb:	48                   	dec    %eax
  802cec:	c1 e0 04             	shl    $0x4,%eax
  802cef:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802cf4:	8b 10                	mov    (%eax),%edx
  802cf6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cf9:	89 50 02             	mov    %edx,0x2(%eax)
  802cfc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cff:	8b 40 02             	mov    0x2(%eax),%eax
  802d02:	85 c0                	test   %eax,%eax
  802d04:	74 16                	je     802d1c <alloc_block+0x2f7>
  802d06:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d09:	48                   	dec    %eax
  802d0a:	c1 e0 04             	shl    $0x4,%eax
  802d0d:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d12:	8b 00                	mov    (%eax),%eax
  802d14:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802d17:	89 50 06             	mov    %edx,0x6(%eax)
  802d1a:	eb 12                	jmp    802d2e <alloc_block+0x309>
  802d1c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d1f:	48                   	dec    %eax
  802d20:	c1 e0 04             	shl    $0x4,%eax
  802d23:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802d29:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d2c:	89 02                	mov    %eax,(%edx)
  802d2e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d31:	48                   	dec    %eax
  802d32:	c1 e0 04             	shl    $0x4,%eax
  802d35:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802d3b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d3e:	89 02                	mov    %eax,(%edx)
  802d40:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d43:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d4a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d4d:	48                   	dec    %eax
  802d4e:	89 c2                	mov    %eax,%edx
  802d50:	c1 e2 04             	shl    $0x4,%edx
  802d53:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802d59:	8b 12                	mov    (%edx),%edx
  802d5b:	42                   	inc    %edx
  802d5c:	c1 e0 04             	shl    $0x4,%eax
  802d5f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802d64:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802d66:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d6a:	75 14                	jne    802d80 <alloc_block+0x35b>
  802d6c:	83 ec 04             	sub    $0x4,%esp
  802d6f:	68 bc 3c 80 00       	push   $0x803cbc
  802d74:	6a 6a                	push   $0x6a
  802d76:	68 df 3c 80 00       	push   $0x803cdf
  802d7b:	e8 e4 da ff ff       	call   800864 <_panic>
  802d80:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d83:	48                   	dec    %eax
  802d84:	c1 e0 04             	shl    $0x4,%eax
  802d87:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d8c:	8b 10                	mov    (%eax),%edx
  802d8e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d91:	89 50 02             	mov    %edx,0x2(%eax)
  802d94:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d97:	8b 40 02             	mov    0x2(%eax),%eax
  802d9a:	85 c0                	test   %eax,%eax
  802d9c:	74 16                	je     802db4 <alloc_block+0x38f>
  802d9e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802da1:	48                   	dec    %eax
  802da2:	c1 e0 04             	shl    $0x4,%eax
  802da5:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802daa:	8b 00                	mov    (%eax),%eax
  802dac:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802daf:	89 50 06             	mov    %edx,0x6(%eax)
  802db2:	eb 12                	jmp    802dc6 <alloc_block+0x3a1>
  802db4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802db7:	48                   	dec    %eax
  802db8:	c1 e0 04             	shl    $0x4,%eax
  802dbb:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802dc1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dc4:	89 02                	mov    %eax,(%edx)
  802dc6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dc9:	48                   	dec    %eax
  802dca:	c1 e0 04             	shl    $0x4,%eax
  802dcd:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802dd3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dd6:	89 02                	mov    %eax,(%edx)
  802dd8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ddb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802de2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802de5:	48                   	dec    %eax
  802de6:	89 c2                	mov    %eax,%edx
  802de8:	c1 e2 04             	shl    $0x4,%edx
  802deb:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802df1:	8b 12                	mov    (%edx),%edx
  802df3:	42                   	inc    %edx
  802df4:	c1 e0 04             	shl    $0x4,%eax
  802df7:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802dfc:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802dfe:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802e01:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e04:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e07:	0f 87 c5 fd ff ff    	ja     802bd2 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802e0d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e10:	c1 e0 04             	shl    $0x4,%eax
  802e13:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802e18:	8b 00                	mov    (%eax),%eax
  802e1a:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802e1d:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802e21:	75 14                	jne    802e37 <alloc_block+0x412>
  802e23:	83 ec 04             	sub    $0x4,%esp
  802e26:	68 f7 3c 80 00       	push   $0x803cf7
  802e2b:	6a 6e                	push   $0x6e
  802e2d:	68 df 3c 80 00       	push   $0x803cdf
  802e32:	e8 2d da ff ff       	call   800864 <_panic>
  802e37:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e3a:	8b 40 02             	mov    0x2(%eax),%eax
  802e3d:	85 c0                	test   %eax,%eax
  802e3f:	74 11                	je     802e52 <alloc_block+0x42d>
  802e41:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e44:	8b 40 02             	mov    0x2(%eax),%eax
  802e47:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e4a:	8b 52 06             	mov    0x6(%edx),%edx
  802e4d:	89 50 06             	mov    %edx,0x6(%eax)
  802e50:	eb 14                	jmp    802e66 <alloc_block+0x441>
  802e52:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e55:	8b 40 06             	mov    0x6(%eax),%eax
  802e58:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e5b:	c1 e2 04             	shl    $0x4,%edx
  802e5e:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802e64:	89 02                	mov    %eax,(%edx)
  802e66:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e69:	8b 40 06             	mov    0x6(%eax),%eax
  802e6c:	85 c0                	test   %eax,%eax
  802e6e:	74 11                	je     802e81 <alloc_block+0x45c>
  802e70:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e73:	8b 40 06             	mov    0x6(%eax),%eax
  802e76:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e79:	8b 52 02             	mov    0x2(%edx),%edx
  802e7c:	89 50 02             	mov    %edx,0x2(%eax)
  802e7f:	eb 14                	jmp    802e95 <alloc_block+0x470>
  802e81:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e84:	8b 40 02             	mov    0x2(%eax),%eax
  802e87:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e8a:	c1 e2 04             	shl    $0x4,%edx
  802e8d:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802e93:	89 02                	mov    %eax,(%edx)
  802e95:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e98:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e9f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ea2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ea9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eac:	c1 e0 04             	shl    $0x4,%eax
  802eaf:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802eb4:	8b 00                	mov    (%eax),%eax
  802eb6:	8d 50 ff             	lea    -0x1(%eax),%edx
  802eb9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ebc:	c1 e0 04             	shl    $0x4,%eax
  802ebf:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ec4:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802ec6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ec9:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802ecd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ed0:	83 c0 0a             	add    $0xa,%eax
  802ed3:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802ed6:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802ed9:	c9                   	leave  
  802eda:	c3                   	ret    

00802edb <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802edb:	55                   	push   %ebp
  802edc:	89 e5                	mov    %esp,%ebp
  802ede:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802ee1:	8b 45 08             	mov    0x8(%ebp),%eax
  802ee4:	83 e8 0a             	sub    $0xa,%eax
  802ee7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802eea:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eed:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802ef0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ef3:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802ef7:	e9 1a 01 00 00       	jmp    803016 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802efc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eff:	83 c0 0a             	add    $0xa,%eax
  802f02:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802f05:	ff 75 ec             	pushl  -0x14(%ebp)
  802f08:	e8 e8 fa ff ff       	call   8029f5 <get_block_size>
  802f0d:	83 c4 04             	add    $0x4,%esp
  802f10:	33 45 f4             	xor    -0xc(%ebp),%eax
  802f13:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802f16:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f19:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802f1c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f1f:	8a 40 01             	mov    0x1(%eax),%al
  802f22:	3c 01                	cmp    $0x1,%al
  802f24:	0f 85 f9 00 00 00    	jne    803023 <free_block+0x148>
  802f2a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f2d:	8a 10                	mov    (%eax),%dl
  802f2f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f32:	8a 00                	mov    (%eax),%al
  802f34:	38 c2                	cmp    %al,%dl
  802f36:	0f 85 e7 00 00 00    	jne    803023 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802f3c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f3f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f42:	73 06                	jae    802f4a <free_block+0x6f>
  802f44:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f47:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802f4a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f4e:	75 17                	jne    802f67 <free_block+0x8c>
  802f50:	83 ec 04             	sub    $0x4,%esp
  802f53:	68 f7 3c 80 00       	push   $0x803cf7
  802f58:	68 83 00 00 00       	push   $0x83
  802f5d:	68 df 3c 80 00       	push   $0x803cdf
  802f62:	e8 fd d8 ff ff       	call   800864 <_panic>
  802f67:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f6a:	8b 40 02             	mov    0x2(%eax),%eax
  802f6d:	85 c0                	test   %eax,%eax
  802f6f:	74 11                	je     802f82 <free_block+0xa7>
  802f71:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f74:	8b 40 02             	mov    0x2(%eax),%eax
  802f77:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f7a:	8b 52 06             	mov    0x6(%edx),%edx
  802f7d:	89 50 06             	mov    %edx,0x6(%eax)
  802f80:	eb 19                	jmp    802f9b <free_block+0xc0>
  802f82:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f85:	8a 00                	mov    (%eax),%al
  802f87:	0f b6 d0             	movzbl %al,%edx
  802f8a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f8d:	8b 40 06             	mov    0x6(%eax),%eax
  802f90:	c1 e2 04             	shl    $0x4,%edx
  802f93:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802f99:	89 02                	mov    %eax,(%edx)
  802f9b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f9e:	8b 40 06             	mov    0x6(%eax),%eax
  802fa1:	85 c0                	test   %eax,%eax
  802fa3:	74 11                	je     802fb6 <free_block+0xdb>
  802fa5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fa8:	8b 40 06             	mov    0x6(%eax),%eax
  802fab:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802fae:	8b 52 02             	mov    0x2(%edx),%edx
  802fb1:	89 50 02             	mov    %edx,0x2(%eax)
  802fb4:	eb 19                	jmp    802fcf <free_block+0xf4>
  802fb6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fb9:	8a 00                	mov    (%eax),%al
  802fbb:	0f b6 d0             	movzbl %al,%edx
  802fbe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fc1:	8b 40 02             	mov    0x2(%eax),%eax
  802fc4:	c1 e2 04             	shl    $0x4,%edx
  802fc7:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802fcd:	89 02                	mov    %eax,(%edx)
  802fcf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fd2:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802fd9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fdc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fe3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fe6:	8a 00                	mov    (%eax),%al
  802fe8:	0f b6 c0             	movzbl %al,%eax
  802feb:	89 c2                	mov    %eax,%edx
  802fed:	c1 e2 04             	shl    $0x4,%edx
  802ff0:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802ff6:	8b 12                	mov    (%edx),%edx
  802ff8:	4a                   	dec    %edx
  802ff9:	c1 e0 04             	shl    $0x4,%eax
  802ffc:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  803001:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803003:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803006:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803009:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80300c:	8a 00                	mov    (%eax),%al
  80300e:	8d 50 01             	lea    0x1(%eax),%edx
  803011:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803014:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803016:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803019:	8a 00                	mov    (%eax),%al
  80301b:	3c 0b                	cmp    $0xb,%al
  80301d:	0f 86 d9 fe ff ff    	jbe    802efc <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803023:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803026:	8a 00                	mov    (%eax),%al
  803028:	3c 0b                	cmp    $0xb,%al
  80302a:	76 1c                	jbe    803048 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80302c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80302f:	83 c0 0a             	add    $0xa,%eax
  803032:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803035:	83 ec 0c             	sub    $0xc,%esp
  803038:	ff 75 e0             	pushl  -0x20(%ebp)
  80303b:	e8 b9 ed ff ff       	call   801df9 <delete_buddy_space>
  803040:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803043:	e9 af 00 00 00       	jmp    8030f7 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803048:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80304c:	75 17                	jne    803065 <free_block+0x18a>
  80304e:	83 ec 04             	sub    $0x4,%esp
  803051:	68 bc 3c 80 00       	push   $0x803cbc
  803056:	68 8d 00 00 00       	push   $0x8d
  80305b:	68 df 3c 80 00       	push   $0x803cdf
  803060:	e8 ff d7 ff ff       	call   800864 <_panic>
  803065:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803068:	8a 00                	mov    (%eax),%al
  80306a:	0f b6 c0             	movzbl %al,%eax
  80306d:	c1 e0 04             	shl    $0x4,%eax
  803070:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  803075:	8b 10                	mov    (%eax),%edx
  803077:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80307a:	89 50 02             	mov    %edx,0x2(%eax)
  80307d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803080:	8b 40 02             	mov    0x2(%eax),%eax
  803083:	85 c0                	test   %eax,%eax
  803085:	74 1a                	je     8030a1 <free_block+0x1c6>
  803087:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80308a:	8a 00                	mov    (%eax),%al
  80308c:	0f b6 c0             	movzbl %al,%eax
  80308f:	c1 e0 04             	shl    $0x4,%eax
  803092:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  803097:	8b 00                	mov    (%eax),%eax
  803099:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80309c:	89 50 06             	mov    %edx,0x6(%eax)
  80309f:	eb 16                	jmp    8030b7 <free_block+0x1dc>
  8030a1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a4:	8a 00                	mov    (%eax),%al
  8030a6:	0f b6 c0             	movzbl %al,%eax
  8030a9:	c1 e0 04             	shl    $0x4,%eax
  8030ac:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  8030b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030b5:	89 02                	mov    %eax,(%edx)
  8030b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030ba:	8a 00                	mov    (%eax),%al
  8030bc:	0f b6 c0             	movzbl %al,%eax
  8030bf:	c1 e0 04             	shl    $0x4,%eax
  8030c2:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8030c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030cb:	89 02                	mov    %eax,(%edx)
  8030cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030d0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030d7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030da:	8a 00                	mov    (%eax),%al
  8030dc:	0f b6 c0             	movzbl %al,%eax
  8030df:	89 c2                	mov    %eax,%edx
  8030e1:	c1 e2 04             	shl    $0x4,%edx
  8030e4:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8030ea:	8b 12                	mov    (%edx),%edx
  8030ec:	42                   	inc    %edx
  8030ed:	c1 e0 04             	shl    $0x4,%eax
  8030f0:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8030f5:	89 10                	mov    %edx,(%eax)
}
  8030f7:	90                   	nop
  8030f8:	c9                   	leave  
  8030f9:	c3                   	ret    

008030fa <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8030fa:	55                   	push   %ebp
  8030fb:	89 e5                	mov    %esp,%ebp
  8030fd:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803100:	83 ec 04             	sub    $0x4,%esp
  803103:	68 18 3d 80 00       	push   $0x803d18
  803108:	68 9c 00 00 00       	push   $0x9c
  80310d:	68 df 3c 80 00       	push   $0x803cdf
  803112:	e8 4d d7 ff ff       	call   800864 <_panic>
  803117:	90                   	nop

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
