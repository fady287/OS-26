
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
  800041:	e8 3e 24 00 00       	call   802484 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 00 37 80 00       	push   $0x803700
  80004e:	e8 fc 0a 00 00       	call   800b4f <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 02 37 80 00       	push   $0x803702
  80005e:	e8 ec 0a 00 00       	call   800b4f <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 1b 37 80 00       	push   $0x80371b
  80006e:	e8 dc 0a 00 00       	call   800b4f <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 02 37 80 00       	push   $0x803702
  80007e:	e8 cc 0a 00 00       	call   800b4f <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 00 37 80 00       	push   $0x803700
  80008e:	e8 bc 0a 00 00       	call   800b4f <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp

			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 34 37 80 00       	push   $0x803734
  8000a5:	e8 7e 11 00 00       	call   801228 <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			NumOfElements = strtol(Line, NULL, 10) ;
  8000ad:	83 ec 04             	sub    $0x4,%esp
  8000b0:	6a 0a                	push   $0xa
  8000b2:	6a 00                	push   $0x0
  8000b4:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  8000ba:	50                   	push   %eax
  8000bb:	e8 7f 17 00 00       	call   80183f <strtol>
  8000c0:	83 c4 10             	add    $0x10,%esp
  8000c3:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cprintf("Chose the initialization method:\n") ;
  8000c6:	83 ec 0c             	sub    $0xc,%esp
  8000c9:	68 54 37 80 00       	push   $0x803754
  8000ce:	e8 7c 0a 00 00       	call   800b4f <cprintf>
  8000d3:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000d6:	83 ec 0c             	sub    $0xc,%esp
  8000d9:	68 76 37 80 00       	push   $0x803776
  8000de:	e8 6c 0a 00 00       	call   800b4f <cprintf>
  8000e3:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	68 84 37 80 00       	push   $0x803784
  8000ee:	e8 5c 0a 00 00       	call   800b4f <cprintf>
  8000f3:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000f6:	83 ec 0c             	sub    $0xc,%esp
  8000f9:	68 93 37 80 00       	push   $0x803793
  8000fe:	e8 4c 0a 00 00       	call   800b4f <cprintf>
  800103:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  800106:	83 ec 0c             	sub    $0xc,%esp
  800109:	68 a3 37 80 00       	push   $0x8037a3
  80010e:	e8 3c 0a 00 00       	call   800b4f <cprintf>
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
  80014d:	e8 4c 23 00 00       	call   80249e <sys_unlock_cons>

		Elements = malloc(sizeof(int) * NumOfElements) ;
  800152:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800155:	c1 e0 02             	shl    $0x2,%eax
  800158:	83 ec 0c             	sub    $0xc,%esp
  80015b:	50                   	push   %eax
  80015c:	e8 e8 1c 00 00       	call   801e49 <malloc>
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
  8001d5:	e8 aa 22 00 00       	call   802484 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001da:	83 ec 0c             	sub    $0xc,%esp
  8001dd:	68 ac 37 80 00       	push   $0x8037ac
  8001e2:	e8 68 09 00 00       	call   800b4f <cprintf>
  8001e7:	83 c4 10             	add    $0x10,%esp
			//		PrintElements(Elements, NumOfElements);
		}
		sys_unlock_cons();
  8001ea:	e8 af 22 00 00       	call   80249e <sys_unlock_cons>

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
  80020c:	68 e0 37 80 00       	push   $0x8037e0
  800211:	6a 51                	push   $0x51
  800213:	68 02 38 80 00       	push   $0x803802
  800218:	e8 64 06 00 00       	call   800881 <_panic>
		else
		{
			sys_lock_cons();
  80021d:	e8 62 22 00 00       	call   802484 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800222:	83 ec 0c             	sub    $0xc,%esp
  800225:	68 1c 38 80 00       	push   $0x80381c
  80022a:	e8 20 09 00 00       	call   800b4f <cprintf>
  80022f:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800232:	83 ec 0c             	sub    $0xc,%esp
  800235:	68 50 38 80 00       	push   $0x803850
  80023a:	e8 10 09 00 00       	call   800b4f <cprintf>
  80023f:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 84 38 80 00       	push   $0x803884
  80024a:	e8 00 09 00 00       	call   800b4f <cprintf>
  80024f:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800252:	e8 47 22 00 00       	call   80249e <sys_unlock_cons>
		}

		sys_lock_cons();
  800257:	e8 28 22 00 00       	call   802484 <sys_lock_cons>
		{
			Chose = 0 ;
  80025c:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800260:	eb 42                	jmp    8002a4 <_main+0x26c>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800262:	83 ec 0c             	sub    $0xc,%esp
  800265:	68 b6 38 80 00       	push   $0x8038b6
  80026a:	e8 e0 08 00 00       	call   800b4f <cprintf>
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
  8002b0:	e8 e9 21 00 00       	call   80249e <sys_unlock_cons>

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
  800562:	68 00 37 80 00       	push   $0x803700
  800567:	e8 e3 05 00 00       	call   800b4f <cprintf>
  80056c:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  80056f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800572:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800579:	8b 45 08             	mov    0x8(%ebp),%eax
  80057c:	01 d0                	add    %edx,%eax
  80057e:	8b 00                	mov    (%eax),%eax
  800580:	83 ec 08             	sub    $0x8,%esp
  800583:	50                   	push   %eax
  800584:	68 d4 38 80 00       	push   $0x8038d4
  800589:	e8 c1 05 00 00       	call   800b4f <cprintf>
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
  8005b2:	68 d9 38 80 00       	push   $0x8038d9
  8005b7:	e8 93 05 00 00       	call   800b4f <cprintf>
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
  8005d6:	e8 f1 1f 00 00       	call   8025cc <sys_cputc>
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
  8005e7:	e8 7f 1e 00 00       	call   80246b <sys_cgetc>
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
  800610:	e8 e7 20 00 00       	call   8026fc <sys_getenvindex>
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
  80062f:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800634:	a1 24 50 80 00       	mov    0x805024,%eax
  800639:	8a 40 18             	mov    0x18(%eax),%al
  80063c:	84 c0                	test   %al,%al
  80063e:	74 0d                	je     80064d <libmain+0x49>
		binaryname = myEnv->prog_name;
  800640:	a1 24 50 80 00       	mov    0x805024,%eax
  800645:	83 c0 18             	add    $0x18,%eax
  800648:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80064d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800651:	7e 0a                	jle    80065d <libmain+0x59>
		binaryname = argv[0];
  800653:	8b 45 0c             	mov    0xc(%ebp),%eax
  800656:	8b 00                	mov    (%eax),%eax
  800658:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  80065d:	83 ec 08             	sub    $0x8,%esp
  800660:	ff 75 0c             	pushl  0xc(%ebp)
  800663:	ff 75 08             	pushl  0x8(%ebp)
  800666:	e8 cd f9 ff ff       	call   800038 <_main>
  80066b:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80066e:	a1 00 50 80 00       	mov    0x805000,%eax
  800673:	85 c0                	test   %eax,%eax
  800675:	0f 84 d4 01 00 00    	je     80084f <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80067b:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800681:	bb 5b 3a 80 00       	mov    $0x803a5b,%ebx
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
  8006b9:	e8 3e 22 00 00       	call   8028fc <sys_utilities>
  8006be:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006c1:	e8 be 1d 00 00       	call   802484 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006c6:	83 ec 0c             	sub    $0xc,%esp
  8006c9:	68 f8 38 80 00       	push   $0x8038f8
  8006ce:	e8 7c 04 00 00       	call   800b4f <cprintf>
  8006d3:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006d6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006d9:	85 c0                	test   %eax,%eax
  8006db:	74 58                	je     800735 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006dd:	e8 38 22 00 00       	call   80291a <sys_get_optimal_num_faults>
  8006e2:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006e5:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006eb:	bb bf 3a 80 00       	mov    $0x803abf,%ebx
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
  800718:	e8 df 21 00 00       	call   8028fc <sys_utilities>
  80071d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800720:	83 ec 08             	sub    $0x8,%esp
  800723:	ff 75 dc             	pushl  -0x24(%ebp)
  800726:	68 20 39 80 00       	push   $0x803920
  80072b:	e8 1f 04 00 00       	call   800b4f <cprintf>
  800730:	83 c4 10             	add    $0x10,%esp
  800733:	eb 59                	jmp    80078e <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800735:	a1 24 50 80 00       	mov    0x805024,%eax
  80073a:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800740:	a1 24 50 80 00       	mov    0x805024,%eax
  800745:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80074b:	83 ec 04             	sub    $0x4,%esp
  80074e:	52                   	push   %edx
  80074f:	50                   	push   %eax
  800750:	68 44 39 80 00       	push   $0x803944
  800755:	e8 f5 03 00 00       	call   800b4f <cprintf>
  80075a:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80075d:	a1 24 50 80 00       	mov    0x805024,%eax
  800762:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800768:	a1 24 50 80 00       	mov    0x805024,%eax
  80076d:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800773:	a1 24 50 80 00       	mov    0x805024,%eax
  800778:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80077e:	51                   	push   %ecx
  80077f:	52                   	push   %edx
  800780:	50                   	push   %eax
  800781:	68 70 39 80 00       	push   $0x803970
  800786:	e8 c4 03 00 00       	call   800b4f <cprintf>
  80078b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80078e:	a1 24 50 80 00       	mov    0x805024,%eax
  800793:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800799:	83 ec 08             	sub    $0x8,%esp
  80079c:	50                   	push   %eax
  80079d:	68 cd 39 80 00       	push   $0x8039cd
  8007a2:	e8 a8 03 00 00       	call   800b4f <cprintf>
  8007a7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8007aa:	83 ec 0c             	sub    $0xc,%esp
  8007ad:	68 e6 39 80 00       	push   $0x8039e6
  8007b2:	e8 98 03 00 00       	call   800b4f <cprintf>
  8007b7:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007ba:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8007c1:	eb 29                	jmp    8007ec <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8007c3:	a1 24 50 80 00       	mov    0x805024,%eax
  8007c8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8007cb:	81 c2 74 04 00 00    	add    $0x474,%edx
  8007d1:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8007d5:	83 ec 04             	sub    $0x4,%esp
  8007d8:	50                   	push   %eax
  8007d9:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007dc:	68 02 3a 80 00       	push   $0x803a02
  8007e1:	e8 69 03 00 00       	call   800b4f <cprintf>
  8007e6:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007e9:	ff 45 e4             	incl   -0x1c(%ebp)
  8007ec:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007f0:	7e d1                	jle    8007c3 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007f2:	83 ec 0c             	sub    $0xc,%esp
  8007f5:	68 11 3a 80 00       	push   $0x803a11
  8007fa:	e8 50 03 00 00       	call   800b4f <cprintf>
  8007ff:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800802:	a1 24 50 80 00       	mov    0x805024,%eax
  800807:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80080d:	83 ec 08             	sub    $0x8,%esp
  800810:	50                   	push   %eax
  800811:	68 18 3a 80 00       	push   $0x803a18
  800816:	e8 34 03 00 00       	call   800b4f <cprintf>
  80081b:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80081e:	a1 24 50 80 00       	mov    0x805024,%eax
  800823:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800829:	83 ec 08             	sub    $0x8,%esp
  80082c:	50                   	push   %eax
  80082d:	68 38 3a 80 00       	push   $0x803a38
  800832:	e8 18 03 00 00       	call   800b4f <cprintf>
  800837:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80083a:	83 ec 0c             	sub    $0xc,%esp
  80083d:	68 f8 38 80 00       	push   $0x8038f8
  800842:	e8 08 03 00 00       	call   800b4f <cprintf>
  800847:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80084a:	e8 4f 1c 00 00       	call   80249e <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80084f:	e8 1f 00 00 00       	call   800873 <exit>
}
  800854:	90                   	nop
  800855:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800858:	5b                   	pop    %ebx
  800859:	5e                   	pop    %esi
  80085a:	5f                   	pop    %edi
  80085b:	5d                   	pop    %ebp
  80085c:	c3                   	ret    

0080085d <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80085d:	55                   	push   %ebp
  80085e:	89 e5                	mov    %esp,%ebp
  800860:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800863:	83 ec 0c             	sub    $0xc,%esp
  800866:	6a 00                	push   $0x0
  800868:	e8 5b 1e 00 00       	call   8026c8 <sys_destroy_env>
  80086d:	83 c4 10             	add    $0x10,%esp
}
  800870:	90                   	nop
  800871:	c9                   	leave  
  800872:	c3                   	ret    

00800873 <exit>:

void
exit(void)
{
  800873:	55                   	push   %ebp
  800874:	89 e5                	mov    %esp,%ebp
  800876:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800879:	e8 b0 1e 00 00       	call   80272e <sys_exit_env>
}
  80087e:	90                   	nop
  80087f:	c9                   	leave  
  800880:	c3                   	ret    

00800881 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800881:	55                   	push   %ebp
  800882:	89 e5                	mov    %esp,%ebp
  800884:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800887:	8d 45 10             	lea    0x10(%ebp),%eax
  80088a:	83 c0 04             	add    $0x4,%eax
  80088d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800890:	a1 28 51 80 00       	mov    0x805128,%eax
  800895:	85 c0                	test   %eax,%eax
  800897:	74 16                	je     8008af <_panic+0x2e>
		cprintf("%s: ", argv0);
  800899:	a1 28 51 80 00       	mov    0x805128,%eax
  80089e:	83 ec 08             	sub    $0x8,%esp
  8008a1:	50                   	push   %eax
  8008a2:	68 24 3b 80 00       	push   $0x803b24
  8008a7:	e8 a3 02 00 00       	call   800b4f <cprintf>
  8008ac:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8008af:	a1 04 50 80 00       	mov    0x805004,%eax
  8008b4:	83 ec 0c             	sub    $0xc,%esp
  8008b7:	ff 75 0c             	pushl  0xc(%ebp)
  8008ba:	ff 75 08             	pushl  0x8(%ebp)
  8008bd:	50                   	push   %eax
  8008be:	68 2c 3b 80 00       	push   $0x803b2c
  8008c3:	6a 74                	push   $0x74
  8008c5:	e8 b2 02 00 00       	call   800b7c <cprintf_colored>
  8008ca:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8008cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8008d0:	83 ec 08             	sub    $0x8,%esp
  8008d3:	ff 75 f4             	pushl  -0xc(%ebp)
  8008d6:	50                   	push   %eax
  8008d7:	e8 04 02 00 00       	call   800ae0 <vcprintf>
  8008dc:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008df:	83 ec 08             	sub    $0x8,%esp
  8008e2:	6a 00                	push   $0x0
  8008e4:	68 54 3b 80 00       	push   $0x803b54
  8008e9:	e8 f2 01 00 00       	call   800ae0 <vcprintf>
  8008ee:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008f1:	e8 7d ff ff ff       	call   800873 <exit>

	// should not return here
	while (1) ;
  8008f6:	eb fe                	jmp    8008f6 <_panic+0x75>

008008f8 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008f8:	55                   	push   %ebp
  8008f9:	89 e5                	mov    %esp,%ebp
  8008fb:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008fe:	a1 24 50 80 00       	mov    0x805024,%eax
  800903:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800909:	8b 45 0c             	mov    0xc(%ebp),%eax
  80090c:	39 c2                	cmp    %eax,%edx
  80090e:	74 14                	je     800924 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800910:	83 ec 04             	sub    $0x4,%esp
  800913:	68 58 3b 80 00       	push   $0x803b58
  800918:	6a 26                	push   $0x26
  80091a:	68 a4 3b 80 00       	push   $0x803ba4
  80091f:	e8 5d ff ff ff       	call   800881 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800924:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  80092b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800932:	e9 c5 00 00 00       	jmp    8009fc <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800937:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80093a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800941:	8b 45 08             	mov    0x8(%ebp),%eax
  800944:	01 d0                	add    %edx,%eax
  800946:	8b 00                	mov    (%eax),%eax
  800948:	85 c0                	test   %eax,%eax
  80094a:	75 08                	jne    800954 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  80094c:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  80094f:	e9 a5 00 00 00       	jmp    8009f9 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800954:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  80095b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800962:	eb 69                	jmp    8009cd <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800964:	a1 24 50 80 00       	mov    0x805024,%eax
  800969:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80096f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800972:	89 d0                	mov    %edx,%eax
  800974:	01 c0                	add    %eax,%eax
  800976:	01 d0                	add    %edx,%eax
  800978:	c1 e0 03             	shl    $0x3,%eax
  80097b:	01 c8                	add    %ecx,%eax
  80097d:	8a 40 04             	mov    0x4(%eax),%al
  800980:	84 c0                	test   %al,%al
  800982:	75 46                	jne    8009ca <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800984:	a1 24 50 80 00       	mov    0x805024,%eax
  800989:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80098f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800992:	89 d0                	mov    %edx,%eax
  800994:	01 c0                	add    %eax,%eax
  800996:	01 d0                	add    %edx,%eax
  800998:	c1 e0 03             	shl    $0x3,%eax
  80099b:	01 c8                	add    %ecx,%eax
  80099d:	8b 00                	mov    (%eax),%eax
  80099f:	89 45 dc             	mov    %eax,-0x24(%ebp)
  8009a2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8009a5:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  8009aa:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  8009ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009af:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8009b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8009b9:	01 c8                	add    %ecx,%eax
  8009bb:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  8009bd:	39 c2                	cmp    %eax,%edx
  8009bf:	75 09                	jne    8009ca <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  8009c1:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  8009c8:	eb 15                	jmp    8009df <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009ca:	ff 45 e8             	incl   -0x18(%ebp)
  8009cd:	a1 24 50 80 00       	mov    0x805024,%eax
  8009d2:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8009d8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009db:	39 c2                	cmp    %eax,%edx
  8009dd:	77 85                	ja     800964 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009df:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009e3:	75 14                	jne    8009f9 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009e5:	83 ec 04             	sub    $0x4,%esp
  8009e8:	68 b0 3b 80 00       	push   $0x803bb0
  8009ed:	6a 3a                	push   $0x3a
  8009ef:	68 a4 3b 80 00       	push   $0x803ba4
  8009f4:	e8 88 fe ff ff       	call   800881 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009f9:	ff 45 f0             	incl   -0x10(%ebp)
  8009fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009ff:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800a02:	0f 8c 2f ff ff ff    	jl     800937 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800a08:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a0f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800a16:	eb 26                	jmp    800a3e <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800a18:	a1 24 50 80 00       	mov    0x805024,%eax
  800a1d:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800a23:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800a26:	89 d0                	mov    %edx,%eax
  800a28:	01 c0                	add    %eax,%eax
  800a2a:	01 d0                	add    %edx,%eax
  800a2c:	c1 e0 03             	shl    $0x3,%eax
  800a2f:	01 c8                	add    %ecx,%eax
  800a31:	8a 40 04             	mov    0x4(%eax),%al
  800a34:	3c 01                	cmp    $0x1,%al
  800a36:	75 03                	jne    800a3b <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800a38:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a3b:	ff 45 e0             	incl   -0x20(%ebp)
  800a3e:	a1 24 50 80 00       	mov    0x805024,%eax
  800a43:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a49:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a4c:	39 c2                	cmp    %eax,%edx
  800a4e:	77 c8                	ja     800a18 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a50:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a53:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a56:	74 14                	je     800a6c <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a58:	83 ec 04             	sub    $0x4,%esp
  800a5b:	68 04 3c 80 00       	push   $0x803c04
  800a60:	6a 44                	push   $0x44
  800a62:	68 a4 3b 80 00       	push   $0x803ba4
  800a67:	e8 15 fe ff ff       	call   800881 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a6c:	90                   	nop
  800a6d:	c9                   	leave  
  800a6e:	c3                   	ret    

00800a6f <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a6f:	55                   	push   %ebp
  800a70:	89 e5                	mov    %esp,%ebp
  800a72:	53                   	push   %ebx
  800a73:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a76:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a79:	8b 00                	mov    (%eax),%eax
  800a7b:	8d 48 01             	lea    0x1(%eax),%ecx
  800a7e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a81:	89 0a                	mov    %ecx,(%edx)
  800a83:	8b 55 08             	mov    0x8(%ebp),%edx
  800a86:	88 d1                	mov    %dl,%cl
  800a88:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a8b:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a8f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a92:	8b 00                	mov    (%eax),%eax
  800a94:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a99:	75 30                	jne    800acb <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a9b:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800aa1:	a0 40 50 80 00       	mov    0x805040,%al
  800aa6:	0f b6 c0             	movzbl %al,%eax
  800aa9:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800aac:	8b 09                	mov    (%ecx),%ecx
  800aae:	89 cb                	mov    %ecx,%ebx
  800ab0:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ab3:	83 c1 08             	add    $0x8,%ecx
  800ab6:	52                   	push   %edx
  800ab7:	50                   	push   %eax
  800ab8:	53                   	push   %ebx
  800ab9:	51                   	push   %ecx
  800aba:	e8 81 19 00 00       	call   802440 <sys_cputs>
  800abf:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800ac2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ac5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800acb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ace:	8b 40 04             	mov    0x4(%eax),%eax
  800ad1:	8d 50 01             	lea    0x1(%eax),%edx
  800ad4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ad7:	89 50 04             	mov    %edx,0x4(%eax)
}
  800ada:	90                   	nop
  800adb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ade:	c9                   	leave  
  800adf:	c3                   	ret    

00800ae0 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800ae0:	55                   	push   %ebp
  800ae1:	89 e5                	mov    %esp,%ebp
  800ae3:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800ae9:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800af0:	00 00 00 
	b.cnt = 0;
  800af3:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800afa:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800afd:	ff 75 0c             	pushl  0xc(%ebp)
  800b00:	ff 75 08             	pushl  0x8(%ebp)
  800b03:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b09:	50                   	push   %eax
  800b0a:	68 6f 0a 80 00       	push   $0x800a6f
  800b0f:	e8 5a 02 00 00       	call   800d6e <vprintfmt>
  800b14:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800b17:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800b1d:	a0 40 50 80 00       	mov    0x805040,%al
  800b22:	0f b6 c0             	movzbl %al,%eax
  800b25:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800b2b:	52                   	push   %edx
  800b2c:	50                   	push   %eax
  800b2d:	51                   	push   %ecx
  800b2e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800b34:	83 c0 08             	add    $0x8,%eax
  800b37:	50                   	push   %eax
  800b38:	e8 03 19 00 00       	call   802440 <sys_cputs>
  800b3d:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b40:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
	return b.cnt;
  800b47:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b4d:	c9                   	leave  
  800b4e:	c3                   	ret    

00800b4f <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b4f:	55                   	push   %ebp
  800b50:	89 e5                	mov    %esp,%ebp
  800b52:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b55:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	va_start(ap, fmt);
  800b5c:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b5f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b62:	8b 45 08             	mov    0x8(%ebp),%eax
  800b65:	83 ec 08             	sub    $0x8,%esp
  800b68:	ff 75 f4             	pushl  -0xc(%ebp)
  800b6b:	50                   	push   %eax
  800b6c:	e8 6f ff ff ff       	call   800ae0 <vcprintf>
  800b71:	83 c4 10             	add    $0x10,%esp
  800b74:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b77:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b7a:	c9                   	leave  
  800b7b:	c3                   	ret    

00800b7c <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b7c:	55                   	push   %ebp
  800b7d:	89 e5                	mov    %esp,%ebp
  800b7f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b82:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b89:	8b 45 08             	mov    0x8(%ebp),%eax
  800b8c:	c1 e0 08             	shl    $0x8,%eax
  800b8f:	a3 2c 51 80 00       	mov    %eax,0x80512c
	va_start(ap, fmt);
  800b94:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b97:	83 c0 04             	add    $0x4,%eax
  800b9a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b9d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba0:	83 ec 08             	sub    $0x8,%esp
  800ba3:	ff 75 f4             	pushl  -0xc(%ebp)
  800ba6:	50                   	push   %eax
  800ba7:	e8 34 ff ff ff       	call   800ae0 <vcprintf>
  800bac:	83 c4 10             	add    $0x10,%esp
  800baf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800bb2:	c7 05 2c 51 80 00 00 	movl   $0x700,0x80512c
  800bb9:	07 00 00 

	return cnt;
  800bbc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bbf:	c9                   	leave  
  800bc0:	c3                   	ret    

00800bc1 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800bc1:	55                   	push   %ebp
  800bc2:	89 e5                	mov    %esp,%ebp
  800bc4:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800bc7:	e8 b8 18 00 00       	call   802484 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800bcc:	8d 45 0c             	lea    0xc(%ebp),%eax
  800bcf:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800bd2:	8b 45 08             	mov    0x8(%ebp),%eax
  800bd5:	83 ec 08             	sub    $0x8,%esp
  800bd8:	ff 75 f4             	pushl  -0xc(%ebp)
  800bdb:	50                   	push   %eax
  800bdc:	e8 ff fe ff ff       	call   800ae0 <vcprintf>
  800be1:	83 c4 10             	add    $0x10,%esp
  800be4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800be7:	e8 b2 18 00 00       	call   80249e <sys_unlock_cons>
	return cnt;
  800bec:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bef:	c9                   	leave  
  800bf0:	c3                   	ret    

00800bf1 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800bf1:	55                   	push   %ebp
  800bf2:	89 e5                	mov    %esp,%ebp
  800bf4:	53                   	push   %ebx
  800bf5:	83 ec 14             	sub    $0x14,%esp
  800bf8:	8b 45 10             	mov    0x10(%ebp),%eax
  800bfb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bfe:	8b 45 14             	mov    0x14(%ebp),%eax
  800c01:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800c04:	8b 45 18             	mov    0x18(%ebp),%eax
  800c07:	ba 00 00 00 00       	mov    $0x0,%edx
  800c0c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c0f:	77 55                	ja     800c66 <printnum+0x75>
  800c11:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800c14:	72 05                	jb     800c1b <printnum+0x2a>
  800c16:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800c19:	77 4b                	ja     800c66 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800c1b:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800c1e:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800c21:	8b 45 18             	mov    0x18(%ebp),%eax
  800c24:	ba 00 00 00 00       	mov    $0x0,%edx
  800c29:	52                   	push   %edx
  800c2a:	50                   	push   %eax
  800c2b:	ff 75 f4             	pushl  -0xc(%ebp)
  800c2e:	ff 75 f0             	pushl  -0x10(%ebp)
  800c31:	e8 5e 28 00 00       	call   803494 <__udivdi3>
  800c36:	83 c4 10             	add    $0x10,%esp
  800c39:	83 ec 04             	sub    $0x4,%esp
  800c3c:	ff 75 20             	pushl  0x20(%ebp)
  800c3f:	53                   	push   %ebx
  800c40:	ff 75 18             	pushl  0x18(%ebp)
  800c43:	52                   	push   %edx
  800c44:	50                   	push   %eax
  800c45:	ff 75 0c             	pushl  0xc(%ebp)
  800c48:	ff 75 08             	pushl  0x8(%ebp)
  800c4b:	e8 a1 ff ff ff       	call   800bf1 <printnum>
  800c50:	83 c4 20             	add    $0x20,%esp
  800c53:	eb 1a                	jmp    800c6f <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c55:	83 ec 08             	sub    $0x8,%esp
  800c58:	ff 75 0c             	pushl  0xc(%ebp)
  800c5b:	ff 75 20             	pushl  0x20(%ebp)
  800c5e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c61:	ff d0                	call   *%eax
  800c63:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c66:	ff 4d 1c             	decl   0x1c(%ebp)
  800c69:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c6d:	7f e6                	jg     800c55 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c6f:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c72:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c77:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c7a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c7d:	53                   	push   %ebx
  800c7e:	51                   	push   %ecx
  800c7f:	52                   	push   %edx
  800c80:	50                   	push   %eax
  800c81:	e8 1e 29 00 00       	call   8035a4 <__umoddi3>
  800c86:	83 c4 10             	add    $0x10,%esp
  800c89:	05 74 3e 80 00       	add    $0x803e74,%eax
  800c8e:	8a 00                	mov    (%eax),%al
  800c90:	0f be c0             	movsbl %al,%eax
  800c93:	83 ec 08             	sub    $0x8,%esp
  800c96:	ff 75 0c             	pushl  0xc(%ebp)
  800c99:	50                   	push   %eax
  800c9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9d:	ff d0                	call   *%eax
  800c9f:	83 c4 10             	add    $0x10,%esp
}
  800ca2:	90                   	nop
  800ca3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ca6:	c9                   	leave  
  800ca7:	c3                   	ret    

00800ca8 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800ca8:	55                   	push   %ebp
  800ca9:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800cab:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800caf:	7e 1c                	jle    800ccd <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800cb1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb4:	8b 00                	mov    (%eax),%eax
  800cb6:	8d 50 08             	lea    0x8(%eax),%edx
  800cb9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbc:	89 10                	mov    %edx,(%eax)
  800cbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc1:	8b 00                	mov    (%eax),%eax
  800cc3:	83 e8 08             	sub    $0x8,%eax
  800cc6:	8b 50 04             	mov    0x4(%eax),%edx
  800cc9:	8b 00                	mov    (%eax),%eax
  800ccb:	eb 40                	jmp    800d0d <getuint+0x65>
	else if (lflag)
  800ccd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cd1:	74 1e                	je     800cf1 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800cd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd6:	8b 00                	mov    (%eax),%eax
  800cd8:	8d 50 04             	lea    0x4(%eax),%edx
  800cdb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cde:	89 10                	mov    %edx,(%eax)
  800ce0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce3:	8b 00                	mov    (%eax),%eax
  800ce5:	83 e8 04             	sub    $0x4,%eax
  800ce8:	8b 00                	mov    (%eax),%eax
  800cea:	ba 00 00 00 00       	mov    $0x0,%edx
  800cef:	eb 1c                	jmp    800d0d <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800cf1:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf4:	8b 00                	mov    (%eax),%eax
  800cf6:	8d 50 04             	lea    0x4(%eax),%edx
  800cf9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cfc:	89 10                	mov    %edx,(%eax)
  800cfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800d01:	8b 00                	mov    (%eax),%eax
  800d03:	83 e8 04             	sub    $0x4,%eax
  800d06:	8b 00                	mov    (%eax),%eax
  800d08:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800d0d:	5d                   	pop    %ebp
  800d0e:	c3                   	ret    

00800d0f <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800d0f:	55                   	push   %ebp
  800d10:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800d12:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800d16:	7e 1c                	jle    800d34 <getint+0x25>
		return va_arg(*ap, long long);
  800d18:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1b:	8b 00                	mov    (%eax),%eax
  800d1d:	8d 50 08             	lea    0x8(%eax),%edx
  800d20:	8b 45 08             	mov    0x8(%ebp),%eax
  800d23:	89 10                	mov    %edx,(%eax)
  800d25:	8b 45 08             	mov    0x8(%ebp),%eax
  800d28:	8b 00                	mov    (%eax),%eax
  800d2a:	83 e8 08             	sub    $0x8,%eax
  800d2d:	8b 50 04             	mov    0x4(%eax),%edx
  800d30:	8b 00                	mov    (%eax),%eax
  800d32:	eb 38                	jmp    800d6c <getint+0x5d>
	else if (lflag)
  800d34:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800d38:	74 1a                	je     800d54 <getint+0x45>
		return va_arg(*ap, long);
  800d3a:	8b 45 08             	mov    0x8(%ebp),%eax
  800d3d:	8b 00                	mov    (%eax),%eax
  800d3f:	8d 50 04             	lea    0x4(%eax),%edx
  800d42:	8b 45 08             	mov    0x8(%ebp),%eax
  800d45:	89 10                	mov    %edx,(%eax)
  800d47:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4a:	8b 00                	mov    (%eax),%eax
  800d4c:	83 e8 04             	sub    $0x4,%eax
  800d4f:	8b 00                	mov    (%eax),%eax
  800d51:	99                   	cltd   
  800d52:	eb 18                	jmp    800d6c <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d54:	8b 45 08             	mov    0x8(%ebp),%eax
  800d57:	8b 00                	mov    (%eax),%eax
  800d59:	8d 50 04             	lea    0x4(%eax),%edx
  800d5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d5f:	89 10                	mov    %edx,(%eax)
  800d61:	8b 45 08             	mov    0x8(%ebp),%eax
  800d64:	8b 00                	mov    (%eax),%eax
  800d66:	83 e8 04             	sub    $0x4,%eax
  800d69:	8b 00                	mov    (%eax),%eax
  800d6b:	99                   	cltd   
}
  800d6c:	5d                   	pop    %ebp
  800d6d:	c3                   	ret    

00800d6e <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d6e:	55                   	push   %ebp
  800d6f:	89 e5                	mov    %esp,%ebp
  800d71:	56                   	push   %esi
  800d72:	53                   	push   %ebx
  800d73:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d76:	eb 17                	jmp    800d8f <vprintfmt+0x21>
			if (ch == '\0')
  800d78:	85 db                	test   %ebx,%ebx
  800d7a:	0f 84 c1 03 00 00    	je     801141 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d80:	83 ec 08             	sub    $0x8,%esp
  800d83:	ff 75 0c             	pushl  0xc(%ebp)
  800d86:	53                   	push   %ebx
  800d87:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8a:	ff d0                	call   *%eax
  800d8c:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d8f:	8b 45 10             	mov    0x10(%ebp),%eax
  800d92:	8d 50 01             	lea    0x1(%eax),%edx
  800d95:	89 55 10             	mov    %edx,0x10(%ebp)
  800d98:	8a 00                	mov    (%eax),%al
  800d9a:	0f b6 d8             	movzbl %al,%ebx
  800d9d:	83 fb 25             	cmp    $0x25,%ebx
  800da0:	75 d6                	jne    800d78 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800da2:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800da6:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800dad:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800db4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800dbb:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800dc2:	8b 45 10             	mov    0x10(%ebp),%eax
  800dc5:	8d 50 01             	lea    0x1(%eax),%edx
  800dc8:	89 55 10             	mov    %edx,0x10(%ebp)
  800dcb:	8a 00                	mov    (%eax),%al
  800dcd:	0f b6 d8             	movzbl %al,%ebx
  800dd0:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800dd3:	83 f8 5b             	cmp    $0x5b,%eax
  800dd6:	0f 87 3d 03 00 00    	ja     801119 <vprintfmt+0x3ab>
  800ddc:	8b 04 85 98 3e 80 00 	mov    0x803e98(,%eax,4),%eax
  800de3:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800de5:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800de9:	eb d7                	jmp    800dc2 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800deb:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800def:	eb d1                	jmp    800dc2 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800df1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800df8:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800dfb:	89 d0                	mov    %edx,%eax
  800dfd:	c1 e0 02             	shl    $0x2,%eax
  800e00:	01 d0                	add    %edx,%eax
  800e02:	01 c0                	add    %eax,%eax
  800e04:	01 d8                	add    %ebx,%eax
  800e06:	83 e8 30             	sub    $0x30,%eax
  800e09:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800e0c:	8b 45 10             	mov    0x10(%ebp),%eax
  800e0f:	8a 00                	mov    (%eax),%al
  800e11:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800e14:	83 fb 2f             	cmp    $0x2f,%ebx
  800e17:	7e 3e                	jle    800e57 <vprintfmt+0xe9>
  800e19:	83 fb 39             	cmp    $0x39,%ebx
  800e1c:	7f 39                	jg     800e57 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800e1e:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800e21:	eb d5                	jmp    800df8 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800e23:	8b 45 14             	mov    0x14(%ebp),%eax
  800e26:	83 c0 04             	add    $0x4,%eax
  800e29:	89 45 14             	mov    %eax,0x14(%ebp)
  800e2c:	8b 45 14             	mov    0x14(%ebp),%eax
  800e2f:	83 e8 04             	sub    $0x4,%eax
  800e32:	8b 00                	mov    (%eax),%eax
  800e34:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800e37:	eb 1f                	jmp    800e58 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e39:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e3d:	79 83                	jns    800dc2 <vprintfmt+0x54>
				width = 0;
  800e3f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e46:	e9 77 ff ff ff       	jmp    800dc2 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e4b:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e52:	e9 6b ff ff ff       	jmp    800dc2 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e57:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e58:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e5c:	0f 89 60 ff ff ff    	jns    800dc2 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e62:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e65:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e68:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e6f:	e9 4e ff ff ff       	jmp    800dc2 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e74:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e77:	e9 46 ff ff ff       	jmp    800dc2 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e7c:	8b 45 14             	mov    0x14(%ebp),%eax
  800e7f:	83 c0 04             	add    $0x4,%eax
  800e82:	89 45 14             	mov    %eax,0x14(%ebp)
  800e85:	8b 45 14             	mov    0x14(%ebp),%eax
  800e88:	83 e8 04             	sub    $0x4,%eax
  800e8b:	8b 00                	mov    (%eax),%eax
  800e8d:	83 ec 08             	sub    $0x8,%esp
  800e90:	ff 75 0c             	pushl  0xc(%ebp)
  800e93:	50                   	push   %eax
  800e94:	8b 45 08             	mov    0x8(%ebp),%eax
  800e97:	ff d0                	call   *%eax
  800e99:	83 c4 10             	add    $0x10,%esp
			break;
  800e9c:	e9 9b 02 00 00       	jmp    80113c <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800ea1:	8b 45 14             	mov    0x14(%ebp),%eax
  800ea4:	83 c0 04             	add    $0x4,%eax
  800ea7:	89 45 14             	mov    %eax,0x14(%ebp)
  800eaa:	8b 45 14             	mov    0x14(%ebp),%eax
  800ead:	83 e8 04             	sub    $0x4,%eax
  800eb0:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800eb2:	85 db                	test   %ebx,%ebx
  800eb4:	79 02                	jns    800eb8 <vprintfmt+0x14a>
				err = -err;
  800eb6:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800eb8:	83 fb 64             	cmp    $0x64,%ebx
  800ebb:	7f 0b                	jg     800ec8 <vprintfmt+0x15a>
  800ebd:	8b 34 9d e0 3c 80 00 	mov    0x803ce0(,%ebx,4),%esi
  800ec4:	85 f6                	test   %esi,%esi
  800ec6:	75 19                	jne    800ee1 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ec8:	53                   	push   %ebx
  800ec9:	68 85 3e 80 00       	push   $0x803e85
  800ece:	ff 75 0c             	pushl  0xc(%ebp)
  800ed1:	ff 75 08             	pushl  0x8(%ebp)
  800ed4:	e8 70 02 00 00       	call   801149 <printfmt>
  800ed9:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800edc:	e9 5b 02 00 00       	jmp    80113c <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ee1:	56                   	push   %esi
  800ee2:	68 8e 3e 80 00       	push   $0x803e8e
  800ee7:	ff 75 0c             	pushl  0xc(%ebp)
  800eea:	ff 75 08             	pushl  0x8(%ebp)
  800eed:	e8 57 02 00 00       	call   801149 <printfmt>
  800ef2:	83 c4 10             	add    $0x10,%esp
			break;
  800ef5:	e9 42 02 00 00       	jmp    80113c <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800efa:	8b 45 14             	mov    0x14(%ebp),%eax
  800efd:	83 c0 04             	add    $0x4,%eax
  800f00:	89 45 14             	mov    %eax,0x14(%ebp)
  800f03:	8b 45 14             	mov    0x14(%ebp),%eax
  800f06:	83 e8 04             	sub    $0x4,%eax
  800f09:	8b 30                	mov    (%eax),%esi
  800f0b:	85 f6                	test   %esi,%esi
  800f0d:	75 05                	jne    800f14 <vprintfmt+0x1a6>
				p = "(null)";
  800f0f:	be 91 3e 80 00       	mov    $0x803e91,%esi
			if (width > 0 && padc != '-')
  800f14:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f18:	7e 6d                	jle    800f87 <vprintfmt+0x219>
  800f1a:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800f1e:	74 67                	je     800f87 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800f20:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f23:	83 ec 08             	sub    $0x8,%esp
  800f26:	50                   	push   %eax
  800f27:	56                   	push   %esi
  800f28:	e8 26 05 00 00       	call   801453 <strnlen>
  800f2d:	83 c4 10             	add    $0x10,%esp
  800f30:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800f33:	eb 16                	jmp    800f4b <vprintfmt+0x1dd>
					putch(padc, putdat);
  800f35:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f39:	83 ec 08             	sub    $0x8,%esp
  800f3c:	ff 75 0c             	pushl  0xc(%ebp)
  800f3f:	50                   	push   %eax
  800f40:	8b 45 08             	mov    0x8(%ebp),%eax
  800f43:	ff d0                	call   *%eax
  800f45:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f48:	ff 4d e4             	decl   -0x1c(%ebp)
  800f4b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f4f:	7f e4                	jg     800f35 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f51:	eb 34                	jmp    800f87 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f53:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f57:	74 1c                	je     800f75 <vprintfmt+0x207>
  800f59:	83 fb 1f             	cmp    $0x1f,%ebx
  800f5c:	7e 05                	jle    800f63 <vprintfmt+0x1f5>
  800f5e:	83 fb 7e             	cmp    $0x7e,%ebx
  800f61:	7e 12                	jle    800f75 <vprintfmt+0x207>
					putch('?', putdat);
  800f63:	83 ec 08             	sub    $0x8,%esp
  800f66:	ff 75 0c             	pushl  0xc(%ebp)
  800f69:	6a 3f                	push   $0x3f
  800f6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f6e:	ff d0                	call   *%eax
  800f70:	83 c4 10             	add    $0x10,%esp
  800f73:	eb 0f                	jmp    800f84 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f75:	83 ec 08             	sub    $0x8,%esp
  800f78:	ff 75 0c             	pushl  0xc(%ebp)
  800f7b:	53                   	push   %ebx
  800f7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800f7f:	ff d0                	call   *%eax
  800f81:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f84:	ff 4d e4             	decl   -0x1c(%ebp)
  800f87:	89 f0                	mov    %esi,%eax
  800f89:	8d 70 01             	lea    0x1(%eax),%esi
  800f8c:	8a 00                	mov    (%eax),%al
  800f8e:	0f be d8             	movsbl %al,%ebx
  800f91:	85 db                	test   %ebx,%ebx
  800f93:	74 24                	je     800fb9 <vprintfmt+0x24b>
  800f95:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f99:	78 b8                	js     800f53 <vprintfmt+0x1e5>
  800f9b:	ff 4d e0             	decl   -0x20(%ebp)
  800f9e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800fa2:	79 af                	jns    800f53 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fa4:	eb 13                	jmp    800fb9 <vprintfmt+0x24b>
				putch(' ', putdat);
  800fa6:	83 ec 08             	sub    $0x8,%esp
  800fa9:	ff 75 0c             	pushl  0xc(%ebp)
  800fac:	6a 20                	push   $0x20
  800fae:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb1:	ff d0                	call   *%eax
  800fb3:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800fb6:	ff 4d e4             	decl   -0x1c(%ebp)
  800fb9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fbd:	7f e7                	jg     800fa6 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800fbf:	e9 78 01 00 00       	jmp    80113c <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800fc4:	83 ec 08             	sub    $0x8,%esp
  800fc7:	ff 75 e8             	pushl  -0x18(%ebp)
  800fca:	8d 45 14             	lea    0x14(%ebp),%eax
  800fcd:	50                   	push   %eax
  800fce:	e8 3c fd ff ff       	call   800d0f <getint>
  800fd3:	83 c4 10             	add    $0x10,%esp
  800fd6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fd9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fdc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fdf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fe2:	85 d2                	test   %edx,%edx
  800fe4:	79 23                	jns    801009 <vprintfmt+0x29b>
				putch('-', putdat);
  800fe6:	83 ec 08             	sub    $0x8,%esp
  800fe9:	ff 75 0c             	pushl  0xc(%ebp)
  800fec:	6a 2d                	push   $0x2d
  800fee:	8b 45 08             	mov    0x8(%ebp),%eax
  800ff1:	ff d0                	call   *%eax
  800ff3:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800ff6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ff9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800ffc:	f7 d8                	neg    %eax
  800ffe:	83 d2 00             	adc    $0x0,%edx
  801001:	f7 da                	neg    %edx
  801003:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801006:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801009:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801010:	e9 bc 00 00 00       	jmp    8010d1 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801015:	83 ec 08             	sub    $0x8,%esp
  801018:	ff 75 e8             	pushl  -0x18(%ebp)
  80101b:	8d 45 14             	lea    0x14(%ebp),%eax
  80101e:	50                   	push   %eax
  80101f:	e8 84 fc ff ff       	call   800ca8 <getuint>
  801024:	83 c4 10             	add    $0x10,%esp
  801027:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80102a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80102d:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801034:	e9 98 00 00 00       	jmp    8010d1 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801039:	83 ec 08             	sub    $0x8,%esp
  80103c:	ff 75 0c             	pushl  0xc(%ebp)
  80103f:	6a 58                	push   $0x58
  801041:	8b 45 08             	mov    0x8(%ebp),%eax
  801044:	ff d0                	call   *%eax
  801046:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801049:	83 ec 08             	sub    $0x8,%esp
  80104c:	ff 75 0c             	pushl  0xc(%ebp)
  80104f:	6a 58                	push   $0x58
  801051:	8b 45 08             	mov    0x8(%ebp),%eax
  801054:	ff d0                	call   *%eax
  801056:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801059:	83 ec 08             	sub    $0x8,%esp
  80105c:	ff 75 0c             	pushl  0xc(%ebp)
  80105f:	6a 58                	push   $0x58
  801061:	8b 45 08             	mov    0x8(%ebp),%eax
  801064:	ff d0                	call   *%eax
  801066:	83 c4 10             	add    $0x10,%esp
			break;
  801069:	e9 ce 00 00 00       	jmp    80113c <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80106e:	83 ec 08             	sub    $0x8,%esp
  801071:	ff 75 0c             	pushl  0xc(%ebp)
  801074:	6a 30                	push   $0x30
  801076:	8b 45 08             	mov    0x8(%ebp),%eax
  801079:	ff d0                	call   *%eax
  80107b:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80107e:	83 ec 08             	sub    $0x8,%esp
  801081:	ff 75 0c             	pushl  0xc(%ebp)
  801084:	6a 78                	push   $0x78
  801086:	8b 45 08             	mov    0x8(%ebp),%eax
  801089:	ff d0                	call   *%eax
  80108b:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80108e:	8b 45 14             	mov    0x14(%ebp),%eax
  801091:	83 c0 04             	add    $0x4,%eax
  801094:	89 45 14             	mov    %eax,0x14(%ebp)
  801097:	8b 45 14             	mov    0x14(%ebp),%eax
  80109a:	83 e8 04             	sub    $0x4,%eax
  80109d:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80109f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010a2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8010a9:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8010b0:	eb 1f                	jmp    8010d1 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8010b2:	83 ec 08             	sub    $0x8,%esp
  8010b5:	ff 75 e8             	pushl  -0x18(%ebp)
  8010b8:	8d 45 14             	lea    0x14(%ebp),%eax
  8010bb:	50                   	push   %eax
  8010bc:	e8 e7 fb ff ff       	call   800ca8 <getuint>
  8010c1:	83 c4 10             	add    $0x10,%esp
  8010c4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010c7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8010ca:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8010d1:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8010d5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8010d8:	83 ec 04             	sub    $0x4,%esp
  8010db:	52                   	push   %edx
  8010dc:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010df:	50                   	push   %eax
  8010e0:	ff 75 f4             	pushl  -0xc(%ebp)
  8010e3:	ff 75 f0             	pushl  -0x10(%ebp)
  8010e6:	ff 75 0c             	pushl  0xc(%ebp)
  8010e9:	ff 75 08             	pushl  0x8(%ebp)
  8010ec:	e8 00 fb ff ff       	call   800bf1 <printnum>
  8010f1:	83 c4 20             	add    $0x20,%esp
			break;
  8010f4:	eb 46                	jmp    80113c <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8010f6:	83 ec 08             	sub    $0x8,%esp
  8010f9:	ff 75 0c             	pushl  0xc(%ebp)
  8010fc:	53                   	push   %ebx
  8010fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801100:	ff d0                	call   *%eax
  801102:	83 c4 10             	add    $0x10,%esp
			break;
  801105:	eb 35                	jmp    80113c <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801107:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  80110e:	eb 2c                	jmp    80113c <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801110:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
			break;
  801117:	eb 23                	jmp    80113c <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801119:	83 ec 08             	sub    $0x8,%esp
  80111c:	ff 75 0c             	pushl  0xc(%ebp)
  80111f:	6a 25                	push   $0x25
  801121:	8b 45 08             	mov    0x8(%ebp),%eax
  801124:	ff d0                	call   *%eax
  801126:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801129:	ff 4d 10             	decl   0x10(%ebp)
  80112c:	eb 03                	jmp    801131 <vprintfmt+0x3c3>
  80112e:	ff 4d 10             	decl   0x10(%ebp)
  801131:	8b 45 10             	mov    0x10(%ebp),%eax
  801134:	48                   	dec    %eax
  801135:	8a 00                	mov    (%eax),%al
  801137:	3c 25                	cmp    $0x25,%al
  801139:	75 f3                	jne    80112e <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80113b:	90                   	nop
		}
	}
  80113c:	e9 35 fc ff ff       	jmp    800d76 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801141:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801142:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801145:	5b                   	pop    %ebx
  801146:	5e                   	pop    %esi
  801147:	5d                   	pop    %ebp
  801148:	c3                   	ret    

00801149 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801149:	55                   	push   %ebp
  80114a:	89 e5                	mov    %esp,%ebp
  80114c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80114f:	8d 45 10             	lea    0x10(%ebp),%eax
  801152:	83 c0 04             	add    $0x4,%eax
  801155:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801158:	8b 45 10             	mov    0x10(%ebp),%eax
  80115b:	ff 75 f4             	pushl  -0xc(%ebp)
  80115e:	50                   	push   %eax
  80115f:	ff 75 0c             	pushl  0xc(%ebp)
  801162:	ff 75 08             	pushl  0x8(%ebp)
  801165:	e8 04 fc ff ff       	call   800d6e <vprintfmt>
  80116a:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80116d:	90                   	nop
  80116e:	c9                   	leave  
  80116f:	c3                   	ret    

00801170 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801170:	55                   	push   %ebp
  801171:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801173:	8b 45 0c             	mov    0xc(%ebp),%eax
  801176:	8b 40 08             	mov    0x8(%eax),%eax
  801179:	8d 50 01             	lea    0x1(%eax),%edx
  80117c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80117f:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801182:	8b 45 0c             	mov    0xc(%ebp),%eax
  801185:	8b 10                	mov    (%eax),%edx
  801187:	8b 45 0c             	mov    0xc(%ebp),%eax
  80118a:	8b 40 04             	mov    0x4(%eax),%eax
  80118d:	39 c2                	cmp    %eax,%edx
  80118f:	73 12                	jae    8011a3 <sprintputch+0x33>
		*b->buf++ = ch;
  801191:	8b 45 0c             	mov    0xc(%ebp),%eax
  801194:	8b 00                	mov    (%eax),%eax
  801196:	8d 48 01             	lea    0x1(%eax),%ecx
  801199:	8b 55 0c             	mov    0xc(%ebp),%edx
  80119c:	89 0a                	mov    %ecx,(%edx)
  80119e:	8b 55 08             	mov    0x8(%ebp),%edx
  8011a1:	88 10                	mov    %dl,(%eax)
}
  8011a3:	90                   	nop
  8011a4:	5d                   	pop    %ebp
  8011a5:	c3                   	ret    

008011a6 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8011a6:	55                   	push   %ebp
  8011a7:	89 e5                	mov    %esp,%ebp
  8011a9:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8011ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8011af:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8011b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8011b5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8011b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011bb:	01 d0                	add    %edx,%eax
  8011bd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011c0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8011c7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8011cb:	74 06                	je     8011d3 <vsnprintf+0x2d>
  8011cd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8011d1:	7f 07                	jg     8011da <vsnprintf+0x34>
		return -E_INVAL;
  8011d3:	b8 03 00 00 00       	mov    $0x3,%eax
  8011d8:	eb 20                	jmp    8011fa <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011da:	ff 75 14             	pushl  0x14(%ebp)
  8011dd:	ff 75 10             	pushl  0x10(%ebp)
  8011e0:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011e3:	50                   	push   %eax
  8011e4:	68 70 11 80 00       	push   $0x801170
  8011e9:	e8 80 fb ff ff       	call   800d6e <vprintfmt>
  8011ee:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011f1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011f4:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8011f7:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8011fa:	c9                   	leave  
  8011fb:	c3                   	ret    

008011fc <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8011fc:	55                   	push   %ebp
  8011fd:	89 e5                	mov    %esp,%ebp
  8011ff:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801202:	8d 45 10             	lea    0x10(%ebp),%eax
  801205:	83 c0 04             	add    $0x4,%eax
  801208:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80120b:	8b 45 10             	mov    0x10(%ebp),%eax
  80120e:	ff 75 f4             	pushl  -0xc(%ebp)
  801211:	50                   	push   %eax
  801212:	ff 75 0c             	pushl  0xc(%ebp)
  801215:	ff 75 08             	pushl  0x8(%ebp)
  801218:	e8 89 ff ff ff       	call   8011a6 <vsnprintf>
  80121d:	83 c4 10             	add    $0x10,%esp
  801220:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801223:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801226:	c9                   	leave  
  801227:	c3                   	ret    

00801228 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  801228:	55                   	push   %ebp
  801229:	89 e5                	mov    %esp,%ebp
  80122b:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  80122e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801232:	74 13                	je     801247 <readline+0x1f>
		cprintf("%s", prompt);
  801234:	83 ec 08             	sub    $0x8,%esp
  801237:	ff 75 08             	pushl  0x8(%ebp)
  80123a:	68 08 40 80 00       	push   $0x804008
  80123f:	e8 0b f9 ff ff       	call   800b4f <cprintf>
  801244:	83 c4 10             	add    $0x10,%esp

	i = 0;
  801247:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  80124e:	83 ec 0c             	sub    $0xc,%esp
  801251:	6a 00                	push   $0x0
  801253:	e8 a2 f3 ff ff       	call   8005fa <iscons>
  801258:	83 c4 10             	add    $0x10,%esp
  80125b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  80125e:	e8 7e f3 ff ff       	call   8005e1 <getchar>
  801263:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  801266:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80126a:	79 22                	jns    80128e <readline+0x66>
			if (c != -E_EOF)
  80126c:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801270:	0f 84 ad 00 00 00    	je     801323 <readline+0xfb>
				cprintf("read error: %e\n", c);
  801276:	83 ec 08             	sub    $0x8,%esp
  801279:	ff 75 ec             	pushl  -0x14(%ebp)
  80127c:	68 0b 40 80 00       	push   $0x80400b
  801281:	e8 c9 f8 ff ff       	call   800b4f <cprintf>
  801286:	83 c4 10             	add    $0x10,%esp
			break;
  801289:	e9 95 00 00 00       	jmp    801323 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  80128e:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801292:	7e 34                	jle    8012c8 <readline+0xa0>
  801294:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  80129b:	7f 2b                	jg     8012c8 <readline+0xa0>
			if (echoing)
  80129d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012a1:	74 0e                	je     8012b1 <readline+0x89>
				cputchar(c);
  8012a3:	83 ec 0c             	sub    $0xc,%esp
  8012a6:	ff 75 ec             	pushl  -0x14(%ebp)
  8012a9:	e8 14 f3 ff ff       	call   8005c2 <cputchar>
  8012ae:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  8012b1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8012b4:	8d 50 01             	lea    0x1(%eax),%edx
  8012b7:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8012ba:	89 c2                	mov    %eax,%edx
  8012bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012bf:	01 d0                	add    %edx,%eax
  8012c1:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8012c4:	88 10                	mov    %dl,(%eax)
  8012c6:	eb 56                	jmp    80131e <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  8012c8:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8012cc:	75 1f                	jne    8012ed <readline+0xc5>
  8012ce:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8012d2:	7e 19                	jle    8012ed <readline+0xc5>
			if (echoing)
  8012d4:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8012d8:	74 0e                	je     8012e8 <readline+0xc0>
				cputchar(c);
  8012da:	83 ec 0c             	sub    $0xc,%esp
  8012dd:	ff 75 ec             	pushl  -0x14(%ebp)
  8012e0:	e8 dd f2 ff ff       	call   8005c2 <cputchar>
  8012e5:	83 c4 10             	add    $0x10,%esp

			i--;
  8012e8:	ff 4d f4             	decl   -0xc(%ebp)
  8012eb:	eb 31                	jmp    80131e <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  8012ed:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8012f1:	74 0a                	je     8012fd <readline+0xd5>
  8012f3:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8012f7:	0f 85 61 ff ff ff    	jne    80125e <readline+0x36>
			if (echoing)
  8012fd:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801301:	74 0e                	je     801311 <readline+0xe9>
				cputchar(c);
  801303:	83 ec 0c             	sub    $0xc,%esp
  801306:	ff 75 ec             	pushl  -0x14(%ebp)
  801309:	e8 b4 f2 ff ff       	call   8005c2 <cputchar>
  80130e:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  801311:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801314:	8b 45 0c             	mov    0xc(%ebp),%eax
  801317:	01 d0                	add    %edx,%eax
  801319:	c6 00 00             	movb   $0x0,(%eax)
			break;
  80131c:	eb 06                	jmp    801324 <readline+0xfc>
		}
	}
  80131e:	e9 3b ff ff ff       	jmp    80125e <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  801323:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  801324:	90                   	nop
  801325:	c9                   	leave  
  801326:	c3                   	ret    

00801327 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  801327:	55                   	push   %ebp
  801328:	89 e5                	mov    %esp,%ebp
  80132a:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  80132d:	e8 52 11 00 00       	call   802484 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  801332:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801336:	74 13                	je     80134b <atomic_readline+0x24>
			cprintf("%s", prompt);
  801338:	83 ec 08             	sub    $0x8,%esp
  80133b:	ff 75 08             	pushl  0x8(%ebp)
  80133e:	68 08 40 80 00       	push   $0x804008
  801343:	e8 07 f8 ff ff       	call   800b4f <cprintf>
  801348:	83 c4 10             	add    $0x10,%esp

		i = 0;
  80134b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  801352:	83 ec 0c             	sub    $0xc,%esp
  801355:	6a 00                	push   $0x0
  801357:	e8 9e f2 ff ff       	call   8005fa <iscons>
  80135c:	83 c4 10             	add    $0x10,%esp
  80135f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  801362:	e8 7a f2 ff ff       	call   8005e1 <getchar>
  801367:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  80136a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80136e:	79 22                	jns    801392 <atomic_readline+0x6b>
				if (c != -E_EOF)
  801370:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801374:	0f 84 ad 00 00 00    	je     801427 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  80137a:	83 ec 08             	sub    $0x8,%esp
  80137d:	ff 75 ec             	pushl  -0x14(%ebp)
  801380:	68 0b 40 80 00       	push   $0x80400b
  801385:	e8 c5 f7 ff ff       	call   800b4f <cprintf>
  80138a:	83 c4 10             	add    $0x10,%esp
				break;
  80138d:	e9 95 00 00 00       	jmp    801427 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  801392:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801396:	7e 34                	jle    8013cc <atomic_readline+0xa5>
  801398:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  80139f:	7f 2b                	jg     8013cc <atomic_readline+0xa5>
				if (echoing)
  8013a1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013a5:	74 0e                	je     8013b5 <atomic_readline+0x8e>
					cputchar(c);
  8013a7:	83 ec 0c             	sub    $0xc,%esp
  8013aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8013ad:	e8 10 f2 ff ff       	call   8005c2 <cputchar>
  8013b2:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  8013b5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8013b8:	8d 50 01             	lea    0x1(%eax),%edx
  8013bb:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8013be:	89 c2                	mov    %eax,%edx
  8013c0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013c3:	01 d0                	add    %edx,%eax
  8013c5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8013c8:	88 10                	mov    %dl,(%eax)
  8013ca:	eb 56                	jmp    801422 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  8013cc:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8013d0:	75 1f                	jne    8013f1 <atomic_readline+0xca>
  8013d2:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8013d6:	7e 19                	jle    8013f1 <atomic_readline+0xca>
				if (echoing)
  8013d8:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8013dc:	74 0e                	je     8013ec <atomic_readline+0xc5>
					cputchar(c);
  8013de:	83 ec 0c             	sub    $0xc,%esp
  8013e1:	ff 75 ec             	pushl  -0x14(%ebp)
  8013e4:	e8 d9 f1 ff ff       	call   8005c2 <cputchar>
  8013e9:	83 c4 10             	add    $0x10,%esp
				i--;
  8013ec:	ff 4d f4             	decl   -0xc(%ebp)
  8013ef:	eb 31                	jmp    801422 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  8013f1:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8013f5:	74 0a                	je     801401 <atomic_readline+0xda>
  8013f7:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8013fb:	0f 85 61 ff ff ff    	jne    801362 <atomic_readline+0x3b>
				if (echoing)
  801401:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801405:	74 0e                	je     801415 <atomic_readline+0xee>
					cputchar(c);
  801407:	83 ec 0c             	sub    $0xc,%esp
  80140a:	ff 75 ec             	pushl  -0x14(%ebp)
  80140d:	e8 b0 f1 ff ff       	call   8005c2 <cputchar>
  801412:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  801415:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801418:	8b 45 0c             	mov    0xc(%ebp),%eax
  80141b:	01 d0                	add    %edx,%eax
  80141d:	c6 00 00             	movb   $0x0,(%eax)
				break;
  801420:	eb 06                	jmp    801428 <atomic_readline+0x101>
			}
		}
  801422:	e9 3b ff ff ff       	jmp    801362 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  801427:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  801428:	e8 71 10 00 00       	call   80249e <sys_unlock_cons>
}
  80142d:	90                   	nop
  80142e:	c9                   	leave  
  80142f:	c3                   	ret    

00801430 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801430:	55                   	push   %ebp
  801431:	89 e5                	mov    %esp,%ebp
  801433:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801436:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80143d:	eb 06                	jmp    801445 <strlen+0x15>
		n++;
  80143f:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801442:	ff 45 08             	incl   0x8(%ebp)
  801445:	8b 45 08             	mov    0x8(%ebp),%eax
  801448:	8a 00                	mov    (%eax),%al
  80144a:	84 c0                	test   %al,%al
  80144c:	75 f1                	jne    80143f <strlen+0xf>
		n++;
	return n;
  80144e:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801451:	c9                   	leave  
  801452:	c3                   	ret    

00801453 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801453:	55                   	push   %ebp
  801454:	89 e5                	mov    %esp,%ebp
  801456:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801459:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801460:	eb 09                	jmp    80146b <strnlen+0x18>
		n++;
  801462:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801465:	ff 45 08             	incl   0x8(%ebp)
  801468:	ff 4d 0c             	decl   0xc(%ebp)
  80146b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80146f:	74 09                	je     80147a <strnlen+0x27>
  801471:	8b 45 08             	mov    0x8(%ebp),%eax
  801474:	8a 00                	mov    (%eax),%al
  801476:	84 c0                	test   %al,%al
  801478:	75 e8                	jne    801462 <strnlen+0xf>
		n++;
	return n;
  80147a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80147d:	c9                   	leave  
  80147e:	c3                   	ret    

0080147f <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80147f:	55                   	push   %ebp
  801480:	89 e5                	mov    %esp,%ebp
  801482:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801485:	8b 45 08             	mov    0x8(%ebp),%eax
  801488:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80148b:	90                   	nop
  80148c:	8b 45 08             	mov    0x8(%ebp),%eax
  80148f:	8d 50 01             	lea    0x1(%eax),%edx
  801492:	89 55 08             	mov    %edx,0x8(%ebp)
  801495:	8b 55 0c             	mov    0xc(%ebp),%edx
  801498:	8d 4a 01             	lea    0x1(%edx),%ecx
  80149b:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80149e:	8a 12                	mov    (%edx),%dl
  8014a0:	88 10                	mov    %dl,(%eax)
  8014a2:	8a 00                	mov    (%eax),%al
  8014a4:	84 c0                	test   %al,%al
  8014a6:	75 e4                	jne    80148c <strcpy+0xd>
		/* do nothing */;
	return ret;
  8014a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8014ab:	c9                   	leave  
  8014ac:	c3                   	ret    

008014ad <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8014ad:	55                   	push   %ebp
  8014ae:	89 e5                	mov    %esp,%ebp
  8014b0:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8014b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8014b9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8014c0:	eb 1f                	jmp    8014e1 <strncpy+0x34>
		*dst++ = *src;
  8014c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c5:	8d 50 01             	lea    0x1(%eax),%edx
  8014c8:	89 55 08             	mov    %edx,0x8(%ebp)
  8014cb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8014ce:	8a 12                	mov    (%edx),%dl
  8014d0:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8014d2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d5:	8a 00                	mov    (%eax),%al
  8014d7:	84 c0                	test   %al,%al
  8014d9:	74 03                	je     8014de <strncpy+0x31>
			src++;
  8014db:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8014de:	ff 45 fc             	incl   -0x4(%ebp)
  8014e1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014e4:	3b 45 10             	cmp    0x10(%ebp),%eax
  8014e7:	72 d9                	jb     8014c2 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8014e9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8014ec:	c9                   	leave  
  8014ed:	c3                   	ret    

008014ee <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8014ee:	55                   	push   %ebp
  8014ef:	89 e5                	mov    %esp,%ebp
  8014f1:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8014f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8014fa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014fe:	74 30                	je     801530 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801500:	eb 16                	jmp    801518 <strlcpy+0x2a>
			*dst++ = *src++;
  801502:	8b 45 08             	mov    0x8(%ebp),%eax
  801505:	8d 50 01             	lea    0x1(%eax),%edx
  801508:	89 55 08             	mov    %edx,0x8(%ebp)
  80150b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80150e:	8d 4a 01             	lea    0x1(%edx),%ecx
  801511:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801514:	8a 12                	mov    (%edx),%dl
  801516:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801518:	ff 4d 10             	decl   0x10(%ebp)
  80151b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80151f:	74 09                	je     80152a <strlcpy+0x3c>
  801521:	8b 45 0c             	mov    0xc(%ebp),%eax
  801524:	8a 00                	mov    (%eax),%al
  801526:	84 c0                	test   %al,%al
  801528:	75 d8                	jne    801502 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80152a:	8b 45 08             	mov    0x8(%ebp),%eax
  80152d:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801530:	8b 55 08             	mov    0x8(%ebp),%edx
  801533:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801536:	29 c2                	sub    %eax,%edx
  801538:	89 d0                	mov    %edx,%eax
}
  80153a:	c9                   	leave  
  80153b:	c3                   	ret    

0080153c <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80153c:	55                   	push   %ebp
  80153d:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80153f:	eb 06                	jmp    801547 <strcmp+0xb>
		p++, q++;
  801541:	ff 45 08             	incl   0x8(%ebp)
  801544:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801547:	8b 45 08             	mov    0x8(%ebp),%eax
  80154a:	8a 00                	mov    (%eax),%al
  80154c:	84 c0                	test   %al,%al
  80154e:	74 0e                	je     80155e <strcmp+0x22>
  801550:	8b 45 08             	mov    0x8(%ebp),%eax
  801553:	8a 10                	mov    (%eax),%dl
  801555:	8b 45 0c             	mov    0xc(%ebp),%eax
  801558:	8a 00                	mov    (%eax),%al
  80155a:	38 c2                	cmp    %al,%dl
  80155c:	74 e3                	je     801541 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80155e:	8b 45 08             	mov    0x8(%ebp),%eax
  801561:	8a 00                	mov    (%eax),%al
  801563:	0f b6 d0             	movzbl %al,%edx
  801566:	8b 45 0c             	mov    0xc(%ebp),%eax
  801569:	8a 00                	mov    (%eax),%al
  80156b:	0f b6 c0             	movzbl %al,%eax
  80156e:	29 c2                	sub    %eax,%edx
  801570:	89 d0                	mov    %edx,%eax
}
  801572:	5d                   	pop    %ebp
  801573:	c3                   	ret    

00801574 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801574:	55                   	push   %ebp
  801575:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801577:	eb 09                	jmp    801582 <strncmp+0xe>
		n--, p++, q++;
  801579:	ff 4d 10             	decl   0x10(%ebp)
  80157c:	ff 45 08             	incl   0x8(%ebp)
  80157f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801582:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801586:	74 17                	je     80159f <strncmp+0x2b>
  801588:	8b 45 08             	mov    0x8(%ebp),%eax
  80158b:	8a 00                	mov    (%eax),%al
  80158d:	84 c0                	test   %al,%al
  80158f:	74 0e                	je     80159f <strncmp+0x2b>
  801591:	8b 45 08             	mov    0x8(%ebp),%eax
  801594:	8a 10                	mov    (%eax),%dl
  801596:	8b 45 0c             	mov    0xc(%ebp),%eax
  801599:	8a 00                	mov    (%eax),%al
  80159b:	38 c2                	cmp    %al,%dl
  80159d:	74 da                	je     801579 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80159f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015a3:	75 07                	jne    8015ac <strncmp+0x38>
		return 0;
  8015a5:	b8 00 00 00 00       	mov    $0x0,%eax
  8015aa:	eb 14                	jmp    8015c0 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8015ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8015af:	8a 00                	mov    (%eax),%al
  8015b1:	0f b6 d0             	movzbl %al,%edx
  8015b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015b7:	8a 00                	mov    (%eax),%al
  8015b9:	0f b6 c0             	movzbl %al,%eax
  8015bc:	29 c2                	sub    %eax,%edx
  8015be:	89 d0                	mov    %edx,%eax
}
  8015c0:	5d                   	pop    %ebp
  8015c1:	c3                   	ret    

008015c2 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8015c2:	55                   	push   %ebp
  8015c3:	89 e5                	mov    %esp,%ebp
  8015c5:	83 ec 04             	sub    $0x4,%esp
  8015c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015cb:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015ce:	eb 12                	jmp    8015e2 <strchr+0x20>
		if (*s == c)
  8015d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d3:	8a 00                	mov    (%eax),%al
  8015d5:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8015d8:	75 05                	jne    8015df <strchr+0x1d>
			return (char *) s;
  8015da:	8b 45 08             	mov    0x8(%ebp),%eax
  8015dd:	eb 11                	jmp    8015f0 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8015df:	ff 45 08             	incl   0x8(%ebp)
  8015e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e5:	8a 00                	mov    (%eax),%al
  8015e7:	84 c0                	test   %al,%al
  8015e9:	75 e5                	jne    8015d0 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8015eb:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015f0:	c9                   	leave  
  8015f1:	c3                   	ret    

008015f2 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8015f2:	55                   	push   %ebp
  8015f3:	89 e5                	mov    %esp,%ebp
  8015f5:	83 ec 04             	sub    $0x4,%esp
  8015f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015fb:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8015fe:	eb 0d                	jmp    80160d <strfind+0x1b>
		if (*s == c)
  801600:	8b 45 08             	mov    0x8(%ebp),%eax
  801603:	8a 00                	mov    (%eax),%al
  801605:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801608:	74 0e                	je     801618 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80160a:	ff 45 08             	incl   0x8(%ebp)
  80160d:	8b 45 08             	mov    0x8(%ebp),%eax
  801610:	8a 00                	mov    (%eax),%al
  801612:	84 c0                	test   %al,%al
  801614:	75 ea                	jne    801600 <strfind+0xe>
  801616:	eb 01                	jmp    801619 <strfind+0x27>
		if (*s == c)
			break;
  801618:	90                   	nop
	return (char *) s;
  801619:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80161c:	c9                   	leave  
  80161d:	c3                   	ret    

0080161e <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80161e:	55                   	push   %ebp
  80161f:	89 e5                	mov    %esp,%ebp
  801621:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801624:	8b 45 08             	mov    0x8(%ebp),%eax
  801627:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80162a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80162e:	76 63                	jbe    801693 <memset+0x75>
		uint64 data_block = c;
  801630:	8b 45 0c             	mov    0xc(%ebp),%eax
  801633:	99                   	cltd   
  801634:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801637:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80163a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80163d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801640:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801644:	c1 e0 08             	shl    $0x8,%eax
  801647:	09 45 f0             	or     %eax,-0x10(%ebp)
  80164a:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80164d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801650:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801653:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801657:	c1 e0 10             	shl    $0x10,%eax
  80165a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80165d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801660:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801663:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801666:	89 c2                	mov    %eax,%edx
  801668:	b8 00 00 00 00       	mov    $0x0,%eax
  80166d:	09 45 f0             	or     %eax,-0x10(%ebp)
  801670:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801673:	eb 18                	jmp    80168d <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801675:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801678:	8d 41 08             	lea    0x8(%ecx),%eax
  80167b:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80167e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801681:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801684:	89 01                	mov    %eax,(%ecx)
  801686:	89 51 04             	mov    %edx,0x4(%ecx)
  801689:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80168d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801691:	77 e2                	ja     801675 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801693:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801697:	74 23                	je     8016bc <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801699:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80169c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80169f:	eb 0e                	jmp    8016af <memset+0x91>
			*p8++ = (uint8)c;
  8016a1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016a4:	8d 50 01             	lea    0x1(%eax),%edx
  8016a7:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016ad:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8016af:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016b5:	89 55 10             	mov    %edx,0x10(%ebp)
  8016b8:	85 c0                	test   %eax,%eax
  8016ba:	75 e5                	jne    8016a1 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8016bc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016bf:	c9                   	leave  
  8016c0:	c3                   	ret    

008016c1 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8016c1:	55                   	push   %ebp
  8016c2:	89 e5                	mov    %esp,%ebp
  8016c4:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8016c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ca:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8016cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8016d3:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016d7:	76 24                	jbe    8016fd <memcpy+0x3c>
		while(n >= 8){
  8016d9:	eb 1c                	jmp    8016f7 <memcpy+0x36>
			*d64 = *s64;
  8016db:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016de:	8b 50 04             	mov    0x4(%eax),%edx
  8016e1:	8b 00                	mov    (%eax),%eax
  8016e3:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8016e6:	89 01                	mov    %eax,(%ecx)
  8016e8:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8016eb:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8016ef:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8016f3:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8016f7:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8016fb:	77 de                	ja     8016db <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8016fd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801701:	74 31                	je     801734 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801703:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801706:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801709:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80170c:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80170f:	eb 16                	jmp    801727 <memcpy+0x66>
			*d8++ = *s8++;
  801711:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801714:	8d 50 01             	lea    0x1(%eax),%edx
  801717:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80171a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80171d:	8d 4a 01             	lea    0x1(%edx),%ecx
  801720:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801723:	8a 12                	mov    (%edx),%dl
  801725:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801727:	8b 45 10             	mov    0x10(%ebp),%eax
  80172a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80172d:	89 55 10             	mov    %edx,0x10(%ebp)
  801730:	85 c0                	test   %eax,%eax
  801732:	75 dd                	jne    801711 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801734:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801737:	c9                   	leave  
  801738:	c3                   	ret    

00801739 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801739:	55                   	push   %ebp
  80173a:	89 e5                	mov    %esp,%ebp
  80173c:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80173f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801742:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801745:	8b 45 08             	mov    0x8(%ebp),%eax
  801748:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80174b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80174e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801751:	73 50                	jae    8017a3 <memmove+0x6a>
  801753:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801756:	8b 45 10             	mov    0x10(%ebp),%eax
  801759:	01 d0                	add    %edx,%eax
  80175b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80175e:	76 43                	jbe    8017a3 <memmove+0x6a>
		s += n;
  801760:	8b 45 10             	mov    0x10(%ebp),%eax
  801763:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801766:	8b 45 10             	mov    0x10(%ebp),%eax
  801769:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80176c:	eb 10                	jmp    80177e <memmove+0x45>
			*--d = *--s;
  80176e:	ff 4d f8             	decl   -0x8(%ebp)
  801771:	ff 4d fc             	decl   -0x4(%ebp)
  801774:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801777:	8a 10                	mov    (%eax),%dl
  801779:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80177c:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80177e:	8b 45 10             	mov    0x10(%ebp),%eax
  801781:	8d 50 ff             	lea    -0x1(%eax),%edx
  801784:	89 55 10             	mov    %edx,0x10(%ebp)
  801787:	85 c0                	test   %eax,%eax
  801789:	75 e3                	jne    80176e <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80178b:	eb 23                	jmp    8017b0 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80178d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801790:	8d 50 01             	lea    0x1(%eax),%edx
  801793:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801796:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801799:	8d 4a 01             	lea    0x1(%edx),%ecx
  80179c:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80179f:	8a 12                	mov    (%edx),%dl
  8017a1:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8017a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8017a6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017a9:	89 55 10             	mov    %edx,0x10(%ebp)
  8017ac:	85 c0                	test   %eax,%eax
  8017ae:	75 dd                	jne    80178d <memmove+0x54>
			*d++ = *s++;

	return dst;
  8017b0:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017b3:	c9                   	leave  
  8017b4:	c3                   	ret    

008017b5 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8017b5:	55                   	push   %ebp
  8017b6:	89 e5                	mov    %esp,%ebp
  8017b8:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8017bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017be:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8017c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017c4:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8017c7:	eb 2a                	jmp    8017f3 <memcmp+0x3e>
		if (*s1 != *s2)
  8017c9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017cc:	8a 10                	mov    (%eax),%dl
  8017ce:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017d1:	8a 00                	mov    (%eax),%al
  8017d3:	38 c2                	cmp    %al,%dl
  8017d5:	74 16                	je     8017ed <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8017d7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8017da:	8a 00                	mov    (%eax),%al
  8017dc:	0f b6 d0             	movzbl %al,%edx
  8017df:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017e2:	8a 00                	mov    (%eax),%al
  8017e4:	0f b6 c0             	movzbl %al,%eax
  8017e7:	29 c2                	sub    %eax,%edx
  8017e9:	89 d0                	mov    %edx,%eax
  8017eb:	eb 18                	jmp    801805 <memcmp+0x50>
		s1++, s2++;
  8017ed:	ff 45 fc             	incl   -0x4(%ebp)
  8017f0:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8017f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8017f6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8017f9:	89 55 10             	mov    %edx,0x10(%ebp)
  8017fc:	85 c0                	test   %eax,%eax
  8017fe:	75 c9                	jne    8017c9 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801800:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801805:	c9                   	leave  
  801806:	c3                   	ret    

00801807 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801807:	55                   	push   %ebp
  801808:	89 e5                	mov    %esp,%ebp
  80180a:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80180d:	8b 55 08             	mov    0x8(%ebp),%edx
  801810:	8b 45 10             	mov    0x10(%ebp),%eax
  801813:	01 d0                	add    %edx,%eax
  801815:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801818:	eb 15                	jmp    80182f <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80181a:	8b 45 08             	mov    0x8(%ebp),%eax
  80181d:	8a 00                	mov    (%eax),%al
  80181f:	0f b6 d0             	movzbl %al,%edx
  801822:	8b 45 0c             	mov    0xc(%ebp),%eax
  801825:	0f b6 c0             	movzbl %al,%eax
  801828:	39 c2                	cmp    %eax,%edx
  80182a:	74 0d                	je     801839 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80182c:	ff 45 08             	incl   0x8(%ebp)
  80182f:	8b 45 08             	mov    0x8(%ebp),%eax
  801832:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801835:	72 e3                	jb     80181a <memfind+0x13>
  801837:	eb 01                	jmp    80183a <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801839:	90                   	nop
	return (void *) s;
  80183a:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80183d:	c9                   	leave  
  80183e:	c3                   	ret    

0080183f <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80183f:	55                   	push   %ebp
  801840:	89 e5                	mov    %esp,%ebp
  801842:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801845:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80184c:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801853:	eb 03                	jmp    801858 <strtol+0x19>
		s++;
  801855:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801858:	8b 45 08             	mov    0x8(%ebp),%eax
  80185b:	8a 00                	mov    (%eax),%al
  80185d:	3c 20                	cmp    $0x20,%al
  80185f:	74 f4                	je     801855 <strtol+0x16>
  801861:	8b 45 08             	mov    0x8(%ebp),%eax
  801864:	8a 00                	mov    (%eax),%al
  801866:	3c 09                	cmp    $0x9,%al
  801868:	74 eb                	je     801855 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80186a:	8b 45 08             	mov    0x8(%ebp),%eax
  80186d:	8a 00                	mov    (%eax),%al
  80186f:	3c 2b                	cmp    $0x2b,%al
  801871:	75 05                	jne    801878 <strtol+0x39>
		s++;
  801873:	ff 45 08             	incl   0x8(%ebp)
  801876:	eb 13                	jmp    80188b <strtol+0x4c>
	else if (*s == '-')
  801878:	8b 45 08             	mov    0x8(%ebp),%eax
  80187b:	8a 00                	mov    (%eax),%al
  80187d:	3c 2d                	cmp    $0x2d,%al
  80187f:	75 0a                	jne    80188b <strtol+0x4c>
		s++, neg = 1;
  801881:	ff 45 08             	incl   0x8(%ebp)
  801884:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80188b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80188f:	74 06                	je     801897 <strtol+0x58>
  801891:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801895:	75 20                	jne    8018b7 <strtol+0x78>
  801897:	8b 45 08             	mov    0x8(%ebp),%eax
  80189a:	8a 00                	mov    (%eax),%al
  80189c:	3c 30                	cmp    $0x30,%al
  80189e:	75 17                	jne    8018b7 <strtol+0x78>
  8018a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a3:	40                   	inc    %eax
  8018a4:	8a 00                	mov    (%eax),%al
  8018a6:	3c 78                	cmp    $0x78,%al
  8018a8:	75 0d                	jne    8018b7 <strtol+0x78>
		s += 2, base = 16;
  8018aa:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8018ae:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8018b5:	eb 28                	jmp    8018df <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8018b7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018bb:	75 15                	jne    8018d2 <strtol+0x93>
  8018bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c0:	8a 00                	mov    (%eax),%al
  8018c2:	3c 30                	cmp    $0x30,%al
  8018c4:	75 0c                	jne    8018d2 <strtol+0x93>
		s++, base = 8;
  8018c6:	ff 45 08             	incl   0x8(%ebp)
  8018c9:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8018d0:	eb 0d                	jmp    8018df <strtol+0xa0>
	else if (base == 0)
  8018d2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018d6:	75 07                	jne    8018df <strtol+0xa0>
		base = 10;
  8018d8:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8018df:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e2:	8a 00                	mov    (%eax),%al
  8018e4:	3c 2f                	cmp    $0x2f,%al
  8018e6:	7e 19                	jle    801901 <strtol+0xc2>
  8018e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8018eb:	8a 00                	mov    (%eax),%al
  8018ed:	3c 39                	cmp    $0x39,%al
  8018ef:	7f 10                	jg     801901 <strtol+0xc2>
			dig = *s - '0';
  8018f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f4:	8a 00                	mov    (%eax),%al
  8018f6:	0f be c0             	movsbl %al,%eax
  8018f9:	83 e8 30             	sub    $0x30,%eax
  8018fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8018ff:	eb 42                	jmp    801943 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801901:	8b 45 08             	mov    0x8(%ebp),%eax
  801904:	8a 00                	mov    (%eax),%al
  801906:	3c 60                	cmp    $0x60,%al
  801908:	7e 19                	jle    801923 <strtol+0xe4>
  80190a:	8b 45 08             	mov    0x8(%ebp),%eax
  80190d:	8a 00                	mov    (%eax),%al
  80190f:	3c 7a                	cmp    $0x7a,%al
  801911:	7f 10                	jg     801923 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801913:	8b 45 08             	mov    0x8(%ebp),%eax
  801916:	8a 00                	mov    (%eax),%al
  801918:	0f be c0             	movsbl %al,%eax
  80191b:	83 e8 57             	sub    $0x57,%eax
  80191e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801921:	eb 20                	jmp    801943 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801923:	8b 45 08             	mov    0x8(%ebp),%eax
  801926:	8a 00                	mov    (%eax),%al
  801928:	3c 40                	cmp    $0x40,%al
  80192a:	7e 39                	jle    801965 <strtol+0x126>
  80192c:	8b 45 08             	mov    0x8(%ebp),%eax
  80192f:	8a 00                	mov    (%eax),%al
  801931:	3c 5a                	cmp    $0x5a,%al
  801933:	7f 30                	jg     801965 <strtol+0x126>
			dig = *s - 'A' + 10;
  801935:	8b 45 08             	mov    0x8(%ebp),%eax
  801938:	8a 00                	mov    (%eax),%al
  80193a:	0f be c0             	movsbl %al,%eax
  80193d:	83 e8 37             	sub    $0x37,%eax
  801940:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801943:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801946:	3b 45 10             	cmp    0x10(%ebp),%eax
  801949:	7d 19                	jge    801964 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80194b:	ff 45 08             	incl   0x8(%ebp)
  80194e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801951:	0f af 45 10          	imul   0x10(%ebp),%eax
  801955:	89 c2                	mov    %eax,%edx
  801957:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80195a:	01 d0                	add    %edx,%eax
  80195c:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80195f:	e9 7b ff ff ff       	jmp    8018df <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801964:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801965:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801969:	74 08                	je     801973 <strtol+0x134>
		*endptr = (char *) s;
  80196b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80196e:	8b 55 08             	mov    0x8(%ebp),%edx
  801971:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801973:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801977:	74 07                	je     801980 <strtol+0x141>
  801979:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80197c:	f7 d8                	neg    %eax
  80197e:	eb 03                	jmp    801983 <strtol+0x144>
  801980:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801983:	c9                   	leave  
  801984:	c3                   	ret    

00801985 <ltostr>:

void
ltostr(long value, char *str)
{
  801985:	55                   	push   %ebp
  801986:	89 e5                	mov    %esp,%ebp
  801988:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80198b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801992:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801999:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80199d:	79 13                	jns    8019b2 <ltostr+0x2d>
	{
		neg = 1;
  80199f:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8019a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019a9:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8019ac:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8019af:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8019b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b5:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8019ba:	99                   	cltd   
  8019bb:	f7 f9                	idiv   %ecx
  8019bd:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8019c0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019c3:	8d 50 01             	lea    0x1(%eax),%edx
  8019c6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8019c9:	89 c2                	mov    %eax,%edx
  8019cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019ce:	01 d0                	add    %edx,%eax
  8019d0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8019d3:	83 c2 30             	add    $0x30,%edx
  8019d6:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8019d8:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8019db:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8019e0:	f7 e9                	imul   %ecx
  8019e2:	c1 fa 02             	sar    $0x2,%edx
  8019e5:	89 c8                	mov    %ecx,%eax
  8019e7:	c1 f8 1f             	sar    $0x1f,%eax
  8019ea:	29 c2                	sub    %eax,%edx
  8019ec:	89 d0                	mov    %edx,%eax
  8019ee:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8019f1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8019f5:	75 bb                	jne    8019b2 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8019f7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8019fe:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a01:	48                   	dec    %eax
  801a02:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801a05:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801a09:	74 3d                	je     801a48 <ltostr+0xc3>
		start = 1 ;
  801a0b:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801a12:	eb 34                	jmp    801a48 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801a14:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a17:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a1a:	01 d0                	add    %edx,%eax
  801a1c:	8a 00                	mov    (%eax),%al
  801a1e:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801a21:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801a24:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a27:	01 c2                	add    %eax,%edx
  801a29:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801a2c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a2f:	01 c8                	add    %ecx,%eax
  801a31:	8a 00                	mov    (%eax),%al
  801a33:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801a35:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801a38:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a3b:	01 c2                	add    %eax,%edx
  801a3d:	8a 45 eb             	mov    -0x15(%ebp),%al
  801a40:	88 02                	mov    %al,(%edx)
		start++ ;
  801a42:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801a45:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801a48:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801a4b:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a4e:	7c c4                	jl     801a14 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801a50:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801a53:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a56:	01 d0                	add    %edx,%eax
  801a58:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801a5b:	90                   	nop
  801a5c:	c9                   	leave  
  801a5d:	c3                   	ret    

00801a5e <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801a5e:	55                   	push   %ebp
  801a5f:	89 e5                	mov    %esp,%ebp
  801a61:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801a64:	ff 75 08             	pushl  0x8(%ebp)
  801a67:	e8 c4 f9 ff ff       	call   801430 <strlen>
  801a6c:	83 c4 04             	add    $0x4,%esp
  801a6f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801a72:	ff 75 0c             	pushl  0xc(%ebp)
  801a75:	e8 b6 f9 ff ff       	call   801430 <strlen>
  801a7a:	83 c4 04             	add    $0x4,%esp
  801a7d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801a80:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801a87:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a8e:	eb 17                	jmp    801aa7 <strcconcat+0x49>
		final[s] = str1[s] ;
  801a90:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a93:	8b 45 10             	mov    0x10(%ebp),%eax
  801a96:	01 c2                	add    %eax,%edx
  801a98:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801a9b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a9e:	01 c8                	add    %ecx,%eax
  801aa0:	8a 00                	mov    (%eax),%al
  801aa2:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801aa4:	ff 45 fc             	incl   -0x4(%ebp)
  801aa7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801aaa:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801aad:	7c e1                	jl     801a90 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801aaf:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801ab6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801abd:	eb 1f                	jmp    801ade <strcconcat+0x80>
		final[s++] = str2[i] ;
  801abf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ac2:	8d 50 01             	lea    0x1(%eax),%edx
  801ac5:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801ac8:	89 c2                	mov    %eax,%edx
  801aca:	8b 45 10             	mov    0x10(%ebp),%eax
  801acd:	01 c2                	add    %eax,%edx
  801acf:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801ad2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ad5:	01 c8                	add    %ecx,%eax
  801ad7:	8a 00                	mov    (%eax),%al
  801ad9:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801adb:	ff 45 f8             	incl   -0x8(%ebp)
  801ade:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ae1:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801ae4:	7c d9                	jl     801abf <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801ae6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ae9:	8b 45 10             	mov    0x10(%ebp),%eax
  801aec:	01 d0                	add    %edx,%eax
  801aee:	c6 00 00             	movb   $0x0,(%eax)
}
  801af1:	90                   	nop
  801af2:	c9                   	leave  
  801af3:	c3                   	ret    

00801af4 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801af4:	55                   	push   %ebp
  801af5:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801af7:	8b 45 14             	mov    0x14(%ebp),%eax
  801afa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801b00:	8b 45 14             	mov    0x14(%ebp),%eax
  801b03:	8b 00                	mov    (%eax),%eax
  801b05:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b0c:	8b 45 10             	mov    0x10(%ebp),%eax
  801b0f:	01 d0                	add    %edx,%eax
  801b11:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b17:	eb 0c                	jmp    801b25 <strsplit+0x31>
			*string++ = 0;
  801b19:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1c:	8d 50 01             	lea    0x1(%eax),%edx
  801b1f:	89 55 08             	mov    %edx,0x8(%ebp)
  801b22:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801b25:	8b 45 08             	mov    0x8(%ebp),%eax
  801b28:	8a 00                	mov    (%eax),%al
  801b2a:	84 c0                	test   %al,%al
  801b2c:	74 18                	je     801b46 <strsplit+0x52>
  801b2e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b31:	8a 00                	mov    (%eax),%al
  801b33:	0f be c0             	movsbl %al,%eax
  801b36:	50                   	push   %eax
  801b37:	ff 75 0c             	pushl  0xc(%ebp)
  801b3a:	e8 83 fa ff ff       	call   8015c2 <strchr>
  801b3f:	83 c4 08             	add    $0x8,%esp
  801b42:	85 c0                	test   %eax,%eax
  801b44:	75 d3                	jne    801b19 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801b46:	8b 45 08             	mov    0x8(%ebp),%eax
  801b49:	8a 00                	mov    (%eax),%al
  801b4b:	84 c0                	test   %al,%al
  801b4d:	74 5a                	je     801ba9 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801b4f:	8b 45 14             	mov    0x14(%ebp),%eax
  801b52:	8b 00                	mov    (%eax),%eax
  801b54:	83 f8 0f             	cmp    $0xf,%eax
  801b57:	75 07                	jne    801b60 <strsplit+0x6c>
		{
			return 0;
  801b59:	b8 00 00 00 00       	mov    $0x0,%eax
  801b5e:	eb 66                	jmp    801bc6 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801b60:	8b 45 14             	mov    0x14(%ebp),%eax
  801b63:	8b 00                	mov    (%eax),%eax
  801b65:	8d 48 01             	lea    0x1(%eax),%ecx
  801b68:	8b 55 14             	mov    0x14(%ebp),%edx
  801b6b:	89 0a                	mov    %ecx,(%edx)
  801b6d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b74:	8b 45 10             	mov    0x10(%ebp),%eax
  801b77:	01 c2                	add    %eax,%edx
  801b79:	8b 45 08             	mov    0x8(%ebp),%eax
  801b7c:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b7e:	eb 03                	jmp    801b83 <strsplit+0x8f>
			string++;
  801b80:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801b83:	8b 45 08             	mov    0x8(%ebp),%eax
  801b86:	8a 00                	mov    (%eax),%al
  801b88:	84 c0                	test   %al,%al
  801b8a:	74 8b                	je     801b17 <strsplit+0x23>
  801b8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b8f:	8a 00                	mov    (%eax),%al
  801b91:	0f be c0             	movsbl %al,%eax
  801b94:	50                   	push   %eax
  801b95:	ff 75 0c             	pushl  0xc(%ebp)
  801b98:	e8 25 fa ff ff       	call   8015c2 <strchr>
  801b9d:	83 c4 08             	add    $0x8,%esp
  801ba0:	85 c0                	test   %eax,%eax
  801ba2:	74 dc                	je     801b80 <strsplit+0x8c>
			string++;
	}
  801ba4:	e9 6e ff ff ff       	jmp    801b17 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801ba9:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801baa:	8b 45 14             	mov    0x14(%ebp),%eax
  801bad:	8b 00                	mov    (%eax),%eax
  801baf:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801bb6:	8b 45 10             	mov    0x10(%ebp),%eax
  801bb9:	01 d0                	add    %edx,%eax
  801bbb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801bc1:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801bc6:	c9                   	leave  
  801bc7:	c3                   	ret    

00801bc8 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801bc8:	55                   	push   %ebp
  801bc9:	89 e5                	mov    %esp,%ebp
  801bcb:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801bce:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801bd4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801bdb:	eb 4a                	jmp    801c27 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801bdd:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801be0:	8b 45 08             	mov    0x8(%ebp),%eax
  801be3:	01 c2                	add    %eax,%edx
  801be5:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801be8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801beb:	01 c8                	add    %ecx,%eax
  801bed:	8a 00                	mov    (%eax),%al
  801bef:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801bf1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801bf4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf7:	01 d0                	add    %edx,%eax
  801bf9:	8a 00                	mov    (%eax),%al
  801bfb:	3c 40                	cmp    $0x40,%al
  801bfd:	7e 25                	jle    801c24 <str2lower+0x5c>
  801bff:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c02:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c05:	01 d0                	add    %edx,%eax
  801c07:	8a 00                	mov    (%eax),%al
  801c09:	3c 5a                	cmp    $0x5a,%al
  801c0b:	7f 17                	jg     801c24 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801c0d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c10:	8b 45 08             	mov    0x8(%ebp),%eax
  801c13:	01 d0                	add    %edx,%eax
  801c15:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c18:	8b 55 08             	mov    0x8(%ebp),%edx
  801c1b:	01 ca                	add    %ecx,%edx
  801c1d:	8a 12                	mov    (%edx),%dl
  801c1f:	83 c2 20             	add    $0x20,%edx
  801c22:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801c24:	ff 45 fc             	incl   -0x4(%ebp)
  801c27:	ff 75 0c             	pushl  0xc(%ebp)
  801c2a:	e8 01 f8 ff ff       	call   801430 <strlen>
  801c2f:	83 c4 04             	add    $0x4,%esp
  801c32:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801c35:	7f a6                	jg     801bdd <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801c37:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c3a:	c9                   	leave  
  801c3b:	c3                   	ret    

00801c3c <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801c3c:	55                   	push   %ebp
  801c3d:	89 e5                	mov    %esp,%ebp
  801c3f:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801c42:	a1 10 50 80 00       	mov    0x805010,%eax
  801c47:	85 c0                	test   %eax,%eax
  801c49:	74 2d                	je     801c78 <uheap_init+0x3c>
	{
		buddy_init();
  801c4b:	e8 38 0d 00 00       	call   802988 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801c50:	e8 e2 0b 00 00       	call   802837 <sys_get_uheap_strategy>
  801c55:	a3 48 50 80 00       	mov    %eax,0x805048
		uheapPageAllocStart = USER_HEAP_START;
  801c5a:	c7 05 20 51 80 00 00 	movl   $0x80000000,0x805120
  801c61:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801c64:	c7 05 4c 50 80 00 00 	movl   $0x80000000,0x80504c
  801c6b:	00 00 80 
		__firstTimeFlag = 0;
  801c6e:	c7 05 10 50 80 00 00 	movl   $0x0,0x805010
  801c75:	00 00 00 
	}
}
  801c78:	90                   	nop
  801c79:	c9                   	leave  
  801c7a:	c3                   	ret    

00801c7b <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801c7b:	55                   	push   %ebp
  801c7c:	89 e5                	mov    %esp,%ebp
  801c7e:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801c81:	8b 45 08             	mov    0x8(%ebp),%eax
  801c84:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801c87:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c8a:	05 00 00 00 80       	add    $0x80000000,%eax
  801c8f:	c1 e8 0c             	shr    $0xc,%eax
  801c92:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801c95:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c98:	c9                   	leave  
  801c99:	c3                   	ret    

00801c9a <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801c9a:	55                   	push   %ebp
  801c9b:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801c9d:	8b 45 08             	mov    0x8(%ebp),%eax
  801ca0:	05 00 00 08 00       	add    $0x80000,%eax
  801ca5:	c1 e0 0c             	shl    $0xc,%eax
}
  801ca8:	5d                   	pop    %ebp
  801ca9:	c3                   	ret    

00801caa <uremgap>:

void uremgap(uint32 curgap)
{
  801caa:	55                   	push   %ebp
  801cab:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801cad:	8b 45 08             	mov    0x8(%ebp),%eax
  801cb0:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801cb7:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cbc:	74 1d                	je     801cdb <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801cbe:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc1:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801cc8:	8b 55 08             	mov    0x8(%ebp),%edx
  801ccb:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801cd2:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801cd9:	eb 0f                	jmp    801cea <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801cdb:	8b 45 08             	mov    0x8(%ebp),%eax
  801cde:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801ce5:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801cea:	8b 45 08             	mov    0x8(%ebp),%eax
  801ced:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801cf4:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cf9:	74 1d                	je     801d18 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801cfb:	8b 45 08             	mov    0x8(%ebp),%eax
  801cfe:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801d05:	8b 55 08             	mov    0x8(%ebp),%edx
  801d08:	8b 14 95 60 51 88 00 	mov    0x885160(,%edx,4),%edx
  801d0f:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
  801d16:	eb 0f                	jmp    801d27 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801d18:	8b 45 08             	mov    0x8(%ebp),%eax
  801d1b:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801d22:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801d27:	8b 45 08             	mov    0x8(%ebp),%eax
  801d2a:	c7 04 85 60 51 88 00 	movl   $0xa0000000,0x885160(,%eax,4)
  801d31:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801d35:	8b 45 08             	mov    0x8(%ebp),%eax
  801d38:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801d3f:	00 00 00 a0 
}
  801d43:	90                   	nop
  801d44:	5d                   	pop    %ebp
  801d45:	c3                   	ret    

00801d46 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801d46:	55                   	push   %ebp
  801d47:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801d49:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d4c:	8b 55 08             	mov    0x8(%ebp),%edx
  801d4f:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)

    if (idxafter == UMAXXING)
  801d56:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801d5d:	75 1a                	jne    801d79 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801d5f:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801d65:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d68:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        UFirstGap = curgap;
  801d6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d72:	a3 08 50 80 00       	mov    %eax,0x805008
  801d77:	eb 21                	jmp    801d9a <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801d79:	8b 45 08             	mov    0x8(%ebp),%eax
  801d7c:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801d83:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d86:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        unext[idxafter] = curgap;
  801d8d:	8b 45 08             	mov    0x8(%ebp),%eax
  801d90:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d93:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801d9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d9d:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801da4:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801da9:	74 16                	je     801dc1 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801dab:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dae:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801db5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801db8:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    else
        ULastGap = curgap;
}
  801dbf:	eb 08                	jmp    801dc9 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801dc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dc4:	a3 0c 50 80 00       	mov    %eax,0x80500c
}
  801dc9:	90                   	nop
  801dca:	5d                   	pop    %ebp
  801dcb:	c3                   	ret    

00801dcc <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801dcc:	55                   	push   %ebp
  801dcd:	89 e5                	mov    %esp,%ebp
  801dcf:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801dd2:	83 ec 0c             	sub    $0xc,%esp
  801dd5:	68 00 10 00 00       	push   $0x1000
  801dda:	e8 6a 00 00 00       	call   801e49 <malloc>
  801ddf:	83 c4 10             	add    $0x10,%esp
  801de2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801de5:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801de9:	75 07                	jne    801df2 <create_buddy_space+0x26>
  801deb:	b8 00 00 00 00       	mov    $0x0,%eax
  801df0:	eb 22                	jmp    801e14 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801df2:	83 ec 0c             	sub    $0xc,%esp
  801df5:	ff 75 f4             	pushl  -0xc(%ebp)
  801df8:	e8 7e fe ff ff       	call   801c7b <ugetindex>
  801dfd:	83 c4 10             	add    $0x10,%esp
  801e00:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801e03:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e06:	c7 04 85 a0 51 98 00 	movl   $0x1,0x9851a0(,%eax,4)
  801e0d:	01 00 00 00 
	return va;
  801e11:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801e14:	c9                   	leave  
  801e15:	c3                   	ret    

00801e16 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801e16:	55                   	push   %ebp
  801e17:	89 e5                	mov    %esp,%ebp
  801e19:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801e1c:	ff 75 08             	pushl  0x8(%ebp)
  801e1f:	e8 57 fe ff ff       	call   801c7b <ugetindex>
  801e24:	83 c4 04             	add    $0x4,%esp
  801e27:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801e2a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e2d:	c7 04 85 a0 51 98 00 	movl   $0x0,0x9851a0(,%eax,4)
  801e34:	00 00 00 00 
	free(va);
  801e38:	83 ec 0c             	sub    $0xc,%esp
  801e3b:	ff 75 08             	pushl  0x8(%ebp)
  801e3e:	e8 4c 02 00 00       	call   80208f <free>
  801e43:	83 c4 10             	add    $0x10,%esp
}
  801e46:	90                   	nop
  801e47:	c9                   	leave  
  801e48:	c3                   	ret    

00801e49 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801e49:	55                   	push   %ebp
  801e4a:	89 e5                	mov    %esp,%ebp
  801e4c:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e4f:	e8 e8 fd ff ff       	call   801c3c <uheap_init>
	if (size == 0) return NULL ;
  801e54:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e58:	75 0a                	jne    801e64 <malloc+0x1b>
  801e5a:	b8 00 00 00 00       	mov    $0x0,%eax
  801e5f:	e9 29 02 00 00       	jmp    80208d <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801e64:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801e6b:	77 13                	ja     801e80 <malloc+0x37>
  801e6d:	83 ec 0c             	sub    $0xc,%esp
  801e70:	ff 75 08             	pushl  0x8(%ebp)
  801e73:	e8 ca 0b 00 00       	call   802a42 <alloc_block>
  801e78:	83 c4 10             	add    $0x10,%esp
  801e7b:	e9 0d 02 00 00       	jmp    80208d <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801e80:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801e87:	76 0a                	jbe    801e93 <malloc+0x4a>
  801e89:	b8 00 00 00 00       	mov    $0x0,%eax
  801e8e:	e9 fa 01 00 00       	jmp    80208d <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801e93:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801e9a:	8b 55 08             	mov    0x8(%ebp),%edx
  801e9d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ea0:	01 d0                	add    %edx,%eax
  801ea2:	48                   	dec    %eax
  801ea3:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801ea6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ea9:	ba 00 00 00 00       	mov    $0x0,%edx
  801eae:	f7 75 ec             	divl   -0x14(%ebp)
  801eb1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801eb4:	29 d0                	sub    %edx,%eax
  801eb6:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801eb9:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801ec0:	a1 08 50 80 00       	mov    0x805008,%eax
  801ec5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ec8:	eb 4b                	jmp    801f15 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801eca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ecd:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801ed4:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ed7:	75 08                	jne    801ee1 <malloc+0x98>
			mx = cur;
  801ed9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801edc:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801edf:	eb 3d                	jmp    801f1e <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801ee1:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801ee8:	74 18                	je     801f02 <malloc+0xb9>
  801eea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eed:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  801ef4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ef7:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801efe:	39 c2                	cmp    %eax,%edx
  801f00:	73 06                	jae    801f08 <malloc+0xbf>
  801f02:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f05:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801f08:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f0b:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f12:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801f15:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801f1c:	75 ac                	jne    801eca <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801f1e:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f25:	0f 84 a3 00 00 00    	je     801fce <malloc+0x185>
  801f2b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f2e:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801f35:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f38:	0f 86 90 00 00 00    	jbe    801fce <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801f3e:	83 ec 0c             	sub    $0xc,%esp
  801f41:	ff 75 f0             	pushl  -0x10(%ebp)
  801f44:	e8 51 fd ff ff       	call   801c9a <ugetaddr>
  801f49:	83 c4 10             	add    $0x10,%esp
  801f4c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801f4f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f52:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801f59:	2b 45 08             	sub    0x8(%ebp),%eax
  801f5c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801f5f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f62:	c1 e8 0c             	shr    $0xc,%eax
  801f65:	89 c2                	mov    %eax,%edx
  801f67:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f6a:	01 d0                	add    %edx,%eax
  801f6c:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801f6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f72:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f79:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801f7c:	83 ec 0c             	sub    $0xc,%esp
  801f7f:	ff 75 f0             	pushl  -0x10(%ebp)
  801f82:	e8 23 fd ff ff       	call   801caa <uremgap>
  801f87:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f8a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f8d:	8b 55 08             	mov    0x8(%ebp),%edx
  801f90:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		usz[newadd] = newsz;
  801f97:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f9a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801f9d:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uaddgap(prv, newadd);
  801fa4:	83 ec 08             	sub    $0x8,%esp
  801fa7:	ff 75 dc             	pushl  -0x24(%ebp)
  801faa:	ff 75 d8             	pushl  -0x28(%ebp)
  801fad:	e8 94 fd ff ff       	call   801d46 <uaddgap>
  801fb2:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801fb5:	83 ec 08             	sub    $0x8,%esp
  801fb8:	ff 75 08             	pushl  0x8(%ebp)
  801fbb:	ff 75 e4             	pushl  -0x1c(%ebp)
  801fbe:	e8 a9 09 00 00       	call   80296c <sys_allocate_user_mem>
  801fc3:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fc6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801fc9:	e9 bf 00 00 00       	jmp    80208d <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801fce:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801fd5:	74 51                	je     802028 <malloc+0x1df>
  801fd7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fda:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801fe1:	3b 45 08             	cmp    0x8(%ebp),%eax
  801fe4:	75 42                	jne    802028 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801fe6:	83 ec 0c             	sub    $0xc,%esp
  801fe9:	ff 75 f0             	pushl  -0x10(%ebp)
  801fec:	e8 a9 fc ff ff       	call   801c9a <ugetaddr>
  801ff1:	83 c4 10             	add    $0x10,%esp
  801ff4:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801ff7:	83 ec 0c             	sub    $0xc,%esp
  801ffa:	ff 75 f0             	pushl  -0x10(%ebp)
  801ffd:	e8 a8 fc ff ff       	call   801caa <uremgap>
  802002:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  802005:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802008:	8b 55 08             	mov    0x8(%ebp),%edx
  80200b:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  802012:	83 ec 08             	sub    $0x8,%esp
  802015:	ff 75 08             	pushl  0x8(%ebp)
  802018:	ff 75 d4             	pushl  -0x2c(%ebp)
  80201b:	e8 4c 09 00 00       	call   80296c <sys_allocate_user_mem>
  802020:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802023:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802026:	eb 65                	jmp    80208d <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  802028:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80202d:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802032:	29 c2                	sub    %eax,%edx
  802034:	89 d0                	mov    %edx,%eax
  802036:	3b 45 08             	cmp    0x8(%ebp),%eax
  802039:	73 07                	jae    802042 <malloc+0x1f9>
  80203b:	b8 00 00 00 00       	mov    $0x0,%eax
  802040:	eb 4b                	jmp    80208d <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  802042:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802047:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80204a:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80204d:	83 ec 0c             	sub    $0xc,%esp
  802050:	50                   	push   %eax
  802051:	e8 25 fc ff ff       	call   801c7b <ugetindex>
  802056:	83 c4 10             	add    $0x10,%esp
  802059:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80205c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80205f:	8b 55 08             	mov    0x8(%ebp),%edx
  802062:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uheapPageAllocBreak += size;
  802069:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  80206f:	8b 45 08             	mov    0x8(%ebp),%eax
  802072:	01 d0                	add    %edx,%eax
  802074:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  802079:	83 ec 08             	sub    $0x8,%esp
  80207c:	ff 75 08             	pushl  0x8(%ebp)
  80207f:	ff 75 d0             	pushl  -0x30(%ebp)
  802082:	e8 e5 08 00 00       	call   80296c <sys_allocate_user_mem>
  802087:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80208a:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  80208d:	c9                   	leave  
  80208e:	c3                   	ret    

0080208f <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80208f:	55                   	push   %ebp
  802090:	89 e5                	mov    %esp,%ebp
  802092:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  802095:	8b 45 08             	mov    0x8(%ebp),%eax
  802098:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80209b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80209e:	85 c0                	test   %eax,%eax
  8020a0:	0f 89 fd 01 00 00    	jns    8022a3 <free+0x214>
  8020a6:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8020ab:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8020ae:	0f 83 ef 01 00 00    	jae    8022a3 <free+0x214>
  8020b4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8020b8:	0f 84 e5 01 00 00    	je     8022a3 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8020be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020c1:	50                   	push   %eax
  8020c2:	e8 b4 fb ff ff       	call   801c7b <ugetindex>
  8020c7:	83 c4 04             	add    $0x4,%esp
  8020ca:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8020cd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020d0:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8020d7:	85 c0                	test   %eax,%eax
  8020d9:	74 13                	je     8020ee <free+0x5f>
		free_block(virtual_address);
  8020db:	83 ec 0c             	sub    $0xc,%esp
  8020de:	ff 75 08             	pushl  0x8(%ebp)
  8020e1:	e8 12 0e 00 00       	call   802ef8 <free_block>
  8020e6:	83 c4 10             	add    $0x10,%esp
		return;
  8020e9:	e9 b9 01 00 00       	jmp    8022a7 <free+0x218>
	}
	uint32 size = usz[index];
  8020ee:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020f1:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8020f8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8020fb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020fe:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802101:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802108:	a1 08 50 80 00       	mov    0x805008,%eax
  80210d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802110:	eb 1b                	jmp    80212d <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802112:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802115:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802118:	73 1e                	jae    802138 <free+0xa9>
  80211a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80211d:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802120:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802123:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80212a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80212d:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802134:	75 dc                	jne    802112 <free+0x83>
  802136:	eb 01                	jmp    802139 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802138:	90                   	nop
	}
	uaddgap(insertidx, cur);
  802139:	83 ec 08             	sub    $0x8,%esp
  80213c:	ff 75 e0             	pushl  -0x20(%ebp)
  80213f:	ff 75 f0             	pushl  -0x10(%ebp)
  802142:	e8 ff fb ff ff       	call   801d46 <uaddgap>
  802147:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80214a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80214d:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802154:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802157:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80215a:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802161:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802164:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80216b:	74 55                	je     8021c2 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80216d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802170:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802177:	c1 e8 0c             	shr    $0xc,%eax
  80217a:	89 c2                	mov    %eax,%edx
  80217c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80217f:	01 d0                	add    %edx,%eax
  802181:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802184:	75 3c                	jne    8021c2 <free+0x133>
			usz[cur] += usz[nxt];
  802186:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802189:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  802190:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802193:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80219a:	01 c2                	add    %eax,%edx
  80219c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80219f:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[nxt] = 0;
  8021a6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021a9:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8021b0:	00 00 00 00 
			uremgap(nxt);
  8021b4:	83 ec 0c             	sub    $0xc,%esp
  8021b7:	ff 75 dc             	pushl  -0x24(%ebp)
  8021ba:	e8 eb fa ff ff       	call   801caa <uremgap>
  8021bf:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8021c2:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8021c9:	74 5b                	je     802226 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8021cb:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021ce:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8021d5:	c1 e8 0c             	shr    $0xc,%eax
  8021d8:	89 c2                	mov    %eax,%edx
  8021da:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021dd:	01 d0                	add    %edx,%eax
  8021df:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8021e2:	75 42                	jne    802226 <free+0x197>
			usz[prv] += usz[cur];
  8021e4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021e7:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  8021ee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021f1:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8021f8:	01 c2                	add    %eax,%edx
  8021fa:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021fd:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[cur] = 0;
  802204:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802207:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  80220e:	00 00 00 00 
			uremgap(cur);
  802212:	83 ec 0c             	sub    $0xc,%esp
  802215:	ff 75 e0             	pushl  -0x20(%ebp)
  802218:	e8 8d fa ff ff       	call   801caa <uremgap>
  80221d:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802220:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802223:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802226:	83 ec 08             	sub    $0x8,%esp
  802229:	ff 75 e4             	pushl  -0x1c(%ebp)
  80222c:	ff 75 ec             	pushl  -0x14(%ebp)
  80222f:	e8 1c 07 00 00       	call   802950 <sys_free_user_mem>
  802234:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802237:	eb 5c                	jmp    802295 <free+0x206>
		uint32 tmp = ULastGap;
  802239:	a1 0c 50 80 00       	mov    0x80500c,%eax
  80223e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802241:	83 ec 0c             	sub    $0xc,%esp
  802244:	ff 75 d4             	pushl  -0x2c(%ebp)
  802247:	e8 4e fa ff ff       	call   801c9a <ugetaddr>
  80224c:	83 c4 10             	add    $0x10,%esp
  80224f:	89 c2                	mov    %eax,%edx
  802251:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802254:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  80225b:	01 c2                	add    %eax,%edx
  80225d:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802262:	39 c2                	cmp    %eax,%edx
  802264:	75 40                	jne    8022a6 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802266:	83 ec 0c             	sub    $0xc,%esp
  802269:	ff 75 d4             	pushl  -0x2c(%ebp)
  80226c:	e8 29 fa ff ff       	call   801c9a <ugetaddr>
  802271:	83 c4 10             	add    $0x10,%esp
  802274:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  802279:	83 ec 0c             	sub    $0xc,%esp
  80227c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80227f:	e8 26 fa ff ff       	call   801caa <uremgap>
  802284:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802287:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80228a:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  802291:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802295:	a1 0c 50 80 00       	mov    0x80500c,%eax
  80229a:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80229f:	75 98                	jne    802239 <free+0x1aa>
  8022a1:	eb 04                	jmp    8022a7 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8022a3:	90                   	nop
  8022a4:	eb 01                	jmp    8022a7 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8022a6:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8022a7:	c9                   	leave  
  8022a8:	c3                   	ret    

008022a9 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8022a9:	55                   	push   %ebp
  8022aa:	89 e5                	mov    %esp,%ebp
  8022ac:	83 ec 38             	sub    $0x38,%esp
  8022af:	8b 45 10             	mov    0x10(%ebp),%eax
  8022b2:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022b5:	e8 82 f9 ff ff       	call   801c3c <uheap_init>
	if (size == 0) return NULL ;
  8022ba:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022be:	75 0a                	jne    8022ca <smalloc+0x21>
  8022c0:	b8 00 00 00 00       	mov    $0x0,%eax
  8022c5:	e9 87 00 00 00       	jmp    802351 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8022ca:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8022d1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022d7:	01 d0                	add    %edx,%eax
  8022d9:	48                   	dec    %eax
  8022da:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8022dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022e0:	ba 00 00 00 00       	mov    $0x0,%edx
  8022e5:	f7 75 f4             	divl   -0xc(%ebp)
  8022e8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022eb:	29 d0                	sub    %edx,%eax
  8022ed:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8022f0:	83 ec 0c             	sub    $0xc,%esp
  8022f3:	ff 75 ec             	pushl  -0x14(%ebp)
  8022f6:	e8 4e fb ff ff       	call   801e49 <malloc>
  8022fb:	83 c4 10             	add    $0x10,%esp
  8022fe:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802301:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802305:	75 07                	jne    80230e <smalloc+0x65>
  802307:	b8 00 00 00 00       	mov    $0x0,%eax
  80230c:	eb 43                	jmp    802351 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  80230e:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802312:	ff 75 e8             	pushl  -0x18(%ebp)
  802315:	50                   	push   %eax
  802316:	ff 75 0c             	pushl  0xc(%ebp)
  802319:	ff 75 08             	pushl  0x8(%ebp)
  80231c:	e8 eb 02 00 00       	call   80260c <sys_create_shared_object>
  802321:	83 c4 10             	add    $0x10,%esp
  802324:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  802327:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  80232b:	74 0c                	je     802339 <smalloc+0x90>
  80232d:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  802331:	74 06                	je     802339 <smalloc+0x90>
  802333:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  802337:	75 15                	jne    80234e <smalloc+0xa5>
		free(va);
  802339:	83 ec 0c             	sub    $0xc,%esp
  80233c:	ff 75 e8             	pushl  -0x18(%ebp)
  80233f:	e8 4b fd ff ff       	call   80208f <free>
  802344:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802347:	b8 00 00 00 00       	mov    $0x0,%eax
  80234c:	eb 03                	jmp    802351 <smalloc+0xa8>
	}
	return va;
  80234e:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802351:	c9                   	leave  
  802352:	c3                   	ret    

00802353 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802353:	55                   	push   %ebp
  802354:	89 e5                	mov    %esp,%ebp
  802356:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802359:	e8 de f8 ff ff       	call   801c3c <uheap_init>
	//==============================================================
	int size = 0;
  80235e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802365:	8b 45 08             	mov    0x8(%ebp),%eax
  802368:	83 ec 04             	sub    $0x4,%esp
  80236b:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80236e:	52                   	push   %edx
  80236f:	ff 75 0c             	pushl  0xc(%ebp)
  802372:	50                   	push   %eax
  802373:	e8 be 02 00 00       	call   802636 <sys_get_share_info>
  802378:	83 c4 10             	add    $0x10,%esp
  80237b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  80237e:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  802382:	75 07                	jne    80238b <sget+0x38>
  802384:	b8 00 00 00 00       	mov    $0x0,%eax
  802389:	eb 6b                	jmp    8023f6 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80238b:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802392:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802395:	89 c2                	mov    %eax,%edx
  802397:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80239a:	01 d0                	add    %edx,%eax
  80239c:	48                   	dec    %eax
  80239d:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8023a0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023a3:	ba 00 00 00 00       	mov    $0x0,%edx
  8023a8:	f7 75 f0             	divl   -0x10(%ebp)
  8023ab:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023ae:	29 d0                	sub    %edx,%eax
  8023b0:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8023b3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023b6:	83 ec 0c             	sub    $0xc,%esp
  8023b9:	50                   	push   %eax
  8023ba:	e8 8a fa ff ff       	call   801e49 <malloc>
  8023bf:	83 c4 10             	add    $0x10,%esp
  8023c2:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8023c5:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8023c9:	75 07                	jne    8023d2 <sget+0x7f>
  8023cb:	b8 00 00 00 00       	mov    $0x0,%eax
  8023d0:	eb 24                	jmp    8023f6 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8023d2:	83 ec 08             	sub    $0x8,%esp
  8023d5:	ff 75 e8             	pushl  -0x18(%ebp)
  8023d8:	ff 75 f4             	pushl  -0xc(%ebp)
  8023db:	e8 74 02 00 00       	call   802654 <sys_get_shared_object>
  8023e0:	83 c4 10             	add    $0x10,%esp
  8023e3:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8023e6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8023ea:	75 05                	jne    8023f1 <sget+0x9e>
  8023ec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8023ef:	eb 05                	jmp    8023f6 <sget+0xa3>
	else return NULL;
  8023f1:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8023f6:	c9                   	leave  
  8023f7:	c3                   	ret    

008023f8 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8023f8:	55                   	push   %ebp
  8023f9:	89 e5                	mov    %esp,%ebp
  8023fb:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8023fe:	83 ec 04             	sub    $0x4,%esp
  802401:	68 1c 40 80 00       	push   $0x80401c
  802406:	68 0f 01 00 00       	push   $0x10f
  80240b:	68 40 40 80 00       	push   $0x804040
  802410:	e8 6c e4 ff ff       	call   800881 <_panic>

00802415 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802415:	55                   	push   %ebp
  802416:	89 e5                	mov    %esp,%ebp
  802418:	57                   	push   %edi
  802419:	56                   	push   %esi
  80241a:	53                   	push   %ebx
  80241b:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80241e:	8b 45 08             	mov    0x8(%ebp),%eax
  802421:	8b 55 0c             	mov    0xc(%ebp),%edx
  802424:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802427:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80242a:	8b 7d 18             	mov    0x18(%ebp),%edi
  80242d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802430:	cd 30                	int    $0x30
  802432:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802435:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802438:	83 c4 10             	add    $0x10,%esp
  80243b:	5b                   	pop    %ebx
  80243c:	5e                   	pop    %esi
  80243d:	5f                   	pop    %edi
  80243e:	5d                   	pop    %ebp
  80243f:	c3                   	ret    

00802440 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802440:	55                   	push   %ebp
  802441:	89 e5                	mov    %esp,%ebp
  802443:	83 ec 04             	sub    $0x4,%esp
  802446:	8b 45 10             	mov    0x10(%ebp),%eax
  802449:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80244c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80244f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802453:	8b 45 08             	mov    0x8(%ebp),%eax
  802456:	6a 00                	push   $0x0
  802458:	51                   	push   %ecx
  802459:	52                   	push   %edx
  80245a:	ff 75 0c             	pushl  0xc(%ebp)
  80245d:	50                   	push   %eax
  80245e:	6a 00                	push   $0x0
  802460:	e8 b0 ff ff ff       	call   802415 <syscall>
  802465:	83 c4 18             	add    $0x18,%esp
}
  802468:	90                   	nop
  802469:	c9                   	leave  
  80246a:	c3                   	ret    

0080246b <sys_cgetc>:

int
sys_cgetc(void)
{
  80246b:	55                   	push   %ebp
  80246c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80246e:	6a 00                	push   $0x0
  802470:	6a 00                	push   $0x0
  802472:	6a 00                	push   $0x0
  802474:	6a 00                	push   $0x0
  802476:	6a 00                	push   $0x0
  802478:	6a 02                	push   $0x2
  80247a:	e8 96 ff ff ff       	call   802415 <syscall>
  80247f:	83 c4 18             	add    $0x18,%esp
}
  802482:	c9                   	leave  
  802483:	c3                   	ret    

00802484 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802484:	55                   	push   %ebp
  802485:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802487:	6a 00                	push   $0x0
  802489:	6a 00                	push   $0x0
  80248b:	6a 00                	push   $0x0
  80248d:	6a 00                	push   $0x0
  80248f:	6a 00                	push   $0x0
  802491:	6a 03                	push   $0x3
  802493:	e8 7d ff ff ff       	call   802415 <syscall>
  802498:	83 c4 18             	add    $0x18,%esp
}
  80249b:	90                   	nop
  80249c:	c9                   	leave  
  80249d:	c3                   	ret    

0080249e <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80249e:	55                   	push   %ebp
  80249f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8024a1:	6a 00                	push   $0x0
  8024a3:	6a 00                	push   $0x0
  8024a5:	6a 00                	push   $0x0
  8024a7:	6a 00                	push   $0x0
  8024a9:	6a 00                	push   $0x0
  8024ab:	6a 04                	push   $0x4
  8024ad:	e8 63 ff ff ff       	call   802415 <syscall>
  8024b2:	83 c4 18             	add    $0x18,%esp
}
  8024b5:	90                   	nop
  8024b6:	c9                   	leave  
  8024b7:	c3                   	ret    

008024b8 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8024b8:	55                   	push   %ebp
  8024b9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8024bb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024be:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c1:	6a 00                	push   $0x0
  8024c3:	6a 00                	push   $0x0
  8024c5:	6a 00                	push   $0x0
  8024c7:	52                   	push   %edx
  8024c8:	50                   	push   %eax
  8024c9:	6a 08                	push   $0x8
  8024cb:	e8 45 ff ff ff       	call   802415 <syscall>
  8024d0:	83 c4 18             	add    $0x18,%esp
}
  8024d3:	c9                   	leave  
  8024d4:	c3                   	ret    

008024d5 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8024d5:	55                   	push   %ebp
  8024d6:	89 e5                	mov    %esp,%ebp
  8024d8:	56                   	push   %esi
  8024d9:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8024da:	8b 75 18             	mov    0x18(%ebp),%esi
  8024dd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8024e0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e9:	56                   	push   %esi
  8024ea:	53                   	push   %ebx
  8024eb:	51                   	push   %ecx
  8024ec:	52                   	push   %edx
  8024ed:	50                   	push   %eax
  8024ee:	6a 09                	push   $0x9
  8024f0:	e8 20 ff ff ff       	call   802415 <syscall>
  8024f5:	83 c4 18             	add    $0x18,%esp
}
  8024f8:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8024fb:	5b                   	pop    %ebx
  8024fc:	5e                   	pop    %esi
  8024fd:	5d                   	pop    %ebp
  8024fe:	c3                   	ret    

008024ff <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8024ff:	55                   	push   %ebp
  802500:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802502:	6a 00                	push   $0x0
  802504:	6a 00                	push   $0x0
  802506:	6a 00                	push   $0x0
  802508:	6a 00                	push   $0x0
  80250a:	ff 75 08             	pushl  0x8(%ebp)
  80250d:	6a 0a                	push   $0xa
  80250f:	e8 01 ff ff ff       	call   802415 <syscall>
  802514:	83 c4 18             	add    $0x18,%esp
}
  802517:	c9                   	leave  
  802518:	c3                   	ret    

00802519 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802519:	55                   	push   %ebp
  80251a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80251c:	6a 00                	push   $0x0
  80251e:	6a 00                	push   $0x0
  802520:	6a 00                	push   $0x0
  802522:	ff 75 0c             	pushl  0xc(%ebp)
  802525:	ff 75 08             	pushl  0x8(%ebp)
  802528:	6a 0b                	push   $0xb
  80252a:	e8 e6 fe ff ff       	call   802415 <syscall>
  80252f:	83 c4 18             	add    $0x18,%esp
}
  802532:	c9                   	leave  
  802533:	c3                   	ret    

00802534 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802534:	55                   	push   %ebp
  802535:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802537:	6a 00                	push   $0x0
  802539:	6a 00                	push   $0x0
  80253b:	6a 00                	push   $0x0
  80253d:	6a 00                	push   $0x0
  80253f:	6a 00                	push   $0x0
  802541:	6a 0c                	push   $0xc
  802543:	e8 cd fe ff ff       	call   802415 <syscall>
  802548:	83 c4 18             	add    $0x18,%esp
}
  80254b:	c9                   	leave  
  80254c:	c3                   	ret    

0080254d <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80254d:	55                   	push   %ebp
  80254e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802550:	6a 00                	push   $0x0
  802552:	6a 00                	push   $0x0
  802554:	6a 00                	push   $0x0
  802556:	6a 00                	push   $0x0
  802558:	6a 00                	push   $0x0
  80255a:	6a 0d                	push   $0xd
  80255c:	e8 b4 fe ff ff       	call   802415 <syscall>
  802561:	83 c4 18             	add    $0x18,%esp
}
  802564:	c9                   	leave  
  802565:	c3                   	ret    

00802566 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802566:	55                   	push   %ebp
  802567:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802569:	6a 00                	push   $0x0
  80256b:	6a 00                	push   $0x0
  80256d:	6a 00                	push   $0x0
  80256f:	6a 00                	push   $0x0
  802571:	6a 00                	push   $0x0
  802573:	6a 0e                	push   $0xe
  802575:	e8 9b fe ff ff       	call   802415 <syscall>
  80257a:	83 c4 18             	add    $0x18,%esp
}
  80257d:	c9                   	leave  
  80257e:	c3                   	ret    

0080257f <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80257f:	55                   	push   %ebp
  802580:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802582:	6a 00                	push   $0x0
  802584:	6a 00                	push   $0x0
  802586:	6a 00                	push   $0x0
  802588:	6a 00                	push   $0x0
  80258a:	6a 00                	push   $0x0
  80258c:	6a 0f                	push   $0xf
  80258e:	e8 82 fe ff ff       	call   802415 <syscall>
  802593:	83 c4 18             	add    $0x18,%esp
}
  802596:	c9                   	leave  
  802597:	c3                   	ret    

00802598 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802598:	55                   	push   %ebp
  802599:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80259b:	6a 00                	push   $0x0
  80259d:	6a 00                	push   $0x0
  80259f:	6a 00                	push   $0x0
  8025a1:	6a 00                	push   $0x0
  8025a3:	ff 75 08             	pushl  0x8(%ebp)
  8025a6:	6a 10                	push   $0x10
  8025a8:	e8 68 fe ff ff       	call   802415 <syscall>
  8025ad:	83 c4 18             	add    $0x18,%esp
}
  8025b0:	c9                   	leave  
  8025b1:	c3                   	ret    

008025b2 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8025b2:	55                   	push   %ebp
  8025b3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8025b5:	6a 00                	push   $0x0
  8025b7:	6a 00                	push   $0x0
  8025b9:	6a 00                	push   $0x0
  8025bb:	6a 00                	push   $0x0
  8025bd:	6a 00                	push   $0x0
  8025bf:	6a 11                	push   $0x11
  8025c1:	e8 4f fe ff ff       	call   802415 <syscall>
  8025c6:	83 c4 18             	add    $0x18,%esp
}
  8025c9:	90                   	nop
  8025ca:	c9                   	leave  
  8025cb:	c3                   	ret    

008025cc <sys_cputc>:

void
sys_cputc(const char c)
{
  8025cc:	55                   	push   %ebp
  8025cd:	89 e5                	mov    %esp,%ebp
  8025cf:	83 ec 04             	sub    $0x4,%esp
  8025d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8025d8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025dc:	6a 00                	push   $0x0
  8025de:	6a 00                	push   $0x0
  8025e0:	6a 00                	push   $0x0
  8025e2:	6a 00                	push   $0x0
  8025e4:	50                   	push   %eax
  8025e5:	6a 01                	push   $0x1
  8025e7:	e8 29 fe ff ff       	call   802415 <syscall>
  8025ec:	83 c4 18             	add    $0x18,%esp
}
  8025ef:	90                   	nop
  8025f0:	c9                   	leave  
  8025f1:	c3                   	ret    

008025f2 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8025f2:	55                   	push   %ebp
  8025f3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8025f5:	6a 00                	push   $0x0
  8025f7:	6a 00                	push   $0x0
  8025f9:	6a 00                	push   $0x0
  8025fb:	6a 00                	push   $0x0
  8025fd:	6a 00                	push   $0x0
  8025ff:	6a 14                	push   $0x14
  802601:	e8 0f fe ff ff       	call   802415 <syscall>
  802606:	83 c4 18             	add    $0x18,%esp
}
  802609:	90                   	nop
  80260a:	c9                   	leave  
  80260b:	c3                   	ret    

0080260c <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80260c:	55                   	push   %ebp
  80260d:	89 e5                	mov    %esp,%ebp
  80260f:	83 ec 04             	sub    $0x4,%esp
  802612:	8b 45 10             	mov    0x10(%ebp),%eax
  802615:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802618:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80261b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80261f:	8b 45 08             	mov    0x8(%ebp),%eax
  802622:	6a 00                	push   $0x0
  802624:	51                   	push   %ecx
  802625:	52                   	push   %edx
  802626:	ff 75 0c             	pushl  0xc(%ebp)
  802629:	50                   	push   %eax
  80262a:	6a 15                	push   $0x15
  80262c:	e8 e4 fd ff ff       	call   802415 <syscall>
  802631:	83 c4 18             	add    $0x18,%esp
}
  802634:	c9                   	leave  
  802635:	c3                   	ret    

00802636 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802636:	55                   	push   %ebp
  802637:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802639:	8b 55 10             	mov    0x10(%ebp),%edx
  80263c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80263f:	6a 00                	push   $0x0
  802641:	6a 00                	push   $0x0
  802643:	52                   	push   %edx
  802644:	50                   	push   %eax
  802645:	ff 75 08             	pushl  0x8(%ebp)
  802648:	6a 16                	push   $0x16
  80264a:	e8 c6 fd ff ff       	call   802415 <syscall>
  80264f:	83 c4 18             	add    $0x18,%esp
}
  802652:	c9                   	leave  
  802653:	c3                   	ret    

00802654 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802654:	55                   	push   %ebp
  802655:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802657:	8b 55 0c             	mov    0xc(%ebp),%edx
  80265a:	8b 45 08             	mov    0x8(%ebp),%eax
  80265d:	6a 00                	push   $0x0
  80265f:	6a 00                	push   $0x0
  802661:	6a 00                	push   $0x0
  802663:	52                   	push   %edx
  802664:	50                   	push   %eax
  802665:	6a 17                	push   $0x17
  802667:	e8 a9 fd ff ff       	call   802415 <syscall>
  80266c:	83 c4 18             	add    $0x18,%esp
}
  80266f:	c9                   	leave  
  802670:	c3                   	ret    

00802671 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802671:	55                   	push   %ebp
  802672:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802674:	8b 55 0c             	mov    0xc(%ebp),%edx
  802677:	8b 45 08             	mov    0x8(%ebp),%eax
  80267a:	6a 00                	push   $0x0
  80267c:	6a 00                	push   $0x0
  80267e:	6a 00                	push   $0x0
  802680:	52                   	push   %edx
  802681:	50                   	push   %eax
  802682:	6a 18                	push   $0x18
  802684:	e8 8c fd ff ff       	call   802415 <syscall>
  802689:	83 c4 18             	add    $0x18,%esp
}
  80268c:	c9                   	leave  
  80268d:	c3                   	ret    

0080268e <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80268e:	55                   	push   %ebp
  80268f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802691:	8b 45 08             	mov    0x8(%ebp),%eax
  802694:	6a 00                	push   $0x0
  802696:	ff 75 14             	pushl  0x14(%ebp)
  802699:	ff 75 10             	pushl  0x10(%ebp)
  80269c:	ff 75 0c             	pushl  0xc(%ebp)
  80269f:	50                   	push   %eax
  8026a0:	6a 19                	push   $0x19
  8026a2:	e8 6e fd ff ff       	call   802415 <syscall>
  8026a7:	83 c4 18             	add    $0x18,%esp
}
  8026aa:	c9                   	leave  
  8026ab:	c3                   	ret    

008026ac <sys_run_env>:

void sys_run_env(int32 envId)
{
  8026ac:	55                   	push   %ebp
  8026ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8026af:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b2:	6a 00                	push   $0x0
  8026b4:	6a 00                	push   $0x0
  8026b6:	6a 00                	push   $0x0
  8026b8:	6a 00                	push   $0x0
  8026ba:	50                   	push   %eax
  8026bb:	6a 1a                	push   $0x1a
  8026bd:	e8 53 fd ff ff       	call   802415 <syscall>
  8026c2:	83 c4 18             	add    $0x18,%esp
}
  8026c5:	90                   	nop
  8026c6:	c9                   	leave  
  8026c7:	c3                   	ret    

008026c8 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8026c8:	55                   	push   %ebp
  8026c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8026cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ce:	6a 00                	push   $0x0
  8026d0:	6a 00                	push   $0x0
  8026d2:	6a 00                	push   $0x0
  8026d4:	6a 00                	push   $0x0
  8026d6:	50                   	push   %eax
  8026d7:	6a 1b                	push   $0x1b
  8026d9:	e8 37 fd ff ff       	call   802415 <syscall>
  8026de:	83 c4 18             	add    $0x18,%esp
}
  8026e1:	c9                   	leave  
  8026e2:	c3                   	ret    

008026e3 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8026e3:	55                   	push   %ebp
  8026e4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8026e6:	6a 00                	push   $0x0
  8026e8:	6a 00                	push   $0x0
  8026ea:	6a 00                	push   $0x0
  8026ec:	6a 00                	push   $0x0
  8026ee:	6a 00                	push   $0x0
  8026f0:	6a 05                	push   $0x5
  8026f2:	e8 1e fd ff ff       	call   802415 <syscall>
  8026f7:	83 c4 18             	add    $0x18,%esp
}
  8026fa:	c9                   	leave  
  8026fb:	c3                   	ret    

008026fc <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8026fc:	55                   	push   %ebp
  8026fd:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8026ff:	6a 00                	push   $0x0
  802701:	6a 00                	push   $0x0
  802703:	6a 00                	push   $0x0
  802705:	6a 00                	push   $0x0
  802707:	6a 00                	push   $0x0
  802709:	6a 06                	push   $0x6
  80270b:	e8 05 fd ff ff       	call   802415 <syscall>
  802710:	83 c4 18             	add    $0x18,%esp
}
  802713:	c9                   	leave  
  802714:	c3                   	ret    

00802715 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802715:	55                   	push   %ebp
  802716:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802718:	6a 00                	push   $0x0
  80271a:	6a 00                	push   $0x0
  80271c:	6a 00                	push   $0x0
  80271e:	6a 00                	push   $0x0
  802720:	6a 00                	push   $0x0
  802722:	6a 07                	push   $0x7
  802724:	e8 ec fc ff ff       	call   802415 <syscall>
  802729:	83 c4 18             	add    $0x18,%esp
}
  80272c:	c9                   	leave  
  80272d:	c3                   	ret    

0080272e <sys_exit_env>:


void sys_exit_env(void)
{
  80272e:	55                   	push   %ebp
  80272f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802731:	6a 00                	push   $0x0
  802733:	6a 00                	push   $0x0
  802735:	6a 00                	push   $0x0
  802737:	6a 00                	push   $0x0
  802739:	6a 00                	push   $0x0
  80273b:	6a 1c                	push   $0x1c
  80273d:	e8 d3 fc ff ff       	call   802415 <syscall>
  802742:	83 c4 18             	add    $0x18,%esp
}
  802745:	90                   	nop
  802746:	c9                   	leave  
  802747:	c3                   	ret    

00802748 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802748:	55                   	push   %ebp
  802749:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80274b:	6a 00                	push   $0x0
  80274d:	6a 00                	push   $0x0
  80274f:	ff 75 10             	pushl  0x10(%ebp)
  802752:	ff 75 0c             	pushl  0xc(%ebp)
  802755:	ff 75 08             	pushl  0x8(%ebp)
  802758:	6a 13                	push   $0x13
  80275a:	e8 b6 fc ff ff       	call   802415 <syscall>
  80275f:	83 c4 18             	add    $0x18,%esp
	return ;
  802762:	90                   	nop
}
  802763:	c9                   	leave  
  802764:	c3                   	ret    

00802765 <sys_rcr2>:
uint32 sys_rcr2()
{
  802765:	55                   	push   %ebp
  802766:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802768:	6a 00                	push   $0x0
  80276a:	6a 00                	push   $0x0
  80276c:	6a 00                	push   $0x0
  80276e:	6a 00                	push   $0x0
  802770:	6a 00                	push   $0x0
  802772:	6a 1e                	push   $0x1e
  802774:	e8 9c fc ff ff       	call   802415 <syscall>
  802779:	83 c4 18             	add    $0x18,%esp
}
  80277c:	c9                   	leave  
  80277d:	c3                   	ret    

0080277e <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80277e:	55                   	push   %ebp
  80277f:	89 e5                	mov    %esp,%ebp
  802781:	83 ec 04             	sub    $0x4,%esp
  802784:	8b 45 08             	mov    0x8(%ebp),%eax
  802787:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80278a:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80278e:	6a 00                	push   $0x0
  802790:	6a 00                	push   $0x0
  802792:	6a 00                	push   $0x0
  802794:	6a 00                	push   $0x0
  802796:	50                   	push   %eax
  802797:	6a 1f                	push   $0x1f
  802799:	e8 77 fc ff ff       	call   802415 <syscall>
  80279e:	83 c4 18             	add    $0x18,%esp
	return ;
  8027a1:	90                   	nop
}
  8027a2:	c9                   	leave  
  8027a3:	c3                   	ret    

008027a4 <rsttst>:
void rsttst()
{
  8027a4:	55                   	push   %ebp
  8027a5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8027a7:	6a 00                	push   $0x0
  8027a9:	6a 00                	push   $0x0
  8027ab:	6a 00                	push   $0x0
  8027ad:	6a 00                	push   $0x0
  8027af:	6a 00                	push   $0x0
  8027b1:	6a 21                	push   $0x21
  8027b3:	e8 5d fc ff ff       	call   802415 <syscall>
  8027b8:	83 c4 18             	add    $0x18,%esp
	return ;
  8027bb:	90                   	nop
}
  8027bc:	c9                   	leave  
  8027bd:	c3                   	ret    

008027be <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8027be:	55                   	push   %ebp
  8027bf:	89 e5                	mov    %esp,%ebp
  8027c1:	83 ec 04             	sub    $0x4,%esp
  8027c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8027c7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8027ca:	8b 55 18             	mov    0x18(%ebp),%edx
  8027cd:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027d1:	52                   	push   %edx
  8027d2:	50                   	push   %eax
  8027d3:	ff 75 10             	pushl  0x10(%ebp)
  8027d6:	ff 75 0c             	pushl  0xc(%ebp)
  8027d9:	ff 75 08             	pushl  0x8(%ebp)
  8027dc:	6a 20                	push   $0x20
  8027de:	e8 32 fc ff ff       	call   802415 <syscall>
  8027e3:	83 c4 18             	add    $0x18,%esp
	return ;
  8027e6:	90                   	nop
}
  8027e7:	c9                   	leave  
  8027e8:	c3                   	ret    

008027e9 <chktst>:
void chktst(uint32 n)
{
  8027e9:	55                   	push   %ebp
  8027ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8027ec:	6a 00                	push   $0x0
  8027ee:	6a 00                	push   $0x0
  8027f0:	6a 00                	push   $0x0
  8027f2:	6a 00                	push   $0x0
  8027f4:	ff 75 08             	pushl  0x8(%ebp)
  8027f7:	6a 22                	push   $0x22
  8027f9:	e8 17 fc ff ff       	call   802415 <syscall>
  8027fe:	83 c4 18             	add    $0x18,%esp
	return ;
  802801:	90                   	nop
}
  802802:	c9                   	leave  
  802803:	c3                   	ret    

00802804 <inctst>:

void inctst()
{
  802804:	55                   	push   %ebp
  802805:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802807:	6a 00                	push   $0x0
  802809:	6a 00                	push   $0x0
  80280b:	6a 00                	push   $0x0
  80280d:	6a 00                	push   $0x0
  80280f:	6a 00                	push   $0x0
  802811:	6a 23                	push   $0x23
  802813:	e8 fd fb ff ff       	call   802415 <syscall>
  802818:	83 c4 18             	add    $0x18,%esp
	return ;
  80281b:	90                   	nop
}
  80281c:	c9                   	leave  
  80281d:	c3                   	ret    

0080281e <gettst>:
uint32 gettst()
{
  80281e:	55                   	push   %ebp
  80281f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802821:	6a 00                	push   $0x0
  802823:	6a 00                	push   $0x0
  802825:	6a 00                	push   $0x0
  802827:	6a 00                	push   $0x0
  802829:	6a 00                	push   $0x0
  80282b:	6a 24                	push   $0x24
  80282d:	e8 e3 fb ff ff       	call   802415 <syscall>
  802832:	83 c4 18             	add    $0x18,%esp
}
  802835:	c9                   	leave  
  802836:	c3                   	ret    

00802837 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802837:	55                   	push   %ebp
  802838:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80283a:	6a 00                	push   $0x0
  80283c:	6a 00                	push   $0x0
  80283e:	6a 00                	push   $0x0
  802840:	6a 00                	push   $0x0
  802842:	6a 00                	push   $0x0
  802844:	6a 25                	push   $0x25
  802846:	e8 ca fb ff ff       	call   802415 <syscall>
  80284b:	83 c4 18             	add    $0x18,%esp
  80284e:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802853:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802858:	c9                   	leave  
  802859:	c3                   	ret    

0080285a <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80285a:	55                   	push   %ebp
  80285b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80285d:	8b 45 08             	mov    0x8(%ebp),%eax
  802860:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802865:	6a 00                	push   $0x0
  802867:	6a 00                	push   $0x0
  802869:	6a 00                	push   $0x0
  80286b:	6a 00                	push   $0x0
  80286d:	ff 75 08             	pushl  0x8(%ebp)
  802870:	6a 26                	push   $0x26
  802872:	e8 9e fb ff ff       	call   802415 <syscall>
  802877:	83 c4 18             	add    $0x18,%esp
	return ;
  80287a:	90                   	nop
}
  80287b:	c9                   	leave  
  80287c:	c3                   	ret    

0080287d <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80287d:	55                   	push   %ebp
  80287e:	89 e5                	mov    %esp,%ebp
  802880:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802881:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802884:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802887:	8b 55 0c             	mov    0xc(%ebp),%edx
  80288a:	8b 45 08             	mov    0x8(%ebp),%eax
  80288d:	6a 00                	push   $0x0
  80288f:	53                   	push   %ebx
  802890:	51                   	push   %ecx
  802891:	52                   	push   %edx
  802892:	50                   	push   %eax
  802893:	6a 27                	push   $0x27
  802895:	e8 7b fb ff ff       	call   802415 <syscall>
  80289a:	83 c4 18             	add    $0x18,%esp
}
  80289d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8028a0:	c9                   	leave  
  8028a1:	c3                   	ret    

008028a2 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8028a2:	55                   	push   %ebp
  8028a3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8028a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ab:	6a 00                	push   $0x0
  8028ad:	6a 00                	push   $0x0
  8028af:	6a 00                	push   $0x0
  8028b1:	52                   	push   %edx
  8028b2:	50                   	push   %eax
  8028b3:	6a 28                	push   $0x28
  8028b5:	e8 5b fb ff ff       	call   802415 <syscall>
  8028ba:	83 c4 18             	add    $0x18,%esp
}
  8028bd:	c9                   	leave  
  8028be:	c3                   	ret    

008028bf <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8028bf:	55                   	push   %ebp
  8028c0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8028c2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8028c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8028cb:	6a 00                	push   $0x0
  8028cd:	51                   	push   %ecx
  8028ce:	ff 75 10             	pushl  0x10(%ebp)
  8028d1:	52                   	push   %edx
  8028d2:	50                   	push   %eax
  8028d3:	6a 29                	push   $0x29
  8028d5:	e8 3b fb ff ff       	call   802415 <syscall>
  8028da:	83 c4 18             	add    $0x18,%esp
}
  8028dd:	c9                   	leave  
  8028de:	c3                   	ret    

008028df <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8028df:	55                   	push   %ebp
  8028e0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8028e2:	6a 00                	push   $0x0
  8028e4:	6a 00                	push   $0x0
  8028e6:	ff 75 10             	pushl  0x10(%ebp)
  8028e9:	ff 75 0c             	pushl  0xc(%ebp)
  8028ec:	ff 75 08             	pushl  0x8(%ebp)
  8028ef:	6a 12                	push   $0x12
  8028f1:	e8 1f fb ff ff       	call   802415 <syscall>
  8028f6:	83 c4 18             	add    $0x18,%esp
	return ;
  8028f9:	90                   	nop
}
  8028fa:	c9                   	leave  
  8028fb:	c3                   	ret    

008028fc <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8028fc:	55                   	push   %ebp
  8028fd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8028ff:	8b 55 0c             	mov    0xc(%ebp),%edx
  802902:	8b 45 08             	mov    0x8(%ebp),%eax
  802905:	6a 00                	push   $0x0
  802907:	6a 00                	push   $0x0
  802909:	6a 00                	push   $0x0
  80290b:	52                   	push   %edx
  80290c:	50                   	push   %eax
  80290d:	6a 2a                	push   $0x2a
  80290f:	e8 01 fb ff ff       	call   802415 <syscall>
  802914:	83 c4 18             	add    $0x18,%esp
	return;
  802917:	90                   	nop
}
  802918:	c9                   	leave  
  802919:	c3                   	ret    

0080291a <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80291a:	55                   	push   %ebp
  80291b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80291d:	6a 00                	push   $0x0
  80291f:	6a 00                	push   $0x0
  802921:	6a 00                	push   $0x0
  802923:	6a 00                	push   $0x0
  802925:	6a 00                	push   $0x0
  802927:	6a 2b                	push   $0x2b
  802929:	e8 e7 fa ff ff       	call   802415 <syscall>
  80292e:	83 c4 18             	add    $0x18,%esp
}
  802931:	c9                   	leave  
  802932:	c3                   	ret    

00802933 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802933:	55                   	push   %ebp
  802934:	89 e5                	mov    %esp,%ebp
  802936:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802939:	83 ec 04             	sub    $0x4,%esp
  80293c:	68 4c 40 80 00       	push   $0x80404c
  802941:	68 0a 01 00 00       	push   $0x10a
  802946:	68 5c 40 80 00       	push   $0x80405c
  80294b:	e8 31 df ff ff       	call   800881 <_panic>

00802950 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802950:	55                   	push   %ebp
  802951:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802953:	6a 00                	push   $0x0
  802955:	6a 00                	push   $0x0
  802957:	6a 00                	push   $0x0
  802959:	ff 75 0c             	pushl  0xc(%ebp)
  80295c:	ff 75 08             	pushl  0x8(%ebp)
  80295f:	6a 33                	push   $0x33
  802961:	e8 af fa ff ff       	call   802415 <syscall>
  802966:	83 c4 18             	add    $0x18,%esp
	return;
  802969:	90                   	nop
}
  80296a:	c9                   	leave  
  80296b:	c3                   	ret    

0080296c <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80296c:	55                   	push   %ebp
  80296d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80296f:	6a 00                	push   $0x0
  802971:	6a 00                	push   $0x0
  802973:	6a 00                	push   $0x0
  802975:	ff 75 0c             	pushl  0xc(%ebp)
  802978:	ff 75 08             	pushl  0x8(%ebp)
  80297b:	6a 34                	push   $0x34
  80297d:	e8 93 fa ff ff       	call   802415 <syscall>
  802982:	83 c4 18             	add    $0x18,%esp
	return ;
  802985:	90                   	nop
}
  802986:	c9                   	leave  
  802987:	c3                   	ret    

00802988 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802988:	55                   	push   %ebp
  802989:	89 e5                	mov    %esp,%ebp
  80298b:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80298e:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802995:	eb 36                	jmp    8029cd <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802997:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80299a:	c1 e0 04             	shl    $0x4,%eax
  80299d:	05 60 50 80 00       	add    $0x805060,%eax
  8029a2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8029a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029ab:	c1 e0 04             	shl    $0x4,%eax
  8029ae:	05 64 50 80 00       	add    $0x805064,%eax
  8029b3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8029b9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029bc:	c1 e0 04             	shl    $0x4,%eax
  8029bf:	05 6c 50 80 00       	add    $0x80506c,%eax
  8029c4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8029ca:	ff 45 fc             	incl   -0x4(%ebp)
  8029cd:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8029d1:	7e c4                	jle    802997 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8029d3:	90                   	nop
  8029d4:	c9                   	leave  
  8029d5:	c3                   	ret    

008029d6 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8029d6:	55                   	push   %ebp
  8029d7:	89 e5                	mov    %esp,%ebp
  8029d9:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029dc:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8029e3:	eb 24                	jmp    802a09 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8029e5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029e8:	c1 e0 04             	shl    $0x4,%eax
  8029eb:	05 6c 50 80 00       	add    $0x80506c,%eax
  8029f0:	8b 00                	mov    (%eax),%eax
  8029f2:	83 ec 04             	sub    $0x4,%esp
  8029f5:	50                   	push   %eax
  8029f6:	ff 75 f4             	pushl  -0xc(%ebp)
  8029f9:	68 6c 40 80 00       	push   $0x80406c
  8029fe:	e8 4c e1 ff ff       	call   800b4f <cprintf>
  802a03:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802a06:	ff 45 f4             	incl   -0xc(%ebp)
  802a09:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802a0d:	7e d6                	jle    8029e5 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802a0f:	90                   	nop
  802a10:	c9                   	leave  
  802a11:	c3                   	ret    

00802a12 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802a12:	55                   	push   %ebp
  802a13:	89 e5                	mov    %esp,%ebp
  802a15:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802a18:	8b 45 08             	mov    0x8(%ebp),%eax
  802a1b:	83 e8 0a             	sub    $0xa,%eax
  802a1e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802a21:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a24:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802a27:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a2a:	8a 00                	mov    (%eax),%al
  802a2c:	0f b6 c0             	movzbl %al,%eax
  802a2f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802a32:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a35:	ba 01 00 00 00       	mov    $0x1,%edx
  802a3a:	88 c1                	mov    %al,%cl
  802a3c:	d3 e2                	shl    %cl,%edx
  802a3e:	89 d0                	mov    %edx,%eax

}
  802a40:	c9                   	leave  
  802a41:	c3                   	ret    

00802a42 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802a42:	55                   	push   %ebp
  802a43:	89 e5                	mov    %esp,%ebp
  802a45:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802a48:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a4c:	75 0a                	jne    802a58 <alloc_block+0x16>
  802a4e:	b8 00 00 00 00       	mov    $0x0,%eax
  802a53:	e9 9e 04 00 00       	jmp    802ef6 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802a58:	8b 45 08             	mov    0x8(%ebp),%eax
  802a5b:	83 c0 0a             	add    $0xa,%eax
  802a5e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a61:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802a68:	eb 1e                	jmp    802a88 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802a6a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a6d:	ba 01 00 00 00       	mov    $0x1,%edx
  802a72:	88 c1                	mov    %al,%cl
  802a74:	d3 e2                	shl    %cl,%edx
  802a76:	89 d0                	mov    %edx,%eax
  802a78:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802a7b:	72 08                	jb     802a85 <alloc_block+0x43>
			level=i;
  802a7d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a80:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802a83:	eb 09                	jmp    802a8e <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a85:	ff 45 f0             	incl   -0x10(%ebp)
  802a88:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a8c:	7e dc                	jle    802a6a <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802a8e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a95:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a98:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802a9b:	eb 23                	jmp    802ac0 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802a9d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802aa0:	c1 e0 04             	shl    $0x4,%eax
  802aa3:	05 6c 50 80 00       	add    $0x80506c,%eax
  802aa8:	8b 00                	mov    (%eax),%eax
  802aaa:	85 c0                	test   %eax,%eax
  802aac:	74 0f                	je     802abd <alloc_block+0x7b>
			found = 1;
  802aae:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802ab5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ab8:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802abb:	eb 09                	jmp    802ac6 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802abd:	ff 45 e4             	incl   -0x1c(%ebp)
  802ac0:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802ac4:	7e d7                	jle    802a9d <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802ac6:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802aca:	0f 85 4e 03 00 00    	jne    802e1e <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802ad0:	e8 f7 f2 ff ff       	call   801dcc <create_buddy_space>
  802ad5:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802ad8:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802adc:	75 0a                	jne    802ae8 <alloc_block+0xa6>
  802ade:	b8 00 00 00 00       	mov    $0x0,%eax
  802ae3:	e9 0e 04 00 00       	jmp    802ef6 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802ae8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802aeb:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802aee:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802af1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802af4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802af7:	05 00 08 00 00       	add    $0x800,%eax
  802afc:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802aff:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802b02:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802b05:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b08:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802b0c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b0f:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802b12:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b15:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802b19:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b1c:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802b1f:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802b23:	75 14                	jne    802b39 <alloc_block+0xf7>
  802b25:	83 ec 04             	sub    $0x4,%esp
  802b28:	68 7c 40 80 00       	push   $0x80407c
  802b2d:	6a 5a                	push   $0x5a
  802b2f:	68 9f 40 80 00       	push   $0x80409f
  802b34:	e8 48 dd ff ff       	call   800881 <_panic>
  802b39:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802b3f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b42:	89 50 02             	mov    %edx,0x2(%eax)
  802b45:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b48:	8b 40 02             	mov    0x2(%eax),%eax
  802b4b:	85 c0                	test   %eax,%eax
  802b4d:	74 0d                	je     802b5c <alloc_block+0x11a>
  802b4f:	a1 10 51 80 00       	mov    0x805110,%eax
  802b54:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802b57:	89 50 06             	mov    %edx,0x6(%eax)
  802b5a:	eb 08                	jmp    802b64 <alloc_block+0x122>
  802b5c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b5f:	a3 14 51 80 00       	mov    %eax,0x805114
  802b64:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b67:	a3 10 51 80 00       	mov    %eax,0x805110
  802b6c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b6f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b76:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802b7b:	40                   	inc    %eax
  802b7c:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802b81:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b85:	75 14                	jne    802b9b <alloc_block+0x159>
  802b87:	83 ec 04             	sub    $0x4,%esp
  802b8a:	68 7c 40 80 00       	push   $0x80407c
  802b8f:	6a 5b                	push   $0x5b
  802b91:	68 9f 40 80 00       	push   $0x80409f
  802b96:	e8 e6 dc ff ff       	call   800881 <_panic>
  802b9b:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802ba1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba4:	89 50 02             	mov    %edx,0x2(%eax)
  802ba7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802baa:	8b 40 02             	mov    0x2(%eax),%eax
  802bad:	85 c0                	test   %eax,%eax
  802baf:	74 0d                	je     802bbe <alloc_block+0x17c>
  802bb1:	a1 10 51 80 00       	mov    0x805110,%eax
  802bb6:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802bb9:	89 50 06             	mov    %edx,0x6(%eax)
  802bbc:	eb 08                	jmp    802bc6 <alloc_block+0x184>
  802bbe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc1:	a3 14 51 80 00       	mov    %eax,0x805114
  802bc6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc9:	a3 10 51 80 00       	mov    %eax,0x805110
  802bce:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bd1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bd8:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802bdd:	40                   	inc    %eax
  802bde:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802be3:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802bea:	e9 2f 02 00 00       	jmp    802e1e <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802bef:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bf2:	c1 e0 04             	shl    $0x4,%eax
  802bf5:	05 60 50 80 00       	add    $0x805060,%eax
  802bfa:	8b 00                	mov    (%eax),%eax
  802bfc:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802bff:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802c03:	75 14                	jne    802c19 <alloc_block+0x1d7>
  802c05:	83 ec 04             	sub    $0x4,%esp
  802c08:	68 b7 40 80 00       	push   $0x8040b7
  802c0d:	6a 62                	push   $0x62
  802c0f:	68 9f 40 80 00       	push   $0x80409f
  802c14:	e8 68 dc ff ff       	call   800881 <_panic>
  802c19:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c1c:	8b 40 02             	mov    0x2(%eax),%eax
  802c1f:	85 c0                	test   %eax,%eax
  802c21:	74 11                	je     802c34 <alloc_block+0x1f2>
  802c23:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c26:	8b 40 02             	mov    0x2(%eax),%eax
  802c29:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c2c:	8b 52 06             	mov    0x6(%edx),%edx
  802c2f:	89 50 06             	mov    %edx,0x6(%eax)
  802c32:	eb 14                	jmp    802c48 <alloc_block+0x206>
  802c34:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c37:	8b 40 06             	mov    0x6(%eax),%eax
  802c3a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c3d:	c1 e2 04             	shl    $0x4,%edx
  802c40:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802c46:	89 02                	mov    %eax,(%edx)
  802c48:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c4b:	8b 40 06             	mov    0x6(%eax),%eax
  802c4e:	85 c0                	test   %eax,%eax
  802c50:	74 11                	je     802c63 <alloc_block+0x221>
  802c52:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c55:	8b 40 06             	mov    0x6(%eax),%eax
  802c58:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c5b:	8b 52 02             	mov    0x2(%edx),%edx
  802c5e:	89 50 02             	mov    %edx,0x2(%eax)
  802c61:	eb 14                	jmp    802c77 <alloc_block+0x235>
  802c63:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c66:	8b 40 02             	mov    0x2(%eax),%eax
  802c69:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c6c:	c1 e2 04             	shl    $0x4,%edx
  802c6f:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802c75:	89 02                	mov    %eax,(%edx)
  802c77:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c7a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c81:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c84:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c8b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c8e:	c1 e0 04             	shl    $0x4,%eax
  802c91:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c96:	8b 00                	mov    (%eax),%eax
  802c98:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c9b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c9e:	c1 e0 04             	shl    $0x4,%eax
  802ca1:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ca6:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802ca8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cab:	48                   	dec    %eax
  802cac:	ba 01 00 00 00       	mov    $0x1,%edx
  802cb1:	88 c1                	mov    %al,%cl
  802cb3:	d3 e2                	shl    %cl,%edx
  802cb5:	89 d0                	mov    %edx,%eax
  802cb7:	89 c2                	mov    %eax,%edx
  802cb9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cbc:	31 d0                	xor    %edx,%eax
  802cbe:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802cc1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802cc4:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802cc7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cca:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ccd:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cd0:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802cd2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cd5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802cd9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cdc:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802ce0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ce3:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ce6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ce9:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802ceb:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802cef:	75 14                	jne    802d05 <alloc_block+0x2c3>
  802cf1:	83 ec 04             	sub    $0x4,%esp
  802cf4:	68 7c 40 80 00       	push   $0x80407c
  802cf9:	6a 69                	push   $0x69
  802cfb:	68 9f 40 80 00       	push   $0x80409f
  802d00:	e8 7c db ff ff       	call   800881 <_panic>
  802d05:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d08:	48                   	dec    %eax
  802d09:	c1 e0 04             	shl    $0x4,%eax
  802d0c:	05 60 50 80 00       	add    $0x805060,%eax
  802d11:	8b 10                	mov    (%eax),%edx
  802d13:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d16:	89 50 02             	mov    %edx,0x2(%eax)
  802d19:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d1c:	8b 40 02             	mov    0x2(%eax),%eax
  802d1f:	85 c0                	test   %eax,%eax
  802d21:	74 16                	je     802d39 <alloc_block+0x2f7>
  802d23:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d26:	48                   	dec    %eax
  802d27:	c1 e0 04             	shl    $0x4,%eax
  802d2a:	05 60 50 80 00       	add    $0x805060,%eax
  802d2f:	8b 00                	mov    (%eax),%eax
  802d31:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802d34:	89 50 06             	mov    %edx,0x6(%eax)
  802d37:	eb 12                	jmp    802d4b <alloc_block+0x309>
  802d39:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d3c:	48                   	dec    %eax
  802d3d:	c1 e0 04             	shl    $0x4,%eax
  802d40:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802d46:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d49:	89 02                	mov    %eax,(%edx)
  802d4b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d4e:	48                   	dec    %eax
  802d4f:	c1 e0 04             	shl    $0x4,%eax
  802d52:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802d58:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d5b:	89 02                	mov    %eax,(%edx)
  802d5d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d60:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d67:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d6a:	48                   	dec    %eax
  802d6b:	89 c2                	mov    %eax,%edx
  802d6d:	c1 e2 04             	shl    $0x4,%edx
  802d70:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802d76:	8b 12                	mov    (%edx),%edx
  802d78:	42                   	inc    %edx
  802d79:	c1 e0 04             	shl    $0x4,%eax
  802d7c:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d81:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802d83:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d87:	75 14                	jne    802d9d <alloc_block+0x35b>
  802d89:	83 ec 04             	sub    $0x4,%esp
  802d8c:	68 7c 40 80 00       	push   $0x80407c
  802d91:	6a 6a                	push   $0x6a
  802d93:	68 9f 40 80 00       	push   $0x80409f
  802d98:	e8 e4 da ff ff       	call   800881 <_panic>
  802d9d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802da0:	48                   	dec    %eax
  802da1:	c1 e0 04             	shl    $0x4,%eax
  802da4:	05 60 50 80 00       	add    $0x805060,%eax
  802da9:	8b 10                	mov    (%eax),%edx
  802dab:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dae:	89 50 02             	mov    %edx,0x2(%eax)
  802db1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802db4:	8b 40 02             	mov    0x2(%eax),%eax
  802db7:	85 c0                	test   %eax,%eax
  802db9:	74 16                	je     802dd1 <alloc_block+0x38f>
  802dbb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dbe:	48                   	dec    %eax
  802dbf:	c1 e0 04             	shl    $0x4,%eax
  802dc2:	05 60 50 80 00       	add    $0x805060,%eax
  802dc7:	8b 00                	mov    (%eax),%eax
  802dc9:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802dcc:	89 50 06             	mov    %edx,0x6(%eax)
  802dcf:	eb 12                	jmp    802de3 <alloc_block+0x3a1>
  802dd1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dd4:	48                   	dec    %eax
  802dd5:	c1 e0 04             	shl    $0x4,%eax
  802dd8:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802dde:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802de1:	89 02                	mov    %eax,(%edx)
  802de3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802de6:	48                   	dec    %eax
  802de7:	c1 e0 04             	shl    $0x4,%eax
  802dea:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802df0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802df3:	89 02                	mov    %eax,(%edx)
  802df5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802df8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e02:	48                   	dec    %eax
  802e03:	89 c2                	mov    %eax,%edx
  802e05:	c1 e2 04             	shl    $0x4,%edx
  802e08:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802e0e:	8b 12                	mov    (%edx),%edx
  802e10:	42                   	inc    %edx
  802e11:	c1 e0 04             	shl    $0x4,%eax
  802e14:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e19:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802e1b:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802e1e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e21:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e24:	0f 87 c5 fd ff ff    	ja     802bef <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802e2a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e2d:	c1 e0 04             	shl    $0x4,%eax
  802e30:	05 60 50 80 00       	add    $0x805060,%eax
  802e35:	8b 00                	mov    (%eax),%eax
  802e37:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802e3a:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802e3e:	75 14                	jne    802e54 <alloc_block+0x412>
  802e40:	83 ec 04             	sub    $0x4,%esp
  802e43:	68 b7 40 80 00       	push   $0x8040b7
  802e48:	6a 6e                	push   $0x6e
  802e4a:	68 9f 40 80 00       	push   $0x80409f
  802e4f:	e8 2d da ff ff       	call   800881 <_panic>
  802e54:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e57:	8b 40 02             	mov    0x2(%eax),%eax
  802e5a:	85 c0                	test   %eax,%eax
  802e5c:	74 11                	je     802e6f <alloc_block+0x42d>
  802e5e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e61:	8b 40 02             	mov    0x2(%eax),%eax
  802e64:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e67:	8b 52 06             	mov    0x6(%edx),%edx
  802e6a:	89 50 06             	mov    %edx,0x6(%eax)
  802e6d:	eb 14                	jmp    802e83 <alloc_block+0x441>
  802e6f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e72:	8b 40 06             	mov    0x6(%eax),%eax
  802e75:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e78:	c1 e2 04             	shl    $0x4,%edx
  802e7b:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802e81:	89 02                	mov    %eax,(%edx)
  802e83:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e86:	8b 40 06             	mov    0x6(%eax),%eax
  802e89:	85 c0                	test   %eax,%eax
  802e8b:	74 11                	je     802e9e <alloc_block+0x45c>
  802e8d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e90:	8b 40 06             	mov    0x6(%eax),%eax
  802e93:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e96:	8b 52 02             	mov    0x2(%edx),%edx
  802e99:	89 50 02             	mov    %edx,0x2(%eax)
  802e9c:	eb 14                	jmp    802eb2 <alloc_block+0x470>
  802e9e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ea1:	8b 40 02             	mov    0x2(%eax),%eax
  802ea4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802ea7:	c1 e2 04             	shl    $0x4,%edx
  802eaa:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802eb0:	89 02                	mov    %eax,(%edx)
  802eb2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eb5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ebc:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ebf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ec6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ec9:	c1 e0 04             	shl    $0x4,%eax
  802ecc:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ed1:	8b 00                	mov    (%eax),%eax
  802ed3:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ed6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ed9:	c1 e0 04             	shl    $0x4,%eax
  802edc:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ee1:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802ee3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ee6:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802eea:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eed:	83 c0 0a             	add    $0xa,%eax
  802ef0:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802ef3:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802ef6:	c9                   	leave  
  802ef7:	c3                   	ret    

00802ef8 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802ef8:	55                   	push   %ebp
  802ef9:	89 e5                	mov    %esp,%ebp
  802efb:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802efe:	8b 45 08             	mov    0x8(%ebp),%eax
  802f01:	83 e8 0a             	sub    $0xa,%eax
  802f04:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802f07:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f0a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802f0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f10:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f14:	e9 1a 01 00 00       	jmp    803033 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802f19:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f1c:	83 c0 0a             	add    $0xa,%eax
  802f1f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802f22:	ff 75 ec             	pushl  -0x14(%ebp)
  802f25:	e8 e8 fa ff ff       	call   802a12 <get_block_size>
  802f2a:	83 c4 04             	add    $0x4,%esp
  802f2d:	33 45 f4             	xor    -0xc(%ebp),%eax
  802f30:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802f33:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f36:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802f39:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f3c:	8a 40 01             	mov    0x1(%eax),%al
  802f3f:	3c 01                	cmp    $0x1,%al
  802f41:	0f 85 f9 00 00 00    	jne    803040 <free_block+0x148>
  802f47:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f4a:	8a 10                	mov    (%eax),%dl
  802f4c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f4f:	8a 00                	mov    (%eax),%al
  802f51:	38 c2                	cmp    %al,%dl
  802f53:	0f 85 e7 00 00 00    	jne    803040 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802f59:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f5c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f5f:	73 06                	jae    802f67 <free_block+0x6f>
  802f61:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f64:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802f67:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f6b:	75 17                	jne    802f84 <free_block+0x8c>
  802f6d:	83 ec 04             	sub    $0x4,%esp
  802f70:	68 b7 40 80 00       	push   $0x8040b7
  802f75:	68 83 00 00 00       	push   $0x83
  802f7a:	68 9f 40 80 00       	push   $0x80409f
  802f7f:	e8 fd d8 ff ff       	call   800881 <_panic>
  802f84:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f87:	8b 40 02             	mov    0x2(%eax),%eax
  802f8a:	85 c0                	test   %eax,%eax
  802f8c:	74 11                	je     802f9f <free_block+0xa7>
  802f8e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f91:	8b 40 02             	mov    0x2(%eax),%eax
  802f94:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f97:	8b 52 06             	mov    0x6(%edx),%edx
  802f9a:	89 50 06             	mov    %edx,0x6(%eax)
  802f9d:	eb 19                	jmp    802fb8 <free_block+0xc0>
  802f9f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fa2:	8a 00                	mov    (%eax),%al
  802fa4:	0f b6 d0             	movzbl %al,%edx
  802fa7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802faa:	8b 40 06             	mov    0x6(%eax),%eax
  802fad:	c1 e2 04             	shl    $0x4,%edx
  802fb0:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802fb6:	89 02                	mov    %eax,(%edx)
  802fb8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fbb:	8b 40 06             	mov    0x6(%eax),%eax
  802fbe:	85 c0                	test   %eax,%eax
  802fc0:	74 11                	je     802fd3 <free_block+0xdb>
  802fc2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fc5:	8b 40 06             	mov    0x6(%eax),%eax
  802fc8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802fcb:	8b 52 02             	mov    0x2(%edx),%edx
  802fce:	89 50 02             	mov    %edx,0x2(%eax)
  802fd1:	eb 19                	jmp    802fec <free_block+0xf4>
  802fd3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fd6:	8a 00                	mov    (%eax),%al
  802fd8:	0f b6 d0             	movzbl %al,%edx
  802fdb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fde:	8b 40 02             	mov    0x2(%eax),%eax
  802fe1:	c1 e2 04             	shl    $0x4,%edx
  802fe4:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802fea:	89 02                	mov    %eax,(%edx)
  802fec:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fef:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ff6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ff9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803000:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803003:	8a 00                	mov    (%eax),%al
  803005:	0f b6 c0             	movzbl %al,%eax
  803008:	89 c2                	mov    %eax,%edx
  80300a:	c1 e2 04             	shl    $0x4,%edx
  80300d:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803013:	8b 12                	mov    (%edx),%edx
  803015:	4a                   	dec    %edx
  803016:	c1 e0 04             	shl    $0x4,%eax
  803019:	05 6c 50 80 00       	add    $0x80506c,%eax
  80301e:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803020:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803023:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803026:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803029:	8a 00                	mov    (%eax),%al
  80302b:	8d 50 01             	lea    0x1(%eax),%edx
  80302e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803031:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803033:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803036:	8a 00                	mov    (%eax),%al
  803038:	3c 0b                	cmp    $0xb,%al
  80303a:	0f 86 d9 fe ff ff    	jbe    802f19 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803040:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803043:	8a 00                	mov    (%eax),%al
  803045:	3c 0b                	cmp    $0xb,%al
  803047:	76 1c                	jbe    803065 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803049:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80304c:	83 c0 0a             	add    $0xa,%eax
  80304f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803052:	83 ec 0c             	sub    $0xc,%esp
  803055:	ff 75 e0             	pushl  -0x20(%ebp)
  803058:	e8 b9 ed ff ff       	call   801e16 <delete_buddy_space>
  80305d:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803060:	e9 af 00 00 00       	jmp    803114 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803065:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803069:	75 17                	jne    803082 <free_block+0x18a>
  80306b:	83 ec 04             	sub    $0x4,%esp
  80306e:	68 7c 40 80 00       	push   $0x80407c
  803073:	68 8d 00 00 00       	push   $0x8d
  803078:	68 9f 40 80 00       	push   $0x80409f
  80307d:	e8 ff d7 ff ff       	call   800881 <_panic>
  803082:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803085:	8a 00                	mov    (%eax),%al
  803087:	0f b6 c0             	movzbl %al,%eax
  80308a:	c1 e0 04             	shl    $0x4,%eax
  80308d:	05 60 50 80 00       	add    $0x805060,%eax
  803092:	8b 10                	mov    (%eax),%edx
  803094:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803097:	89 50 02             	mov    %edx,0x2(%eax)
  80309a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80309d:	8b 40 02             	mov    0x2(%eax),%eax
  8030a0:	85 c0                	test   %eax,%eax
  8030a2:	74 1a                	je     8030be <free_block+0x1c6>
  8030a4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a7:	8a 00                	mov    (%eax),%al
  8030a9:	0f b6 c0             	movzbl %al,%eax
  8030ac:	c1 e0 04             	shl    $0x4,%eax
  8030af:	05 60 50 80 00       	add    $0x805060,%eax
  8030b4:	8b 00                	mov    (%eax),%eax
  8030b6:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8030b9:	89 50 06             	mov    %edx,0x6(%eax)
  8030bc:	eb 16                	jmp    8030d4 <free_block+0x1dc>
  8030be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c1:	8a 00                	mov    (%eax),%al
  8030c3:	0f b6 c0             	movzbl %al,%eax
  8030c6:	c1 e0 04             	shl    $0x4,%eax
  8030c9:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8030cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030d2:	89 02                	mov    %eax,(%edx)
  8030d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030d7:	8a 00                	mov    (%eax),%al
  8030d9:	0f b6 c0             	movzbl %al,%eax
  8030dc:	c1 e0 04             	shl    $0x4,%eax
  8030df:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8030e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030e8:	89 02                	mov    %eax,(%edx)
  8030ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030ed:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030f4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030f7:	8a 00                	mov    (%eax),%al
  8030f9:	0f b6 c0             	movzbl %al,%eax
  8030fc:	89 c2                	mov    %eax,%edx
  8030fe:	c1 e2 04             	shl    $0x4,%edx
  803101:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803107:	8b 12                	mov    (%edx),%edx
  803109:	42                   	inc    %edx
  80310a:	c1 e0 04             	shl    $0x4,%eax
  80310d:	05 6c 50 80 00       	add    $0x80506c,%eax
  803112:	89 10                	mov    %edx,(%eax)
}
  803114:	90                   	nop
  803115:	c9                   	leave  
  803116:	c3                   	ret    

00803117 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803117:	55                   	push   %ebp
  803118:	89 e5                	mov    %esp,%ebp
  80311a:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
  80311d:	8b 45 08             	mov    0x8(%ebp),%eax
  803120:	83 e8 0a             	sub    $0xa,%eax
  803123:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  803126:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803129:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  80312c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80312f:	83 c0 0a             	add    $0xa,%eax
  803132:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803135:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80313c:	eb 1e                	jmp    80315c <realloc_block+0x45>
		if(BLOCK_SIZE(i)>=real_size){
  80313e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803141:	ba 01 00 00 00       	mov    $0x1,%edx
  803146:	88 c1                	mov    %al,%cl
  803148:	d3 e2                	shl    %cl,%edx
  80314a:	89 d0                	mov    %edx,%eax
  80314c:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80314f:	72 08                	jb     803159 <realloc_block+0x42>
			needed_level=i;
  803151:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803154:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803157:	eb 09                	jmp    803162 <realloc_block+0x4b>
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803159:	ff 45 f0             	incl   -0x10(%ebp)
  80315c:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803160:	7e dc                	jle    80313e <realloc_block+0x27>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
  803162:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803165:	8a 00                	mov    (%eax),%al
  803167:	0f b6 c0             	movzbl %al,%eax
  80316a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80316d:	0f 8c 0b 01 00 00    	jl     80327e <realloc_block+0x167>
		while(cur->level>needed_level){
  803173:	e9 ed 00 00 00       	jmp    803265 <realloc_block+0x14e>
			uint32 baddress= (address^BLOCK_SIZE(((cur->level)-1)));
  803178:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80317b:	8a 00                	mov    (%eax),%al
  80317d:	0f b6 c0             	movzbl %al,%eax
  803180:	48                   	dec    %eax
  803181:	ba 01 00 00 00       	mov    $0x1,%edx
  803186:	88 c1                	mov    %al,%cl
  803188:	d3 e2                	shl    %cl,%edx
  80318a:	89 d0                	mov    %edx,%eax
  80318c:	33 45 e4             	xor    -0x1c(%ebp),%eax
  80318f:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  803192:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803195:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  803198:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80319b:	8a 00                	mov    (%eax),%al
  80319d:	8d 50 ff             	lea    -0x1(%eax),%edx
  8031a0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031a3:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8031a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031a8:	8a 10                	mov    (%eax),%dl
  8031aa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031ad:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8031af:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031b2:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8031b6:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8031ba:	75 17                	jne    8031d3 <realloc_block+0xbc>
  8031bc:	83 ec 04             	sub    $0x4,%esp
  8031bf:	68 7c 40 80 00       	push   $0x80407c
  8031c4:	68 ae 00 00 00       	push   $0xae
  8031c9:	68 9f 40 80 00       	push   $0x80409f
  8031ce:	e8 ae d6 ff ff       	call   800881 <_panic>
  8031d3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031d6:	8a 00                	mov    (%eax),%al
  8031d8:	0f b6 c0             	movzbl %al,%eax
  8031db:	c1 e0 04             	shl    $0x4,%eax
  8031de:	05 60 50 80 00       	add    $0x805060,%eax
  8031e3:	8b 10                	mov    (%eax),%edx
  8031e5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031e8:	89 50 02             	mov    %edx,0x2(%eax)
  8031eb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031ee:	8b 40 02             	mov    0x2(%eax),%eax
  8031f1:	85 c0                	test   %eax,%eax
  8031f3:	74 1a                	je     80320f <realloc_block+0xf8>
  8031f5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031f8:	8a 00                	mov    (%eax),%al
  8031fa:	0f b6 c0             	movzbl %al,%eax
  8031fd:	c1 e0 04             	shl    $0x4,%eax
  803200:	05 60 50 80 00       	add    $0x805060,%eax
  803205:	8b 00                	mov    (%eax),%eax
  803207:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80320a:	89 50 06             	mov    %edx,0x6(%eax)
  80320d:	eb 16                	jmp    803225 <realloc_block+0x10e>
  80320f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803212:	8a 00                	mov    (%eax),%al
  803214:	0f b6 c0             	movzbl %al,%eax
  803217:	c1 e0 04             	shl    $0x4,%eax
  80321a:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803220:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803223:	89 02                	mov    %eax,(%edx)
  803225:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803228:	8a 00                	mov    (%eax),%al
  80322a:	0f b6 c0             	movzbl %al,%eax
  80322d:	c1 e0 04             	shl    $0x4,%eax
  803230:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803236:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803239:	89 02                	mov    %eax,(%edx)
  80323b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80323e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803245:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803248:	8a 00                	mov    (%eax),%al
  80324a:	0f b6 c0             	movzbl %al,%eax
  80324d:	89 c2                	mov    %eax,%edx
  80324f:	c1 e2 04             	shl    $0x4,%edx
  803252:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803258:	8b 12                	mov    (%edx),%edx
  80325a:	42                   	inc    %edx
  80325b:	c1 e0 04             	shl    $0x4,%eax
  80325e:	05 6c 50 80 00       	add    $0x80506c,%eax
  803263:	89 10                	mov    %edx,(%eax)
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803265:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803268:	8a 00                	mov    (%eax),%al
  80326a:	0f b6 c0             	movzbl %al,%eax
  80326d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803270:	0f 8f 02 ff ff ff    	jg     803178 <realloc_block+0x61>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  803276:	8b 45 08             	mov    0x8(%ebp),%eax
  803279:	e9 11 02 00 00       	jmp    80348f <realloc_block+0x378>
	}
	uint32 check_address=address;
  80327e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803281:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  803284:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803287:	8a 00                	mov    (%eax),%al
  803289:	0f b6 c0             	movzbl %al,%eax
  80328c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  80328f:	eb 42                	jmp    8032d3 <realloc_block+0x1bc>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  803291:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803294:	ba 01 00 00 00       	mov    $0x1,%edx
  803299:	88 c1                	mov    %al,%cl
  80329b:	d3 e2                	shl    %cl,%edx
  80329d:	89 d0                	mov    %edx,%eax
  80329f:	33 45 ec             	xor    -0x14(%ebp),%eax
  8032a2:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8032a5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032a8:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8032ab:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032ae:	8a 40 01             	mov    0x1(%eax),%al
  8032b1:	3c 01                	cmp    $0x1,%al
  8032b3:	75 26                	jne    8032db <realloc_block+0x1c4>
  8032b5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032b8:	8a 00                	mov    (%eax),%al
  8032ba:	0f b6 c0             	movzbl %al,%eax
  8032bd:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8032c0:	75 19                	jne    8032db <realloc_block+0x1c4>
			if(buddy_address<check_address) check_address=buddy_address;
  8032c2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032c5:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8032c8:	73 06                	jae    8032d0 <realloc_block+0x1b9>
  8032ca:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032cd:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8032d0:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  8032d3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032d6:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032d9:	7c b6                	jl     803291 <realloc_block+0x17a>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  8032db:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032de:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032e1:	0f 85 56 01 00 00    	jne    80343d <realloc_block+0x326>
		check_address=address;
  8032e7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032ea:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  8032ed:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032f0:	8a 00                	mov    (%eax),%al
  8032f2:	0f b6 c0             	movzbl %al,%eax
  8032f5:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  8032f8:	e9 e4 00 00 00       	jmp    8033e1 <realloc_block+0x2ca>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8032fd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803300:	ba 01 00 00 00       	mov    $0x1,%edx
  803305:	88 c1                	mov    %al,%cl
  803307:	d3 e2                	shl    %cl,%edx
  803309:	89 d0                	mov    %edx,%eax
  80330b:	33 45 ec             	xor    -0x14(%ebp),%eax
  80330e:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803311:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803314:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803317:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  80331b:	75 17                	jne    803334 <realloc_block+0x21d>
  80331d:	83 ec 04             	sub    $0x4,%esp
  803320:	68 b7 40 80 00       	push   $0x8040b7
  803325:	68 c4 00 00 00       	push   $0xc4
  80332a:	68 9f 40 80 00       	push   $0x80409f
  80332f:	e8 4d d5 ff ff       	call   800881 <_panic>
  803334:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803337:	8b 40 02             	mov    0x2(%eax),%eax
  80333a:	85 c0                	test   %eax,%eax
  80333c:	74 11                	je     80334f <realloc_block+0x238>
  80333e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803341:	8b 40 02             	mov    0x2(%eax),%eax
  803344:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803347:	8b 52 06             	mov    0x6(%edx),%edx
  80334a:	89 50 06             	mov    %edx,0x6(%eax)
  80334d:	eb 19                	jmp    803368 <realloc_block+0x251>
  80334f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803352:	8a 00                	mov    (%eax),%al
  803354:	0f b6 d0             	movzbl %al,%edx
  803357:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80335a:	8b 40 06             	mov    0x6(%eax),%eax
  80335d:	c1 e2 04             	shl    $0x4,%edx
  803360:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803366:	89 02                	mov    %eax,(%edx)
  803368:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80336b:	8b 40 06             	mov    0x6(%eax),%eax
  80336e:	85 c0                	test   %eax,%eax
  803370:	74 11                	je     803383 <realloc_block+0x26c>
  803372:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803375:	8b 40 06             	mov    0x6(%eax),%eax
  803378:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80337b:	8b 52 02             	mov    0x2(%edx),%edx
  80337e:	89 50 02             	mov    %edx,0x2(%eax)
  803381:	eb 19                	jmp    80339c <realloc_block+0x285>
  803383:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803386:	8a 00                	mov    (%eax),%al
  803388:	0f b6 d0             	movzbl %al,%edx
  80338b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80338e:	8b 40 02             	mov    0x2(%eax),%eax
  803391:	c1 e2 04             	shl    $0x4,%edx
  803394:	81 c2 60 50 80 00    	add    $0x805060,%edx
  80339a:	89 02                	mov    %eax,(%edx)
  80339c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80339f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8033a6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033a9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8033b0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033b3:	8a 00                	mov    (%eax),%al
  8033b5:	0f b6 c0             	movzbl %al,%eax
  8033b8:	89 c2                	mov    %eax,%edx
  8033ba:	c1 e2 04             	shl    $0x4,%edx
  8033bd:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8033c3:	8b 12                	mov    (%edx),%edx
  8033c5:	4a                   	dec    %edx
  8033c6:	c1 e0 04             	shl    $0x4,%eax
  8033c9:	05 6c 50 80 00       	add    $0x80506c,%eax
  8033ce:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8033d0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8033d3:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8033d6:	73 06                	jae    8033de <realloc_block+0x2c7>
  8033d8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8033db:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8033de:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  8033e1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033e4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8033e7:	0f 8c 10 ff ff ff    	jl     8032fd <realloc_block+0x1e6>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  8033ed:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033f0:	83 c0 0a             	add    $0xa,%eax
  8033f3:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8033f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8033f9:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  8033fc:	74 23                	je     803421 <realloc_block+0x30a>
  8033fe:	83 ec 0c             	sub    $0xc,%esp
  803401:	ff 75 08             	pushl  0x8(%ebp)
  803404:	e8 09 f6 ff ff       	call   802a12 <get_block_size>
  803409:	83 c4 10             	add    $0x10,%esp
  80340c:	83 e8 0a             	sub    $0xa,%eax
  80340f:	83 ec 04             	sub    $0x4,%esp
  803412:	50                   	push   %eax
  803413:	ff 75 08             	pushl  0x8(%ebp)
  803416:	ff 75 c0             	pushl  -0x40(%ebp)
  803419:	e8 1b e3 ff ff       	call   801739 <memmove>
  80341e:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  803421:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803424:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  803427:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80342a:	88 c2                	mov    %al,%dl
  80342c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80342f:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  803431:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803434:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803438:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80343b:	eb 52                	jmp    80348f <realloc_block+0x378>
	}
	void *ret_address=alloc_block(newSize);
  80343d:	83 ec 0c             	sub    $0xc,%esp
  803440:	ff 75 0c             	pushl  0xc(%ebp)
  803443:	e8 fa f5 ff ff       	call   802a42 <alloc_block>
  803448:	83 c4 10             	add    $0x10,%esp
  80344b:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  80344e:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  803452:	74 36                	je     80348a <realloc_block+0x373>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803454:	83 ec 0c             	sub    $0xc,%esp
  803457:	ff 75 08             	pushl  0x8(%ebp)
  80345a:	e8 b3 f5 ff ff       	call   802a12 <get_block_size>
  80345f:	83 c4 10             	add    $0x10,%esp
  803462:	83 e8 0a             	sub    $0xa,%eax
  803465:	83 ec 04             	sub    $0x4,%esp
  803468:	50                   	push   %eax
  803469:	ff 75 08             	pushl  0x8(%ebp)
  80346c:	ff 75 b8             	pushl  -0x48(%ebp)
  80346f:	e8 4d e2 ff ff       	call   8016c1 <memcpy>
  803474:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  803477:	83 ec 0c             	sub    $0xc,%esp
  80347a:	ff 75 08             	pushl  0x8(%ebp)
  80347d:	e8 76 fa ff ff       	call   802ef8 <free_block>
  803482:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  803485:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803488:	eb 05                	jmp    80348f <realloc_block+0x378>
	}
	return NULL;
  80348a:	b8 00 00 00 00       	mov    $0x0,%eax

}
  80348f:	c9                   	leave  
  803490:	c3                   	ret    
  803491:	66 90                	xchg   %ax,%ax
  803493:	90                   	nop

00803494 <__udivdi3>:
  803494:	55                   	push   %ebp
  803495:	57                   	push   %edi
  803496:	56                   	push   %esi
  803497:	53                   	push   %ebx
  803498:	83 ec 1c             	sub    $0x1c,%esp
  80349b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80349f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8034a3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8034a7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8034ab:	89 ca                	mov    %ecx,%edx
  8034ad:	89 f8                	mov    %edi,%eax
  8034af:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8034b3:	85 f6                	test   %esi,%esi
  8034b5:	75 2d                	jne    8034e4 <__udivdi3+0x50>
  8034b7:	39 cf                	cmp    %ecx,%edi
  8034b9:	77 65                	ja     803520 <__udivdi3+0x8c>
  8034bb:	89 fd                	mov    %edi,%ebp
  8034bd:	85 ff                	test   %edi,%edi
  8034bf:	75 0b                	jne    8034cc <__udivdi3+0x38>
  8034c1:	b8 01 00 00 00       	mov    $0x1,%eax
  8034c6:	31 d2                	xor    %edx,%edx
  8034c8:	f7 f7                	div    %edi
  8034ca:	89 c5                	mov    %eax,%ebp
  8034cc:	31 d2                	xor    %edx,%edx
  8034ce:	89 c8                	mov    %ecx,%eax
  8034d0:	f7 f5                	div    %ebp
  8034d2:	89 c1                	mov    %eax,%ecx
  8034d4:	89 d8                	mov    %ebx,%eax
  8034d6:	f7 f5                	div    %ebp
  8034d8:	89 cf                	mov    %ecx,%edi
  8034da:	89 fa                	mov    %edi,%edx
  8034dc:	83 c4 1c             	add    $0x1c,%esp
  8034df:	5b                   	pop    %ebx
  8034e0:	5e                   	pop    %esi
  8034e1:	5f                   	pop    %edi
  8034e2:	5d                   	pop    %ebp
  8034e3:	c3                   	ret    
  8034e4:	39 ce                	cmp    %ecx,%esi
  8034e6:	77 28                	ja     803510 <__udivdi3+0x7c>
  8034e8:	0f bd fe             	bsr    %esi,%edi
  8034eb:	83 f7 1f             	xor    $0x1f,%edi
  8034ee:	75 40                	jne    803530 <__udivdi3+0x9c>
  8034f0:	39 ce                	cmp    %ecx,%esi
  8034f2:	72 0a                	jb     8034fe <__udivdi3+0x6a>
  8034f4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8034f8:	0f 87 9e 00 00 00    	ja     80359c <__udivdi3+0x108>
  8034fe:	b8 01 00 00 00       	mov    $0x1,%eax
  803503:	89 fa                	mov    %edi,%edx
  803505:	83 c4 1c             	add    $0x1c,%esp
  803508:	5b                   	pop    %ebx
  803509:	5e                   	pop    %esi
  80350a:	5f                   	pop    %edi
  80350b:	5d                   	pop    %ebp
  80350c:	c3                   	ret    
  80350d:	8d 76 00             	lea    0x0(%esi),%esi
  803510:	31 ff                	xor    %edi,%edi
  803512:	31 c0                	xor    %eax,%eax
  803514:	89 fa                	mov    %edi,%edx
  803516:	83 c4 1c             	add    $0x1c,%esp
  803519:	5b                   	pop    %ebx
  80351a:	5e                   	pop    %esi
  80351b:	5f                   	pop    %edi
  80351c:	5d                   	pop    %ebp
  80351d:	c3                   	ret    
  80351e:	66 90                	xchg   %ax,%ax
  803520:	89 d8                	mov    %ebx,%eax
  803522:	f7 f7                	div    %edi
  803524:	31 ff                	xor    %edi,%edi
  803526:	89 fa                	mov    %edi,%edx
  803528:	83 c4 1c             	add    $0x1c,%esp
  80352b:	5b                   	pop    %ebx
  80352c:	5e                   	pop    %esi
  80352d:	5f                   	pop    %edi
  80352e:	5d                   	pop    %ebp
  80352f:	c3                   	ret    
  803530:	bd 20 00 00 00       	mov    $0x20,%ebp
  803535:	89 eb                	mov    %ebp,%ebx
  803537:	29 fb                	sub    %edi,%ebx
  803539:	89 f9                	mov    %edi,%ecx
  80353b:	d3 e6                	shl    %cl,%esi
  80353d:	89 c5                	mov    %eax,%ebp
  80353f:	88 d9                	mov    %bl,%cl
  803541:	d3 ed                	shr    %cl,%ebp
  803543:	89 e9                	mov    %ebp,%ecx
  803545:	09 f1                	or     %esi,%ecx
  803547:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80354b:	89 f9                	mov    %edi,%ecx
  80354d:	d3 e0                	shl    %cl,%eax
  80354f:	89 c5                	mov    %eax,%ebp
  803551:	89 d6                	mov    %edx,%esi
  803553:	88 d9                	mov    %bl,%cl
  803555:	d3 ee                	shr    %cl,%esi
  803557:	89 f9                	mov    %edi,%ecx
  803559:	d3 e2                	shl    %cl,%edx
  80355b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80355f:	88 d9                	mov    %bl,%cl
  803561:	d3 e8                	shr    %cl,%eax
  803563:	09 c2                	or     %eax,%edx
  803565:	89 d0                	mov    %edx,%eax
  803567:	89 f2                	mov    %esi,%edx
  803569:	f7 74 24 0c          	divl   0xc(%esp)
  80356d:	89 d6                	mov    %edx,%esi
  80356f:	89 c3                	mov    %eax,%ebx
  803571:	f7 e5                	mul    %ebp
  803573:	39 d6                	cmp    %edx,%esi
  803575:	72 19                	jb     803590 <__udivdi3+0xfc>
  803577:	74 0b                	je     803584 <__udivdi3+0xf0>
  803579:	89 d8                	mov    %ebx,%eax
  80357b:	31 ff                	xor    %edi,%edi
  80357d:	e9 58 ff ff ff       	jmp    8034da <__udivdi3+0x46>
  803582:	66 90                	xchg   %ax,%ax
  803584:	8b 54 24 08          	mov    0x8(%esp),%edx
  803588:	89 f9                	mov    %edi,%ecx
  80358a:	d3 e2                	shl    %cl,%edx
  80358c:	39 c2                	cmp    %eax,%edx
  80358e:	73 e9                	jae    803579 <__udivdi3+0xe5>
  803590:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803593:	31 ff                	xor    %edi,%edi
  803595:	e9 40 ff ff ff       	jmp    8034da <__udivdi3+0x46>
  80359a:	66 90                	xchg   %ax,%ax
  80359c:	31 c0                	xor    %eax,%eax
  80359e:	e9 37 ff ff ff       	jmp    8034da <__udivdi3+0x46>
  8035a3:	90                   	nop

008035a4 <__umoddi3>:
  8035a4:	55                   	push   %ebp
  8035a5:	57                   	push   %edi
  8035a6:	56                   	push   %esi
  8035a7:	53                   	push   %ebx
  8035a8:	83 ec 1c             	sub    $0x1c,%esp
  8035ab:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8035af:	8b 74 24 34          	mov    0x34(%esp),%esi
  8035b3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8035b7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8035bb:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8035bf:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8035c3:	89 f3                	mov    %esi,%ebx
  8035c5:	89 fa                	mov    %edi,%edx
  8035c7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8035cb:	89 34 24             	mov    %esi,(%esp)
  8035ce:	85 c0                	test   %eax,%eax
  8035d0:	75 1a                	jne    8035ec <__umoddi3+0x48>
  8035d2:	39 f7                	cmp    %esi,%edi
  8035d4:	0f 86 a2 00 00 00    	jbe    80367c <__umoddi3+0xd8>
  8035da:	89 c8                	mov    %ecx,%eax
  8035dc:	89 f2                	mov    %esi,%edx
  8035de:	f7 f7                	div    %edi
  8035e0:	89 d0                	mov    %edx,%eax
  8035e2:	31 d2                	xor    %edx,%edx
  8035e4:	83 c4 1c             	add    $0x1c,%esp
  8035e7:	5b                   	pop    %ebx
  8035e8:	5e                   	pop    %esi
  8035e9:	5f                   	pop    %edi
  8035ea:	5d                   	pop    %ebp
  8035eb:	c3                   	ret    
  8035ec:	39 f0                	cmp    %esi,%eax
  8035ee:	0f 87 ac 00 00 00    	ja     8036a0 <__umoddi3+0xfc>
  8035f4:	0f bd e8             	bsr    %eax,%ebp
  8035f7:	83 f5 1f             	xor    $0x1f,%ebp
  8035fa:	0f 84 ac 00 00 00    	je     8036ac <__umoddi3+0x108>
  803600:	bf 20 00 00 00       	mov    $0x20,%edi
  803605:	29 ef                	sub    %ebp,%edi
  803607:	89 fe                	mov    %edi,%esi
  803609:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80360d:	89 e9                	mov    %ebp,%ecx
  80360f:	d3 e0                	shl    %cl,%eax
  803611:	89 d7                	mov    %edx,%edi
  803613:	89 f1                	mov    %esi,%ecx
  803615:	d3 ef                	shr    %cl,%edi
  803617:	09 c7                	or     %eax,%edi
  803619:	89 e9                	mov    %ebp,%ecx
  80361b:	d3 e2                	shl    %cl,%edx
  80361d:	89 14 24             	mov    %edx,(%esp)
  803620:	89 d8                	mov    %ebx,%eax
  803622:	d3 e0                	shl    %cl,%eax
  803624:	89 c2                	mov    %eax,%edx
  803626:	8b 44 24 08          	mov    0x8(%esp),%eax
  80362a:	d3 e0                	shl    %cl,%eax
  80362c:	89 44 24 04          	mov    %eax,0x4(%esp)
  803630:	8b 44 24 08          	mov    0x8(%esp),%eax
  803634:	89 f1                	mov    %esi,%ecx
  803636:	d3 e8                	shr    %cl,%eax
  803638:	09 d0                	or     %edx,%eax
  80363a:	d3 eb                	shr    %cl,%ebx
  80363c:	89 da                	mov    %ebx,%edx
  80363e:	f7 f7                	div    %edi
  803640:	89 d3                	mov    %edx,%ebx
  803642:	f7 24 24             	mull   (%esp)
  803645:	89 c6                	mov    %eax,%esi
  803647:	89 d1                	mov    %edx,%ecx
  803649:	39 d3                	cmp    %edx,%ebx
  80364b:	0f 82 87 00 00 00    	jb     8036d8 <__umoddi3+0x134>
  803651:	0f 84 91 00 00 00    	je     8036e8 <__umoddi3+0x144>
  803657:	8b 54 24 04          	mov    0x4(%esp),%edx
  80365b:	29 f2                	sub    %esi,%edx
  80365d:	19 cb                	sbb    %ecx,%ebx
  80365f:	89 d8                	mov    %ebx,%eax
  803661:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803665:	d3 e0                	shl    %cl,%eax
  803667:	89 e9                	mov    %ebp,%ecx
  803669:	d3 ea                	shr    %cl,%edx
  80366b:	09 d0                	or     %edx,%eax
  80366d:	89 e9                	mov    %ebp,%ecx
  80366f:	d3 eb                	shr    %cl,%ebx
  803671:	89 da                	mov    %ebx,%edx
  803673:	83 c4 1c             	add    $0x1c,%esp
  803676:	5b                   	pop    %ebx
  803677:	5e                   	pop    %esi
  803678:	5f                   	pop    %edi
  803679:	5d                   	pop    %ebp
  80367a:	c3                   	ret    
  80367b:	90                   	nop
  80367c:	89 fd                	mov    %edi,%ebp
  80367e:	85 ff                	test   %edi,%edi
  803680:	75 0b                	jne    80368d <__umoddi3+0xe9>
  803682:	b8 01 00 00 00       	mov    $0x1,%eax
  803687:	31 d2                	xor    %edx,%edx
  803689:	f7 f7                	div    %edi
  80368b:	89 c5                	mov    %eax,%ebp
  80368d:	89 f0                	mov    %esi,%eax
  80368f:	31 d2                	xor    %edx,%edx
  803691:	f7 f5                	div    %ebp
  803693:	89 c8                	mov    %ecx,%eax
  803695:	f7 f5                	div    %ebp
  803697:	89 d0                	mov    %edx,%eax
  803699:	e9 44 ff ff ff       	jmp    8035e2 <__umoddi3+0x3e>
  80369e:	66 90                	xchg   %ax,%ax
  8036a0:	89 c8                	mov    %ecx,%eax
  8036a2:	89 f2                	mov    %esi,%edx
  8036a4:	83 c4 1c             	add    $0x1c,%esp
  8036a7:	5b                   	pop    %ebx
  8036a8:	5e                   	pop    %esi
  8036a9:	5f                   	pop    %edi
  8036aa:	5d                   	pop    %ebp
  8036ab:	c3                   	ret    
  8036ac:	3b 04 24             	cmp    (%esp),%eax
  8036af:	72 06                	jb     8036b7 <__umoddi3+0x113>
  8036b1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8036b5:	77 0f                	ja     8036c6 <__umoddi3+0x122>
  8036b7:	89 f2                	mov    %esi,%edx
  8036b9:	29 f9                	sub    %edi,%ecx
  8036bb:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8036bf:	89 14 24             	mov    %edx,(%esp)
  8036c2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8036c6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8036ca:	8b 14 24             	mov    (%esp),%edx
  8036cd:	83 c4 1c             	add    $0x1c,%esp
  8036d0:	5b                   	pop    %ebx
  8036d1:	5e                   	pop    %esi
  8036d2:	5f                   	pop    %edi
  8036d3:	5d                   	pop    %ebp
  8036d4:	c3                   	ret    
  8036d5:	8d 76 00             	lea    0x0(%esi),%esi
  8036d8:	2b 04 24             	sub    (%esp),%eax
  8036db:	19 fa                	sbb    %edi,%edx
  8036dd:	89 d1                	mov    %edx,%ecx
  8036df:	89 c6                	mov    %eax,%esi
  8036e1:	e9 71 ff ff ff       	jmp    803657 <__umoddi3+0xb3>
  8036e6:	66 90                	xchg   %ax,%ax
  8036e8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8036ec:	72 ea                	jb     8036d8 <__umoddi3+0x134>
  8036ee:	89 d9                	mov    %ebx,%ecx
  8036f0:	e9 62 ff ff ff       	jmp    803657 <__umoddi3+0xb3>
