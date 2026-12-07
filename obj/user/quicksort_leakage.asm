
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
  800041:	e8 ef 24 00 00       	call   802535 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 00 38 80 00       	push   $0x803800
  80004e:	e8 fc 0a 00 00       	call   800b4f <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 02 38 80 00       	push   $0x803802
  80005e:	e8 ec 0a 00 00       	call   800b4f <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 1b 38 80 00       	push   $0x80381b
  80006e:	e8 dc 0a 00 00       	call   800b4f <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 02 38 80 00       	push   $0x803802
  80007e:	e8 cc 0a 00 00       	call   800b4f <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 00 38 80 00       	push   $0x803800
  80008e:	e8 bc 0a 00 00       	call   800b4f <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp

			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 34 38 80 00       	push   $0x803834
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
  8000c9:	68 54 38 80 00       	push   $0x803854
  8000ce:	e8 7c 0a 00 00       	call   800b4f <cprintf>
  8000d3:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000d6:	83 ec 0c             	sub    $0xc,%esp
  8000d9:	68 76 38 80 00       	push   $0x803876
  8000de:	e8 6c 0a 00 00       	call   800b4f <cprintf>
  8000e3:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000e6:	83 ec 0c             	sub    $0xc,%esp
  8000e9:	68 84 38 80 00       	push   $0x803884
  8000ee:	e8 5c 0a 00 00       	call   800b4f <cprintf>
  8000f3:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000f6:	83 ec 0c             	sub    $0xc,%esp
  8000f9:	68 93 38 80 00       	push   $0x803893
  8000fe:	e8 4c 0a 00 00       	call   800b4f <cprintf>
  800103:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  800106:	83 ec 0c             	sub    $0xc,%esp
  800109:	68 a3 38 80 00       	push   $0x8038a3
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
  80014d:	e8 fd 23 00 00       	call   80254f <sys_unlock_cons>

		Elements = malloc(sizeof(int) * NumOfElements) ;
  800152:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800155:	c1 e0 02             	shl    $0x2,%eax
  800158:	83 ec 0c             	sub    $0xc,%esp
  80015b:	50                   	push   %eax
  80015c:	e8 f9 1c 00 00       	call   801e5a <malloc>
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
  8001d5:	e8 5b 23 00 00       	call   802535 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001da:	83 ec 0c             	sub    $0xc,%esp
  8001dd:	68 ac 38 80 00       	push   $0x8038ac
  8001e2:	e8 68 09 00 00       	call   800b4f <cprintf>
  8001e7:	83 c4 10             	add    $0x10,%esp
			//		PrintElements(Elements, NumOfElements);
		}
		sys_unlock_cons();
  8001ea:	e8 60 23 00 00       	call   80254f <sys_unlock_cons>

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
  80020c:	68 e0 38 80 00       	push   $0x8038e0
  800211:	6a 51                	push   $0x51
  800213:	68 02 39 80 00       	push   $0x803902
  800218:	e8 64 06 00 00       	call   800881 <_panic>
		else
		{
			sys_lock_cons();
  80021d:	e8 13 23 00 00       	call   802535 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800222:	83 ec 0c             	sub    $0xc,%esp
  800225:	68 1c 39 80 00       	push   $0x80391c
  80022a:	e8 20 09 00 00       	call   800b4f <cprintf>
  80022f:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800232:	83 ec 0c             	sub    $0xc,%esp
  800235:	68 50 39 80 00       	push   $0x803950
  80023a:	e8 10 09 00 00       	call   800b4f <cprintf>
  80023f:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800242:	83 ec 0c             	sub    $0xc,%esp
  800245:	68 84 39 80 00       	push   $0x803984
  80024a:	e8 00 09 00 00       	call   800b4f <cprintf>
  80024f:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800252:	e8 f8 22 00 00       	call   80254f <sys_unlock_cons>
		}

		sys_lock_cons();
  800257:	e8 d9 22 00 00       	call   802535 <sys_lock_cons>
		{
			Chose = 0 ;
  80025c:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800260:	eb 42                	jmp    8002a4 <_main+0x26c>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800262:	83 ec 0c             	sub    $0xc,%esp
  800265:	68 b6 39 80 00       	push   $0x8039b6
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
  8002b0:	e8 9a 22 00 00       	call   80254f <sys_unlock_cons>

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
  800562:	68 00 38 80 00       	push   $0x803800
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
  800584:	68 d4 39 80 00       	push   $0x8039d4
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
  8005b2:	68 d9 39 80 00       	push   $0x8039d9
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
  8005d6:	e8 a2 20 00 00       	call   80267d <sys_cputc>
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
  8005e7:	e8 30 1f 00 00       	call   80251c <sys_cgetc>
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
  800610:	e8 98 21 00 00       	call   8027ad <sys_getenvindex>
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
  800681:	bb 5b 3b 80 00       	mov    $0x803b5b,%ebx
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
  8006b9:	e8 ef 22 00 00       	call   8029ad <sys_utilities>
  8006be:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8006c1:	e8 6f 1e 00 00       	call   802535 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8006c6:	83 ec 0c             	sub    $0xc,%esp
  8006c9:	68 f8 39 80 00       	push   $0x8039f8
  8006ce:	e8 7c 04 00 00       	call   800b4f <cprintf>
  8006d3:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8006d6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006d9:	85 c0                	test   %eax,%eax
  8006db:	74 58                	je     800735 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006dd:	e8 e9 22 00 00       	call   8029cb <sys_get_optimal_num_faults>
  8006e2:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006e5:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006eb:	bb bf 3b 80 00       	mov    $0x803bbf,%ebx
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
  800718:	e8 90 22 00 00       	call   8029ad <sys_utilities>
  80071d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800720:	83 ec 08             	sub    $0x8,%esp
  800723:	ff 75 dc             	pushl  -0x24(%ebp)
  800726:	68 20 3a 80 00       	push   $0x803a20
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
  800750:	68 44 3a 80 00       	push   $0x803a44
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
  800781:	68 70 3a 80 00       	push   $0x803a70
  800786:	e8 c4 03 00 00       	call   800b4f <cprintf>
  80078b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80078e:	a1 24 50 80 00       	mov    0x805024,%eax
  800793:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800799:	83 ec 08             	sub    $0x8,%esp
  80079c:	50                   	push   %eax
  80079d:	68 cd 3a 80 00       	push   $0x803acd
  8007a2:	e8 a8 03 00 00       	call   800b4f <cprintf>
  8007a7:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8007aa:	83 ec 0c             	sub    $0xc,%esp
  8007ad:	68 e6 3a 80 00       	push   $0x803ae6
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
  8007dc:	68 02 3b 80 00       	push   $0x803b02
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
  8007f5:	68 11 3b 80 00       	push   $0x803b11
  8007fa:	e8 50 03 00 00       	call   800b4f <cprintf>
  8007ff:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800802:	a1 24 50 80 00       	mov    0x805024,%eax
  800807:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80080d:	83 ec 08             	sub    $0x8,%esp
  800810:	50                   	push   %eax
  800811:	68 18 3b 80 00       	push   $0x803b18
  800816:	e8 34 03 00 00       	call   800b4f <cprintf>
  80081b:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80081e:	a1 24 50 80 00       	mov    0x805024,%eax
  800823:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800829:	83 ec 08             	sub    $0x8,%esp
  80082c:	50                   	push   %eax
  80082d:	68 38 3b 80 00       	push   $0x803b38
  800832:	e8 18 03 00 00       	call   800b4f <cprintf>
  800837:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80083a:	83 ec 0c             	sub    $0xc,%esp
  80083d:	68 f8 39 80 00       	push   $0x8039f8
  800842:	e8 08 03 00 00       	call   800b4f <cprintf>
  800847:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80084a:	e8 00 1d 00 00       	call   80254f <sys_unlock_cons>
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
  800868:	e8 0c 1f 00 00       	call   802779 <sys_destroy_env>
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
  800879:	e8 61 1f 00 00       	call   8027df <sys_exit_env>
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
  8008a2:	68 24 3c 80 00       	push   $0x803c24
  8008a7:	e8 a3 02 00 00       	call   800b4f <cprintf>
  8008ac:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8008af:	a1 04 50 80 00       	mov    0x805004,%eax
  8008b4:	83 ec 0c             	sub    $0xc,%esp
  8008b7:	ff 75 0c             	pushl  0xc(%ebp)
  8008ba:	ff 75 08             	pushl  0x8(%ebp)
  8008bd:	50                   	push   %eax
  8008be:	68 2c 3c 80 00       	push   $0x803c2c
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
  8008e4:	68 54 3c 80 00       	push   $0x803c54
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
  800913:	68 58 3c 80 00       	push   $0x803c58
  800918:	6a 26                	push   $0x26
  80091a:	68 a4 3c 80 00       	push   $0x803ca4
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
  8009e8:	68 b0 3c 80 00       	push   $0x803cb0
  8009ed:	6a 3a                	push   $0x3a
  8009ef:	68 a4 3c 80 00       	push   $0x803ca4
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
  800a5b:	68 04 3d 80 00       	push   $0x803d04
  800a60:	6a 44                	push   $0x44
  800a62:	68 a4 3c 80 00       	push   $0x803ca4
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
  800aba:	e8 32 1a 00 00       	call   8024f1 <sys_cputs>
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
  800b38:	e8 b4 19 00 00       	call   8024f1 <sys_cputs>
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
  800bc7:	e8 69 19 00 00       	call   802535 <sys_lock_cons>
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
  800be7:	e8 63 19 00 00       	call   80254f <sys_unlock_cons>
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
  800c31:	e8 5a 29 00 00       	call   803590 <__udivdi3>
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
  800c81:	e8 1a 2a 00 00       	call   8036a0 <__umoddi3>
  800c86:	83 c4 10             	add    $0x10,%esp
  800c89:	05 74 3f 80 00       	add    $0x803f74,%eax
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
  800ddc:	8b 04 85 98 3f 80 00 	mov    0x803f98(,%eax,4),%eax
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
  800ebd:	8b 34 9d e0 3d 80 00 	mov    0x803de0(,%ebx,4),%esi
  800ec4:	85 f6                	test   %esi,%esi
  800ec6:	75 19                	jne    800ee1 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ec8:	53                   	push   %ebx
  800ec9:	68 85 3f 80 00       	push   $0x803f85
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
  800ee2:	68 8e 3f 80 00       	push   $0x803f8e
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
  800f0f:	be 91 3f 80 00       	mov    $0x803f91,%esi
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
  80123a:	68 08 41 80 00       	push   $0x804108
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
  80127c:	68 0b 41 80 00       	push   $0x80410b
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
  80132d:	e8 03 12 00 00       	call   802535 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  801332:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801336:	74 13                	je     80134b <atomic_readline+0x24>
			cprintf("%s", prompt);
  801338:	83 ec 08             	sub    $0x8,%esp
  80133b:	ff 75 08             	pushl  0x8(%ebp)
  80133e:	68 08 41 80 00       	push   $0x804108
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
  801380:	68 0b 41 80 00       	push   $0x80410b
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
  801428:	e8 22 11 00 00       	call   80254f <sys_unlock_cons>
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
  801c4b:	e8 e9 0d 00 00       	call   802a39 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801c50:	e8 93 0c 00 00       	call   8028e8 <sys_get_uheap_strategy>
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
  801cb0:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801cb7:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cbc:	74 1d                	je     801cdb <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801cbe:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc1:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801cc8:	8b 55 08             	mov    0x8(%ebp),%edx
  801ccb:	8b 14 95 a0 51 98 00 	mov    0x9851a0(,%edx,4),%edx
  801cd2:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
  801cd9:	eb 0f                	jmp    801cea <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801cdb:	8b 45 08             	mov    0x8(%ebp),%eax
  801cde:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801ce5:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801cea:	8b 45 08             	mov    0x8(%ebp),%eax
  801ced:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801cf4:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cf9:	74 1d                	je     801d18 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801cfb:	8b 45 08             	mov    0x8(%ebp),%eax
  801cfe:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801d05:	8b 55 08             	mov    0x8(%ebp),%edx
  801d08:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801d0f:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801d16:	eb 0f                	jmp    801d27 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801d18:	8b 45 08             	mov    0x8(%ebp),%eax
  801d1b:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801d22:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801d27:	8b 45 08             	mov    0x8(%ebp),%eax
  801d2a:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801d31:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801d35:	8b 45 08             	mov    0x8(%ebp),%eax
  801d38:	c7 04 85 a0 51 98 00 	movl   $0xa0000000,0x9851a0(,%eax,4)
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
  801d4f:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)

    if (idxafter == UMAXXING)
  801d56:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801d5d:	75 1a                	jne    801d79 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801d5f:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801d65:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d68:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        UFirstGap = curgap;
  801d6f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d72:	a3 08 50 80 00       	mov    %eax,0x805008
  801d77:	eb 21                	jmp    801d9a <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801d79:	8b 45 08             	mov    0x8(%ebp),%eax
  801d7c:	8b 14 85 80 51 90 00 	mov    0x905180(,%eax,4),%edx
  801d83:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d86:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        unext[idxafter] = curgap;
  801d8d:	8b 45 08             	mov    0x8(%ebp),%eax
  801d90:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d93:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801d9a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d9d:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801da4:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801da9:	74 16                	je     801dc1 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801dab:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dae:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801db5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801db8:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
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
  801dda:	e8 7b 00 00 00       	call   801e5a <malloc>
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
  801e06:	c7 04 85 c0 51 a0 00 	movl   $0x1,0xa051c0(,%eax,4)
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
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  801e1c:	8b 45 08             	mov    0x8(%ebp),%eax
  801e1f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e22:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e25:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801e2a:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  801e2d:	ff 75 08             	pushl  0x8(%ebp)
  801e30:	e8 46 fe ff ff       	call   801c7b <ugetindex>
  801e35:	83 c4 04             	add    $0x4,%esp
  801e38:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  801e3b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e3e:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  801e45:	00 00 00 00 
	free(va);
  801e49:	83 ec 0c             	sub    $0xc,%esp
  801e4c:	ff 75 08             	pushl  0x8(%ebp)
  801e4f:	e8 50 02 00 00       	call   8020a4 <free>
  801e54:	83 c4 10             	add    $0x10,%esp
}
  801e57:	90                   	nop
  801e58:	c9                   	leave  
  801e59:	c3                   	ret    

00801e5a <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801e5a:	55                   	push   %ebp
  801e5b:	89 e5                	mov    %esp,%ebp
  801e5d:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801e60:	e8 d7 fd ff ff       	call   801c3c <uheap_init>
	if (size == 0) return NULL ;
  801e65:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801e69:	75 0a                	jne    801e75 <malloc+0x1b>
  801e6b:	b8 00 00 00 00       	mov    $0x0,%eax
  801e70:	e9 2d 02 00 00       	jmp    8020a2 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801e75:	8b 45 08             	mov    0x8(%ebp),%eax
  801e78:	83 c0 0a             	add    $0xa,%eax
  801e7b:	3d 00 08 00 00       	cmp    $0x800,%eax
  801e80:	77 13                	ja     801e95 <malloc+0x3b>
  801e82:	83 ec 0c             	sub    $0xc,%esp
  801e85:	ff 75 08             	pushl  0x8(%ebp)
  801e88:	e8 66 0c 00 00       	call   802af3 <alloc_block>
  801e8d:	83 c4 10             	add    $0x10,%esp
  801e90:	e9 0d 02 00 00       	jmp    8020a2 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801e95:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801e9c:	8b 55 08             	mov    0x8(%ebp),%edx
  801e9f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ea2:	01 d0                	add    %edx,%eax
  801ea4:	48                   	dec    %eax
  801ea5:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801ea8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801eab:	ba 00 00 00 00       	mov    $0x0,%edx
  801eb0:	f7 75 ec             	divl   -0x14(%ebp)
  801eb3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801eb6:	29 d0                	sub    %edx,%eax
  801eb8:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801ebb:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801ec2:	76 0a                	jbe    801ece <malloc+0x74>
  801ec4:	b8 00 00 00 00       	mov    $0x0,%eax
  801ec9:	e9 d4 01 00 00       	jmp    8020a2 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801ece:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801ed5:	a1 08 50 80 00       	mov    0x805008,%eax
  801eda:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801edd:	eb 4b                	jmp    801f2a <malloc+0xd0>
	{
		if(usz[cur] == size){
  801edf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ee2:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801ee9:	3b 45 08             	cmp    0x8(%ebp),%eax
  801eec:	75 08                	jne    801ef6 <malloc+0x9c>
			mx = cur;
  801eee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ef1:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801ef4:	eb 3d                	jmp    801f33 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801ef6:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801efd:	74 18                	je     801f17 <malloc+0xbd>
  801eff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f02:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801f09:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f0c:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f13:	39 c2                	cmp    %eax,%edx
  801f15:	73 06                	jae    801f1d <malloc+0xc3>
  801f17:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f1a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801f1d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801f20:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f27:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801f2a:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801f31:	75 ac                	jne    801edf <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801f33:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f3a:	0f 84 a3 00 00 00    	je     801fe3 <malloc+0x189>
  801f40:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f43:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f4a:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f4d:	0f 86 90 00 00 00    	jbe    801fe3 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801f53:	83 ec 0c             	sub    $0xc,%esp
  801f56:	ff 75 f0             	pushl  -0x10(%ebp)
  801f59:	e8 3c fd ff ff       	call   801c9a <ugetaddr>
  801f5e:	83 c4 10             	add    $0x10,%esp
  801f61:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801f64:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f67:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f6e:	2b 45 08             	sub    0x8(%ebp),%eax
  801f71:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801f74:	8b 45 08             	mov    0x8(%ebp),%eax
  801f77:	c1 e8 0c             	shr    $0xc,%eax
  801f7a:	89 c2                	mov    %eax,%edx
  801f7c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f7f:	01 d0                	add    %edx,%eax
  801f81:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801f84:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f87:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801f8e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801f91:	83 ec 0c             	sub    $0xc,%esp
  801f94:	ff 75 f0             	pushl  -0x10(%ebp)
  801f97:	e8 0e fd ff ff       	call   801caa <uremgap>
  801f9c:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f9f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fa2:	8b 55 08             	mov    0x8(%ebp),%edx
  801fa5:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  801fac:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801faf:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801fb2:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  801fb9:	83 ec 08             	sub    $0x8,%esp
  801fbc:	ff 75 dc             	pushl  -0x24(%ebp)
  801fbf:	ff 75 d8             	pushl  -0x28(%ebp)
  801fc2:	e8 7f fd ff ff       	call   801d46 <uaddgap>
  801fc7:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801fca:	83 ec 08             	sub    $0x8,%esp
  801fcd:	ff 75 08             	pushl  0x8(%ebp)
  801fd0:	ff 75 e4             	pushl  -0x1c(%ebp)
  801fd3:	e8 45 0a 00 00       	call   802a1d <sys_allocate_user_mem>
  801fd8:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fdb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801fde:	e9 bf 00 00 00       	jmp    8020a2 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801fe3:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801fea:	74 51                	je     80203d <malloc+0x1e3>
  801fec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fef:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801ff6:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ff9:	75 42                	jne    80203d <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801ffb:	83 ec 0c             	sub    $0xc,%esp
  801ffe:	ff 75 f0             	pushl  -0x10(%ebp)
  802001:	e8 94 fc ff ff       	call   801c9a <ugetaddr>
  802006:	83 c4 10             	add    $0x10,%esp
  802009:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  80200c:	83 ec 0c             	sub    $0xc,%esp
  80200f:	ff 75 f0             	pushl  -0x10(%ebp)
  802012:	e8 93 fc ff ff       	call   801caa <uremgap>
  802017:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80201a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80201d:	8b 55 08             	mov    0x8(%ebp),%edx
  802020:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  802027:	83 ec 08             	sub    $0x8,%esp
  80202a:	ff 75 08             	pushl  0x8(%ebp)
  80202d:	ff 75 d4             	pushl  -0x2c(%ebp)
  802030:	e8 e8 09 00 00       	call   802a1d <sys_allocate_user_mem>
  802035:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802038:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80203b:	eb 65                	jmp    8020a2 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80203d:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802042:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802047:	29 c2                	sub    %eax,%edx
  802049:	89 d0                	mov    %edx,%eax
  80204b:	3b 45 08             	cmp    0x8(%ebp),%eax
  80204e:	73 07                	jae    802057 <malloc+0x1fd>
  802050:	b8 00 00 00 00       	mov    $0x0,%eax
  802055:	eb 4b                	jmp    8020a2 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  802057:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80205c:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80205f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802062:	83 ec 0c             	sub    $0xc,%esp
  802065:	50                   	push   %eax
  802066:	e8 10 fc ff ff       	call   801c7b <ugetindex>
  80206b:	83 c4 10             	add    $0x10,%esp
  80206e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  802071:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802074:	8b 55 08             	mov    0x8(%ebp),%edx
  802077:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  80207e:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  802084:	8b 45 08             	mov    0x8(%ebp),%eax
  802087:	01 d0                	add    %edx,%eax
  802089:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  80208e:	83 ec 08             	sub    $0x8,%esp
  802091:	ff 75 08             	pushl  0x8(%ebp)
  802094:	ff 75 d0             	pushl  -0x30(%ebp)
  802097:	e8 81 09 00 00       	call   802a1d <sys_allocate_user_mem>
  80209c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80209f:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  8020a2:	c9                   	leave  
  8020a3:	c3                   	ret    

008020a4 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  8020a4:	55                   	push   %ebp
  8020a5:	89 e5                	mov    %esp,%ebp
  8020a7:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  8020aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8020ad:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8020b0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020b3:	85 c0                	test   %eax,%eax
  8020b5:	0f 89 fd 01 00 00    	jns    8022b8 <free+0x214>
  8020bb:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8020c0:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8020c3:	0f 83 ef 01 00 00    	jae    8022b8 <free+0x214>
  8020c9:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8020cd:	0f 84 e5 01 00 00    	je     8022b8 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8020d3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8020d6:	50                   	push   %eax
  8020d7:	e8 9f fb ff ff       	call   801c7b <ugetindex>
  8020dc:	83 c4 04             	add    $0x4,%esp
  8020df:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8020e2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8020e5:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  8020ec:	85 c0                	test   %eax,%eax
  8020ee:	74 13                	je     802103 <free+0x5f>
		free_block(virtual_address);
  8020f0:	83 ec 0c             	sub    $0xc,%esp
  8020f3:	ff 75 08             	pushl  0x8(%ebp)
  8020f6:	e8 ae 0e 00 00       	call   802fa9 <free_block>
  8020fb:	83 c4 10             	add    $0x10,%esp
		return;
  8020fe:	e9 b9 01 00 00       	jmp    8022bc <free+0x218>
	}
	uint32 size = usz[index];
  802103:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802106:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80210d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802110:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802113:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802116:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80211d:	a1 08 50 80 00       	mov    0x805008,%eax
  802122:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802125:	eb 1b                	jmp    802142 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802127:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80212a:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80212d:	73 1e                	jae    80214d <free+0xa9>
  80212f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802132:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802135:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802138:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80213f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802142:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802149:	75 dc                	jne    802127 <free+0x83>
  80214b:	eb 01                	jmp    80214e <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80214d:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80214e:	83 ec 08             	sub    $0x8,%esp
  802151:	ff 75 e0             	pushl  -0x20(%ebp)
  802154:	ff 75 f0             	pushl  -0x10(%ebp)
  802157:	e8 ea fb ff ff       	call   801d46 <uaddgap>
  80215c:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80215f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802162:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802169:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80216c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80216f:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  802176:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802179:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  802180:	74 55                	je     8021d7 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802182:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802185:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80218c:	c1 e8 0c             	shr    $0xc,%eax
  80218f:	89 c2                	mov    %eax,%edx
  802191:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802194:	01 d0                	add    %edx,%eax
  802196:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802199:	75 3c                	jne    8021d7 <free+0x133>
			usz[cur] += usz[nxt];
  80219b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80219e:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  8021a5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021a8:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8021af:	01 c2                	add    %eax,%edx
  8021b1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8021b4:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  8021bb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8021be:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8021c5:	00 00 00 00 
			uremgap(nxt);
  8021c9:	83 ec 0c             	sub    $0xc,%esp
  8021cc:	ff 75 dc             	pushl  -0x24(%ebp)
  8021cf:	e8 d6 fa ff ff       	call   801caa <uremgap>
  8021d4:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8021d7:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8021de:	74 5b                	je     80223b <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8021e0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021e3:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8021ea:	c1 e8 0c             	shr    $0xc,%eax
  8021ed:	89 c2                	mov    %eax,%edx
  8021ef:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021f2:	01 d0                	add    %edx,%eax
  8021f4:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8021f7:	75 42                	jne    80223b <free+0x197>
			usz[prv] += usz[cur];
  8021f9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8021fc:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802203:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802206:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80220d:	01 c2                	add    %eax,%edx
  80220f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802212:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  802219:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80221c:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802223:	00 00 00 00 
			uremgap(cur);
  802227:	83 ec 0c             	sub    $0xc,%esp
  80222a:	ff 75 e0             	pushl  -0x20(%ebp)
  80222d:	e8 78 fa ff ff       	call   801caa <uremgap>
  802232:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802235:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802238:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80223b:	83 ec 08             	sub    $0x8,%esp
  80223e:	ff 75 e4             	pushl  -0x1c(%ebp)
  802241:	ff 75 ec             	pushl  -0x14(%ebp)
  802244:	e8 b8 07 00 00       	call   802a01 <sys_free_user_mem>
  802249:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80224c:	eb 5c                	jmp    8022aa <free+0x206>
		uint32 tmp = ULastGap;
  80224e:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802253:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802256:	83 ec 0c             	sub    $0xc,%esp
  802259:	ff 75 d4             	pushl  -0x2c(%ebp)
  80225c:	e8 39 fa ff ff       	call   801c9a <ugetaddr>
  802261:	83 c4 10             	add    $0x10,%esp
  802264:	89 c2                	mov    %eax,%edx
  802266:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802269:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802270:	01 c2                	add    %eax,%edx
  802272:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802277:	39 c2                	cmp    %eax,%edx
  802279:	75 40                	jne    8022bb <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  80227b:	83 ec 0c             	sub    $0xc,%esp
  80227e:	ff 75 d4             	pushl  -0x2c(%ebp)
  802281:	e8 14 fa ff ff       	call   801c9a <ugetaddr>
  802286:	83 c4 10             	add    $0x10,%esp
  802289:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  80228e:	83 ec 0c             	sub    $0xc,%esp
  802291:	ff 75 d4             	pushl  -0x2c(%ebp)
  802294:	e8 11 fa ff ff       	call   801caa <uremgap>
  802299:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  80229c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80229f:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8022a6:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8022aa:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8022af:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8022b4:	75 98                	jne    80224e <free+0x1aa>
  8022b6:	eb 04                	jmp    8022bc <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8022b8:	90                   	nop
  8022b9:	eb 01                	jmp    8022bc <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8022bb:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8022bc:	c9                   	leave  
  8022bd:	c3                   	ret    

008022be <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8022be:	55                   	push   %ebp
  8022bf:	89 e5                	mov    %esp,%ebp
  8022c1:	83 ec 38             	sub    $0x38,%esp
  8022c4:	8b 45 10             	mov    0x10(%ebp),%eax
  8022c7:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022ca:	e8 6d f9 ff ff       	call   801c3c <uheap_init>
	if (size == 0) return NULL ;
  8022cf:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8022d3:	75 0a                	jne    8022df <smalloc+0x21>
  8022d5:	b8 00 00 00 00       	mov    $0x0,%eax
  8022da:	e9 93 00 00 00       	jmp    802372 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8022df:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8022e6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022e9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022ec:	01 d0                	add    %edx,%eax
  8022ee:	48                   	dec    %eax
  8022ef:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8022f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022f5:	ba 00 00 00 00       	mov    $0x0,%edx
  8022fa:	f7 75 f4             	divl   -0xc(%ebp)
  8022fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802300:	29 d0                	sub    %edx,%eax
  802302:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802305:	83 ec 0c             	sub    $0xc,%esp
  802308:	ff 75 ec             	pushl  -0x14(%ebp)
  80230b:	e8 4a fb ff ff       	call   801e5a <malloc>
  802310:	83 c4 10             	add    $0x10,%esp
  802313:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802316:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80231a:	75 07                	jne    802323 <smalloc+0x65>
  80231c:	b8 00 00 00 00       	mov    $0x0,%eax
  802321:	eb 4f                	jmp    802372 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802323:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802327:	ff 75 e8             	pushl  -0x18(%ebp)
  80232a:	50                   	push   %eax
  80232b:	ff 75 0c             	pushl  0xc(%ebp)
  80232e:	ff 75 08             	pushl  0x8(%ebp)
  802331:	e8 87 03 00 00       	call   8026bd <sys_create_shared_object>
  802336:	83 c4 10             	add    $0x10,%esp
  802339:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  80233c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802340:	7f 15                	jg     802357 <smalloc+0x99>
		free(va);
  802342:	83 ec 0c             	sub    $0xc,%esp
  802345:	ff 75 e8             	pushl  -0x18(%ebp)
  802348:	e8 57 fd ff ff       	call   8020a4 <free>
  80234d:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802350:	b8 00 00 00 00       	mov    $0x0,%eax
  802355:	eb 1b                	jmp    802372 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  802357:	83 ec 0c             	sub    $0xc,%esp
  80235a:	ff 75 e8             	pushl  -0x18(%ebp)
  80235d:	e8 19 f9 ff ff       	call   801c7b <ugetindex>
  802362:	83 c4 10             	add    $0x10,%esp
  802365:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802368:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  80236f:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802372:	c9                   	leave  
  802373:	c3                   	ret    

00802374 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802374:	55                   	push   %ebp
  802375:	89 e5                	mov    %esp,%ebp
  802377:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80237a:	e8 bd f8 ff ff       	call   801c3c <uheap_init>
	//==============================================================
	int size = 0;
  80237f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802386:	8b 45 08             	mov    0x8(%ebp),%eax
  802389:	83 ec 04             	sub    $0x4,%esp
  80238c:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80238f:	52                   	push   %edx
  802390:	ff 75 0c             	pushl  0xc(%ebp)
  802393:	50                   	push   %eax
  802394:	e8 4e 03 00 00       	call   8026e7 <sys_get_share_info>
  802399:	83 c4 10             	add    $0x10,%esp
  80239c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  80239f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8023a3:	7f 0a                	jg     8023af <sget+0x3b>
  8023a5:	b8 00 00 00 00       	mov    $0x0,%eax
  8023aa:	e9 91 00 00 00       	jmp    802440 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  8023af:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8023b6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023b9:	89 c2                	mov    %eax,%edx
  8023bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023be:	01 d0                	add    %edx,%eax
  8023c0:	48                   	dec    %eax
  8023c1:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8023c4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023c7:	ba 00 00 00 00       	mov    $0x0,%edx
  8023cc:	f7 75 f0             	divl   -0x10(%ebp)
  8023cf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023d2:	29 d0                	sub    %edx,%eax
  8023d4:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8023d7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023da:	83 ec 0c             	sub    $0xc,%esp
  8023dd:	50                   	push   %eax
  8023de:	e8 77 fa ff ff       	call   801e5a <malloc>
  8023e3:	83 c4 10             	add    $0x10,%esp
  8023e6:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8023e9:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8023ed:	75 07                	jne    8023f6 <sget+0x82>
  8023ef:	b8 00 00 00 00       	mov    $0x0,%eax
  8023f4:	eb 4a                	jmp    802440 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  8023f6:	83 ec 08             	sub    $0x8,%esp
  8023f9:	ff 75 e8             	pushl  -0x18(%ebp)
  8023fc:	ff 75 f4             	pushl  -0xc(%ebp)
  8023ff:	e8 01 03 00 00       	call   802705 <sys_get_shared_object>
  802404:	83 c4 10             	add    $0x10,%esp
  802407:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  80240a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80240e:	74 15                	je     802425 <sget+0xb1>
		free(va);
  802410:	83 ec 0c             	sub    $0xc,%esp
  802413:	ff 75 e8             	pushl  -0x18(%ebp)
  802416:	e8 89 fc ff ff       	call   8020a4 <free>
  80241b:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80241e:	b8 00 00 00 00       	mov    $0x0,%eax
  802423:	eb 1b                	jmp    802440 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  802425:	83 ec 0c             	sub    $0xc,%esp
  802428:	ff 75 e8             	pushl  -0x18(%ebp)
  80242b:	e8 4b f8 ff ff       	call   801c7b <ugetindex>
  802430:	83 c4 10             	add    $0x10,%esp
  802433:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802436:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  80243d:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802440:	c9                   	leave  
  802441:	c3                   	ret    

00802442 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802442:	55                   	push   %ebp
  802443:	89 e5                	mov    %esp,%ebp
  802445:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  802448:	8b 45 08             	mov    0x8(%ebp),%eax
  80244b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80244e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802451:	85 c0                	test   %eax,%eax
  802453:	79 6b                	jns    8024c0 <sfree+0x7e>
  802455:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80245a:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  80245d:	73 61                	jae    8024c0 <sfree+0x7e>
  80245f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802462:	25 ff 0f 00 00       	and    $0xfff,%eax
  802467:	85 c0                	test   %eax,%eax
  802469:	75 55                	jne    8024c0 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  80246b:	ff 75 08             	pushl  0x8(%ebp)
  80246e:	e8 08 f8 ff ff       	call   801c7b <ugetindex>
  802473:	83 c4 04             	add    $0x4,%esp
  802476:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  802479:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80247c:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802483:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  802486:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80248a:	74 37                	je     8024c3 <sfree+0x81>
  80248c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80248f:	83 ec 08             	sub    $0x8,%esp
  802492:	ff 75 08             	pushl  0x8(%ebp)
  802495:	50                   	push   %eax
  802496:	e8 87 02 00 00       	call   802722 <sys_delete_shared_object>
  80249b:	83 c4 10             	add    $0x10,%esp
  80249e:	85 c0                	test   %eax,%eax
  8024a0:	75 21                	jne    8024c3 <sfree+0x81>
	Shared_ID[i]=0;
  8024a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024a5:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8024ac:	00 00 00 00 
	free(virtual_address);
  8024b0:	83 ec 0c             	sub    $0xc,%esp
  8024b3:	ff 75 08             	pushl  0x8(%ebp)
  8024b6:	e8 e9 fb ff ff       	call   8020a4 <free>
  8024bb:	83 c4 10             	add    $0x10,%esp
  8024be:	eb 04                	jmp    8024c4 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8024c0:	90                   	nop
  8024c1:	eb 01                	jmp    8024c4 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8024c3:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  8024c4:	c9                   	leave  
  8024c5:	c3                   	ret    

008024c6 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8024c6:	55                   	push   %ebp
  8024c7:	89 e5                	mov    %esp,%ebp
  8024c9:	57                   	push   %edi
  8024ca:	56                   	push   %esi
  8024cb:	53                   	push   %ebx
  8024cc:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8024cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8024d2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024d5:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024d8:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8024db:	8b 7d 18             	mov    0x18(%ebp),%edi
  8024de:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8024e1:	cd 30                	int    $0x30
  8024e3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8024e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8024e9:	83 c4 10             	add    $0x10,%esp
  8024ec:	5b                   	pop    %ebx
  8024ed:	5e                   	pop    %esi
  8024ee:	5f                   	pop    %edi
  8024ef:	5d                   	pop    %ebp
  8024f0:	c3                   	ret    

008024f1 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8024f1:	55                   	push   %ebp
  8024f2:	89 e5                	mov    %esp,%ebp
  8024f4:	83 ec 04             	sub    $0x4,%esp
  8024f7:	8b 45 10             	mov    0x10(%ebp),%eax
  8024fa:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8024fd:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802500:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802504:	8b 45 08             	mov    0x8(%ebp),%eax
  802507:	6a 00                	push   $0x0
  802509:	51                   	push   %ecx
  80250a:	52                   	push   %edx
  80250b:	ff 75 0c             	pushl  0xc(%ebp)
  80250e:	50                   	push   %eax
  80250f:	6a 00                	push   $0x0
  802511:	e8 b0 ff ff ff       	call   8024c6 <syscall>
  802516:	83 c4 18             	add    $0x18,%esp
}
  802519:	90                   	nop
  80251a:	c9                   	leave  
  80251b:	c3                   	ret    

0080251c <sys_cgetc>:

int
sys_cgetc(void)
{
  80251c:	55                   	push   %ebp
  80251d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80251f:	6a 00                	push   $0x0
  802521:	6a 00                	push   $0x0
  802523:	6a 00                	push   $0x0
  802525:	6a 00                	push   $0x0
  802527:	6a 00                	push   $0x0
  802529:	6a 02                	push   $0x2
  80252b:	e8 96 ff ff ff       	call   8024c6 <syscall>
  802530:	83 c4 18             	add    $0x18,%esp
}
  802533:	c9                   	leave  
  802534:	c3                   	ret    

00802535 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802535:	55                   	push   %ebp
  802536:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802538:	6a 00                	push   $0x0
  80253a:	6a 00                	push   $0x0
  80253c:	6a 00                	push   $0x0
  80253e:	6a 00                	push   $0x0
  802540:	6a 00                	push   $0x0
  802542:	6a 03                	push   $0x3
  802544:	e8 7d ff ff ff       	call   8024c6 <syscall>
  802549:	83 c4 18             	add    $0x18,%esp
}
  80254c:	90                   	nop
  80254d:	c9                   	leave  
  80254e:	c3                   	ret    

0080254f <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80254f:	55                   	push   %ebp
  802550:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802552:	6a 00                	push   $0x0
  802554:	6a 00                	push   $0x0
  802556:	6a 00                	push   $0x0
  802558:	6a 00                	push   $0x0
  80255a:	6a 00                	push   $0x0
  80255c:	6a 04                	push   $0x4
  80255e:	e8 63 ff ff ff       	call   8024c6 <syscall>
  802563:	83 c4 18             	add    $0x18,%esp
}
  802566:	90                   	nop
  802567:	c9                   	leave  
  802568:	c3                   	ret    

00802569 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802569:	55                   	push   %ebp
  80256a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80256c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80256f:	8b 45 08             	mov    0x8(%ebp),%eax
  802572:	6a 00                	push   $0x0
  802574:	6a 00                	push   $0x0
  802576:	6a 00                	push   $0x0
  802578:	52                   	push   %edx
  802579:	50                   	push   %eax
  80257a:	6a 08                	push   $0x8
  80257c:	e8 45 ff ff ff       	call   8024c6 <syscall>
  802581:	83 c4 18             	add    $0x18,%esp
}
  802584:	c9                   	leave  
  802585:	c3                   	ret    

00802586 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802586:	55                   	push   %ebp
  802587:	89 e5                	mov    %esp,%ebp
  802589:	56                   	push   %esi
  80258a:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80258b:	8b 75 18             	mov    0x18(%ebp),%esi
  80258e:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802591:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802594:	8b 55 0c             	mov    0xc(%ebp),%edx
  802597:	8b 45 08             	mov    0x8(%ebp),%eax
  80259a:	56                   	push   %esi
  80259b:	53                   	push   %ebx
  80259c:	51                   	push   %ecx
  80259d:	52                   	push   %edx
  80259e:	50                   	push   %eax
  80259f:	6a 09                	push   $0x9
  8025a1:	e8 20 ff ff ff       	call   8024c6 <syscall>
  8025a6:	83 c4 18             	add    $0x18,%esp
}
  8025a9:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8025ac:	5b                   	pop    %ebx
  8025ad:	5e                   	pop    %esi
  8025ae:	5d                   	pop    %ebp
  8025af:	c3                   	ret    

008025b0 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8025b0:	55                   	push   %ebp
  8025b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8025b3:	6a 00                	push   $0x0
  8025b5:	6a 00                	push   $0x0
  8025b7:	6a 00                	push   $0x0
  8025b9:	6a 00                	push   $0x0
  8025bb:	ff 75 08             	pushl  0x8(%ebp)
  8025be:	6a 0a                	push   $0xa
  8025c0:	e8 01 ff ff ff       	call   8024c6 <syscall>
  8025c5:	83 c4 18             	add    $0x18,%esp
}
  8025c8:	c9                   	leave  
  8025c9:	c3                   	ret    

008025ca <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8025ca:	55                   	push   %ebp
  8025cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8025cd:	6a 00                	push   $0x0
  8025cf:	6a 00                	push   $0x0
  8025d1:	6a 00                	push   $0x0
  8025d3:	ff 75 0c             	pushl  0xc(%ebp)
  8025d6:	ff 75 08             	pushl  0x8(%ebp)
  8025d9:	6a 0b                	push   $0xb
  8025db:	e8 e6 fe ff ff       	call   8024c6 <syscall>
  8025e0:	83 c4 18             	add    $0x18,%esp
}
  8025e3:	c9                   	leave  
  8025e4:	c3                   	ret    

008025e5 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8025e5:	55                   	push   %ebp
  8025e6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8025e8:	6a 00                	push   $0x0
  8025ea:	6a 00                	push   $0x0
  8025ec:	6a 00                	push   $0x0
  8025ee:	6a 00                	push   $0x0
  8025f0:	6a 00                	push   $0x0
  8025f2:	6a 0c                	push   $0xc
  8025f4:	e8 cd fe ff ff       	call   8024c6 <syscall>
  8025f9:	83 c4 18             	add    $0x18,%esp
}
  8025fc:	c9                   	leave  
  8025fd:	c3                   	ret    

008025fe <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8025fe:	55                   	push   %ebp
  8025ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802601:	6a 00                	push   $0x0
  802603:	6a 00                	push   $0x0
  802605:	6a 00                	push   $0x0
  802607:	6a 00                	push   $0x0
  802609:	6a 00                	push   $0x0
  80260b:	6a 0d                	push   $0xd
  80260d:	e8 b4 fe ff ff       	call   8024c6 <syscall>
  802612:	83 c4 18             	add    $0x18,%esp
}
  802615:	c9                   	leave  
  802616:	c3                   	ret    

00802617 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802617:	55                   	push   %ebp
  802618:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80261a:	6a 00                	push   $0x0
  80261c:	6a 00                	push   $0x0
  80261e:	6a 00                	push   $0x0
  802620:	6a 00                	push   $0x0
  802622:	6a 00                	push   $0x0
  802624:	6a 0e                	push   $0xe
  802626:	e8 9b fe ff ff       	call   8024c6 <syscall>
  80262b:	83 c4 18             	add    $0x18,%esp
}
  80262e:	c9                   	leave  
  80262f:	c3                   	ret    

00802630 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802630:	55                   	push   %ebp
  802631:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802633:	6a 00                	push   $0x0
  802635:	6a 00                	push   $0x0
  802637:	6a 00                	push   $0x0
  802639:	6a 00                	push   $0x0
  80263b:	6a 00                	push   $0x0
  80263d:	6a 0f                	push   $0xf
  80263f:	e8 82 fe ff ff       	call   8024c6 <syscall>
  802644:	83 c4 18             	add    $0x18,%esp
}
  802647:	c9                   	leave  
  802648:	c3                   	ret    

00802649 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802649:	55                   	push   %ebp
  80264a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80264c:	6a 00                	push   $0x0
  80264e:	6a 00                	push   $0x0
  802650:	6a 00                	push   $0x0
  802652:	6a 00                	push   $0x0
  802654:	ff 75 08             	pushl  0x8(%ebp)
  802657:	6a 10                	push   $0x10
  802659:	e8 68 fe ff ff       	call   8024c6 <syscall>
  80265e:	83 c4 18             	add    $0x18,%esp
}
  802661:	c9                   	leave  
  802662:	c3                   	ret    

00802663 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802663:	55                   	push   %ebp
  802664:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802666:	6a 00                	push   $0x0
  802668:	6a 00                	push   $0x0
  80266a:	6a 00                	push   $0x0
  80266c:	6a 00                	push   $0x0
  80266e:	6a 00                	push   $0x0
  802670:	6a 11                	push   $0x11
  802672:	e8 4f fe ff ff       	call   8024c6 <syscall>
  802677:	83 c4 18             	add    $0x18,%esp
}
  80267a:	90                   	nop
  80267b:	c9                   	leave  
  80267c:	c3                   	ret    

0080267d <sys_cputc>:

void
sys_cputc(const char c)
{
  80267d:	55                   	push   %ebp
  80267e:	89 e5                	mov    %esp,%ebp
  802680:	83 ec 04             	sub    $0x4,%esp
  802683:	8b 45 08             	mov    0x8(%ebp),%eax
  802686:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802689:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80268d:	6a 00                	push   $0x0
  80268f:	6a 00                	push   $0x0
  802691:	6a 00                	push   $0x0
  802693:	6a 00                	push   $0x0
  802695:	50                   	push   %eax
  802696:	6a 01                	push   $0x1
  802698:	e8 29 fe ff ff       	call   8024c6 <syscall>
  80269d:	83 c4 18             	add    $0x18,%esp
}
  8026a0:	90                   	nop
  8026a1:	c9                   	leave  
  8026a2:	c3                   	ret    

008026a3 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8026a3:	55                   	push   %ebp
  8026a4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8026a6:	6a 00                	push   $0x0
  8026a8:	6a 00                	push   $0x0
  8026aa:	6a 00                	push   $0x0
  8026ac:	6a 00                	push   $0x0
  8026ae:	6a 00                	push   $0x0
  8026b0:	6a 14                	push   $0x14
  8026b2:	e8 0f fe ff ff       	call   8024c6 <syscall>
  8026b7:	83 c4 18             	add    $0x18,%esp
}
  8026ba:	90                   	nop
  8026bb:	c9                   	leave  
  8026bc:	c3                   	ret    

008026bd <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8026bd:	55                   	push   %ebp
  8026be:	89 e5                	mov    %esp,%ebp
  8026c0:	83 ec 04             	sub    $0x4,%esp
  8026c3:	8b 45 10             	mov    0x10(%ebp),%eax
  8026c6:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8026c9:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8026cc:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8026d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8026d3:	6a 00                	push   $0x0
  8026d5:	51                   	push   %ecx
  8026d6:	52                   	push   %edx
  8026d7:	ff 75 0c             	pushl  0xc(%ebp)
  8026da:	50                   	push   %eax
  8026db:	6a 15                	push   $0x15
  8026dd:	e8 e4 fd ff ff       	call   8024c6 <syscall>
  8026e2:	83 c4 18             	add    $0x18,%esp
}
  8026e5:	c9                   	leave  
  8026e6:	c3                   	ret    

008026e7 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8026e7:	55                   	push   %ebp
  8026e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8026ea:	8b 55 10             	mov    0x10(%ebp),%edx
  8026ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8026f0:	6a 00                	push   $0x0
  8026f2:	6a 00                	push   $0x0
  8026f4:	52                   	push   %edx
  8026f5:	50                   	push   %eax
  8026f6:	ff 75 08             	pushl  0x8(%ebp)
  8026f9:	6a 16                	push   $0x16
  8026fb:	e8 c6 fd ff ff       	call   8024c6 <syscall>
  802700:	83 c4 18             	add    $0x18,%esp
}
  802703:	c9                   	leave  
  802704:	c3                   	ret    

00802705 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802705:	55                   	push   %ebp
  802706:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802708:	8b 55 0c             	mov    0xc(%ebp),%edx
  80270b:	8b 45 08             	mov    0x8(%ebp),%eax
  80270e:	6a 00                	push   $0x0
  802710:	6a 00                	push   $0x0
  802712:	6a 00                	push   $0x0
  802714:	52                   	push   %edx
  802715:	50                   	push   %eax
  802716:	6a 17                	push   $0x17
  802718:	e8 a9 fd ff ff       	call   8024c6 <syscall>
  80271d:	83 c4 18             	add    $0x18,%esp
}
  802720:	c9                   	leave  
  802721:	c3                   	ret    

00802722 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802722:	55                   	push   %ebp
  802723:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802725:	8b 55 0c             	mov    0xc(%ebp),%edx
  802728:	8b 45 08             	mov    0x8(%ebp),%eax
  80272b:	6a 00                	push   $0x0
  80272d:	6a 00                	push   $0x0
  80272f:	6a 00                	push   $0x0
  802731:	52                   	push   %edx
  802732:	50                   	push   %eax
  802733:	6a 18                	push   $0x18
  802735:	e8 8c fd ff ff       	call   8024c6 <syscall>
  80273a:	83 c4 18             	add    $0x18,%esp
}
  80273d:	c9                   	leave  
  80273e:	c3                   	ret    

0080273f <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80273f:	55                   	push   %ebp
  802740:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802742:	8b 45 08             	mov    0x8(%ebp),%eax
  802745:	6a 00                	push   $0x0
  802747:	ff 75 14             	pushl  0x14(%ebp)
  80274a:	ff 75 10             	pushl  0x10(%ebp)
  80274d:	ff 75 0c             	pushl  0xc(%ebp)
  802750:	50                   	push   %eax
  802751:	6a 19                	push   $0x19
  802753:	e8 6e fd ff ff       	call   8024c6 <syscall>
  802758:	83 c4 18             	add    $0x18,%esp
}
  80275b:	c9                   	leave  
  80275c:	c3                   	ret    

0080275d <sys_run_env>:

void sys_run_env(int32 envId)
{
  80275d:	55                   	push   %ebp
  80275e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802760:	8b 45 08             	mov    0x8(%ebp),%eax
  802763:	6a 00                	push   $0x0
  802765:	6a 00                	push   $0x0
  802767:	6a 00                	push   $0x0
  802769:	6a 00                	push   $0x0
  80276b:	50                   	push   %eax
  80276c:	6a 1a                	push   $0x1a
  80276e:	e8 53 fd ff ff       	call   8024c6 <syscall>
  802773:	83 c4 18             	add    $0x18,%esp
}
  802776:	90                   	nop
  802777:	c9                   	leave  
  802778:	c3                   	ret    

00802779 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802779:	55                   	push   %ebp
  80277a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80277c:	8b 45 08             	mov    0x8(%ebp),%eax
  80277f:	6a 00                	push   $0x0
  802781:	6a 00                	push   $0x0
  802783:	6a 00                	push   $0x0
  802785:	6a 00                	push   $0x0
  802787:	50                   	push   %eax
  802788:	6a 1b                	push   $0x1b
  80278a:	e8 37 fd ff ff       	call   8024c6 <syscall>
  80278f:	83 c4 18             	add    $0x18,%esp
}
  802792:	c9                   	leave  
  802793:	c3                   	ret    

00802794 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802794:	55                   	push   %ebp
  802795:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802797:	6a 00                	push   $0x0
  802799:	6a 00                	push   $0x0
  80279b:	6a 00                	push   $0x0
  80279d:	6a 00                	push   $0x0
  80279f:	6a 00                	push   $0x0
  8027a1:	6a 05                	push   $0x5
  8027a3:	e8 1e fd ff ff       	call   8024c6 <syscall>
  8027a8:	83 c4 18             	add    $0x18,%esp
}
  8027ab:	c9                   	leave  
  8027ac:	c3                   	ret    

008027ad <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8027ad:	55                   	push   %ebp
  8027ae:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8027b0:	6a 00                	push   $0x0
  8027b2:	6a 00                	push   $0x0
  8027b4:	6a 00                	push   $0x0
  8027b6:	6a 00                	push   $0x0
  8027b8:	6a 00                	push   $0x0
  8027ba:	6a 06                	push   $0x6
  8027bc:	e8 05 fd ff ff       	call   8024c6 <syscall>
  8027c1:	83 c4 18             	add    $0x18,%esp
}
  8027c4:	c9                   	leave  
  8027c5:	c3                   	ret    

008027c6 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8027c6:	55                   	push   %ebp
  8027c7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8027c9:	6a 00                	push   $0x0
  8027cb:	6a 00                	push   $0x0
  8027cd:	6a 00                	push   $0x0
  8027cf:	6a 00                	push   $0x0
  8027d1:	6a 00                	push   $0x0
  8027d3:	6a 07                	push   $0x7
  8027d5:	e8 ec fc ff ff       	call   8024c6 <syscall>
  8027da:	83 c4 18             	add    $0x18,%esp
}
  8027dd:	c9                   	leave  
  8027de:	c3                   	ret    

008027df <sys_exit_env>:


void sys_exit_env(void)
{
  8027df:	55                   	push   %ebp
  8027e0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8027e2:	6a 00                	push   $0x0
  8027e4:	6a 00                	push   $0x0
  8027e6:	6a 00                	push   $0x0
  8027e8:	6a 00                	push   $0x0
  8027ea:	6a 00                	push   $0x0
  8027ec:	6a 1c                	push   $0x1c
  8027ee:	e8 d3 fc ff ff       	call   8024c6 <syscall>
  8027f3:	83 c4 18             	add    $0x18,%esp
}
  8027f6:	90                   	nop
  8027f7:	c9                   	leave  
  8027f8:	c3                   	ret    

008027f9 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8027f9:	55                   	push   %ebp
  8027fa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8027fc:	6a 00                	push   $0x0
  8027fe:	6a 00                	push   $0x0
  802800:	ff 75 10             	pushl  0x10(%ebp)
  802803:	ff 75 0c             	pushl  0xc(%ebp)
  802806:	ff 75 08             	pushl  0x8(%ebp)
  802809:	6a 13                	push   $0x13
  80280b:	e8 b6 fc ff ff       	call   8024c6 <syscall>
  802810:	83 c4 18             	add    $0x18,%esp
	return ;
  802813:	90                   	nop
}
  802814:	c9                   	leave  
  802815:	c3                   	ret    

00802816 <sys_rcr2>:
uint32 sys_rcr2()
{
  802816:	55                   	push   %ebp
  802817:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802819:	6a 00                	push   $0x0
  80281b:	6a 00                	push   $0x0
  80281d:	6a 00                	push   $0x0
  80281f:	6a 00                	push   $0x0
  802821:	6a 00                	push   $0x0
  802823:	6a 1e                	push   $0x1e
  802825:	e8 9c fc ff ff       	call   8024c6 <syscall>
  80282a:	83 c4 18             	add    $0x18,%esp
}
  80282d:	c9                   	leave  
  80282e:	c3                   	ret    

0080282f <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80282f:	55                   	push   %ebp
  802830:	89 e5                	mov    %esp,%ebp
  802832:	83 ec 04             	sub    $0x4,%esp
  802835:	8b 45 08             	mov    0x8(%ebp),%eax
  802838:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80283b:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80283f:	6a 00                	push   $0x0
  802841:	6a 00                	push   $0x0
  802843:	6a 00                	push   $0x0
  802845:	6a 00                	push   $0x0
  802847:	50                   	push   %eax
  802848:	6a 1f                	push   $0x1f
  80284a:	e8 77 fc ff ff       	call   8024c6 <syscall>
  80284f:	83 c4 18             	add    $0x18,%esp
	return ;
  802852:	90                   	nop
}
  802853:	c9                   	leave  
  802854:	c3                   	ret    

00802855 <rsttst>:
void rsttst()
{
  802855:	55                   	push   %ebp
  802856:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802858:	6a 00                	push   $0x0
  80285a:	6a 00                	push   $0x0
  80285c:	6a 00                	push   $0x0
  80285e:	6a 00                	push   $0x0
  802860:	6a 00                	push   $0x0
  802862:	6a 21                	push   $0x21
  802864:	e8 5d fc ff ff       	call   8024c6 <syscall>
  802869:	83 c4 18             	add    $0x18,%esp
	return ;
  80286c:	90                   	nop
}
  80286d:	c9                   	leave  
  80286e:	c3                   	ret    

0080286f <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80286f:	55                   	push   %ebp
  802870:	89 e5                	mov    %esp,%ebp
  802872:	83 ec 04             	sub    $0x4,%esp
  802875:	8b 45 14             	mov    0x14(%ebp),%eax
  802878:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80287b:	8b 55 18             	mov    0x18(%ebp),%edx
  80287e:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802882:	52                   	push   %edx
  802883:	50                   	push   %eax
  802884:	ff 75 10             	pushl  0x10(%ebp)
  802887:	ff 75 0c             	pushl  0xc(%ebp)
  80288a:	ff 75 08             	pushl  0x8(%ebp)
  80288d:	6a 20                	push   $0x20
  80288f:	e8 32 fc ff ff       	call   8024c6 <syscall>
  802894:	83 c4 18             	add    $0x18,%esp
	return ;
  802897:	90                   	nop
}
  802898:	c9                   	leave  
  802899:	c3                   	ret    

0080289a <chktst>:
void chktst(uint32 n)
{
  80289a:	55                   	push   %ebp
  80289b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80289d:	6a 00                	push   $0x0
  80289f:	6a 00                	push   $0x0
  8028a1:	6a 00                	push   $0x0
  8028a3:	6a 00                	push   $0x0
  8028a5:	ff 75 08             	pushl  0x8(%ebp)
  8028a8:	6a 22                	push   $0x22
  8028aa:	e8 17 fc ff ff       	call   8024c6 <syscall>
  8028af:	83 c4 18             	add    $0x18,%esp
	return ;
  8028b2:	90                   	nop
}
  8028b3:	c9                   	leave  
  8028b4:	c3                   	ret    

008028b5 <inctst>:

void inctst()
{
  8028b5:	55                   	push   %ebp
  8028b6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8028b8:	6a 00                	push   $0x0
  8028ba:	6a 00                	push   $0x0
  8028bc:	6a 00                	push   $0x0
  8028be:	6a 00                	push   $0x0
  8028c0:	6a 00                	push   $0x0
  8028c2:	6a 23                	push   $0x23
  8028c4:	e8 fd fb ff ff       	call   8024c6 <syscall>
  8028c9:	83 c4 18             	add    $0x18,%esp
	return ;
  8028cc:	90                   	nop
}
  8028cd:	c9                   	leave  
  8028ce:	c3                   	ret    

008028cf <gettst>:
uint32 gettst()
{
  8028cf:	55                   	push   %ebp
  8028d0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8028d2:	6a 00                	push   $0x0
  8028d4:	6a 00                	push   $0x0
  8028d6:	6a 00                	push   $0x0
  8028d8:	6a 00                	push   $0x0
  8028da:	6a 00                	push   $0x0
  8028dc:	6a 24                	push   $0x24
  8028de:	e8 e3 fb ff ff       	call   8024c6 <syscall>
  8028e3:	83 c4 18             	add    $0x18,%esp
}
  8028e6:	c9                   	leave  
  8028e7:	c3                   	ret    

008028e8 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8028e8:	55                   	push   %ebp
  8028e9:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8028eb:	6a 00                	push   $0x0
  8028ed:	6a 00                	push   $0x0
  8028ef:	6a 00                	push   $0x0
  8028f1:	6a 00                	push   $0x0
  8028f3:	6a 00                	push   $0x0
  8028f5:	6a 25                	push   $0x25
  8028f7:	e8 ca fb ff ff       	call   8024c6 <syscall>
  8028fc:	83 c4 18             	add    $0x18,%esp
  8028ff:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802904:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802909:	c9                   	leave  
  80290a:	c3                   	ret    

0080290b <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80290b:	55                   	push   %ebp
  80290c:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80290e:	8b 45 08             	mov    0x8(%ebp),%eax
  802911:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802916:	6a 00                	push   $0x0
  802918:	6a 00                	push   $0x0
  80291a:	6a 00                	push   $0x0
  80291c:	6a 00                	push   $0x0
  80291e:	ff 75 08             	pushl  0x8(%ebp)
  802921:	6a 26                	push   $0x26
  802923:	e8 9e fb ff ff       	call   8024c6 <syscall>
  802928:	83 c4 18             	add    $0x18,%esp
	return ;
  80292b:	90                   	nop
}
  80292c:	c9                   	leave  
  80292d:	c3                   	ret    

0080292e <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80292e:	55                   	push   %ebp
  80292f:	89 e5                	mov    %esp,%ebp
  802931:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802932:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802935:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802938:	8b 55 0c             	mov    0xc(%ebp),%edx
  80293b:	8b 45 08             	mov    0x8(%ebp),%eax
  80293e:	6a 00                	push   $0x0
  802940:	53                   	push   %ebx
  802941:	51                   	push   %ecx
  802942:	52                   	push   %edx
  802943:	50                   	push   %eax
  802944:	6a 27                	push   $0x27
  802946:	e8 7b fb ff ff       	call   8024c6 <syscall>
  80294b:	83 c4 18             	add    $0x18,%esp
}
  80294e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802951:	c9                   	leave  
  802952:	c3                   	ret    

00802953 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802953:	55                   	push   %ebp
  802954:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802956:	8b 55 0c             	mov    0xc(%ebp),%edx
  802959:	8b 45 08             	mov    0x8(%ebp),%eax
  80295c:	6a 00                	push   $0x0
  80295e:	6a 00                	push   $0x0
  802960:	6a 00                	push   $0x0
  802962:	52                   	push   %edx
  802963:	50                   	push   %eax
  802964:	6a 28                	push   $0x28
  802966:	e8 5b fb ff ff       	call   8024c6 <syscall>
  80296b:	83 c4 18             	add    $0x18,%esp
}
  80296e:	c9                   	leave  
  80296f:	c3                   	ret    

00802970 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802970:	55                   	push   %ebp
  802971:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802973:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802976:	8b 55 0c             	mov    0xc(%ebp),%edx
  802979:	8b 45 08             	mov    0x8(%ebp),%eax
  80297c:	6a 00                	push   $0x0
  80297e:	51                   	push   %ecx
  80297f:	ff 75 10             	pushl  0x10(%ebp)
  802982:	52                   	push   %edx
  802983:	50                   	push   %eax
  802984:	6a 29                	push   $0x29
  802986:	e8 3b fb ff ff       	call   8024c6 <syscall>
  80298b:	83 c4 18             	add    $0x18,%esp
}
  80298e:	c9                   	leave  
  80298f:	c3                   	ret    

00802990 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802990:	55                   	push   %ebp
  802991:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802993:	6a 00                	push   $0x0
  802995:	6a 00                	push   $0x0
  802997:	ff 75 10             	pushl  0x10(%ebp)
  80299a:	ff 75 0c             	pushl  0xc(%ebp)
  80299d:	ff 75 08             	pushl  0x8(%ebp)
  8029a0:	6a 12                	push   $0x12
  8029a2:	e8 1f fb ff ff       	call   8024c6 <syscall>
  8029a7:	83 c4 18             	add    $0x18,%esp
	return ;
  8029aa:	90                   	nop
}
  8029ab:	c9                   	leave  
  8029ac:	c3                   	ret    

008029ad <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8029ad:	55                   	push   %ebp
  8029ae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8029b0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8029b6:	6a 00                	push   $0x0
  8029b8:	6a 00                	push   $0x0
  8029ba:	6a 00                	push   $0x0
  8029bc:	52                   	push   %edx
  8029bd:	50                   	push   %eax
  8029be:	6a 2a                	push   $0x2a
  8029c0:	e8 01 fb ff ff       	call   8024c6 <syscall>
  8029c5:	83 c4 18             	add    $0x18,%esp
	return;
  8029c8:	90                   	nop
}
  8029c9:	c9                   	leave  
  8029ca:	c3                   	ret    

008029cb <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8029cb:	55                   	push   %ebp
  8029cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8029ce:	6a 00                	push   $0x0
  8029d0:	6a 00                	push   $0x0
  8029d2:	6a 00                	push   $0x0
  8029d4:	6a 00                	push   $0x0
  8029d6:	6a 00                	push   $0x0
  8029d8:	6a 2b                	push   $0x2b
  8029da:	e8 e7 fa ff ff       	call   8024c6 <syscall>
  8029df:	83 c4 18             	add    $0x18,%esp
}
  8029e2:	c9                   	leave  
  8029e3:	c3                   	ret    

008029e4 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8029e4:	55                   	push   %ebp
  8029e5:	89 e5                	mov    %esp,%ebp
  8029e7:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8029ea:	83 ec 04             	sub    $0x4,%esp
  8029ed:	68 1b 41 80 00       	push   $0x80411b
  8029f2:	68 0a 01 00 00       	push   $0x10a
  8029f7:	68 2b 41 80 00       	push   $0x80412b
  8029fc:	e8 80 de ff ff       	call   800881 <_panic>

00802a01 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802a01:	55                   	push   %ebp
  802a02:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802a04:	6a 00                	push   $0x0
  802a06:	6a 00                	push   $0x0
  802a08:	6a 00                	push   $0x0
  802a0a:	ff 75 0c             	pushl  0xc(%ebp)
  802a0d:	ff 75 08             	pushl  0x8(%ebp)
  802a10:	6a 33                	push   $0x33
  802a12:	e8 af fa ff ff       	call   8024c6 <syscall>
  802a17:	83 c4 18             	add    $0x18,%esp
	return;
  802a1a:	90                   	nop
}
  802a1b:	c9                   	leave  
  802a1c:	c3                   	ret    

00802a1d <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802a1d:	55                   	push   %ebp
  802a1e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802a20:	6a 00                	push   $0x0
  802a22:	6a 00                	push   $0x0
  802a24:	6a 00                	push   $0x0
  802a26:	ff 75 0c             	pushl  0xc(%ebp)
  802a29:	ff 75 08             	pushl  0x8(%ebp)
  802a2c:	6a 34                	push   $0x34
  802a2e:	e8 93 fa ff ff       	call   8024c6 <syscall>
  802a33:	83 c4 18             	add    $0x18,%esp
	return ;
  802a36:	90                   	nop
}
  802a37:	c9                   	leave  
  802a38:	c3                   	ret    

00802a39 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802a39:	55                   	push   %ebp
  802a3a:	89 e5                	mov    %esp,%ebp
  802a3c:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802a3f:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802a46:	eb 36                	jmp    802a7e <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802a48:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a4b:	c1 e0 04             	shl    $0x4,%eax
  802a4e:	05 60 50 80 00       	add    $0x805060,%eax
  802a53:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802a59:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a5c:	c1 e0 04             	shl    $0x4,%eax
  802a5f:	05 64 50 80 00       	add    $0x805064,%eax
  802a64:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802a6a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a6d:	c1 e0 04             	shl    $0x4,%eax
  802a70:	05 6c 50 80 00       	add    $0x80506c,%eax
  802a75:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802a7b:	ff 45 fc             	incl   -0x4(%ebp)
  802a7e:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802a82:	7e c4                	jle    802a48 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802a84:	90                   	nop
  802a85:	c9                   	leave  
  802a86:	c3                   	ret    

00802a87 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802a87:	55                   	push   %ebp
  802a88:	89 e5                	mov    %esp,%ebp
  802a8a:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802a8d:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802a94:	eb 24                	jmp    802aba <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802a96:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a99:	c1 e0 04             	shl    $0x4,%eax
  802a9c:	05 6c 50 80 00       	add    $0x80506c,%eax
  802aa1:	8b 00                	mov    (%eax),%eax
  802aa3:	83 ec 04             	sub    $0x4,%esp
  802aa6:	50                   	push   %eax
  802aa7:	ff 75 f4             	pushl  -0xc(%ebp)
  802aaa:	68 3c 41 80 00       	push   $0x80413c
  802aaf:	e8 9b e0 ff ff       	call   800b4f <cprintf>
  802ab4:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802ab7:	ff 45 f4             	incl   -0xc(%ebp)
  802aba:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802abe:	7e d6                	jle    802a96 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802ac0:	90                   	nop
  802ac1:	c9                   	leave  
  802ac2:	c3                   	ret    

00802ac3 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802ac3:	55                   	push   %ebp
  802ac4:	89 e5                	mov    %esp,%ebp
  802ac6:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802ac9:	8b 45 08             	mov    0x8(%ebp),%eax
  802acc:	83 e8 0a             	sub    $0xa,%eax
  802acf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802ad2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802ad5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802ad8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802adb:	8a 00                	mov    (%eax),%al
  802add:	0f b6 c0             	movzbl %al,%eax
  802ae0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802ae3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ae6:	ba 01 00 00 00       	mov    $0x1,%edx
  802aeb:	88 c1                	mov    %al,%cl
  802aed:	d3 e2                	shl    %cl,%edx
  802aef:	89 d0                	mov    %edx,%eax

}
  802af1:	c9                   	leave  
  802af2:	c3                   	ret    

00802af3 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802af3:	55                   	push   %ebp
  802af4:	89 e5                	mov    %esp,%ebp
  802af6:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802af9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802afd:	75 0a                	jne    802b09 <alloc_block+0x16>
  802aff:	b8 00 00 00 00       	mov    $0x0,%eax
  802b04:	e9 9e 04 00 00       	jmp    802fa7 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802b09:	8b 45 08             	mov    0x8(%ebp),%eax
  802b0c:	83 c0 0a             	add    $0xa,%eax
  802b0f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802b12:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802b19:	eb 1e                	jmp    802b39 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802b1b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b1e:	ba 01 00 00 00       	mov    $0x1,%edx
  802b23:	88 c1                	mov    %al,%cl
  802b25:	d3 e2                	shl    %cl,%edx
  802b27:	89 d0                	mov    %edx,%eax
  802b29:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802b2c:	72 08                	jb     802b36 <alloc_block+0x43>
			level=i;
  802b2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b31:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802b34:	eb 09                	jmp    802b3f <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802b36:	ff 45 f0             	incl   -0x10(%ebp)
  802b39:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802b3d:	7e dc                	jle    802b1b <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802b3f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802b46:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b49:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802b4c:	eb 23                	jmp    802b71 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802b4e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b51:	c1 e0 04             	shl    $0x4,%eax
  802b54:	05 6c 50 80 00       	add    $0x80506c,%eax
  802b59:	8b 00                	mov    (%eax),%eax
  802b5b:	85 c0                	test   %eax,%eax
  802b5d:	74 0f                	je     802b6e <alloc_block+0x7b>
			found = 1;
  802b5f:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802b66:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b69:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802b6c:	eb 09                	jmp    802b77 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802b6e:	ff 45 e4             	incl   -0x1c(%ebp)
  802b71:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802b75:	7e d7                	jle    802b4e <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802b77:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802b7b:	0f 85 4e 03 00 00    	jne    802ecf <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802b81:	e8 46 f2 ff ff       	call   801dcc <create_buddy_space>
  802b86:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802b89:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802b8d:	75 0a                	jne    802b99 <alloc_block+0xa6>
  802b8f:	b8 00 00 00 00       	mov    $0x0,%eax
  802b94:	e9 0e 04 00 00       	jmp    802fa7 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802b99:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802b9c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802b9f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ba2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802ba5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ba8:	05 00 08 00 00       	add    $0x800,%eax
  802bad:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802bb0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802bb3:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802bb6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb9:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802bbd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bc0:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802bc3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802bc6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802bca:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802bcd:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802bd0:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802bd4:	75 14                	jne    802bea <alloc_block+0xf7>
  802bd6:	83 ec 04             	sub    $0x4,%esp
  802bd9:	68 4c 41 80 00       	push   $0x80414c
  802bde:	6a 5a                	push   $0x5a
  802be0:	68 6f 41 80 00       	push   $0x80416f
  802be5:	e8 97 dc ff ff       	call   800881 <_panic>
  802bea:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802bf0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802bf3:	89 50 02             	mov    %edx,0x2(%eax)
  802bf6:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802bf9:	8b 40 02             	mov    0x2(%eax),%eax
  802bfc:	85 c0                	test   %eax,%eax
  802bfe:	74 0d                	je     802c0d <alloc_block+0x11a>
  802c00:	a1 10 51 80 00       	mov    0x805110,%eax
  802c05:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802c08:	89 50 06             	mov    %edx,0x6(%eax)
  802c0b:	eb 08                	jmp    802c15 <alloc_block+0x122>
  802c0d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c10:	a3 14 51 80 00       	mov    %eax,0x805114
  802c15:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c18:	a3 10 51 80 00       	mov    %eax,0x805110
  802c1d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c20:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c27:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802c2c:	40                   	inc    %eax
  802c2d:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802c32:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802c36:	75 14                	jne    802c4c <alloc_block+0x159>
  802c38:	83 ec 04             	sub    $0x4,%esp
  802c3b:	68 4c 41 80 00       	push   $0x80414c
  802c40:	6a 5b                	push   $0x5b
  802c42:	68 6f 41 80 00       	push   $0x80416f
  802c47:	e8 35 dc ff ff       	call   800881 <_panic>
  802c4c:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802c52:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c55:	89 50 02             	mov    %edx,0x2(%eax)
  802c58:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c5b:	8b 40 02             	mov    0x2(%eax),%eax
  802c5e:	85 c0                	test   %eax,%eax
  802c60:	74 0d                	je     802c6f <alloc_block+0x17c>
  802c62:	a1 10 51 80 00       	mov    0x805110,%eax
  802c67:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802c6a:	89 50 06             	mov    %edx,0x6(%eax)
  802c6d:	eb 08                	jmp    802c77 <alloc_block+0x184>
  802c6f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c72:	a3 14 51 80 00       	mov    %eax,0x805114
  802c77:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c7a:	a3 10 51 80 00       	mov    %eax,0x805110
  802c7f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c82:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c89:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802c8e:	40                   	inc    %eax
  802c8f:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802c94:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802c9b:	e9 2f 02 00 00       	jmp    802ecf <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802ca0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ca3:	c1 e0 04             	shl    $0x4,%eax
  802ca6:	05 60 50 80 00       	add    $0x805060,%eax
  802cab:	8b 00                	mov    (%eax),%eax
  802cad:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802cb0:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802cb4:	75 14                	jne    802cca <alloc_block+0x1d7>
  802cb6:	83 ec 04             	sub    $0x4,%esp
  802cb9:	68 87 41 80 00       	push   $0x804187
  802cbe:	6a 62                	push   $0x62
  802cc0:	68 6f 41 80 00       	push   $0x80416f
  802cc5:	e8 b7 db ff ff       	call   800881 <_panic>
  802cca:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ccd:	8b 40 02             	mov    0x2(%eax),%eax
  802cd0:	85 c0                	test   %eax,%eax
  802cd2:	74 11                	je     802ce5 <alloc_block+0x1f2>
  802cd4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cd7:	8b 40 02             	mov    0x2(%eax),%eax
  802cda:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802cdd:	8b 52 06             	mov    0x6(%edx),%edx
  802ce0:	89 50 06             	mov    %edx,0x6(%eax)
  802ce3:	eb 14                	jmp    802cf9 <alloc_block+0x206>
  802ce5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ce8:	8b 40 06             	mov    0x6(%eax),%eax
  802ceb:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802cee:	c1 e2 04             	shl    $0x4,%edx
  802cf1:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802cf7:	89 02                	mov    %eax,(%edx)
  802cf9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cfc:	8b 40 06             	mov    0x6(%eax),%eax
  802cff:	85 c0                	test   %eax,%eax
  802d01:	74 11                	je     802d14 <alloc_block+0x221>
  802d03:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d06:	8b 40 06             	mov    0x6(%eax),%eax
  802d09:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d0c:	8b 52 02             	mov    0x2(%edx),%edx
  802d0f:	89 50 02             	mov    %edx,0x2(%eax)
  802d12:	eb 14                	jmp    802d28 <alloc_block+0x235>
  802d14:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d17:	8b 40 02             	mov    0x2(%eax),%eax
  802d1a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d1d:	c1 e2 04             	shl    $0x4,%edx
  802d20:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802d26:	89 02                	mov    %eax,(%edx)
  802d28:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d2b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d32:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d35:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d3c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d3f:	c1 e0 04             	shl    $0x4,%eax
  802d42:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d47:	8b 00                	mov    (%eax),%eax
  802d49:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d4c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d4f:	c1 e0 04             	shl    $0x4,%eax
  802d52:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d57:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802d59:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d5c:	48                   	dec    %eax
  802d5d:	ba 01 00 00 00       	mov    $0x1,%edx
  802d62:	88 c1                	mov    %al,%cl
  802d64:	d3 e2                	shl    %cl,%edx
  802d66:	89 d0                	mov    %edx,%eax
  802d68:	89 c2                	mov    %eax,%edx
  802d6a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d6d:	31 d0                	xor    %edx,%eax
  802d6f:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802d72:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d75:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802d78:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d7b:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d7e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d81:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802d83:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d86:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802d8a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d8d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802d91:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d94:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d97:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d9a:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802d9c:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802da0:	75 14                	jne    802db6 <alloc_block+0x2c3>
  802da2:	83 ec 04             	sub    $0x4,%esp
  802da5:	68 4c 41 80 00       	push   $0x80414c
  802daa:	6a 69                	push   $0x69
  802dac:	68 6f 41 80 00       	push   $0x80416f
  802db1:	e8 cb da ff ff       	call   800881 <_panic>
  802db6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802db9:	48                   	dec    %eax
  802dba:	c1 e0 04             	shl    $0x4,%eax
  802dbd:	05 60 50 80 00       	add    $0x805060,%eax
  802dc2:	8b 10                	mov    (%eax),%edx
  802dc4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802dc7:	89 50 02             	mov    %edx,0x2(%eax)
  802dca:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802dcd:	8b 40 02             	mov    0x2(%eax),%eax
  802dd0:	85 c0                	test   %eax,%eax
  802dd2:	74 16                	je     802dea <alloc_block+0x2f7>
  802dd4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dd7:	48                   	dec    %eax
  802dd8:	c1 e0 04             	shl    $0x4,%eax
  802ddb:	05 60 50 80 00       	add    $0x805060,%eax
  802de0:	8b 00                	mov    (%eax),%eax
  802de2:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802de5:	89 50 06             	mov    %edx,0x6(%eax)
  802de8:	eb 12                	jmp    802dfc <alloc_block+0x309>
  802dea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ded:	48                   	dec    %eax
  802dee:	c1 e0 04             	shl    $0x4,%eax
  802df1:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802df7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802dfa:	89 02                	mov    %eax,(%edx)
  802dfc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dff:	48                   	dec    %eax
  802e00:	c1 e0 04             	shl    $0x4,%eax
  802e03:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802e09:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e0c:	89 02                	mov    %eax,(%edx)
  802e0e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e11:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e18:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e1b:	48                   	dec    %eax
  802e1c:	89 c2                	mov    %eax,%edx
  802e1e:	c1 e2 04             	shl    $0x4,%edx
  802e21:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802e27:	8b 12                	mov    (%edx),%edx
  802e29:	42                   	inc    %edx
  802e2a:	c1 e0 04             	shl    $0x4,%eax
  802e2d:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e32:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802e34:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802e38:	75 14                	jne    802e4e <alloc_block+0x35b>
  802e3a:	83 ec 04             	sub    $0x4,%esp
  802e3d:	68 4c 41 80 00       	push   $0x80414c
  802e42:	6a 6a                	push   $0x6a
  802e44:	68 6f 41 80 00       	push   $0x80416f
  802e49:	e8 33 da ff ff       	call   800881 <_panic>
  802e4e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e51:	48                   	dec    %eax
  802e52:	c1 e0 04             	shl    $0x4,%eax
  802e55:	05 60 50 80 00       	add    $0x805060,%eax
  802e5a:	8b 10                	mov    (%eax),%edx
  802e5c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e5f:	89 50 02             	mov    %edx,0x2(%eax)
  802e62:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e65:	8b 40 02             	mov    0x2(%eax),%eax
  802e68:	85 c0                	test   %eax,%eax
  802e6a:	74 16                	je     802e82 <alloc_block+0x38f>
  802e6c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e6f:	48                   	dec    %eax
  802e70:	c1 e0 04             	shl    $0x4,%eax
  802e73:	05 60 50 80 00       	add    $0x805060,%eax
  802e78:	8b 00                	mov    (%eax),%eax
  802e7a:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802e7d:	89 50 06             	mov    %edx,0x6(%eax)
  802e80:	eb 12                	jmp    802e94 <alloc_block+0x3a1>
  802e82:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e85:	48                   	dec    %eax
  802e86:	c1 e0 04             	shl    $0x4,%eax
  802e89:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802e8f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e92:	89 02                	mov    %eax,(%edx)
  802e94:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e97:	48                   	dec    %eax
  802e98:	c1 e0 04             	shl    $0x4,%eax
  802e9b:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802ea1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ea4:	89 02                	mov    %eax,(%edx)
  802ea6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ea9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802eb0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eb3:	48                   	dec    %eax
  802eb4:	89 c2                	mov    %eax,%edx
  802eb6:	c1 e2 04             	shl    $0x4,%edx
  802eb9:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802ebf:	8b 12                	mov    (%edx),%edx
  802ec1:	42                   	inc    %edx
  802ec2:	c1 e0 04             	shl    $0x4,%eax
  802ec5:	05 6c 50 80 00       	add    $0x80506c,%eax
  802eca:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802ecc:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802ecf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ed2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ed5:	0f 87 c5 fd ff ff    	ja     802ca0 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802edb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ede:	c1 e0 04             	shl    $0x4,%eax
  802ee1:	05 60 50 80 00       	add    $0x805060,%eax
  802ee6:	8b 00                	mov    (%eax),%eax
  802ee8:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802eeb:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802eef:	75 14                	jne    802f05 <alloc_block+0x412>
  802ef1:	83 ec 04             	sub    $0x4,%esp
  802ef4:	68 87 41 80 00       	push   $0x804187
  802ef9:	6a 6e                	push   $0x6e
  802efb:	68 6f 41 80 00       	push   $0x80416f
  802f00:	e8 7c d9 ff ff       	call   800881 <_panic>
  802f05:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f08:	8b 40 02             	mov    0x2(%eax),%eax
  802f0b:	85 c0                	test   %eax,%eax
  802f0d:	74 11                	je     802f20 <alloc_block+0x42d>
  802f0f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f12:	8b 40 02             	mov    0x2(%eax),%eax
  802f15:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802f18:	8b 52 06             	mov    0x6(%edx),%edx
  802f1b:	89 50 06             	mov    %edx,0x6(%eax)
  802f1e:	eb 14                	jmp    802f34 <alloc_block+0x441>
  802f20:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f23:	8b 40 06             	mov    0x6(%eax),%eax
  802f26:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f29:	c1 e2 04             	shl    $0x4,%edx
  802f2c:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802f32:	89 02                	mov    %eax,(%edx)
  802f34:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f37:	8b 40 06             	mov    0x6(%eax),%eax
  802f3a:	85 c0                	test   %eax,%eax
  802f3c:	74 11                	je     802f4f <alloc_block+0x45c>
  802f3e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f41:	8b 40 06             	mov    0x6(%eax),%eax
  802f44:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802f47:	8b 52 02             	mov    0x2(%edx),%edx
  802f4a:	89 50 02             	mov    %edx,0x2(%eax)
  802f4d:	eb 14                	jmp    802f63 <alloc_block+0x470>
  802f4f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f52:	8b 40 02             	mov    0x2(%eax),%eax
  802f55:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f58:	c1 e2 04             	shl    $0x4,%edx
  802f5b:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802f61:	89 02                	mov    %eax,(%edx)
  802f63:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f66:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f6d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f70:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f77:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f7a:	c1 e0 04             	shl    $0x4,%eax
  802f7d:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f82:	8b 00                	mov    (%eax),%eax
  802f84:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f87:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f8a:	c1 e0 04             	shl    $0x4,%eax
  802f8d:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f92:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802f94:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f97:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802f9b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f9e:	83 c0 0a             	add    $0xa,%eax
  802fa1:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802fa4:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802fa7:	c9                   	leave  
  802fa8:	c3                   	ret    

00802fa9 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802fa9:	55                   	push   %ebp
  802faa:	89 e5                	mov    %esp,%ebp
  802fac:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802faf:	8b 45 08             	mov    0x8(%ebp),%eax
  802fb2:	83 e8 0a             	sub    $0xa,%eax
  802fb5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802fb8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fbb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802fbe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fc1:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802fc5:	e9 1a 01 00 00       	jmp    8030e4 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802fca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fcd:	83 c0 0a             	add    $0xa,%eax
  802fd0:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802fd3:	ff 75 ec             	pushl  -0x14(%ebp)
  802fd6:	e8 e8 fa ff ff       	call   802ac3 <get_block_size>
  802fdb:	83 c4 04             	add    $0x4,%esp
  802fde:	33 45 f4             	xor    -0xc(%ebp),%eax
  802fe1:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802fe4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802fe7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802fea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fed:	8a 40 01             	mov    0x1(%eax),%al
  802ff0:	3c 01                	cmp    $0x1,%al
  802ff2:	0f 85 f9 00 00 00    	jne    8030f1 <free_block+0x148>
  802ff8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ffb:	8a 10                	mov    (%eax),%dl
  802ffd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803000:	8a 00                	mov    (%eax),%al
  803002:	38 c2                	cmp    %al,%dl
  803004:	0f 85 e7 00 00 00    	jne    8030f1 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80300a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80300d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803010:	73 06                	jae    803018 <free_block+0x6f>
  803012:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803015:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803018:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80301c:	75 17                	jne    803035 <free_block+0x8c>
  80301e:	83 ec 04             	sub    $0x4,%esp
  803021:	68 87 41 80 00       	push   $0x804187
  803026:	68 83 00 00 00       	push   $0x83
  80302b:	68 6f 41 80 00       	push   $0x80416f
  803030:	e8 4c d8 ff ff       	call   800881 <_panic>
  803035:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803038:	8b 40 02             	mov    0x2(%eax),%eax
  80303b:	85 c0                	test   %eax,%eax
  80303d:	74 11                	je     803050 <free_block+0xa7>
  80303f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803042:	8b 40 02             	mov    0x2(%eax),%eax
  803045:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803048:	8b 52 06             	mov    0x6(%edx),%edx
  80304b:	89 50 06             	mov    %edx,0x6(%eax)
  80304e:	eb 19                	jmp    803069 <free_block+0xc0>
  803050:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803053:	8a 00                	mov    (%eax),%al
  803055:	0f b6 d0             	movzbl %al,%edx
  803058:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80305b:	8b 40 06             	mov    0x6(%eax),%eax
  80305e:	c1 e2 04             	shl    $0x4,%edx
  803061:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803067:	89 02                	mov    %eax,(%edx)
  803069:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80306c:	8b 40 06             	mov    0x6(%eax),%eax
  80306f:	85 c0                	test   %eax,%eax
  803071:	74 11                	je     803084 <free_block+0xdb>
  803073:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803076:	8b 40 06             	mov    0x6(%eax),%eax
  803079:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80307c:	8b 52 02             	mov    0x2(%edx),%edx
  80307f:	89 50 02             	mov    %edx,0x2(%eax)
  803082:	eb 19                	jmp    80309d <free_block+0xf4>
  803084:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803087:	8a 00                	mov    (%eax),%al
  803089:	0f b6 d0             	movzbl %al,%edx
  80308c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80308f:	8b 40 02             	mov    0x2(%eax),%eax
  803092:	c1 e2 04             	shl    $0x4,%edx
  803095:	81 c2 60 50 80 00    	add    $0x805060,%edx
  80309b:	89 02                	mov    %eax,(%edx)
  80309d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030a0:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8030a7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030aa:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030b1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030b4:	8a 00                	mov    (%eax),%al
  8030b6:	0f b6 c0             	movzbl %al,%eax
  8030b9:	89 c2                	mov    %eax,%edx
  8030bb:	c1 e2 04             	shl    $0x4,%edx
  8030be:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8030c4:	8b 12                	mov    (%edx),%edx
  8030c6:	4a                   	dec    %edx
  8030c7:	c1 e0 04             	shl    $0x4,%eax
  8030ca:	05 6c 50 80 00       	add    $0x80506c,%eax
  8030cf:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8030d1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030d4:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8030d7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030da:	8a 00                	mov    (%eax),%al
  8030dc:	8d 50 01             	lea    0x1(%eax),%edx
  8030df:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030e2:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8030e4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030e7:	8a 00                	mov    (%eax),%al
  8030e9:	3c 0b                	cmp    $0xb,%al
  8030eb:	0f 86 d9 fe ff ff    	jbe    802fca <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8030f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030f4:	8a 00                	mov    (%eax),%al
  8030f6:	3c 0b                	cmp    $0xb,%al
  8030f8:	76 1c                	jbe    803116 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8030fa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030fd:	83 c0 0a             	add    $0xa,%eax
  803100:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803103:	83 ec 0c             	sub    $0xc,%esp
  803106:	ff 75 e0             	pushl  -0x20(%ebp)
  803109:	e8 08 ed ff ff       	call   801e16 <delete_buddy_space>
  80310e:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803111:	e9 af 00 00 00       	jmp    8031c5 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803116:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80311a:	75 17                	jne    803133 <free_block+0x18a>
  80311c:	83 ec 04             	sub    $0x4,%esp
  80311f:	68 4c 41 80 00       	push   $0x80414c
  803124:	68 8d 00 00 00       	push   $0x8d
  803129:	68 6f 41 80 00       	push   $0x80416f
  80312e:	e8 4e d7 ff ff       	call   800881 <_panic>
  803133:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803136:	8a 00                	mov    (%eax),%al
  803138:	0f b6 c0             	movzbl %al,%eax
  80313b:	c1 e0 04             	shl    $0x4,%eax
  80313e:	05 60 50 80 00       	add    $0x805060,%eax
  803143:	8b 10                	mov    (%eax),%edx
  803145:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803148:	89 50 02             	mov    %edx,0x2(%eax)
  80314b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80314e:	8b 40 02             	mov    0x2(%eax),%eax
  803151:	85 c0                	test   %eax,%eax
  803153:	74 1a                	je     80316f <free_block+0x1c6>
  803155:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803158:	8a 00                	mov    (%eax),%al
  80315a:	0f b6 c0             	movzbl %al,%eax
  80315d:	c1 e0 04             	shl    $0x4,%eax
  803160:	05 60 50 80 00       	add    $0x805060,%eax
  803165:	8b 00                	mov    (%eax),%eax
  803167:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80316a:	89 50 06             	mov    %edx,0x6(%eax)
  80316d:	eb 16                	jmp    803185 <free_block+0x1dc>
  80316f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803172:	8a 00                	mov    (%eax),%al
  803174:	0f b6 c0             	movzbl %al,%eax
  803177:	c1 e0 04             	shl    $0x4,%eax
  80317a:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803180:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803183:	89 02                	mov    %eax,(%edx)
  803185:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803188:	8a 00                	mov    (%eax),%al
  80318a:	0f b6 c0             	movzbl %al,%eax
  80318d:	c1 e0 04             	shl    $0x4,%eax
  803190:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803196:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803199:	89 02                	mov    %eax,(%edx)
  80319b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80319e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8031a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031a8:	8a 00                	mov    (%eax),%al
  8031aa:	0f b6 c0             	movzbl %al,%eax
  8031ad:	89 c2                	mov    %eax,%edx
  8031af:	c1 e2 04             	shl    $0x4,%edx
  8031b2:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8031b8:	8b 12                	mov    (%edx),%edx
  8031ba:	42                   	inc    %edx
  8031bb:	c1 e0 04             	shl    $0x4,%eax
  8031be:	05 6c 50 80 00       	add    $0x80506c,%eax
  8031c3:	89 10                	mov    %edx,(%eax)
}
  8031c5:	90                   	nop
  8031c6:	c9                   	leave  
  8031c7:	c3                   	ret    

008031c8 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8031c8:	55                   	push   %ebp
  8031c9:	89 e5                	mov    %esp,%ebp
  8031cb:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  8031ce:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8031d2:	75 13                	jne    8031e7 <realloc_block+0x1f>
  8031d4:	83 ec 0c             	sub    $0xc,%esp
  8031d7:	ff 75 0c             	pushl  0xc(%ebp)
  8031da:	e8 14 f9 ff ff       	call   802af3 <alloc_block>
  8031df:	83 c4 10             	add    $0x10,%esp
  8031e2:	e9 a7 03 00 00       	jmp    80358e <realloc_block+0x3c6>
	if(newSize==0){
  8031e7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8031eb:	75 18                	jne    803205 <realloc_block+0x3d>
		free_block(va);
  8031ed:	83 ec 0c             	sub    $0xc,%esp
  8031f0:	ff 75 08             	pushl  0x8(%ebp)
  8031f3:	e8 b1 fd ff ff       	call   802fa9 <free_block>
  8031f8:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8031fb:	b8 00 00 00 00       	mov    $0x0,%eax
  803200:	e9 89 03 00 00       	jmp    80358e <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  803205:	8b 45 08             	mov    0x8(%ebp),%eax
  803208:	83 e8 0a             	sub    $0xa,%eax
  80320b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80320e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803211:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803214:	8b 45 0c             	mov    0xc(%ebp),%eax
  803217:	83 c0 0a             	add    $0xa,%eax
  80321a:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  80321d:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803224:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80322b:	eb 1e                	jmp    80324b <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  80322d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803230:	ba 01 00 00 00       	mov    $0x1,%edx
  803235:	88 c1                	mov    %al,%cl
  803237:	d3 e2                	shl    %cl,%edx
  803239:	89 d0                	mov    %edx,%eax
  80323b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80323e:	72 08                	jb     803248 <realloc_block+0x80>
			needed_level=i;
  803240:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803243:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803246:	eb 09                	jmp    803251 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803248:	ff 45 f0             	incl   -0x10(%ebp)
  80324b:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80324f:	7e dc                	jle    80322d <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  803251:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803255:	75 0a                	jne    803261 <realloc_block+0x99>
  803257:	b8 00 00 00 00       	mov    $0x0,%eax
  80325c:	e9 2d 03 00 00       	jmp    80358e <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  803261:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803264:	8a 00                	mov    (%eax),%al
  803266:	0f b6 c0             	movzbl %al,%eax
  803269:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80326c:	0f 8c 0b 01 00 00    	jl     80337d <realloc_block+0x1b5>
		while(cur->level>needed_level){
  803272:	e9 ed 00 00 00       	jmp    803364 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  803277:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80327a:	8a 00                	mov    (%eax),%al
  80327c:	0f b6 c0             	movzbl %al,%eax
  80327f:	48                   	dec    %eax
  803280:	ba 01 00 00 00       	mov    $0x1,%edx
  803285:	88 c1                	mov    %al,%cl
  803287:	d3 e2                	shl    %cl,%edx
  803289:	89 d0                	mov    %edx,%eax
  80328b:	33 45 e4             	xor    -0x1c(%ebp),%eax
  80328e:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  803291:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803294:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  803297:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80329a:	8a 00                	mov    (%eax),%al
  80329c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80329f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032a2:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8032a4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032a7:	8a 10                	mov    (%eax),%dl
  8032a9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032ac:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8032ae:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032b1:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8032b5:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8032b9:	75 17                	jne    8032d2 <realloc_block+0x10a>
  8032bb:	83 ec 04             	sub    $0x4,%esp
  8032be:	68 4c 41 80 00       	push   $0x80414c
  8032c3:	68 b4 00 00 00       	push   $0xb4
  8032c8:	68 6f 41 80 00       	push   $0x80416f
  8032cd:	e8 af d5 ff ff       	call   800881 <_panic>
  8032d2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032d5:	8a 00                	mov    (%eax),%al
  8032d7:	0f b6 c0             	movzbl %al,%eax
  8032da:	c1 e0 04             	shl    $0x4,%eax
  8032dd:	05 60 50 80 00       	add    $0x805060,%eax
  8032e2:	8b 10                	mov    (%eax),%edx
  8032e4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032e7:	89 50 02             	mov    %edx,0x2(%eax)
  8032ea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032ed:	8b 40 02             	mov    0x2(%eax),%eax
  8032f0:	85 c0                	test   %eax,%eax
  8032f2:	74 1a                	je     80330e <realloc_block+0x146>
  8032f4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8032f7:	8a 00                	mov    (%eax),%al
  8032f9:	0f b6 c0             	movzbl %al,%eax
  8032fc:	c1 e0 04             	shl    $0x4,%eax
  8032ff:	05 60 50 80 00       	add    $0x805060,%eax
  803304:	8b 00                	mov    (%eax),%eax
  803306:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803309:	89 50 06             	mov    %edx,0x6(%eax)
  80330c:	eb 16                	jmp    803324 <realloc_block+0x15c>
  80330e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803311:	8a 00                	mov    (%eax),%al
  803313:	0f b6 c0             	movzbl %al,%eax
  803316:	c1 e0 04             	shl    $0x4,%eax
  803319:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80331f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803322:	89 02                	mov    %eax,(%edx)
  803324:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803327:	8a 00                	mov    (%eax),%al
  803329:	0f b6 c0             	movzbl %al,%eax
  80332c:	c1 e0 04             	shl    $0x4,%eax
  80332f:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803335:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803338:	89 02                	mov    %eax,(%edx)
  80333a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80333d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803344:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803347:	8a 00                	mov    (%eax),%al
  803349:	0f b6 c0             	movzbl %al,%eax
  80334c:	89 c2                	mov    %eax,%edx
  80334e:	c1 e2 04             	shl    $0x4,%edx
  803351:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803357:	8b 12                	mov    (%edx),%edx
  803359:	42                   	inc    %edx
  80335a:	c1 e0 04             	shl    $0x4,%eax
  80335d:	05 6c 50 80 00       	add    $0x80506c,%eax
  803362:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803364:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803367:	8a 00                	mov    (%eax),%al
  803369:	0f b6 c0             	movzbl %al,%eax
  80336c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80336f:	0f 8f 02 ff ff ff    	jg     803277 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  803375:	8b 45 08             	mov    0x8(%ebp),%eax
  803378:	e9 11 02 00 00       	jmp    80358e <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  80337d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803380:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  803383:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803386:	8a 00                	mov    (%eax),%al
  803388:	0f b6 c0             	movzbl %al,%eax
  80338b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  80338e:	eb 42                	jmp    8033d2 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  803390:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803393:	ba 01 00 00 00       	mov    $0x1,%edx
  803398:	88 c1                	mov    %al,%cl
  80339a:	d3 e2                	shl    %cl,%edx
  80339c:	89 d0                	mov    %edx,%eax
  80339e:	33 45 ec             	xor    -0x14(%ebp),%eax
  8033a1:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8033a4:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8033a7:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8033aa:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8033ad:	8a 40 01             	mov    0x1(%eax),%al
  8033b0:	3c 01                	cmp    $0x1,%al
  8033b2:	75 26                	jne    8033da <realloc_block+0x212>
  8033b4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8033b7:	8a 00                	mov    (%eax),%al
  8033b9:	0f b6 c0             	movzbl %al,%eax
  8033bc:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8033bf:	75 19                	jne    8033da <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  8033c1:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8033c4:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8033c7:	73 06                	jae    8033cf <realloc_block+0x207>
  8033c9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8033cc:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8033cf:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  8033d2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033d5:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8033d8:	7c b6                	jl     803390 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  8033da:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033dd:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8033e0:	0f 85 56 01 00 00    	jne    80353c <realloc_block+0x374>
		check_address=address;
  8033e6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8033e9:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  8033ec:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8033ef:	8a 00                	mov    (%eax),%al
  8033f1:	0f b6 c0             	movzbl %al,%eax
  8033f4:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  8033f7:	e9 e4 00 00 00       	jmp    8034e0 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8033fc:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033ff:	ba 01 00 00 00       	mov    $0x1,%edx
  803404:	88 c1                	mov    %al,%cl
  803406:	d3 e2                	shl    %cl,%edx
  803408:	89 d0                	mov    %edx,%eax
  80340a:	33 45 ec             	xor    -0x14(%ebp),%eax
  80340d:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803410:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803413:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803416:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  80341a:	75 17                	jne    803433 <realloc_block+0x26b>
  80341c:	83 ec 04             	sub    $0x4,%esp
  80341f:	68 87 41 80 00       	push   $0x804187
  803424:	68 ca 00 00 00       	push   $0xca
  803429:	68 6f 41 80 00       	push   $0x80416f
  80342e:	e8 4e d4 ff ff       	call   800881 <_panic>
  803433:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803436:	8b 40 02             	mov    0x2(%eax),%eax
  803439:	85 c0                	test   %eax,%eax
  80343b:	74 11                	je     80344e <realloc_block+0x286>
  80343d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803440:	8b 40 02             	mov    0x2(%eax),%eax
  803443:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803446:	8b 52 06             	mov    0x6(%edx),%edx
  803449:	89 50 06             	mov    %edx,0x6(%eax)
  80344c:	eb 19                	jmp    803467 <realloc_block+0x29f>
  80344e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803451:	8a 00                	mov    (%eax),%al
  803453:	0f b6 d0             	movzbl %al,%edx
  803456:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803459:	8b 40 06             	mov    0x6(%eax),%eax
  80345c:	c1 e2 04             	shl    $0x4,%edx
  80345f:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803465:	89 02                	mov    %eax,(%edx)
  803467:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80346a:	8b 40 06             	mov    0x6(%eax),%eax
  80346d:	85 c0                	test   %eax,%eax
  80346f:	74 11                	je     803482 <realloc_block+0x2ba>
  803471:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803474:	8b 40 06             	mov    0x6(%eax),%eax
  803477:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80347a:	8b 52 02             	mov    0x2(%edx),%edx
  80347d:	89 50 02             	mov    %edx,0x2(%eax)
  803480:	eb 19                	jmp    80349b <realloc_block+0x2d3>
  803482:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803485:	8a 00                	mov    (%eax),%al
  803487:	0f b6 d0             	movzbl %al,%edx
  80348a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80348d:	8b 40 02             	mov    0x2(%eax),%eax
  803490:	c1 e2 04             	shl    $0x4,%edx
  803493:	81 c2 60 50 80 00    	add    $0x805060,%edx
  803499:	89 02                	mov    %eax,(%edx)
  80349b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80349e:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8034a5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034a8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8034af:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8034b2:	8a 00                	mov    (%eax),%al
  8034b4:	0f b6 c0             	movzbl %al,%eax
  8034b7:	89 c2                	mov    %eax,%edx
  8034b9:	c1 e2 04             	shl    $0x4,%edx
  8034bc:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8034c2:	8b 12                	mov    (%edx),%edx
  8034c4:	4a                   	dec    %edx
  8034c5:	c1 e0 04             	shl    $0x4,%eax
  8034c8:	05 6c 50 80 00       	add    $0x80506c,%eax
  8034cd:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8034cf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8034d2:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8034d5:	73 06                	jae    8034dd <realloc_block+0x315>
  8034d7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8034da:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8034dd:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  8034e0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8034e3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8034e6:	0f 8c 10 ff ff ff    	jl     8033fc <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  8034ec:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8034ef:	83 c0 0a             	add    $0xa,%eax
  8034f2:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8034f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8034f8:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  8034fb:	74 23                	je     803520 <realloc_block+0x358>
  8034fd:	83 ec 0c             	sub    $0xc,%esp
  803500:	ff 75 08             	pushl  0x8(%ebp)
  803503:	e8 bb f5 ff ff       	call   802ac3 <get_block_size>
  803508:	83 c4 10             	add    $0x10,%esp
  80350b:	83 e8 0a             	sub    $0xa,%eax
  80350e:	83 ec 04             	sub    $0x4,%esp
  803511:	50                   	push   %eax
  803512:	ff 75 08             	pushl  0x8(%ebp)
  803515:	ff 75 c0             	pushl  -0x40(%ebp)
  803518:	e8 1c e2 ff ff       	call   801739 <memmove>
  80351d:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  803520:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803523:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  803526:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803529:	88 c2                	mov    %al,%dl
  80352b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80352e:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  803530:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803533:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803537:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80353a:	eb 52                	jmp    80358e <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  80353c:	83 ec 0c             	sub    $0xc,%esp
  80353f:	ff 75 0c             	pushl  0xc(%ebp)
  803542:	e8 ac f5 ff ff       	call   802af3 <alloc_block>
  803547:	83 c4 10             	add    $0x10,%esp
  80354a:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  80354d:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  803551:	74 36                	je     803589 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803553:	83 ec 0c             	sub    $0xc,%esp
  803556:	ff 75 08             	pushl  0x8(%ebp)
  803559:	e8 65 f5 ff ff       	call   802ac3 <get_block_size>
  80355e:	83 c4 10             	add    $0x10,%esp
  803561:	83 e8 0a             	sub    $0xa,%eax
  803564:	83 ec 04             	sub    $0x4,%esp
  803567:	50                   	push   %eax
  803568:	ff 75 08             	pushl  0x8(%ebp)
  80356b:	ff 75 b8             	pushl  -0x48(%ebp)
  80356e:	e8 4e e1 ff ff       	call   8016c1 <memcpy>
  803573:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  803576:	83 ec 0c             	sub    $0xc,%esp
  803579:	ff 75 08             	pushl  0x8(%ebp)
  80357c:	e8 28 fa ff ff       	call   802fa9 <free_block>
  803581:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  803584:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803587:	eb 05                	jmp    80358e <realloc_block+0x3c6>
	}
	return NULL;
  803589:	b8 00 00 00 00       	mov    $0x0,%eax

}
  80358e:	c9                   	leave  
  80358f:	c3                   	ret    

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
