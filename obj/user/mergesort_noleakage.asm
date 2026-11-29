
obj/user/mergesort_noleakage:     file format elf32-i386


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
  800031:	e8 ad 07 00 00       	call   8007e3 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
void Merge(int* A, int p, int q, int r);

uint32 CheckSorted(int *Elements, int NumOfElements);

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 38 01 00 00    	sub    $0x138,%esp

	do
	{
		//2012: lock the interrupt
		//sys_lock_cons();
		sys_lock_cons();
  800041:	e8 0a 25 00 00       	call   802550 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 80 34 80 00       	push   $0x803480
  80004e:	e8 be 0c 00 00       	call   800d11 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 82 34 80 00       	push   $0x803482
  80005e:	e8 ae 0c 00 00       	call   800d11 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 98 34 80 00       	push   $0x803498
  80006e:	e8 9e 0c 00 00       	call   800d11 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 82 34 80 00       	push   $0x803482
  80007e:	e8 8e 0c 00 00       	call   800d11 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 80 34 80 00       	push   $0x803480
  80008e:	e8 7e 0c 00 00       	call   800d11 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 b0 34 80 00       	push   $0x8034b0
  8000a5:	e8 40 13 00 00       	call   8013ea <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			cprintf("Chose the initialization method:\n") ;
  8000ad:	83 ec 0c             	sub    $0xc,%esp
  8000b0:	68 d0 34 80 00       	push   $0x8034d0
  8000b5:	e8 57 0c 00 00       	call   800d11 <cprintf>
  8000ba:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000bd:	83 ec 0c             	sub    $0xc,%esp
  8000c0:	68 f2 34 80 00       	push   $0x8034f2
  8000c5:	e8 47 0c 00 00       	call   800d11 <cprintf>
  8000ca:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000cd:	83 ec 0c             	sub    $0xc,%esp
  8000d0:	68 00 35 80 00       	push   $0x803500
  8000d5:	e8 37 0c 00 00       	call   800d11 <cprintf>
  8000da:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000dd:	83 ec 0c             	sub    $0xc,%esp
  8000e0:	68 0f 35 80 00       	push   $0x80350f
  8000e5:	e8 27 0c 00 00       	call   800d11 <cprintf>
  8000ea:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  8000ed:	83 ec 0c             	sub    $0xc,%esp
  8000f0:	68 1f 35 80 00       	push   $0x80351f
  8000f5:	e8 17 0c 00 00       	call   800d11 <cprintf>
  8000fa:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  8000fd:	e8 be 06 00 00       	call   8007c0 <getchar>
  800102:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  800105:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800109:	83 ec 0c             	sub    $0xc,%esp
  80010c:	50                   	push   %eax
  80010d:	e8 8f 06 00 00       	call   8007a1 <cputchar>
  800112:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800115:	83 ec 0c             	sub    $0xc,%esp
  800118:	6a 0a                	push   $0xa
  80011a:	e8 82 06 00 00       	call   8007a1 <cputchar>
  80011f:	83 c4 10             	add    $0x10,%esp
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800122:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  800126:	74 0c                	je     800134 <_main+0xfc>
  800128:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  80012c:	74 06                	je     800134 <_main+0xfc>
  80012e:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800132:	75 b9                	jne    8000ed <_main+0xb5>
		}
		sys_unlock_cons();
  800134:	e8 31 24 00 00       	call   80256a <sys_unlock_cons>
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  800139:	0f 31                	rdtsc  
  80013b:	89 85 c8 fe ff ff    	mov    %eax,-0x138(%ebp)
  800141:	89 95 cc fe ff ff    	mov    %edx,-0x134(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800147:	8b 85 c8 fe ff ff    	mov    -0x138(%ebp),%eax
  80014d:	8b 95 cc fe ff ff    	mov    -0x134(%ebp),%edx
  800153:	89 85 e0 fe ff ff    	mov    %eax,-0x120(%ebp)
  800159:	89 95 e4 fe ff ff    	mov    %edx,-0x11c(%ebp)
		//sys_unlock_cons();

		struct uint64 tic = get_virtual_time();
		NumOfElements = strtol(Line, NULL, 10) ;
  80015f:	83 ec 04             	sub    $0x4,%esp
  800162:	6a 0a                	push   $0xa
  800164:	6a 00                	push   $0x0
  800166:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80016c:	50                   	push   %eax
  80016d:	e8 8f 18 00 00       	call   801a01 <strtol>
  800172:	83 c4 10             	add    $0x10,%esp
  800175:	89 45 f0             	mov    %eax,-0x10(%ebp)
		Elements = malloc(sizeof(int) * NumOfElements) ;
  800178:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80017b:	c1 e0 02             	shl    $0x2,%eax
  80017e:	83 ec 0c             	sub    $0xc,%esp
  800181:	50                   	push   %eax
  800182:	e8 84 1e 00 00       	call   80200b <malloc>
  800187:	83 c4 10             	add    $0x10,%esp
  80018a:	89 45 ec             	mov    %eax,-0x14(%ebp)

		int  i ;
		switch (Chose)
  80018d:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800191:	83 f8 62             	cmp    $0x62,%eax
  800194:	74 1d                	je     8001b3 <_main+0x17b>
  800196:	83 f8 63             	cmp    $0x63,%eax
  800199:	74 2b                	je     8001c6 <_main+0x18e>
  80019b:	83 f8 61             	cmp    $0x61,%eax
  80019e:	75 39                	jne    8001d9 <_main+0x1a1>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  8001a0:	83 ec 08             	sub    $0x8,%esp
  8001a3:	ff 75 f0             	pushl  -0x10(%ebp)
  8001a6:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a9:	e8 4a 02 00 00       	call   8003f8 <InitializeAscending>
  8001ae:	83 c4 10             	add    $0x10,%esp
			break ;
  8001b1:	eb 37                	jmp    8001ea <_main+0x1b2>
		case 'b':
			InitializeDescending(Elements, NumOfElements);
  8001b3:	83 ec 08             	sub    $0x8,%esp
  8001b6:	ff 75 f0             	pushl  -0x10(%ebp)
  8001b9:	ff 75 ec             	pushl  -0x14(%ebp)
  8001bc:	e8 68 02 00 00       	call   800429 <InitializeDescending>
  8001c1:	83 c4 10             	add    $0x10,%esp
			break ;
  8001c4:	eb 24                	jmp    8001ea <_main+0x1b2>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  8001c6:	83 ec 08             	sub    $0x8,%esp
  8001c9:	ff 75 f0             	pushl  -0x10(%ebp)
  8001cc:	ff 75 ec             	pushl  -0x14(%ebp)
  8001cf:	e8 8a 02 00 00       	call   80045e <InitializeSemiRandom>
  8001d4:	83 c4 10             	add    $0x10,%esp
			break ;
  8001d7:	eb 11                	jmp    8001ea <_main+0x1b2>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001d9:	83 ec 08             	sub    $0x8,%esp
  8001dc:	ff 75 f0             	pushl  -0x10(%ebp)
  8001df:	ff 75 ec             	pushl  -0x14(%ebp)
  8001e2:	e8 77 02 00 00       	call   80045e <InitializeSemiRandom>
  8001e7:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001ea:	83 ec 04             	sub    $0x4,%esp
  8001ed:	ff 75 f0             	pushl  -0x10(%ebp)
  8001f0:	6a 01                	push   $0x1
  8001f2:	ff 75 ec             	pushl  -0x14(%ebp)
  8001f5:	e8 36 03 00 00       	call   800530 <MSort>
  8001fa:	83 c4 10             	add    $0x10,%esp

		atomic_cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001fd:	83 ec 0c             	sub    $0xc,%esp
  800200:	68 28 35 80 00       	push   $0x803528
  800205:	e8 79 0b 00 00       	call   800d83 <atomic_cprintf>
  80020a:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  80020d:	83 ec 08             	sub    $0x8,%esp
  800210:	ff 75 f0             	pushl  -0x10(%ebp)
  800213:	ff 75 ec             	pushl  -0x14(%ebp)
  800216:	e8 33 01 00 00       	call   80034e <CheckSorted>
  80021b:	83 c4 10             	add    $0x10,%esp
  80021e:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  800221:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  800225:	75 14                	jne    80023b <_main+0x203>
  800227:	83 ec 04             	sub    $0x4,%esp
  80022a:	68 5c 35 80 00       	push   $0x80355c
  80022f:	6a 4e                	push   $0x4e
  800231:	68 7e 35 80 00       	push   $0x80357e
  800236:	e8 08 08 00 00       	call   800a43 <_panic>
		else
		{
			//sys_lock_cons();
			sys_lock_cons();
  80023b:	e8 10 23 00 00       	call   802550 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800240:	83 ec 0c             	sub    $0xc,%esp
  800243:	68 9c 35 80 00       	push   $0x80359c
  800248:	e8 c4 0a 00 00       	call   800d11 <cprintf>
  80024d:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800250:	83 ec 0c             	sub    $0xc,%esp
  800253:	68 d0 35 80 00       	push   $0x8035d0
  800258:	e8 b4 0a 00 00       	call   800d11 <cprintf>
  80025d:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800260:	83 ec 0c             	sub    $0xc,%esp
  800263:	68 04 36 80 00       	push   $0x803604
  800268:	e8 a4 0a 00 00       	call   800d11 <cprintf>
  80026d:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800270:	e8 f5 22 00 00       	call   80256a <sys_unlock_cons>
			//sys_unlock_cons();
		}

		free(Elements) ;
  800275:	83 ec 0c             	sub    $0xc,%esp
  800278:	ff 75 ec             	pushl  -0x14(%ebp)
  80027b:	e8 d1 1f 00 00       	call   802251 <free>
  800280:	83 c4 10             	add    $0x10,%esp
	//	lcr4(0);


	struct uint64 result;

	__asm __volatile("rdtsc\n"
  800283:	0f 31                	rdtsc  
  800285:	89 85 d0 fe ff ff    	mov    %eax,-0x130(%ebp)
  80028b:	89 95 d4 fe ff ff    	mov    %edx,-0x12c(%ebp)
	//ptr[3]=0;
	//cprintf("as str = %s\n", ptr);
	cprintf("ax = %x, bx = %x, cx = %x, dx = %x\n", eaxp,ebxp,ecxp,edxp);
	*/

	return result;
  800291:	8b 85 d0 fe ff ff    	mov    -0x130(%ebp),%eax
  800297:	8b 95 d4 fe ff ff    	mov    -0x12c(%ebp),%edx
  80029d:	89 85 d8 fe ff ff    	mov    %eax,-0x128(%ebp)
  8002a3:	89 95 dc fe ff ff    	mov    %edx,-0x124(%ebp)

		struct uint64 toc = get_virtual_time();

		//sys_lock_cons();
		sys_lock_cons();
  8002a9:	e8 a2 22 00 00       	call   802550 <sys_lock_cons>
		{
			cprintf_colored(TEXT_light_green, "tic = %u - %u\n", tic.hi, tic.low);
  8002ae:	8b 95 e0 fe ff ff    	mov    -0x120(%ebp),%edx
  8002b4:	8b 85 e4 fe ff ff    	mov    -0x11c(%ebp),%eax
  8002ba:	52                   	push   %edx
  8002bb:	50                   	push   %eax
  8002bc:	68 36 36 80 00       	push   $0x803636
  8002c1:	6a 0a                	push   $0xa
  8002c3:	e8 76 0a 00 00       	call   800d3e <cprintf_colored>
  8002c8:	83 c4 10             	add    $0x10,%esp
			cprintf_colored(TEXT_light_red, "toc = %u - %u\n", toc.hi, toc.low);
  8002cb:	8b 95 d8 fe ff ff    	mov    -0x128(%ebp),%edx
  8002d1:	8b 85 dc fe ff ff    	mov    -0x124(%ebp),%eax
  8002d7:	52                   	push   %edx
  8002d8:	50                   	push   %eax
  8002d9:	68 45 36 80 00       	push   $0x803645
  8002de:	6a 0c                	push   $0xc
  8002e0:	e8 59 0a 00 00       	call   800d3e <cprintf_colored>
  8002e5:	83 c4 10             	add    $0x10,%esp
			Chose = 0 ;
  8002e8:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  8002ec:	eb 42                	jmp    800330 <_main+0x2f8>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  8002ee:	83 ec 0c             	sub    $0xc,%esp
  8002f1:	68 54 36 80 00       	push   $0x803654
  8002f6:	e8 16 0a 00 00       	call   800d11 <cprintf>
  8002fb:	83 c4 10             	add    $0x10,%esp
				Chose = getchar() ;
  8002fe:	e8 bd 04 00 00       	call   8007c0 <getchar>
  800303:	88 45 f7             	mov    %al,-0x9(%ebp)
				cputchar(Chose);
  800306:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80030a:	83 ec 0c             	sub    $0xc,%esp
  80030d:	50                   	push   %eax
  80030e:	e8 8e 04 00 00       	call   8007a1 <cputchar>
  800313:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800316:	83 ec 0c             	sub    $0xc,%esp
  800319:	6a 0a                	push   $0xa
  80031b:	e8 81 04 00 00       	call   8007a1 <cputchar>
  800320:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800323:	83 ec 0c             	sub    $0xc,%esp
  800326:	6a 0a                	push   $0xa
  800328:	e8 74 04 00 00       	call   8007a1 <cputchar>
  80032d:	83 c4 10             	add    $0x10,%esp
		sys_lock_cons();
		{
			cprintf_colored(TEXT_light_green, "tic = %u - %u\n", tic.hi, tic.low);
			cprintf_colored(TEXT_light_red, "toc = %u - %u\n", toc.hi, toc.low);
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  800330:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  800334:	74 06                	je     80033c <_main+0x304>
  800336:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  80033a:	75 b2                	jne    8002ee <_main+0x2b6>
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		}
		sys_unlock_cons();
  80033c:	e8 29 22 00 00       	call   80256a <sys_unlock_cons>
		//sys_unlock_cons();

	} while (Chose == 'y');
  800341:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  800345:	0f 84 f6 fc ff ff    	je     800041 <_main+0x9>

}
  80034b:	90                   	nop
  80034c:	c9                   	leave  
  80034d:	c3                   	ret    

0080034e <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  80034e:	55                   	push   %ebp
  80034f:	89 e5                	mov    %esp,%ebp
  800351:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  800354:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  80035b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800362:	eb 33                	jmp    800397 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  800364:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800367:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80036e:	8b 45 08             	mov    0x8(%ebp),%eax
  800371:	01 d0                	add    %edx,%eax
  800373:	8b 10                	mov    (%eax),%edx
  800375:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800378:	40                   	inc    %eax
  800379:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800380:	8b 45 08             	mov    0x8(%ebp),%eax
  800383:	01 c8                	add    %ecx,%eax
  800385:	8b 00                	mov    (%eax),%eax
  800387:	39 c2                	cmp    %eax,%edx
  800389:	7e 09                	jle    800394 <CheckSorted+0x46>
		{
			Sorted = 0 ;
  80038b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  800392:	eb 0c                	jmp    8003a0 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  800394:	ff 45 f8             	incl   -0x8(%ebp)
  800397:	8b 45 0c             	mov    0xc(%ebp),%eax
  80039a:	48                   	dec    %eax
  80039b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80039e:	7f c4                	jg     800364 <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  8003a0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8003a3:	c9                   	leave  
  8003a4:	c3                   	ret    

008003a5 <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  8003a5:	55                   	push   %ebp
  8003a6:	89 e5                	mov    %esp,%ebp
  8003a8:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  8003ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003ae:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8003b8:	01 d0                	add    %edx,%eax
  8003ba:	8b 00                	mov    (%eax),%eax
  8003bc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  8003bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003c2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8003cc:	01 c2                	add    %eax,%edx
  8003ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8003d1:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8003d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8003db:	01 c8                	add    %ecx,%eax
  8003dd:	8b 00                	mov    (%eax),%eax
  8003df:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  8003e1:	8b 45 10             	mov    0x10(%ebp),%eax
  8003e4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8003ee:	01 c2                	add    %eax,%edx
  8003f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003f3:	89 02                	mov    %eax,(%edx)
}
  8003f5:	90                   	nop
  8003f6:	c9                   	leave  
  8003f7:	c3                   	ret    

008003f8 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  8003f8:	55                   	push   %ebp
  8003f9:	89 e5                	mov    %esp,%ebp
  8003fb:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003fe:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800405:	eb 17                	jmp    80041e <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  800407:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80040a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800411:	8b 45 08             	mov    0x8(%ebp),%eax
  800414:	01 c2                	add    %eax,%edx
  800416:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800419:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  80041b:	ff 45 fc             	incl   -0x4(%ebp)
  80041e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800421:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800424:	7c e1                	jl     800407 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  800426:	90                   	nop
  800427:	c9                   	leave  
  800428:	c3                   	ret    

00800429 <InitializeDescending>:

void InitializeDescending(int *Elements, int NumOfElements)
{
  800429:	55                   	push   %ebp
  80042a:	89 e5                	mov    %esp,%ebp
  80042c:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  80042f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800436:	eb 1b                	jmp    800453 <InitializeDescending+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  800438:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80043b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800442:	8b 45 08             	mov    0x8(%ebp),%eax
  800445:	01 c2                	add    %eax,%edx
  800447:	8b 45 0c             	mov    0xc(%ebp),%eax
  80044a:	2b 45 fc             	sub    -0x4(%ebp),%eax
  80044d:	48                   	dec    %eax
  80044e:	89 02                	mov    %eax,(%edx)
}

void InitializeDescending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800450:	ff 45 fc             	incl   -0x4(%ebp)
  800453:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800456:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800459:	7c dd                	jl     800438 <InitializeDescending+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  80045b:	90                   	nop
  80045c:	c9                   	leave  
  80045d:	c3                   	ret    

0080045e <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  80045e:	55                   	push   %ebp
  80045f:	89 e5                	mov    %esp,%ebp
  800461:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  800464:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800467:	b8 56 55 55 55       	mov    $0x55555556,%eax
  80046c:	f7 e9                	imul   %ecx
  80046e:	c1 f9 1f             	sar    $0x1f,%ecx
  800471:	89 d0                	mov    %edx,%eax
  800473:	29 c8                	sub    %ecx,%eax
  800475:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  800478:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80047f:	eb 1e                	jmp    80049f <InitializeSemiRandom+0x41>
	{
		Elements[i] = i % Repetition ;
  800481:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800484:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80048b:	8b 45 08             	mov    0x8(%ebp),%eax
  80048e:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800491:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800494:	99                   	cltd   
  800495:	f7 7d f8             	idivl  -0x8(%ebp)
  800498:	89 d0                	mov    %edx,%eax
  80049a:	89 01                	mov    %eax,(%ecx)

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	for (i = 0 ; i < NumOfElements ; i++)
  80049c:	ff 45 fc             	incl   -0x4(%ebp)
  80049f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004a2:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004a5:	7c da                	jl     800481 <InitializeSemiRandom+0x23>
	{
		Elements[i] = i % Repetition ;
		//cprintf("i=%d\n",i);
	}

}
  8004a7:	90                   	nop
  8004a8:	c9                   	leave  
  8004a9:	c3                   	ret    

008004aa <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  8004aa:	55                   	push   %ebp
  8004ab:	89 e5                	mov    %esp,%ebp
  8004ad:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  8004b0:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  8004b7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  8004be:	eb 42                	jmp    800502 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  8004c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004c3:	99                   	cltd   
  8004c4:	f7 7d f0             	idivl  -0x10(%ebp)
  8004c7:	89 d0                	mov    %edx,%eax
  8004c9:	85 c0                	test   %eax,%eax
  8004cb:	75 10                	jne    8004dd <PrintElements+0x33>
			cprintf("\n");
  8004cd:	83 ec 0c             	sub    $0xc,%esp
  8004d0:	68 80 34 80 00       	push   $0x803480
  8004d5:	e8 37 08 00 00       	call   800d11 <cprintf>
  8004da:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  8004dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004e0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ea:	01 d0                	add    %edx,%eax
  8004ec:	8b 00                	mov    (%eax),%eax
  8004ee:	83 ec 08             	sub    $0x8,%esp
  8004f1:	50                   	push   %eax
  8004f2:	68 72 36 80 00       	push   $0x803672
  8004f7:	e8 15 08 00 00       	call   800d11 <cprintf>
  8004fc:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  8004ff:	ff 45 f4             	incl   -0xc(%ebp)
  800502:	8b 45 0c             	mov    0xc(%ebp),%eax
  800505:	48                   	dec    %eax
  800506:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800509:	7f b5                	jg     8004c0 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  80050b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80050e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800515:	8b 45 08             	mov    0x8(%ebp),%eax
  800518:	01 d0                	add    %edx,%eax
  80051a:	8b 00                	mov    (%eax),%eax
  80051c:	83 ec 08             	sub    $0x8,%esp
  80051f:	50                   	push   %eax
  800520:	68 77 36 80 00       	push   $0x803677
  800525:	e8 e7 07 00 00       	call   800d11 <cprintf>
  80052a:	83 c4 10             	add    $0x10,%esp

}
  80052d:	90                   	nop
  80052e:	c9                   	leave  
  80052f:	c3                   	ret    

00800530 <MSort>:


void MSort(int* A, int p, int r)
{
  800530:	55                   	push   %ebp
  800531:	89 e5                	mov    %esp,%ebp
  800533:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  800536:	8b 45 0c             	mov    0xc(%ebp),%eax
  800539:	3b 45 10             	cmp    0x10(%ebp),%eax
  80053c:	7d 54                	jge    800592 <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  80053e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800541:	8b 45 10             	mov    0x10(%ebp),%eax
  800544:	01 d0                	add    %edx,%eax
  800546:	89 c2                	mov    %eax,%edx
  800548:	c1 ea 1f             	shr    $0x1f,%edx
  80054b:	01 d0                	add    %edx,%eax
  80054d:	d1 f8                	sar    %eax
  80054f:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  800552:	83 ec 04             	sub    $0x4,%esp
  800555:	ff 75 f4             	pushl  -0xc(%ebp)
  800558:	ff 75 0c             	pushl  0xc(%ebp)
  80055b:	ff 75 08             	pushl  0x8(%ebp)
  80055e:	e8 cd ff ff ff       	call   800530 <MSort>
  800563:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  800566:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800569:	40                   	inc    %eax
  80056a:	83 ec 04             	sub    $0x4,%esp
  80056d:	ff 75 10             	pushl  0x10(%ebp)
  800570:	50                   	push   %eax
  800571:	ff 75 08             	pushl  0x8(%ebp)
  800574:	e8 b7 ff ff ff       	call   800530 <MSort>
  800579:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  80057c:	ff 75 10             	pushl  0x10(%ebp)
  80057f:	ff 75 f4             	pushl  -0xc(%ebp)
  800582:	ff 75 0c             	pushl  0xc(%ebp)
  800585:	ff 75 08             	pushl  0x8(%ebp)
  800588:	e8 08 00 00 00       	call   800595 <Merge>
  80058d:	83 c4 10             	add    $0x10,%esp
  800590:	eb 01                	jmp    800593 <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  800592:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  800593:	c9                   	leave  
  800594:	c3                   	ret    

00800595 <Merge>:

void Merge(int* A, int p, int q, int r)
{
  800595:	55                   	push   %ebp
  800596:	89 e5                	mov    %esp,%ebp
  800598:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  80059b:	8b 45 10             	mov    0x10(%ebp),%eax
  80059e:	2b 45 0c             	sub    0xc(%ebp),%eax
  8005a1:	40                   	inc    %eax
  8005a2:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  8005a5:	8b 45 14             	mov    0x14(%ebp),%eax
  8005a8:	2b 45 10             	sub    0x10(%ebp),%eax
  8005ab:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  8005ae:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  8005b5:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	//cprintf("allocate LEFT\n");
	int* Left = malloc(sizeof(int) * leftCapacity);
  8005bc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005bf:	c1 e0 02             	shl    $0x2,%eax
  8005c2:	83 ec 0c             	sub    $0xc,%esp
  8005c5:	50                   	push   %eax
  8005c6:	e8 40 1a 00 00       	call   80200b <malloc>
  8005cb:	83 c4 10             	add    $0x10,%esp
  8005ce:	89 45 d8             	mov    %eax,-0x28(%ebp)

	//cprintf("allocate RIGHT\n");
	int* Right = malloc(sizeof(int) * rightCapacity);
  8005d1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005d4:	c1 e0 02             	shl    $0x2,%eax
  8005d7:	83 ec 0c             	sub    $0xc,%esp
  8005da:	50                   	push   %eax
  8005db:	e8 2b 1a 00 00       	call   80200b <malloc>
  8005e0:	83 c4 10             	add    $0x10,%esp
  8005e3:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  8005e6:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  8005ed:	eb 2f                	jmp    80061e <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  8005ef:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8005f2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005f9:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005fc:	01 c2                	add    %eax,%edx
  8005fe:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800601:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800604:	01 c8                	add    %ecx,%eax
  800606:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80060b:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800612:	8b 45 08             	mov    0x8(%ebp),%eax
  800615:	01 c8                	add    %ecx,%eax
  800617:	8b 00                	mov    (%eax),%eax
  800619:	89 02                	mov    %eax,(%edx)

	//cprintf("allocate RIGHT\n");
	int* Right = malloc(sizeof(int) * rightCapacity);

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  80061b:	ff 45 ec             	incl   -0x14(%ebp)
  80061e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800621:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  800624:	7c c9                	jl     8005ef <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  800626:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80062d:	eb 2a                	jmp    800659 <Merge+0xc4>
	{
		Right[j] = A[q + j];
  80062f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800632:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800639:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80063c:	01 c2                	add    %eax,%edx
  80063e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  800641:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800644:	01 c8                	add    %ecx,%eax
  800646:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80064d:	8b 45 08             	mov    0x8(%ebp),%eax
  800650:	01 c8                	add    %ecx,%eax
  800652:	8b 00                	mov    (%eax),%eax
  800654:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  800656:	ff 45 e8             	incl   -0x18(%ebp)
  800659:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80065c:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80065f:	7c ce                	jl     80062f <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  800661:	8b 45 0c             	mov    0xc(%ebp),%eax
  800664:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800667:	e9 0a 01 00 00       	jmp    800776 <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  80066c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80066f:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  800672:	0f 8d 95 00 00 00    	jge    80070d <Merge+0x178>
  800678:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80067b:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80067e:	0f 8d 89 00 00 00    	jge    80070d <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800684:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800687:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80068e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800691:	01 d0                	add    %edx,%eax
  800693:	8b 10                	mov    (%eax),%edx
  800695:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800698:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80069f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006a2:	01 c8                	add    %ecx,%eax
  8006a4:	8b 00                	mov    (%eax),%eax
  8006a6:	39 c2                	cmp    %eax,%edx
  8006a8:	7d 33                	jge    8006dd <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  8006aa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006ad:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006b2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8006bc:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006bf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006c2:	8d 50 01             	lea    0x1(%eax),%edx
  8006c5:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8006c8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006cf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006d2:	01 d0                	add    %edx,%eax
  8006d4:	8b 00                	mov    (%eax),%eax
  8006d6:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8006d8:	e9 96 00 00 00       	jmp    800773 <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  8006dd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006e0:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006e5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ef:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006f2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006f5:	8d 50 01             	lea    0x1(%eax),%edx
  8006f8:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006fb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800702:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800705:	01 d0                	add    %edx,%eax
  800707:	8b 00                	mov    (%eax),%eax
  800709:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  80070b:	eb 66                	jmp    800773 <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  80070d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800710:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  800713:	7d 30                	jge    800745 <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  800715:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800718:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80071d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800724:	8b 45 08             	mov    0x8(%ebp),%eax
  800727:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80072a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80072d:	8d 50 01             	lea    0x1(%eax),%edx
  800730:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800733:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80073a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80073d:	01 d0                	add    %edx,%eax
  80073f:	8b 00                	mov    (%eax),%eax
  800741:	89 01                	mov    %eax,(%ecx)
  800743:	eb 2e                	jmp    800773 <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  800745:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800748:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80074d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800754:	8b 45 08             	mov    0x8(%ebp),%eax
  800757:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80075a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80075d:	8d 50 01             	lea    0x1(%eax),%edx
  800760:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800763:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80076a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80076d:	01 d0                	add    %edx,%eax
  80076f:	8b 00                	mov    (%eax),%eax
  800771:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  800773:	ff 45 e4             	incl   -0x1c(%ebp)
  800776:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800779:	3b 45 14             	cmp    0x14(%ebp),%eax
  80077c:	0f 8e ea fe ff ff    	jle    80066c <Merge+0xd7>
			A[k - 1] = Right[rightIndex++];
		}
	}

	//cprintf("free LEFT\n");
	free(Left);
  800782:	83 ec 0c             	sub    $0xc,%esp
  800785:	ff 75 d8             	pushl  -0x28(%ebp)
  800788:	e8 c4 1a 00 00       	call   802251 <free>
  80078d:	83 c4 10             	add    $0x10,%esp
	//cprintf("free RIGHT\n");
	free(Right);
  800790:	83 ec 0c             	sub    $0xc,%esp
  800793:	ff 75 d4             	pushl  -0x2c(%ebp)
  800796:	e8 b6 1a 00 00       	call   802251 <free>
  80079b:	83 c4 10             	add    $0x10,%esp

}
  80079e:	90                   	nop
  80079f:	c9                   	leave  
  8007a0:	c3                   	ret    

008007a1 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8007a1:	55                   	push   %ebp
  8007a2:	89 e5                	mov    %esp,%ebp
  8007a4:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8007a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8007aa:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8007ad:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8007b1:	83 ec 0c             	sub    $0xc,%esp
  8007b4:	50                   	push   %eax
  8007b5:	e8 de 1e 00 00       	call   802698 <sys_cputc>
  8007ba:	83 c4 10             	add    $0x10,%esp
}
  8007bd:	90                   	nop
  8007be:	c9                   	leave  
  8007bf:	c3                   	ret    

008007c0 <getchar>:


int
getchar(void)
{
  8007c0:	55                   	push   %ebp
  8007c1:	89 e5                	mov    %esp,%ebp
  8007c3:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8007c6:	e8 6c 1d 00 00       	call   802537 <sys_cgetc>
  8007cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8007ce:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8007d2:	74 f2                	je     8007c6 <getchar+0x6>
	return c;
  8007d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8007d7:	c9                   	leave  
  8007d8:	c3                   	ret    

008007d9 <iscons>:

int iscons(int fdnum)
{
  8007d9:	55                   	push   %ebp
  8007da:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  8007dc:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8007e1:	5d                   	pop    %ebp
  8007e2:	c3                   	ret    

008007e3 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8007e3:	55                   	push   %ebp
  8007e4:	89 e5                	mov    %esp,%ebp
  8007e6:	57                   	push   %edi
  8007e7:	56                   	push   %esi
  8007e8:	53                   	push   %ebx
  8007e9:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8007ef:	e8 d4 1f 00 00       	call   8027c8 <sys_getenvindex>
  8007f4:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8007f7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8007fa:	89 d0                	mov    %edx,%eax
  8007fc:	c1 e0 03             	shl    $0x3,%eax
  8007ff:	01 d0                	add    %edx,%eax
  800801:	c1 e0 07             	shl    $0x7,%eax
  800804:	29 d0                	sub    %edx,%eax
  800806:	c1 e0 02             	shl    $0x2,%eax
  800809:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80080e:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800813:	a1 24 40 80 00       	mov    0x804024,%eax
  800818:	8a 40 10             	mov    0x10(%eax),%al
  80081b:	84 c0                	test   %al,%al
  80081d:	74 0d                	je     80082c <libmain+0x49>
		binaryname = myEnv->prog_name;
  80081f:	a1 24 40 80 00       	mov    0x804024,%eax
  800824:	83 c0 10             	add    $0x10,%eax
  800827:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80082c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800830:	7e 0a                	jle    80083c <libmain+0x59>
		binaryname = argv[0];
  800832:	8b 45 0c             	mov    0xc(%ebp),%eax
  800835:	8b 00                	mov    (%eax),%eax
  800837:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  80083c:	83 ec 08             	sub    $0x8,%esp
  80083f:	ff 75 0c             	pushl  0xc(%ebp)
  800842:	ff 75 08             	pushl  0x8(%ebp)
  800845:	e8 ee f7 ff ff       	call   800038 <_main>
  80084a:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80084d:	a1 00 40 80 00       	mov    0x804000,%eax
  800852:	85 c0                	test   %eax,%eax
  800854:	0f 84 b7 01 00 00    	je     800a11 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80085a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800860:	bb b8 37 80 00       	mov    $0x8037b8,%ebx
  800865:	ba 0e 00 00 00       	mov    $0xe,%edx
  80086a:	89 c7                	mov    %eax,%edi
  80086c:	89 de                	mov    %ebx,%esi
  80086e:	89 d1                	mov    %edx,%ecx
  800870:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800872:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800878:	b9 56 00 00 00       	mov    $0x56,%ecx
  80087d:	b0 00                	mov    $0x0,%al
  80087f:	89 d7                	mov    %edx,%edi
  800881:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800883:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80088a:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80088d:	83 ec 08             	sub    $0x8,%esp
  800890:	50                   	push   %eax
  800891:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800897:	50                   	push   %eax
  800898:	e8 2b 21 00 00       	call   8029c8 <sys_utilities>
  80089d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8008a0:	e8 ab 1c 00 00       	call   802550 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8008a5:	83 ec 0c             	sub    $0xc,%esp
  8008a8:	68 94 36 80 00       	push   $0x803694
  8008ad:	e8 5f 04 00 00       	call   800d11 <cprintf>
  8008b2:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8008b5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8008b8:	85 c0                	test   %eax,%eax
  8008ba:	74 58                	je     800914 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8008bc:	e8 25 21 00 00       	call   8029e6 <sys_get_optimal_num_faults>
  8008c1:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8008c4:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8008ca:	bb 1c 38 80 00       	mov    $0x80381c,%ebx
  8008cf:	ba 11 00 00 00       	mov    $0x11,%edx
  8008d4:	89 c7                	mov    %eax,%edi
  8008d6:	89 de                	mov    %ebx,%esi
  8008d8:	89 d1                	mov    %edx,%ecx
  8008da:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8008dc:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8008df:	b9 53 00 00 00       	mov    $0x53,%ecx
  8008e4:	b0 00                	mov    $0x0,%al
  8008e6:	89 d7                	mov    %edx,%edi
  8008e8:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8008ea:	83 ec 08             	sub    $0x8,%esp
  8008ed:	ff 75 dc             	pushl  -0x24(%ebp)
  8008f0:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8008f6:	50                   	push   %eax
  8008f7:	e8 cc 20 00 00       	call   8029c8 <sys_utilities>
  8008fc:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8008ff:	83 ec 08             	sub    $0x8,%esp
  800902:	ff 75 dc             	pushl  -0x24(%ebp)
  800905:	68 bc 36 80 00       	push   $0x8036bc
  80090a:	e8 02 04 00 00       	call   800d11 <cprintf>
  80090f:	83 c4 10             	add    $0x10,%esp
  800912:	eb 59                	jmp    80096d <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800914:	a1 24 40 80 00       	mov    0x804024,%eax
  800919:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  80091f:	a1 24 40 80 00       	mov    0x804024,%eax
  800924:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  80092a:	83 ec 04             	sub    $0x4,%esp
  80092d:	52                   	push   %edx
  80092e:	50                   	push   %eax
  80092f:	68 e0 36 80 00       	push   $0x8036e0
  800934:	e8 d8 03 00 00       	call   800d11 <cprintf>
  800939:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80093c:	a1 24 40 80 00       	mov    0x804024,%eax
  800941:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  800947:	a1 24 40 80 00       	mov    0x804024,%eax
  80094c:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  800952:	a1 24 40 80 00       	mov    0x804024,%eax
  800957:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80095d:	51                   	push   %ecx
  80095e:	52                   	push   %edx
  80095f:	50                   	push   %eax
  800960:	68 08 37 80 00       	push   $0x803708
  800965:	e8 a7 03 00 00       	call   800d11 <cprintf>
  80096a:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80096d:	a1 24 40 80 00       	mov    0x804024,%eax
  800972:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800978:	83 ec 08             	sub    $0x8,%esp
  80097b:	50                   	push   %eax
  80097c:	68 60 37 80 00       	push   $0x803760
  800981:	e8 8b 03 00 00       	call   800d11 <cprintf>
  800986:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800989:	83 ec 0c             	sub    $0xc,%esp
  80098c:	68 74 37 80 00       	push   $0x803774
  800991:	e8 7b 03 00 00       	call   800d11 <cprintf>
  800996:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800999:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8009a0:	eb 28                	jmp    8009ca <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8009a2:	a1 24 40 80 00       	mov    0x804024,%eax
  8009a7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8009aa:	81 c2 74 04 00 00    	add    $0x474,%edx
  8009b0:	8b 04 90             	mov    (%eax,%edx,4),%eax
  8009b3:	83 ec 04             	sub    $0x4,%esp
  8009b6:	50                   	push   %eax
  8009b7:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009ba:	68 8b 37 80 00       	push   $0x80378b
  8009bf:	e8 4d 03 00 00       	call   800d11 <cprintf>
  8009c4:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8009c7:	ff 45 e4             	incl   -0x1c(%ebp)
  8009ca:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009ce:	7e d2                	jle    8009a2 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8009d0:	83 ec 0c             	sub    $0xc,%esp
  8009d3:	68 9a 37 80 00       	push   $0x80379a
  8009d8:	e8 34 03 00 00       	call   800d11 <cprintf>
  8009dd:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8009e0:	a1 24 40 80 00       	mov    0x804024,%eax
  8009e5:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8009eb:	83 ec 08             	sub    $0x8,%esp
  8009ee:	50                   	push   %eax
  8009ef:	68 9e 37 80 00       	push   $0x80379e
  8009f4:	e8 18 03 00 00       	call   800d11 <cprintf>
  8009f9:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8009fc:	83 ec 0c             	sub    $0xc,%esp
  8009ff:	68 94 36 80 00       	push   $0x803694
  800a04:	e8 08 03 00 00       	call   800d11 <cprintf>
  800a09:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800a0c:	e8 59 1b 00 00       	call   80256a <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800a11:	e8 1f 00 00 00       	call   800a35 <exit>
}
  800a16:	90                   	nop
  800a17:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800a1a:	5b                   	pop    %ebx
  800a1b:	5e                   	pop    %esi
  800a1c:	5f                   	pop    %edi
  800a1d:	5d                   	pop    %ebp
  800a1e:	c3                   	ret    

00800a1f <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800a1f:	55                   	push   %ebp
  800a20:	89 e5                	mov    %esp,%ebp
  800a22:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800a25:	83 ec 0c             	sub    $0xc,%esp
  800a28:	6a 00                	push   $0x0
  800a2a:	e8 65 1d 00 00       	call   802794 <sys_destroy_env>
  800a2f:	83 c4 10             	add    $0x10,%esp
}
  800a32:	90                   	nop
  800a33:	c9                   	leave  
  800a34:	c3                   	ret    

00800a35 <exit>:

void
exit(void)
{
  800a35:	55                   	push   %ebp
  800a36:	89 e5                	mov    %esp,%ebp
  800a38:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800a3b:	e8 ba 1d 00 00       	call   8027fa <sys_exit_env>
}
  800a40:	90                   	nop
  800a41:	c9                   	leave  
  800a42:	c3                   	ret    

00800a43 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800a43:	55                   	push   %ebp
  800a44:	89 e5                	mov    %esp,%ebp
  800a46:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800a49:	8d 45 10             	lea    0x10(%ebp),%eax
  800a4c:	83 c0 04             	add    $0x4,%eax
  800a4f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800a52:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800a57:	85 c0                	test   %eax,%eax
  800a59:	74 16                	je     800a71 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800a5b:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800a60:	83 ec 08             	sub    $0x8,%esp
  800a63:	50                   	push   %eax
  800a64:	68 80 38 80 00       	push   $0x803880
  800a69:	e8 a3 02 00 00       	call   800d11 <cprintf>
  800a6e:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a71:	a1 04 40 80 00       	mov    0x804004,%eax
  800a76:	83 ec 0c             	sub    $0xc,%esp
  800a79:	ff 75 0c             	pushl  0xc(%ebp)
  800a7c:	ff 75 08             	pushl  0x8(%ebp)
  800a7f:	50                   	push   %eax
  800a80:	68 88 38 80 00       	push   $0x803888
  800a85:	6a 74                	push   $0x74
  800a87:	e8 b2 02 00 00       	call   800d3e <cprintf_colored>
  800a8c:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a8f:	8b 45 10             	mov    0x10(%ebp),%eax
  800a92:	83 ec 08             	sub    $0x8,%esp
  800a95:	ff 75 f4             	pushl  -0xc(%ebp)
  800a98:	50                   	push   %eax
  800a99:	e8 04 02 00 00       	call   800ca2 <vcprintf>
  800a9e:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800aa1:	83 ec 08             	sub    $0x8,%esp
  800aa4:	6a 00                	push   $0x0
  800aa6:	68 b0 38 80 00       	push   $0x8038b0
  800aab:	e8 f2 01 00 00       	call   800ca2 <vcprintf>
  800ab0:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800ab3:	e8 7d ff ff ff       	call   800a35 <exit>

	// should not return here
	while (1) ;
  800ab8:	eb fe                	jmp    800ab8 <_panic+0x75>

00800aba <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800aba:	55                   	push   %ebp
  800abb:	89 e5                	mov    %esp,%ebp
  800abd:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800ac0:	a1 24 40 80 00       	mov    0x804024,%eax
  800ac5:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800acb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ace:	39 c2                	cmp    %eax,%edx
  800ad0:	74 14                	je     800ae6 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800ad2:	83 ec 04             	sub    $0x4,%esp
  800ad5:	68 b4 38 80 00       	push   $0x8038b4
  800ada:	6a 26                	push   $0x26
  800adc:	68 00 39 80 00       	push   $0x803900
  800ae1:	e8 5d ff ff ff       	call   800a43 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800ae6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800aed:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800af4:	e9 c5 00 00 00       	jmp    800bbe <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800af9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800afc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800b03:	8b 45 08             	mov    0x8(%ebp),%eax
  800b06:	01 d0                	add    %edx,%eax
  800b08:	8b 00                	mov    (%eax),%eax
  800b0a:	85 c0                	test   %eax,%eax
  800b0c:	75 08                	jne    800b16 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800b0e:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800b11:	e9 a5 00 00 00       	jmp    800bbb <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800b16:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b1d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800b24:	eb 69                	jmp    800b8f <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800b26:	a1 24 40 80 00       	mov    0x804024,%eax
  800b2b:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b31:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800b34:	89 d0                	mov    %edx,%eax
  800b36:	01 c0                	add    %eax,%eax
  800b38:	01 d0                	add    %edx,%eax
  800b3a:	c1 e0 03             	shl    $0x3,%eax
  800b3d:	01 c8                	add    %ecx,%eax
  800b3f:	8a 40 04             	mov    0x4(%eax),%al
  800b42:	84 c0                	test   %al,%al
  800b44:	75 46                	jne    800b8c <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b46:	a1 24 40 80 00       	mov    0x804024,%eax
  800b4b:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b51:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800b54:	89 d0                	mov    %edx,%eax
  800b56:	01 c0                	add    %eax,%eax
  800b58:	01 d0                	add    %edx,%eax
  800b5a:	c1 e0 03             	shl    $0x3,%eax
  800b5d:	01 c8                	add    %ecx,%eax
  800b5f:	8b 00                	mov    (%eax),%eax
  800b61:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800b64:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800b67:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800b6c:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800b6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b71:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800b78:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7b:	01 c8                	add    %ecx,%eax
  800b7d:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b7f:	39 c2                	cmp    %eax,%edx
  800b81:	75 09                	jne    800b8c <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800b83:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b8a:	eb 15                	jmp    800ba1 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b8c:	ff 45 e8             	incl   -0x18(%ebp)
  800b8f:	a1 24 40 80 00       	mov    0x804024,%eax
  800b94:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b9a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b9d:	39 c2                	cmp    %eax,%edx
  800b9f:	77 85                	ja     800b26 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800ba1:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800ba5:	75 14                	jne    800bbb <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800ba7:	83 ec 04             	sub    $0x4,%esp
  800baa:	68 0c 39 80 00       	push   $0x80390c
  800baf:	6a 3a                	push   $0x3a
  800bb1:	68 00 39 80 00       	push   $0x803900
  800bb6:	e8 88 fe ff ff       	call   800a43 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800bbb:	ff 45 f0             	incl   -0x10(%ebp)
  800bbe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800bc1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800bc4:	0f 8c 2f ff ff ff    	jl     800af9 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800bca:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800bd1:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800bd8:	eb 26                	jmp    800c00 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800bda:	a1 24 40 80 00       	mov    0x804024,%eax
  800bdf:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800be5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800be8:	89 d0                	mov    %edx,%eax
  800bea:	01 c0                	add    %eax,%eax
  800bec:	01 d0                	add    %edx,%eax
  800bee:	c1 e0 03             	shl    $0x3,%eax
  800bf1:	01 c8                	add    %ecx,%eax
  800bf3:	8a 40 04             	mov    0x4(%eax),%al
  800bf6:	3c 01                	cmp    $0x1,%al
  800bf8:	75 03                	jne    800bfd <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800bfa:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800bfd:	ff 45 e0             	incl   -0x20(%ebp)
  800c00:	a1 24 40 80 00       	mov    0x804024,%eax
  800c05:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800c0b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800c0e:	39 c2                	cmp    %eax,%edx
  800c10:	77 c8                	ja     800bda <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800c12:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800c15:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800c18:	74 14                	je     800c2e <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800c1a:	83 ec 04             	sub    $0x4,%esp
  800c1d:	68 60 39 80 00       	push   $0x803960
  800c22:	6a 44                	push   $0x44
  800c24:	68 00 39 80 00       	push   $0x803900
  800c29:	e8 15 fe ff ff       	call   800a43 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800c2e:	90                   	nop
  800c2f:	c9                   	leave  
  800c30:	c3                   	ret    

00800c31 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800c31:	55                   	push   %ebp
  800c32:	89 e5                	mov    %esp,%ebp
  800c34:	53                   	push   %ebx
  800c35:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800c38:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3b:	8b 00                	mov    (%eax),%eax
  800c3d:	8d 48 01             	lea    0x1(%eax),%ecx
  800c40:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c43:	89 0a                	mov    %ecx,(%edx)
  800c45:	8b 55 08             	mov    0x8(%ebp),%edx
  800c48:	88 d1                	mov    %dl,%cl
  800c4a:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c4d:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800c51:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c54:	8b 00                	mov    (%eax),%eax
  800c56:	3d ff 00 00 00       	cmp    $0xff,%eax
  800c5b:	75 30                	jne    800c8d <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800c5d:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800c63:	a0 40 40 80 00       	mov    0x804040,%al
  800c68:	0f b6 c0             	movzbl %al,%eax
  800c6b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c6e:	8b 09                	mov    (%ecx),%ecx
  800c70:	89 cb                	mov    %ecx,%ebx
  800c72:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c75:	83 c1 08             	add    $0x8,%ecx
  800c78:	52                   	push   %edx
  800c79:	50                   	push   %eax
  800c7a:	53                   	push   %ebx
  800c7b:	51                   	push   %ecx
  800c7c:	e8 8b 18 00 00       	call   80250c <sys_cputs>
  800c81:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800c84:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c87:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c90:	8b 40 04             	mov    0x4(%eax),%eax
  800c93:	8d 50 01             	lea    0x1(%eax),%edx
  800c96:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c99:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c9c:	90                   	nop
  800c9d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ca0:	c9                   	leave  
  800ca1:	c3                   	ret    

00800ca2 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800ca2:	55                   	push   %ebp
  800ca3:	89 e5                	mov    %esp,%ebp
  800ca5:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800cab:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800cb2:	00 00 00 
	b.cnt = 0;
  800cb5:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800cbc:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800cbf:	ff 75 0c             	pushl  0xc(%ebp)
  800cc2:	ff 75 08             	pushl  0x8(%ebp)
  800cc5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800ccb:	50                   	push   %eax
  800ccc:	68 31 0c 80 00       	push   $0x800c31
  800cd1:	e8 5a 02 00 00       	call   800f30 <vprintfmt>
  800cd6:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800cd9:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800cdf:	a0 40 40 80 00       	mov    0x804040,%al
  800ce4:	0f b6 c0             	movzbl %al,%eax
  800ce7:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800ced:	52                   	push   %edx
  800cee:	50                   	push   %eax
  800cef:	51                   	push   %ecx
  800cf0:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800cf6:	83 c0 08             	add    $0x8,%eax
  800cf9:	50                   	push   %eax
  800cfa:	e8 0d 18 00 00       	call   80250c <sys_cputs>
  800cff:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800d02:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800d09:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800d0f:	c9                   	leave  
  800d10:	c3                   	ret    

00800d11 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800d11:	55                   	push   %ebp
  800d12:	89 e5                	mov    %esp,%ebp
  800d14:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d17:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800d1e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d21:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d24:	8b 45 08             	mov    0x8(%ebp),%eax
  800d27:	83 ec 08             	sub    $0x8,%esp
  800d2a:	ff 75 f4             	pushl  -0xc(%ebp)
  800d2d:	50                   	push   %eax
  800d2e:	e8 6f ff ff ff       	call   800ca2 <vcprintf>
  800d33:	83 c4 10             	add    $0x10,%esp
  800d36:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800d39:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d3c:	c9                   	leave  
  800d3d:	c3                   	ret    

00800d3e <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800d3e:	55                   	push   %ebp
  800d3f:	89 e5                	mov    %esp,%ebp
  800d41:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d44:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800d4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4e:	c1 e0 08             	shl    $0x8,%eax
  800d51:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800d56:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d59:	83 c0 04             	add    $0x4,%eax
  800d5c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d5f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d62:	83 ec 08             	sub    $0x8,%esp
  800d65:	ff 75 f4             	pushl  -0xc(%ebp)
  800d68:	50                   	push   %eax
  800d69:	e8 34 ff ff ff       	call   800ca2 <vcprintf>
  800d6e:	83 c4 10             	add    $0x10,%esp
  800d71:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800d74:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800d7b:	07 00 00 

	return cnt;
  800d7e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d81:	c9                   	leave  
  800d82:	c3                   	ret    

00800d83 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800d83:	55                   	push   %ebp
  800d84:	89 e5                	mov    %esp,%ebp
  800d86:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800d89:	e8 c2 17 00 00       	call   802550 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d8e:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d91:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d94:	8b 45 08             	mov    0x8(%ebp),%eax
  800d97:	83 ec 08             	sub    $0x8,%esp
  800d9a:	ff 75 f4             	pushl  -0xc(%ebp)
  800d9d:	50                   	push   %eax
  800d9e:	e8 ff fe ff ff       	call   800ca2 <vcprintf>
  800da3:	83 c4 10             	add    $0x10,%esp
  800da6:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800da9:	e8 bc 17 00 00       	call   80256a <sys_unlock_cons>
	return cnt;
  800dae:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800db1:	c9                   	leave  
  800db2:	c3                   	ret    

00800db3 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800db3:	55                   	push   %ebp
  800db4:	89 e5                	mov    %esp,%ebp
  800db6:	53                   	push   %ebx
  800db7:	83 ec 14             	sub    $0x14,%esp
  800dba:	8b 45 10             	mov    0x10(%ebp),%eax
  800dbd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800dc0:	8b 45 14             	mov    0x14(%ebp),%eax
  800dc3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800dc6:	8b 45 18             	mov    0x18(%ebp),%eax
  800dc9:	ba 00 00 00 00       	mov    $0x0,%edx
  800dce:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800dd1:	77 55                	ja     800e28 <printnum+0x75>
  800dd3:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800dd6:	72 05                	jb     800ddd <printnum+0x2a>
  800dd8:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800ddb:	77 4b                	ja     800e28 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800ddd:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800de0:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800de3:	8b 45 18             	mov    0x18(%ebp),%eax
  800de6:	ba 00 00 00 00       	mov    $0x0,%edx
  800deb:	52                   	push   %edx
  800dec:	50                   	push   %eax
  800ded:	ff 75 f4             	pushl  -0xc(%ebp)
  800df0:	ff 75 f0             	pushl  -0x10(%ebp)
  800df3:	e8 08 24 00 00       	call   803200 <__udivdi3>
  800df8:	83 c4 10             	add    $0x10,%esp
  800dfb:	83 ec 04             	sub    $0x4,%esp
  800dfe:	ff 75 20             	pushl  0x20(%ebp)
  800e01:	53                   	push   %ebx
  800e02:	ff 75 18             	pushl  0x18(%ebp)
  800e05:	52                   	push   %edx
  800e06:	50                   	push   %eax
  800e07:	ff 75 0c             	pushl  0xc(%ebp)
  800e0a:	ff 75 08             	pushl  0x8(%ebp)
  800e0d:	e8 a1 ff ff ff       	call   800db3 <printnum>
  800e12:	83 c4 20             	add    $0x20,%esp
  800e15:	eb 1a                	jmp    800e31 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800e17:	83 ec 08             	sub    $0x8,%esp
  800e1a:	ff 75 0c             	pushl  0xc(%ebp)
  800e1d:	ff 75 20             	pushl  0x20(%ebp)
  800e20:	8b 45 08             	mov    0x8(%ebp),%eax
  800e23:	ff d0                	call   *%eax
  800e25:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800e28:	ff 4d 1c             	decl   0x1c(%ebp)
  800e2b:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800e2f:	7f e6                	jg     800e17 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800e31:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800e34:	bb 00 00 00 00       	mov    $0x0,%ebx
  800e39:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e3c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e3f:	53                   	push   %ebx
  800e40:	51                   	push   %ecx
  800e41:	52                   	push   %edx
  800e42:	50                   	push   %eax
  800e43:	e8 c8 24 00 00       	call   803310 <__umoddi3>
  800e48:	83 c4 10             	add    $0x10,%esp
  800e4b:	05 d4 3b 80 00       	add    $0x803bd4,%eax
  800e50:	8a 00                	mov    (%eax),%al
  800e52:	0f be c0             	movsbl %al,%eax
  800e55:	83 ec 08             	sub    $0x8,%esp
  800e58:	ff 75 0c             	pushl  0xc(%ebp)
  800e5b:	50                   	push   %eax
  800e5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5f:	ff d0                	call   *%eax
  800e61:	83 c4 10             	add    $0x10,%esp
}
  800e64:	90                   	nop
  800e65:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800e68:	c9                   	leave  
  800e69:	c3                   	ret    

00800e6a <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800e6a:	55                   	push   %ebp
  800e6b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e6d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e71:	7e 1c                	jle    800e8f <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800e73:	8b 45 08             	mov    0x8(%ebp),%eax
  800e76:	8b 00                	mov    (%eax),%eax
  800e78:	8d 50 08             	lea    0x8(%eax),%edx
  800e7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7e:	89 10                	mov    %edx,(%eax)
  800e80:	8b 45 08             	mov    0x8(%ebp),%eax
  800e83:	8b 00                	mov    (%eax),%eax
  800e85:	83 e8 08             	sub    $0x8,%eax
  800e88:	8b 50 04             	mov    0x4(%eax),%edx
  800e8b:	8b 00                	mov    (%eax),%eax
  800e8d:	eb 40                	jmp    800ecf <getuint+0x65>
	else if (lflag)
  800e8f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e93:	74 1e                	je     800eb3 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e95:	8b 45 08             	mov    0x8(%ebp),%eax
  800e98:	8b 00                	mov    (%eax),%eax
  800e9a:	8d 50 04             	lea    0x4(%eax),%edx
  800e9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea0:	89 10                	mov    %edx,(%eax)
  800ea2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea5:	8b 00                	mov    (%eax),%eax
  800ea7:	83 e8 04             	sub    $0x4,%eax
  800eaa:	8b 00                	mov    (%eax),%eax
  800eac:	ba 00 00 00 00       	mov    $0x0,%edx
  800eb1:	eb 1c                	jmp    800ecf <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800eb3:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb6:	8b 00                	mov    (%eax),%eax
  800eb8:	8d 50 04             	lea    0x4(%eax),%edx
  800ebb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebe:	89 10                	mov    %edx,(%eax)
  800ec0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec3:	8b 00                	mov    (%eax),%eax
  800ec5:	83 e8 04             	sub    $0x4,%eax
  800ec8:	8b 00                	mov    (%eax),%eax
  800eca:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800ecf:	5d                   	pop    %ebp
  800ed0:	c3                   	ret    

00800ed1 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800ed1:	55                   	push   %ebp
  800ed2:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ed4:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ed8:	7e 1c                	jle    800ef6 <getint+0x25>
		return va_arg(*ap, long long);
  800eda:	8b 45 08             	mov    0x8(%ebp),%eax
  800edd:	8b 00                	mov    (%eax),%eax
  800edf:	8d 50 08             	lea    0x8(%eax),%edx
  800ee2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee5:	89 10                	mov    %edx,(%eax)
  800ee7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eea:	8b 00                	mov    (%eax),%eax
  800eec:	83 e8 08             	sub    $0x8,%eax
  800eef:	8b 50 04             	mov    0x4(%eax),%edx
  800ef2:	8b 00                	mov    (%eax),%eax
  800ef4:	eb 38                	jmp    800f2e <getint+0x5d>
	else if (lflag)
  800ef6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800efa:	74 1a                	je     800f16 <getint+0x45>
		return va_arg(*ap, long);
  800efc:	8b 45 08             	mov    0x8(%ebp),%eax
  800eff:	8b 00                	mov    (%eax),%eax
  800f01:	8d 50 04             	lea    0x4(%eax),%edx
  800f04:	8b 45 08             	mov    0x8(%ebp),%eax
  800f07:	89 10                	mov    %edx,(%eax)
  800f09:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0c:	8b 00                	mov    (%eax),%eax
  800f0e:	83 e8 04             	sub    $0x4,%eax
  800f11:	8b 00                	mov    (%eax),%eax
  800f13:	99                   	cltd   
  800f14:	eb 18                	jmp    800f2e <getint+0x5d>
	else
		return va_arg(*ap, int);
  800f16:	8b 45 08             	mov    0x8(%ebp),%eax
  800f19:	8b 00                	mov    (%eax),%eax
  800f1b:	8d 50 04             	lea    0x4(%eax),%edx
  800f1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800f21:	89 10                	mov    %edx,(%eax)
  800f23:	8b 45 08             	mov    0x8(%ebp),%eax
  800f26:	8b 00                	mov    (%eax),%eax
  800f28:	83 e8 04             	sub    $0x4,%eax
  800f2b:	8b 00                	mov    (%eax),%eax
  800f2d:	99                   	cltd   
}
  800f2e:	5d                   	pop    %ebp
  800f2f:	c3                   	ret    

00800f30 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800f30:	55                   	push   %ebp
  800f31:	89 e5                	mov    %esp,%ebp
  800f33:	56                   	push   %esi
  800f34:	53                   	push   %ebx
  800f35:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f38:	eb 17                	jmp    800f51 <vprintfmt+0x21>
			if (ch == '\0')
  800f3a:	85 db                	test   %ebx,%ebx
  800f3c:	0f 84 c1 03 00 00    	je     801303 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800f42:	83 ec 08             	sub    $0x8,%esp
  800f45:	ff 75 0c             	pushl  0xc(%ebp)
  800f48:	53                   	push   %ebx
  800f49:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4c:	ff d0                	call   *%eax
  800f4e:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f51:	8b 45 10             	mov    0x10(%ebp),%eax
  800f54:	8d 50 01             	lea    0x1(%eax),%edx
  800f57:	89 55 10             	mov    %edx,0x10(%ebp)
  800f5a:	8a 00                	mov    (%eax),%al
  800f5c:	0f b6 d8             	movzbl %al,%ebx
  800f5f:	83 fb 25             	cmp    $0x25,%ebx
  800f62:	75 d6                	jne    800f3a <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800f64:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800f68:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800f6f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800f76:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800f7d:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800f84:	8b 45 10             	mov    0x10(%ebp),%eax
  800f87:	8d 50 01             	lea    0x1(%eax),%edx
  800f8a:	89 55 10             	mov    %edx,0x10(%ebp)
  800f8d:	8a 00                	mov    (%eax),%al
  800f8f:	0f b6 d8             	movzbl %al,%ebx
  800f92:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f95:	83 f8 5b             	cmp    $0x5b,%eax
  800f98:	0f 87 3d 03 00 00    	ja     8012db <vprintfmt+0x3ab>
  800f9e:	8b 04 85 f8 3b 80 00 	mov    0x803bf8(,%eax,4),%eax
  800fa5:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800fa7:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800fab:	eb d7                	jmp    800f84 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800fad:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800fb1:	eb d1                	jmp    800f84 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800fb3:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800fba:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800fbd:	89 d0                	mov    %edx,%eax
  800fbf:	c1 e0 02             	shl    $0x2,%eax
  800fc2:	01 d0                	add    %edx,%eax
  800fc4:	01 c0                	add    %eax,%eax
  800fc6:	01 d8                	add    %ebx,%eax
  800fc8:	83 e8 30             	sub    $0x30,%eax
  800fcb:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800fce:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd1:	8a 00                	mov    (%eax),%al
  800fd3:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800fd6:	83 fb 2f             	cmp    $0x2f,%ebx
  800fd9:	7e 3e                	jle    801019 <vprintfmt+0xe9>
  800fdb:	83 fb 39             	cmp    $0x39,%ebx
  800fde:	7f 39                	jg     801019 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800fe0:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800fe3:	eb d5                	jmp    800fba <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800fe5:	8b 45 14             	mov    0x14(%ebp),%eax
  800fe8:	83 c0 04             	add    $0x4,%eax
  800feb:	89 45 14             	mov    %eax,0x14(%ebp)
  800fee:	8b 45 14             	mov    0x14(%ebp),%eax
  800ff1:	83 e8 04             	sub    $0x4,%eax
  800ff4:	8b 00                	mov    (%eax),%eax
  800ff6:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800ff9:	eb 1f                	jmp    80101a <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800ffb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fff:	79 83                	jns    800f84 <vprintfmt+0x54>
				width = 0;
  801001:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  801008:	e9 77 ff ff ff       	jmp    800f84 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80100d:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  801014:	e9 6b ff ff ff       	jmp    800f84 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  801019:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80101a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80101e:	0f 89 60 ff ff ff    	jns    800f84 <vprintfmt+0x54>
				width = precision, precision = -1;
  801024:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801027:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80102a:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  801031:	e9 4e ff ff ff       	jmp    800f84 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  801036:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  801039:	e9 46 ff ff ff       	jmp    800f84 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80103e:	8b 45 14             	mov    0x14(%ebp),%eax
  801041:	83 c0 04             	add    $0x4,%eax
  801044:	89 45 14             	mov    %eax,0x14(%ebp)
  801047:	8b 45 14             	mov    0x14(%ebp),%eax
  80104a:	83 e8 04             	sub    $0x4,%eax
  80104d:	8b 00                	mov    (%eax),%eax
  80104f:	83 ec 08             	sub    $0x8,%esp
  801052:	ff 75 0c             	pushl  0xc(%ebp)
  801055:	50                   	push   %eax
  801056:	8b 45 08             	mov    0x8(%ebp),%eax
  801059:	ff d0                	call   *%eax
  80105b:	83 c4 10             	add    $0x10,%esp
			break;
  80105e:	e9 9b 02 00 00       	jmp    8012fe <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  801063:	8b 45 14             	mov    0x14(%ebp),%eax
  801066:	83 c0 04             	add    $0x4,%eax
  801069:	89 45 14             	mov    %eax,0x14(%ebp)
  80106c:	8b 45 14             	mov    0x14(%ebp),%eax
  80106f:	83 e8 04             	sub    $0x4,%eax
  801072:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  801074:	85 db                	test   %ebx,%ebx
  801076:	79 02                	jns    80107a <vprintfmt+0x14a>
				err = -err;
  801078:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80107a:	83 fb 64             	cmp    $0x64,%ebx
  80107d:	7f 0b                	jg     80108a <vprintfmt+0x15a>
  80107f:	8b 34 9d 40 3a 80 00 	mov    0x803a40(,%ebx,4),%esi
  801086:	85 f6                	test   %esi,%esi
  801088:	75 19                	jne    8010a3 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80108a:	53                   	push   %ebx
  80108b:	68 e5 3b 80 00       	push   $0x803be5
  801090:	ff 75 0c             	pushl  0xc(%ebp)
  801093:	ff 75 08             	pushl  0x8(%ebp)
  801096:	e8 70 02 00 00       	call   80130b <printfmt>
  80109b:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80109e:	e9 5b 02 00 00       	jmp    8012fe <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8010a3:	56                   	push   %esi
  8010a4:	68 ee 3b 80 00       	push   $0x803bee
  8010a9:	ff 75 0c             	pushl  0xc(%ebp)
  8010ac:	ff 75 08             	pushl  0x8(%ebp)
  8010af:	e8 57 02 00 00       	call   80130b <printfmt>
  8010b4:	83 c4 10             	add    $0x10,%esp
			break;
  8010b7:	e9 42 02 00 00       	jmp    8012fe <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8010bc:	8b 45 14             	mov    0x14(%ebp),%eax
  8010bf:	83 c0 04             	add    $0x4,%eax
  8010c2:	89 45 14             	mov    %eax,0x14(%ebp)
  8010c5:	8b 45 14             	mov    0x14(%ebp),%eax
  8010c8:	83 e8 04             	sub    $0x4,%eax
  8010cb:	8b 30                	mov    (%eax),%esi
  8010cd:	85 f6                	test   %esi,%esi
  8010cf:	75 05                	jne    8010d6 <vprintfmt+0x1a6>
				p = "(null)";
  8010d1:	be f1 3b 80 00       	mov    $0x803bf1,%esi
			if (width > 0 && padc != '-')
  8010d6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010da:	7e 6d                	jle    801149 <vprintfmt+0x219>
  8010dc:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8010e0:	74 67                	je     801149 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8010e2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8010e5:	83 ec 08             	sub    $0x8,%esp
  8010e8:	50                   	push   %eax
  8010e9:	56                   	push   %esi
  8010ea:	e8 26 05 00 00       	call   801615 <strnlen>
  8010ef:	83 c4 10             	add    $0x10,%esp
  8010f2:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8010f5:	eb 16                	jmp    80110d <vprintfmt+0x1dd>
					putch(padc, putdat);
  8010f7:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8010fb:	83 ec 08             	sub    $0x8,%esp
  8010fe:	ff 75 0c             	pushl  0xc(%ebp)
  801101:	50                   	push   %eax
  801102:	8b 45 08             	mov    0x8(%ebp),%eax
  801105:	ff d0                	call   *%eax
  801107:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80110a:	ff 4d e4             	decl   -0x1c(%ebp)
  80110d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801111:	7f e4                	jg     8010f7 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801113:	eb 34                	jmp    801149 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  801115:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801119:	74 1c                	je     801137 <vprintfmt+0x207>
  80111b:	83 fb 1f             	cmp    $0x1f,%ebx
  80111e:	7e 05                	jle    801125 <vprintfmt+0x1f5>
  801120:	83 fb 7e             	cmp    $0x7e,%ebx
  801123:	7e 12                	jle    801137 <vprintfmt+0x207>
					putch('?', putdat);
  801125:	83 ec 08             	sub    $0x8,%esp
  801128:	ff 75 0c             	pushl  0xc(%ebp)
  80112b:	6a 3f                	push   $0x3f
  80112d:	8b 45 08             	mov    0x8(%ebp),%eax
  801130:	ff d0                	call   *%eax
  801132:	83 c4 10             	add    $0x10,%esp
  801135:	eb 0f                	jmp    801146 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  801137:	83 ec 08             	sub    $0x8,%esp
  80113a:	ff 75 0c             	pushl  0xc(%ebp)
  80113d:	53                   	push   %ebx
  80113e:	8b 45 08             	mov    0x8(%ebp),%eax
  801141:	ff d0                	call   *%eax
  801143:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801146:	ff 4d e4             	decl   -0x1c(%ebp)
  801149:	89 f0                	mov    %esi,%eax
  80114b:	8d 70 01             	lea    0x1(%eax),%esi
  80114e:	8a 00                	mov    (%eax),%al
  801150:	0f be d8             	movsbl %al,%ebx
  801153:	85 db                	test   %ebx,%ebx
  801155:	74 24                	je     80117b <vprintfmt+0x24b>
  801157:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80115b:	78 b8                	js     801115 <vprintfmt+0x1e5>
  80115d:	ff 4d e0             	decl   -0x20(%ebp)
  801160:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801164:	79 af                	jns    801115 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801166:	eb 13                	jmp    80117b <vprintfmt+0x24b>
				putch(' ', putdat);
  801168:	83 ec 08             	sub    $0x8,%esp
  80116b:	ff 75 0c             	pushl  0xc(%ebp)
  80116e:	6a 20                	push   $0x20
  801170:	8b 45 08             	mov    0x8(%ebp),%eax
  801173:	ff d0                	call   *%eax
  801175:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801178:	ff 4d e4             	decl   -0x1c(%ebp)
  80117b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80117f:	7f e7                	jg     801168 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  801181:	e9 78 01 00 00       	jmp    8012fe <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  801186:	83 ec 08             	sub    $0x8,%esp
  801189:	ff 75 e8             	pushl  -0x18(%ebp)
  80118c:	8d 45 14             	lea    0x14(%ebp),%eax
  80118f:	50                   	push   %eax
  801190:	e8 3c fd ff ff       	call   800ed1 <getint>
  801195:	83 c4 10             	add    $0x10,%esp
  801198:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80119b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80119e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011a1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011a4:	85 d2                	test   %edx,%edx
  8011a6:	79 23                	jns    8011cb <vprintfmt+0x29b>
				putch('-', putdat);
  8011a8:	83 ec 08             	sub    $0x8,%esp
  8011ab:	ff 75 0c             	pushl  0xc(%ebp)
  8011ae:	6a 2d                	push   $0x2d
  8011b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b3:	ff d0                	call   *%eax
  8011b5:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8011b8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011bb:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011be:	f7 d8                	neg    %eax
  8011c0:	83 d2 00             	adc    $0x0,%edx
  8011c3:	f7 da                	neg    %edx
  8011c5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011c8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8011cb:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8011d2:	e9 bc 00 00 00       	jmp    801293 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8011d7:	83 ec 08             	sub    $0x8,%esp
  8011da:	ff 75 e8             	pushl  -0x18(%ebp)
  8011dd:	8d 45 14             	lea    0x14(%ebp),%eax
  8011e0:	50                   	push   %eax
  8011e1:	e8 84 fc ff ff       	call   800e6a <getuint>
  8011e6:	83 c4 10             	add    $0x10,%esp
  8011e9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011ec:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8011ef:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8011f6:	e9 98 00 00 00       	jmp    801293 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8011fb:	83 ec 08             	sub    $0x8,%esp
  8011fe:	ff 75 0c             	pushl  0xc(%ebp)
  801201:	6a 58                	push   $0x58
  801203:	8b 45 08             	mov    0x8(%ebp),%eax
  801206:	ff d0                	call   *%eax
  801208:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80120b:	83 ec 08             	sub    $0x8,%esp
  80120e:	ff 75 0c             	pushl  0xc(%ebp)
  801211:	6a 58                	push   $0x58
  801213:	8b 45 08             	mov    0x8(%ebp),%eax
  801216:	ff d0                	call   *%eax
  801218:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80121b:	83 ec 08             	sub    $0x8,%esp
  80121e:	ff 75 0c             	pushl  0xc(%ebp)
  801221:	6a 58                	push   $0x58
  801223:	8b 45 08             	mov    0x8(%ebp),%eax
  801226:	ff d0                	call   *%eax
  801228:	83 c4 10             	add    $0x10,%esp
			break;
  80122b:	e9 ce 00 00 00       	jmp    8012fe <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801230:	83 ec 08             	sub    $0x8,%esp
  801233:	ff 75 0c             	pushl  0xc(%ebp)
  801236:	6a 30                	push   $0x30
  801238:	8b 45 08             	mov    0x8(%ebp),%eax
  80123b:	ff d0                	call   *%eax
  80123d:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801240:	83 ec 08             	sub    $0x8,%esp
  801243:	ff 75 0c             	pushl  0xc(%ebp)
  801246:	6a 78                	push   $0x78
  801248:	8b 45 08             	mov    0x8(%ebp),%eax
  80124b:	ff d0                	call   *%eax
  80124d:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801250:	8b 45 14             	mov    0x14(%ebp),%eax
  801253:	83 c0 04             	add    $0x4,%eax
  801256:	89 45 14             	mov    %eax,0x14(%ebp)
  801259:	8b 45 14             	mov    0x14(%ebp),%eax
  80125c:	83 e8 04             	sub    $0x4,%eax
  80125f:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801261:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801264:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80126b:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801272:	eb 1f                	jmp    801293 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801274:	83 ec 08             	sub    $0x8,%esp
  801277:	ff 75 e8             	pushl  -0x18(%ebp)
  80127a:	8d 45 14             	lea    0x14(%ebp),%eax
  80127d:	50                   	push   %eax
  80127e:	e8 e7 fb ff ff       	call   800e6a <getuint>
  801283:	83 c4 10             	add    $0x10,%esp
  801286:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801289:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80128c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801293:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801297:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80129a:	83 ec 04             	sub    $0x4,%esp
  80129d:	52                   	push   %edx
  80129e:	ff 75 e4             	pushl  -0x1c(%ebp)
  8012a1:	50                   	push   %eax
  8012a2:	ff 75 f4             	pushl  -0xc(%ebp)
  8012a5:	ff 75 f0             	pushl  -0x10(%ebp)
  8012a8:	ff 75 0c             	pushl  0xc(%ebp)
  8012ab:	ff 75 08             	pushl  0x8(%ebp)
  8012ae:	e8 00 fb ff ff       	call   800db3 <printnum>
  8012b3:	83 c4 20             	add    $0x20,%esp
			break;
  8012b6:	eb 46                	jmp    8012fe <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8012b8:	83 ec 08             	sub    $0x8,%esp
  8012bb:	ff 75 0c             	pushl  0xc(%ebp)
  8012be:	53                   	push   %ebx
  8012bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c2:	ff d0                	call   *%eax
  8012c4:	83 c4 10             	add    $0x10,%esp
			break;
  8012c7:	eb 35                	jmp    8012fe <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8012c9:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  8012d0:	eb 2c                	jmp    8012fe <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8012d2:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  8012d9:	eb 23                	jmp    8012fe <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8012db:	83 ec 08             	sub    $0x8,%esp
  8012de:	ff 75 0c             	pushl  0xc(%ebp)
  8012e1:	6a 25                	push   $0x25
  8012e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e6:	ff d0                	call   *%eax
  8012e8:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8012eb:	ff 4d 10             	decl   0x10(%ebp)
  8012ee:	eb 03                	jmp    8012f3 <vprintfmt+0x3c3>
  8012f0:	ff 4d 10             	decl   0x10(%ebp)
  8012f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8012f6:	48                   	dec    %eax
  8012f7:	8a 00                	mov    (%eax),%al
  8012f9:	3c 25                	cmp    $0x25,%al
  8012fb:	75 f3                	jne    8012f0 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8012fd:	90                   	nop
		}
	}
  8012fe:	e9 35 fc ff ff       	jmp    800f38 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801303:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801304:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801307:	5b                   	pop    %ebx
  801308:	5e                   	pop    %esi
  801309:	5d                   	pop    %ebp
  80130a:	c3                   	ret    

0080130b <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80130b:	55                   	push   %ebp
  80130c:	89 e5                	mov    %esp,%ebp
  80130e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801311:	8d 45 10             	lea    0x10(%ebp),%eax
  801314:	83 c0 04             	add    $0x4,%eax
  801317:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80131a:	8b 45 10             	mov    0x10(%ebp),%eax
  80131d:	ff 75 f4             	pushl  -0xc(%ebp)
  801320:	50                   	push   %eax
  801321:	ff 75 0c             	pushl  0xc(%ebp)
  801324:	ff 75 08             	pushl  0x8(%ebp)
  801327:	e8 04 fc ff ff       	call   800f30 <vprintfmt>
  80132c:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80132f:	90                   	nop
  801330:	c9                   	leave  
  801331:	c3                   	ret    

00801332 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801332:	55                   	push   %ebp
  801333:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801335:	8b 45 0c             	mov    0xc(%ebp),%eax
  801338:	8b 40 08             	mov    0x8(%eax),%eax
  80133b:	8d 50 01             	lea    0x1(%eax),%edx
  80133e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801341:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801344:	8b 45 0c             	mov    0xc(%ebp),%eax
  801347:	8b 10                	mov    (%eax),%edx
  801349:	8b 45 0c             	mov    0xc(%ebp),%eax
  80134c:	8b 40 04             	mov    0x4(%eax),%eax
  80134f:	39 c2                	cmp    %eax,%edx
  801351:	73 12                	jae    801365 <sprintputch+0x33>
		*b->buf++ = ch;
  801353:	8b 45 0c             	mov    0xc(%ebp),%eax
  801356:	8b 00                	mov    (%eax),%eax
  801358:	8d 48 01             	lea    0x1(%eax),%ecx
  80135b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80135e:	89 0a                	mov    %ecx,(%edx)
  801360:	8b 55 08             	mov    0x8(%ebp),%edx
  801363:	88 10                	mov    %dl,(%eax)
}
  801365:	90                   	nop
  801366:	5d                   	pop    %ebp
  801367:	c3                   	ret    

00801368 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801368:	55                   	push   %ebp
  801369:	89 e5                	mov    %esp,%ebp
  80136b:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80136e:	8b 45 08             	mov    0x8(%ebp),%eax
  801371:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801374:	8b 45 0c             	mov    0xc(%ebp),%eax
  801377:	8d 50 ff             	lea    -0x1(%eax),%edx
  80137a:	8b 45 08             	mov    0x8(%ebp),%eax
  80137d:	01 d0                	add    %edx,%eax
  80137f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801382:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  801389:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80138d:	74 06                	je     801395 <vsnprintf+0x2d>
  80138f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801393:	7f 07                	jg     80139c <vsnprintf+0x34>
		return -E_INVAL;
  801395:	b8 03 00 00 00       	mov    $0x3,%eax
  80139a:	eb 20                	jmp    8013bc <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80139c:	ff 75 14             	pushl  0x14(%ebp)
  80139f:	ff 75 10             	pushl  0x10(%ebp)
  8013a2:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8013a5:	50                   	push   %eax
  8013a6:	68 32 13 80 00       	push   $0x801332
  8013ab:	e8 80 fb ff ff       	call   800f30 <vprintfmt>
  8013b0:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8013b3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8013b6:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8013b9:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8013bc:	c9                   	leave  
  8013bd:	c3                   	ret    

008013be <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8013be:	55                   	push   %ebp
  8013bf:	89 e5                	mov    %esp,%ebp
  8013c1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8013c4:	8d 45 10             	lea    0x10(%ebp),%eax
  8013c7:	83 c0 04             	add    $0x4,%eax
  8013ca:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8013cd:	8b 45 10             	mov    0x10(%ebp),%eax
  8013d0:	ff 75 f4             	pushl  -0xc(%ebp)
  8013d3:	50                   	push   %eax
  8013d4:	ff 75 0c             	pushl  0xc(%ebp)
  8013d7:	ff 75 08             	pushl  0x8(%ebp)
  8013da:	e8 89 ff ff ff       	call   801368 <vsnprintf>
  8013df:	83 c4 10             	add    $0x10,%esp
  8013e2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8013e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8013e8:	c9                   	leave  
  8013e9:	c3                   	ret    

008013ea <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  8013ea:	55                   	push   %ebp
  8013eb:	89 e5                	mov    %esp,%ebp
  8013ed:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  8013f0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013f4:	74 13                	je     801409 <readline+0x1f>
		cprintf("%s", prompt);
  8013f6:	83 ec 08             	sub    $0x8,%esp
  8013f9:	ff 75 08             	pushl  0x8(%ebp)
  8013fc:	68 68 3d 80 00       	push   $0x803d68
  801401:	e8 0b f9 ff ff       	call   800d11 <cprintf>
  801406:	83 c4 10             	add    $0x10,%esp

	i = 0;
  801409:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  801410:	83 ec 0c             	sub    $0xc,%esp
  801413:	6a 00                	push   $0x0
  801415:	e8 bf f3 ff ff       	call   8007d9 <iscons>
  80141a:	83 c4 10             	add    $0x10,%esp
  80141d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  801420:	e8 9b f3 ff ff       	call   8007c0 <getchar>
  801425:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  801428:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80142c:	79 22                	jns    801450 <readline+0x66>
			if (c != -E_EOF)
  80142e:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801432:	0f 84 ad 00 00 00    	je     8014e5 <readline+0xfb>
				cprintf("read error: %e\n", c);
  801438:	83 ec 08             	sub    $0x8,%esp
  80143b:	ff 75 ec             	pushl  -0x14(%ebp)
  80143e:	68 6b 3d 80 00       	push   $0x803d6b
  801443:	e8 c9 f8 ff ff       	call   800d11 <cprintf>
  801448:	83 c4 10             	add    $0x10,%esp
			break;
  80144b:	e9 95 00 00 00       	jmp    8014e5 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  801450:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801454:	7e 34                	jle    80148a <readline+0xa0>
  801456:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  80145d:	7f 2b                	jg     80148a <readline+0xa0>
			if (echoing)
  80145f:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801463:	74 0e                	je     801473 <readline+0x89>
				cputchar(c);
  801465:	83 ec 0c             	sub    $0xc,%esp
  801468:	ff 75 ec             	pushl  -0x14(%ebp)
  80146b:	e8 31 f3 ff ff       	call   8007a1 <cputchar>
  801470:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  801473:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801476:	8d 50 01             	lea    0x1(%eax),%edx
  801479:	89 55 f4             	mov    %edx,-0xc(%ebp)
  80147c:	89 c2                	mov    %eax,%edx
  80147e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801481:	01 d0                	add    %edx,%eax
  801483:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801486:	88 10                	mov    %dl,(%eax)
  801488:	eb 56                	jmp    8014e0 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  80148a:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  80148e:	75 1f                	jne    8014af <readline+0xc5>
  801490:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801494:	7e 19                	jle    8014af <readline+0xc5>
			if (echoing)
  801496:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80149a:	74 0e                	je     8014aa <readline+0xc0>
				cputchar(c);
  80149c:	83 ec 0c             	sub    $0xc,%esp
  80149f:	ff 75 ec             	pushl  -0x14(%ebp)
  8014a2:	e8 fa f2 ff ff       	call   8007a1 <cputchar>
  8014a7:	83 c4 10             	add    $0x10,%esp

			i--;
  8014aa:	ff 4d f4             	decl   -0xc(%ebp)
  8014ad:	eb 31                	jmp    8014e0 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  8014af:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8014b3:	74 0a                	je     8014bf <readline+0xd5>
  8014b5:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8014b9:	0f 85 61 ff ff ff    	jne    801420 <readline+0x36>
			if (echoing)
  8014bf:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014c3:	74 0e                	je     8014d3 <readline+0xe9>
				cputchar(c);
  8014c5:	83 ec 0c             	sub    $0xc,%esp
  8014c8:	ff 75 ec             	pushl  -0x14(%ebp)
  8014cb:	e8 d1 f2 ff ff       	call   8007a1 <cputchar>
  8014d0:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  8014d3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d9:	01 d0                	add    %edx,%eax
  8014db:	c6 00 00             	movb   $0x0,(%eax)
			break;
  8014de:	eb 06                	jmp    8014e6 <readline+0xfc>
		}
	}
  8014e0:	e9 3b ff ff ff       	jmp    801420 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  8014e5:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  8014e6:	90                   	nop
  8014e7:	c9                   	leave  
  8014e8:	c3                   	ret    

008014e9 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  8014e9:	55                   	push   %ebp
  8014ea:	89 e5                	mov    %esp,%ebp
  8014ec:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  8014ef:	e8 5c 10 00 00       	call   802550 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  8014f4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8014f8:	74 13                	je     80150d <atomic_readline+0x24>
			cprintf("%s", prompt);
  8014fa:	83 ec 08             	sub    $0x8,%esp
  8014fd:	ff 75 08             	pushl  0x8(%ebp)
  801500:	68 68 3d 80 00       	push   $0x803d68
  801505:	e8 07 f8 ff ff       	call   800d11 <cprintf>
  80150a:	83 c4 10             	add    $0x10,%esp

		i = 0;
  80150d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  801514:	83 ec 0c             	sub    $0xc,%esp
  801517:	6a 00                	push   $0x0
  801519:	e8 bb f2 ff ff       	call   8007d9 <iscons>
  80151e:	83 c4 10             	add    $0x10,%esp
  801521:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  801524:	e8 97 f2 ff ff       	call   8007c0 <getchar>
  801529:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  80152c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801530:	79 22                	jns    801554 <atomic_readline+0x6b>
				if (c != -E_EOF)
  801532:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801536:	0f 84 ad 00 00 00    	je     8015e9 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  80153c:	83 ec 08             	sub    $0x8,%esp
  80153f:	ff 75 ec             	pushl  -0x14(%ebp)
  801542:	68 6b 3d 80 00       	push   $0x803d6b
  801547:	e8 c5 f7 ff ff       	call   800d11 <cprintf>
  80154c:	83 c4 10             	add    $0x10,%esp
				break;
  80154f:	e9 95 00 00 00       	jmp    8015e9 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  801554:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801558:	7e 34                	jle    80158e <atomic_readline+0xa5>
  80155a:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  801561:	7f 2b                	jg     80158e <atomic_readline+0xa5>
				if (echoing)
  801563:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801567:	74 0e                	je     801577 <atomic_readline+0x8e>
					cputchar(c);
  801569:	83 ec 0c             	sub    $0xc,%esp
  80156c:	ff 75 ec             	pushl  -0x14(%ebp)
  80156f:	e8 2d f2 ff ff       	call   8007a1 <cputchar>
  801574:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  801577:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80157a:	8d 50 01             	lea    0x1(%eax),%edx
  80157d:	89 55 f4             	mov    %edx,-0xc(%ebp)
  801580:	89 c2                	mov    %eax,%edx
  801582:	8b 45 0c             	mov    0xc(%ebp),%eax
  801585:	01 d0                	add    %edx,%eax
  801587:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80158a:	88 10                	mov    %dl,(%eax)
  80158c:	eb 56                	jmp    8015e4 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  80158e:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  801592:	75 1f                	jne    8015b3 <atomic_readline+0xca>
  801594:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801598:	7e 19                	jle    8015b3 <atomic_readline+0xca>
				if (echoing)
  80159a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80159e:	74 0e                	je     8015ae <atomic_readline+0xc5>
					cputchar(c);
  8015a0:	83 ec 0c             	sub    $0xc,%esp
  8015a3:	ff 75 ec             	pushl  -0x14(%ebp)
  8015a6:	e8 f6 f1 ff ff       	call   8007a1 <cputchar>
  8015ab:	83 c4 10             	add    $0x10,%esp
				i--;
  8015ae:	ff 4d f4             	decl   -0xc(%ebp)
  8015b1:	eb 31                	jmp    8015e4 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  8015b3:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8015b7:	74 0a                	je     8015c3 <atomic_readline+0xda>
  8015b9:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8015bd:	0f 85 61 ff ff ff    	jne    801524 <atomic_readline+0x3b>
				if (echoing)
  8015c3:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8015c7:	74 0e                	je     8015d7 <atomic_readline+0xee>
					cputchar(c);
  8015c9:	83 ec 0c             	sub    $0xc,%esp
  8015cc:	ff 75 ec             	pushl  -0x14(%ebp)
  8015cf:	e8 cd f1 ff ff       	call   8007a1 <cputchar>
  8015d4:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  8015d7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015dd:	01 d0                	add    %edx,%eax
  8015df:	c6 00 00             	movb   $0x0,(%eax)
				break;
  8015e2:	eb 06                	jmp    8015ea <atomic_readline+0x101>
			}
		}
  8015e4:	e9 3b ff ff ff       	jmp    801524 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  8015e9:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  8015ea:	e8 7b 0f 00 00       	call   80256a <sys_unlock_cons>
}
  8015ef:	90                   	nop
  8015f0:	c9                   	leave  
  8015f1:	c3                   	ret    

008015f2 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8015f2:	55                   	push   %ebp
  8015f3:	89 e5                	mov    %esp,%ebp
  8015f5:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8015f8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8015ff:	eb 06                	jmp    801607 <strlen+0x15>
		n++;
  801601:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801604:	ff 45 08             	incl   0x8(%ebp)
  801607:	8b 45 08             	mov    0x8(%ebp),%eax
  80160a:	8a 00                	mov    (%eax),%al
  80160c:	84 c0                	test   %al,%al
  80160e:	75 f1                	jne    801601 <strlen+0xf>
		n++;
	return n;
  801610:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801613:	c9                   	leave  
  801614:	c3                   	ret    

00801615 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801615:	55                   	push   %ebp
  801616:	89 e5                	mov    %esp,%ebp
  801618:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80161b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801622:	eb 09                	jmp    80162d <strnlen+0x18>
		n++;
  801624:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801627:	ff 45 08             	incl   0x8(%ebp)
  80162a:	ff 4d 0c             	decl   0xc(%ebp)
  80162d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801631:	74 09                	je     80163c <strnlen+0x27>
  801633:	8b 45 08             	mov    0x8(%ebp),%eax
  801636:	8a 00                	mov    (%eax),%al
  801638:	84 c0                	test   %al,%al
  80163a:	75 e8                	jne    801624 <strnlen+0xf>
		n++;
	return n;
  80163c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80163f:	c9                   	leave  
  801640:	c3                   	ret    

00801641 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801641:	55                   	push   %ebp
  801642:	89 e5                	mov    %esp,%ebp
  801644:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801647:	8b 45 08             	mov    0x8(%ebp),%eax
  80164a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80164d:	90                   	nop
  80164e:	8b 45 08             	mov    0x8(%ebp),%eax
  801651:	8d 50 01             	lea    0x1(%eax),%edx
  801654:	89 55 08             	mov    %edx,0x8(%ebp)
  801657:	8b 55 0c             	mov    0xc(%ebp),%edx
  80165a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80165d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801660:	8a 12                	mov    (%edx),%dl
  801662:	88 10                	mov    %dl,(%eax)
  801664:	8a 00                	mov    (%eax),%al
  801666:	84 c0                	test   %al,%al
  801668:	75 e4                	jne    80164e <strcpy+0xd>
		/* do nothing */;
	return ret;
  80166a:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80166d:	c9                   	leave  
  80166e:	c3                   	ret    

0080166f <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80166f:	55                   	push   %ebp
  801670:	89 e5                	mov    %esp,%ebp
  801672:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801675:	8b 45 08             	mov    0x8(%ebp),%eax
  801678:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80167b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801682:	eb 1f                	jmp    8016a3 <strncpy+0x34>
		*dst++ = *src;
  801684:	8b 45 08             	mov    0x8(%ebp),%eax
  801687:	8d 50 01             	lea    0x1(%eax),%edx
  80168a:	89 55 08             	mov    %edx,0x8(%ebp)
  80168d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801690:	8a 12                	mov    (%edx),%dl
  801692:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801694:	8b 45 0c             	mov    0xc(%ebp),%eax
  801697:	8a 00                	mov    (%eax),%al
  801699:	84 c0                	test   %al,%al
  80169b:	74 03                	je     8016a0 <strncpy+0x31>
			src++;
  80169d:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8016a0:	ff 45 fc             	incl   -0x4(%ebp)
  8016a3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016a6:	3b 45 10             	cmp    0x10(%ebp),%eax
  8016a9:	72 d9                	jb     801684 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8016ab:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016ae:	c9                   	leave  
  8016af:	c3                   	ret    

008016b0 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8016b0:	55                   	push   %ebp
  8016b1:	89 e5                	mov    %esp,%ebp
  8016b3:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8016b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8016bc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016c0:	74 30                	je     8016f2 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8016c2:	eb 16                	jmp    8016da <strlcpy+0x2a>
			*dst++ = *src++;
  8016c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c7:	8d 50 01             	lea    0x1(%eax),%edx
  8016ca:	89 55 08             	mov    %edx,0x8(%ebp)
  8016cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016d0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016d3:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8016d6:	8a 12                	mov    (%edx),%dl
  8016d8:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8016da:	ff 4d 10             	decl   0x10(%ebp)
  8016dd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016e1:	74 09                	je     8016ec <strlcpy+0x3c>
  8016e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e6:	8a 00                	mov    (%eax),%al
  8016e8:	84 c0                	test   %al,%al
  8016ea:	75 d8                	jne    8016c4 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8016ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ef:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8016f2:	8b 55 08             	mov    0x8(%ebp),%edx
  8016f5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016f8:	29 c2                	sub    %eax,%edx
  8016fa:	89 d0                	mov    %edx,%eax
}
  8016fc:	c9                   	leave  
  8016fd:	c3                   	ret    

008016fe <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8016fe:	55                   	push   %ebp
  8016ff:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801701:	eb 06                	jmp    801709 <strcmp+0xb>
		p++, q++;
  801703:	ff 45 08             	incl   0x8(%ebp)
  801706:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801709:	8b 45 08             	mov    0x8(%ebp),%eax
  80170c:	8a 00                	mov    (%eax),%al
  80170e:	84 c0                	test   %al,%al
  801710:	74 0e                	je     801720 <strcmp+0x22>
  801712:	8b 45 08             	mov    0x8(%ebp),%eax
  801715:	8a 10                	mov    (%eax),%dl
  801717:	8b 45 0c             	mov    0xc(%ebp),%eax
  80171a:	8a 00                	mov    (%eax),%al
  80171c:	38 c2                	cmp    %al,%dl
  80171e:	74 e3                	je     801703 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801720:	8b 45 08             	mov    0x8(%ebp),%eax
  801723:	8a 00                	mov    (%eax),%al
  801725:	0f b6 d0             	movzbl %al,%edx
  801728:	8b 45 0c             	mov    0xc(%ebp),%eax
  80172b:	8a 00                	mov    (%eax),%al
  80172d:	0f b6 c0             	movzbl %al,%eax
  801730:	29 c2                	sub    %eax,%edx
  801732:	89 d0                	mov    %edx,%eax
}
  801734:	5d                   	pop    %ebp
  801735:	c3                   	ret    

00801736 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801736:	55                   	push   %ebp
  801737:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801739:	eb 09                	jmp    801744 <strncmp+0xe>
		n--, p++, q++;
  80173b:	ff 4d 10             	decl   0x10(%ebp)
  80173e:	ff 45 08             	incl   0x8(%ebp)
  801741:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801744:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801748:	74 17                	je     801761 <strncmp+0x2b>
  80174a:	8b 45 08             	mov    0x8(%ebp),%eax
  80174d:	8a 00                	mov    (%eax),%al
  80174f:	84 c0                	test   %al,%al
  801751:	74 0e                	je     801761 <strncmp+0x2b>
  801753:	8b 45 08             	mov    0x8(%ebp),%eax
  801756:	8a 10                	mov    (%eax),%dl
  801758:	8b 45 0c             	mov    0xc(%ebp),%eax
  80175b:	8a 00                	mov    (%eax),%al
  80175d:	38 c2                	cmp    %al,%dl
  80175f:	74 da                	je     80173b <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801761:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801765:	75 07                	jne    80176e <strncmp+0x38>
		return 0;
  801767:	b8 00 00 00 00       	mov    $0x0,%eax
  80176c:	eb 14                	jmp    801782 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80176e:	8b 45 08             	mov    0x8(%ebp),%eax
  801771:	8a 00                	mov    (%eax),%al
  801773:	0f b6 d0             	movzbl %al,%edx
  801776:	8b 45 0c             	mov    0xc(%ebp),%eax
  801779:	8a 00                	mov    (%eax),%al
  80177b:	0f b6 c0             	movzbl %al,%eax
  80177e:	29 c2                	sub    %eax,%edx
  801780:	89 d0                	mov    %edx,%eax
}
  801782:	5d                   	pop    %ebp
  801783:	c3                   	ret    

00801784 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801784:	55                   	push   %ebp
  801785:	89 e5                	mov    %esp,%ebp
  801787:	83 ec 04             	sub    $0x4,%esp
  80178a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80178d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801790:	eb 12                	jmp    8017a4 <strchr+0x20>
		if (*s == c)
  801792:	8b 45 08             	mov    0x8(%ebp),%eax
  801795:	8a 00                	mov    (%eax),%al
  801797:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80179a:	75 05                	jne    8017a1 <strchr+0x1d>
			return (char *) s;
  80179c:	8b 45 08             	mov    0x8(%ebp),%eax
  80179f:	eb 11                	jmp    8017b2 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8017a1:	ff 45 08             	incl   0x8(%ebp)
  8017a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a7:	8a 00                	mov    (%eax),%al
  8017a9:	84 c0                	test   %al,%al
  8017ab:	75 e5                	jne    801792 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8017ad:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8017b2:	c9                   	leave  
  8017b3:	c3                   	ret    

008017b4 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8017b4:	55                   	push   %ebp
  8017b5:	89 e5                	mov    %esp,%ebp
  8017b7:	83 ec 04             	sub    $0x4,%esp
  8017ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017bd:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8017c0:	eb 0d                	jmp    8017cf <strfind+0x1b>
		if (*s == c)
  8017c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c5:	8a 00                	mov    (%eax),%al
  8017c7:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8017ca:	74 0e                	je     8017da <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8017cc:	ff 45 08             	incl   0x8(%ebp)
  8017cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d2:	8a 00                	mov    (%eax),%al
  8017d4:	84 c0                	test   %al,%al
  8017d6:	75 ea                	jne    8017c2 <strfind+0xe>
  8017d8:	eb 01                	jmp    8017db <strfind+0x27>
		if (*s == c)
			break;
  8017da:	90                   	nop
	return (char *) s;
  8017db:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017de:	c9                   	leave  
  8017df:	c3                   	ret    

008017e0 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8017e0:	55                   	push   %ebp
  8017e1:	89 e5                	mov    %esp,%ebp
  8017e3:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8017e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8017ec:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8017f0:	76 63                	jbe    801855 <memset+0x75>
		uint64 data_block = c;
  8017f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017f5:	99                   	cltd   
  8017f6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8017f9:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8017fc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8017ff:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801802:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801806:	c1 e0 08             	shl    $0x8,%eax
  801809:	09 45 f0             	or     %eax,-0x10(%ebp)
  80180c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80180f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801812:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801815:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801819:	c1 e0 10             	shl    $0x10,%eax
  80181c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80181f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801822:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801825:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801828:	89 c2                	mov    %eax,%edx
  80182a:	b8 00 00 00 00       	mov    $0x0,%eax
  80182f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801832:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801835:	eb 18                	jmp    80184f <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801837:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80183a:	8d 41 08             	lea    0x8(%ecx),%eax
  80183d:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801840:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801843:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801846:	89 01                	mov    %eax,(%ecx)
  801848:	89 51 04             	mov    %edx,0x4(%ecx)
  80184b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80184f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801853:	77 e2                	ja     801837 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801855:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801859:	74 23                	je     80187e <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80185b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80185e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801861:	eb 0e                	jmp    801871 <memset+0x91>
			*p8++ = (uint8)c;
  801863:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801866:	8d 50 01             	lea    0x1(%eax),%edx
  801869:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80186c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80186f:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801871:	8b 45 10             	mov    0x10(%ebp),%eax
  801874:	8d 50 ff             	lea    -0x1(%eax),%edx
  801877:	89 55 10             	mov    %edx,0x10(%ebp)
  80187a:	85 c0                	test   %eax,%eax
  80187c:	75 e5                	jne    801863 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80187e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801881:	c9                   	leave  
  801882:	c3                   	ret    

00801883 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801883:	55                   	push   %ebp
  801884:	89 e5                	mov    %esp,%ebp
  801886:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801889:	8b 45 0c             	mov    0xc(%ebp),%eax
  80188c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80188f:	8b 45 08             	mov    0x8(%ebp),%eax
  801892:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801895:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801899:	76 24                	jbe    8018bf <memcpy+0x3c>
		while(n >= 8){
  80189b:	eb 1c                	jmp    8018b9 <memcpy+0x36>
			*d64 = *s64;
  80189d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018a0:	8b 50 04             	mov    0x4(%eax),%edx
  8018a3:	8b 00                	mov    (%eax),%eax
  8018a5:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8018a8:	89 01                	mov    %eax,(%ecx)
  8018aa:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8018ad:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8018b1:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8018b5:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8018b9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018bd:	77 de                	ja     80189d <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8018bf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018c3:	74 31                	je     8018f6 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8018c5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018c8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8018cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ce:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8018d1:	eb 16                	jmp    8018e9 <memcpy+0x66>
			*d8++ = *s8++;
  8018d3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d6:	8d 50 01             	lea    0x1(%eax),%edx
  8018d9:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8018dc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018df:	8d 4a 01             	lea    0x1(%edx),%ecx
  8018e2:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8018e5:	8a 12                	mov    (%edx),%dl
  8018e7:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8018e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8018ec:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018ef:	89 55 10             	mov    %edx,0x10(%ebp)
  8018f2:	85 c0                	test   %eax,%eax
  8018f4:	75 dd                	jne    8018d3 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8018f6:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8018f9:	c9                   	leave  
  8018fa:	c3                   	ret    

008018fb <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8018fb:	55                   	push   %ebp
  8018fc:	89 e5                	mov    %esp,%ebp
  8018fe:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801901:	8b 45 0c             	mov    0xc(%ebp),%eax
  801904:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801907:	8b 45 08             	mov    0x8(%ebp),%eax
  80190a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80190d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801910:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801913:	73 50                	jae    801965 <memmove+0x6a>
  801915:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801918:	8b 45 10             	mov    0x10(%ebp),%eax
  80191b:	01 d0                	add    %edx,%eax
  80191d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801920:	76 43                	jbe    801965 <memmove+0x6a>
		s += n;
  801922:	8b 45 10             	mov    0x10(%ebp),%eax
  801925:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801928:	8b 45 10             	mov    0x10(%ebp),%eax
  80192b:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80192e:	eb 10                	jmp    801940 <memmove+0x45>
			*--d = *--s;
  801930:	ff 4d f8             	decl   -0x8(%ebp)
  801933:	ff 4d fc             	decl   -0x4(%ebp)
  801936:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801939:	8a 10                	mov    (%eax),%dl
  80193b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80193e:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801940:	8b 45 10             	mov    0x10(%ebp),%eax
  801943:	8d 50 ff             	lea    -0x1(%eax),%edx
  801946:	89 55 10             	mov    %edx,0x10(%ebp)
  801949:	85 c0                	test   %eax,%eax
  80194b:	75 e3                	jne    801930 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80194d:	eb 23                	jmp    801972 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80194f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801952:	8d 50 01             	lea    0x1(%eax),%edx
  801955:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801958:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80195b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80195e:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801961:	8a 12                	mov    (%edx),%dl
  801963:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801965:	8b 45 10             	mov    0x10(%ebp),%eax
  801968:	8d 50 ff             	lea    -0x1(%eax),%edx
  80196b:	89 55 10             	mov    %edx,0x10(%ebp)
  80196e:	85 c0                	test   %eax,%eax
  801970:	75 dd                	jne    80194f <memmove+0x54>
			*d++ = *s++;

	return dst;
  801972:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801975:	c9                   	leave  
  801976:	c3                   	ret    

00801977 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801977:	55                   	push   %ebp
  801978:	89 e5                	mov    %esp,%ebp
  80197a:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80197d:	8b 45 08             	mov    0x8(%ebp),%eax
  801980:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801983:	8b 45 0c             	mov    0xc(%ebp),%eax
  801986:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801989:	eb 2a                	jmp    8019b5 <memcmp+0x3e>
		if (*s1 != *s2)
  80198b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80198e:	8a 10                	mov    (%eax),%dl
  801990:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801993:	8a 00                	mov    (%eax),%al
  801995:	38 c2                	cmp    %al,%dl
  801997:	74 16                	je     8019af <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801999:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80199c:	8a 00                	mov    (%eax),%al
  80199e:	0f b6 d0             	movzbl %al,%edx
  8019a1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019a4:	8a 00                	mov    (%eax),%al
  8019a6:	0f b6 c0             	movzbl %al,%eax
  8019a9:	29 c2                	sub    %eax,%edx
  8019ab:	89 d0                	mov    %edx,%eax
  8019ad:	eb 18                	jmp    8019c7 <memcmp+0x50>
		s1++, s2++;
  8019af:	ff 45 fc             	incl   -0x4(%ebp)
  8019b2:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8019b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8019b8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019bb:	89 55 10             	mov    %edx,0x10(%ebp)
  8019be:	85 c0                	test   %eax,%eax
  8019c0:	75 c9                	jne    80198b <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8019c2:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8019c7:	c9                   	leave  
  8019c8:	c3                   	ret    

008019c9 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8019c9:	55                   	push   %ebp
  8019ca:	89 e5                	mov    %esp,%ebp
  8019cc:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8019cf:	8b 55 08             	mov    0x8(%ebp),%edx
  8019d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8019d5:	01 d0                	add    %edx,%eax
  8019d7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8019da:	eb 15                	jmp    8019f1 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8019dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8019df:	8a 00                	mov    (%eax),%al
  8019e1:	0f b6 d0             	movzbl %al,%edx
  8019e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019e7:	0f b6 c0             	movzbl %al,%eax
  8019ea:	39 c2                	cmp    %eax,%edx
  8019ec:	74 0d                	je     8019fb <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8019ee:	ff 45 08             	incl   0x8(%ebp)
  8019f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f4:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8019f7:	72 e3                	jb     8019dc <memfind+0x13>
  8019f9:	eb 01                	jmp    8019fc <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8019fb:	90                   	nop
	return (void *) s;
  8019fc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8019ff:	c9                   	leave  
  801a00:	c3                   	ret    

00801a01 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801a01:	55                   	push   %ebp
  801a02:	89 e5                	mov    %esp,%ebp
  801a04:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801a07:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801a0e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a15:	eb 03                	jmp    801a1a <strtol+0x19>
		s++;
  801a17:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a1a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a1d:	8a 00                	mov    (%eax),%al
  801a1f:	3c 20                	cmp    $0x20,%al
  801a21:	74 f4                	je     801a17 <strtol+0x16>
  801a23:	8b 45 08             	mov    0x8(%ebp),%eax
  801a26:	8a 00                	mov    (%eax),%al
  801a28:	3c 09                	cmp    $0x9,%al
  801a2a:	74 eb                	je     801a17 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801a2c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a2f:	8a 00                	mov    (%eax),%al
  801a31:	3c 2b                	cmp    $0x2b,%al
  801a33:	75 05                	jne    801a3a <strtol+0x39>
		s++;
  801a35:	ff 45 08             	incl   0x8(%ebp)
  801a38:	eb 13                	jmp    801a4d <strtol+0x4c>
	else if (*s == '-')
  801a3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a3d:	8a 00                	mov    (%eax),%al
  801a3f:	3c 2d                	cmp    $0x2d,%al
  801a41:	75 0a                	jne    801a4d <strtol+0x4c>
		s++, neg = 1;
  801a43:	ff 45 08             	incl   0x8(%ebp)
  801a46:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801a4d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a51:	74 06                	je     801a59 <strtol+0x58>
  801a53:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801a57:	75 20                	jne    801a79 <strtol+0x78>
  801a59:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5c:	8a 00                	mov    (%eax),%al
  801a5e:	3c 30                	cmp    $0x30,%al
  801a60:	75 17                	jne    801a79 <strtol+0x78>
  801a62:	8b 45 08             	mov    0x8(%ebp),%eax
  801a65:	40                   	inc    %eax
  801a66:	8a 00                	mov    (%eax),%al
  801a68:	3c 78                	cmp    $0x78,%al
  801a6a:	75 0d                	jne    801a79 <strtol+0x78>
		s += 2, base = 16;
  801a6c:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801a70:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801a77:	eb 28                	jmp    801aa1 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801a79:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a7d:	75 15                	jne    801a94 <strtol+0x93>
  801a7f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a82:	8a 00                	mov    (%eax),%al
  801a84:	3c 30                	cmp    $0x30,%al
  801a86:	75 0c                	jne    801a94 <strtol+0x93>
		s++, base = 8;
  801a88:	ff 45 08             	incl   0x8(%ebp)
  801a8b:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801a92:	eb 0d                	jmp    801aa1 <strtol+0xa0>
	else if (base == 0)
  801a94:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a98:	75 07                	jne    801aa1 <strtol+0xa0>
		base = 10;
  801a9a:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801aa1:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa4:	8a 00                	mov    (%eax),%al
  801aa6:	3c 2f                	cmp    $0x2f,%al
  801aa8:	7e 19                	jle    801ac3 <strtol+0xc2>
  801aaa:	8b 45 08             	mov    0x8(%ebp),%eax
  801aad:	8a 00                	mov    (%eax),%al
  801aaf:	3c 39                	cmp    $0x39,%al
  801ab1:	7f 10                	jg     801ac3 <strtol+0xc2>
			dig = *s - '0';
  801ab3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab6:	8a 00                	mov    (%eax),%al
  801ab8:	0f be c0             	movsbl %al,%eax
  801abb:	83 e8 30             	sub    $0x30,%eax
  801abe:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ac1:	eb 42                	jmp    801b05 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801ac3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac6:	8a 00                	mov    (%eax),%al
  801ac8:	3c 60                	cmp    $0x60,%al
  801aca:	7e 19                	jle    801ae5 <strtol+0xe4>
  801acc:	8b 45 08             	mov    0x8(%ebp),%eax
  801acf:	8a 00                	mov    (%eax),%al
  801ad1:	3c 7a                	cmp    $0x7a,%al
  801ad3:	7f 10                	jg     801ae5 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801ad5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad8:	8a 00                	mov    (%eax),%al
  801ada:	0f be c0             	movsbl %al,%eax
  801add:	83 e8 57             	sub    $0x57,%eax
  801ae0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ae3:	eb 20                	jmp    801b05 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae8:	8a 00                	mov    (%eax),%al
  801aea:	3c 40                	cmp    $0x40,%al
  801aec:	7e 39                	jle    801b27 <strtol+0x126>
  801aee:	8b 45 08             	mov    0x8(%ebp),%eax
  801af1:	8a 00                	mov    (%eax),%al
  801af3:	3c 5a                	cmp    $0x5a,%al
  801af5:	7f 30                	jg     801b27 <strtol+0x126>
			dig = *s - 'A' + 10;
  801af7:	8b 45 08             	mov    0x8(%ebp),%eax
  801afa:	8a 00                	mov    (%eax),%al
  801afc:	0f be c0             	movsbl %al,%eax
  801aff:	83 e8 37             	sub    $0x37,%eax
  801b02:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801b05:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b08:	3b 45 10             	cmp    0x10(%ebp),%eax
  801b0b:	7d 19                	jge    801b26 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801b0d:	ff 45 08             	incl   0x8(%ebp)
  801b10:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b13:	0f af 45 10          	imul   0x10(%ebp),%eax
  801b17:	89 c2                	mov    %eax,%edx
  801b19:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b1c:	01 d0                	add    %edx,%eax
  801b1e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801b21:	e9 7b ff ff ff       	jmp    801aa1 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801b26:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801b27:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b2b:	74 08                	je     801b35 <strtol+0x134>
		*endptr = (char *) s;
  801b2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b30:	8b 55 08             	mov    0x8(%ebp),%edx
  801b33:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801b35:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801b39:	74 07                	je     801b42 <strtol+0x141>
  801b3b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b3e:	f7 d8                	neg    %eax
  801b40:	eb 03                	jmp    801b45 <strtol+0x144>
  801b42:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b45:	c9                   	leave  
  801b46:	c3                   	ret    

00801b47 <ltostr>:

void
ltostr(long value, char *str)
{
  801b47:	55                   	push   %ebp
  801b48:	89 e5                	mov    %esp,%ebp
  801b4a:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801b4d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801b54:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801b5b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801b5f:	79 13                	jns    801b74 <ltostr+0x2d>
	{
		neg = 1;
  801b61:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801b68:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b6b:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801b6e:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801b71:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801b74:	8b 45 08             	mov    0x8(%ebp),%eax
  801b77:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801b7c:	99                   	cltd   
  801b7d:	f7 f9                	idiv   %ecx
  801b7f:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801b82:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b85:	8d 50 01             	lea    0x1(%eax),%edx
  801b88:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801b8b:	89 c2                	mov    %eax,%edx
  801b8d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b90:	01 d0                	add    %edx,%eax
  801b92:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801b95:	83 c2 30             	add    $0x30,%edx
  801b98:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801b9a:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801b9d:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801ba2:	f7 e9                	imul   %ecx
  801ba4:	c1 fa 02             	sar    $0x2,%edx
  801ba7:	89 c8                	mov    %ecx,%eax
  801ba9:	c1 f8 1f             	sar    $0x1f,%eax
  801bac:	29 c2                	sub    %eax,%edx
  801bae:	89 d0                	mov    %edx,%eax
  801bb0:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801bb3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bb7:	75 bb                	jne    801b74 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801bb9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801bc0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801bc3:	48                   	dec    %eax
  801bc4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801bc7:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801bcb:	74 3d                	je     801c0a <ltostr+0xc3>
		start = 1 ;
  801bcd:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801bd4:	eb 34                	jmp    801c0a <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801bd6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801bd9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bdc:	01 d0                	add    %edx,%eax
  801bde:	8a 00                	mov    (%eax),%al
  801be0:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801be3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801be6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801be9:	01 c2                	add    %eax,%edx
  801beb:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801bee:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf1:	01 c8                	add    %ecx,%eax
  801bf3:	8a 00                	mov    (%eax),%al
  801bf5:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801bf7:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801bfa:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bfd:	01 c2                	add    %eax,%edx
  801bff:	8a 45 eb             	mov    -0x15(%ebp),%al
  801c02:	88 02                	mov    %al,(%edx)
		start++ ;
  801c04:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801c07:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801c0a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c0d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c10:	7c c4                	jl     801bd6 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801c12:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801c15:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c18:	01 d0                	add    %edx,%eax
  801c1a:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801c1d:	90                   	nop
  801c1e:	c9                   	leave  
  801c1f:	c3                   	ret    

00801c20 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801c20:	55                   	push   %ebp
  801c21:	89 e5                	mov    %esp,%ebp
  801c23:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801c26:	ff 75 08             	pushl  0x8(%ebp)
  801c29:	e8 c4 f9 ff ff       	call   8015f2 <strlen>
  801c2e:	83 c4 04             	add    $0x4,%esp
  801c31:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801c34:	ff 75 0c             	pushl  0xc(%ebp)
  801c37:	e8 b6 f9 ff ff       	call   8015f2 <strlen>
  801c3c:	83 c4 04             	add    $0x4,%esp
  801c3f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801c42:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801c49:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801c50:	eb 17                	jmp    801c69 <strcconcat+0x49>
		final[s] = str1[s] ;
  801c52:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c55:	8b 45 10             	mov    0x10(%ebp),%eax
  801c58:	01 c2                	add    %eax,%edx
  801c5a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c60:	01 c8                	add    %ecx,%eax
  801c62:	8a 00                	mov    (%eax),%al
  801c64:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801c66:	ff 45 fc             	incl   -0x4(%ebp)
  801c69:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c6c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801c6f:	7c e1                	jl     801c52 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801c71:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801c78:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801c7f:	eb 1f                	jmp    801ca0 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801c81:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c84:	8d 50 01             	lea    0x1(%eax),%edx
  801c87:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801c8a:	89 c2                	mov    %eax,%edx
  801c8c:	8b 45 10             	mov    0x10(%ebp),%eax
  801c8f:	01 c2                	add    %eax,%edx
  801c91:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801c94:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c97:	01 c8                	add    %ecx,%eax
  801c99:	8a 00                	mov    (%eax),%al
  801c9b:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801c9d:	ff 45 f8             	incl   -0x8(%ebp)
  801ca0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ca3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801ca6:	7c d9                	jl     801c81 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801ca8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801cab:	8b 45 10             	mov    0x10(%ebp),%eax
  801cae:	01 d0                	add    %edx,%eax
  801cb0:	c6 00 00             	movb   $0x0,(%eax)
}
  801cb3:	90                   	nop
  801cb4:	c9                   	leave  
  801cb5:	c3                   	ret    

00801cb6 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801cb6:	55                   	push   %ebp
  801cb7:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801cb9:	8b 45 14             	mov    0x14(%ebp),%eax
  801cbc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801cc2:	8b 45 14             	mov    0x14(%ebp),%eax
  801cc5:	8b 00                	mov    (%eax),%eax
  801cc7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801cce:	8b 45 10             	mov    0x10(%ebp),%eax
  801cd1:	01 d0                	add    %edx,%eax
  801cd3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801cd9:	eb 0c                	jmp    801ce7 <strsplit+0x31>
			*string++ = 0;
  801cdb:	8b 45 08             	mov    0x8(%ebp),%eax
  801cde:	8d 50 01             	lea    0x1(%eax),%edx
  801ce1:	89 55 08             	mov    %edx,0x8(%ebp)
  801ce4:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801ce7:	8b 45 08             	mov    0x8(%ebp),%eax
  801cea:	8a 00                	mov    (%eax),%al
  801cec:	84 c0                	test   %al,%al
  801cee:	74 18                	je     801d08 <strsplit+0x52>
  801cf0:	8b 45 08             	mov    0x8(%ebp),%eax
  801cf3:	8a 00                	mov    (%eax),%al
  801cf5:	0f be c0             	movsbl %al,%eax
  801cf8:	50                   	push   %eax
  801cf9:	ff 75 0c             	pushl  0xc(%ebp)
  801cfc:	e8 83 fa ff ff       	call   801784 <strchr>
  801d01:	83 c4 08             	add    $0x8,%esp
  801d04:	85 c0                	test   %eax,%eax
  801d06:	75 d3                	jne    801cdb <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801d08:	8b 45 08             	mov    0x8(%ebp),%eax
  801d0b:	8a 00                	mov    (%eax),%al
  801d0d:	84 c0                	test   %al,%al
  801d0f:	74 5a                	je     801d6b <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801d11:	8b 45 14             	mov    0x14(%ebp),%eax
  801d14:	8b 00                	mov    (%eax),%eax
  801d16:	83 f8 0f             	cmp    $0xf,%eax
  801d19:	75 07                	jne    801d22 <strsplit+0x6c>
		{
			return 0;
  801d1b:	b8 00 00 00 00       	mov    $0x0,%eax
  801d20:	eb 66                	jmp    801d88 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801d22:	8b 45 14             	mov    0x14(%ebp),%eax
  801d25:	8b 00                	mov    (%eax),%eax
  801d27:	8d 48 01             	lea    0x1(%eax),%ecx
  801d2a:	8b 55 14             	mov    0x14(%ebp),%edx
  801d2d:	89 0a                	mov    %ecx,(%edx)
  801d2f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d36:	8b 45 10             	mov    0x10(%ebp),%eax
  801d39:	01 c2                	add    %eax,%edx
  801d3b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d3e:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d40:	eb 03                	jmp    801d45 <strsplit+0x8f>
			string++;
  801d42:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d45:	8b 45 08             	mov    0x8(%ebp),%eax
  801d48:	8a 00                	mov    (%eax),%al
  801d4a:	84 c0                	test   %al,%al
  801d4c:	74 8b                	je     801cd9 <strsplit+0x23>
  801d4e:	8b 45 08             	mov    0x8(%ebp),%eax
  801d51:	8a 00                	mov    (%eax),%al
  801d53:	0f be c0             	movsbl %al,%eax
  801d56:	50                   	push   %eax
  801d57:	ff 75 0c             	pushl  0xc(%ebp)
  801d5a:	e8 25 fa ff ff       	call   801784 <strchr>
  801d5f:	83 c4 08             	add    $0x8,%esp
  801d62:	85 c0                	test   %eax,%eax
  801d64:	74 dc                	je     801d42 <strsplit+0x8c>
			string++;
	}
  801d66:	e9 6e ff ff ff       	jmp    801cd9 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801d6b:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801d6c:	8b 45 14             	mov    0x14(%ebp),%eax
  801d6f:	8b 00                	mov    (%eax),%eax
  801d71:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d78:	8b 45 10             	mov    0x10(%ebp),%eax
  801d7b:	01 d0                	add    %edx,%eax
  801d7d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801d83:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801d88:	c9                   	leave  
  801d89:	c3                   	ret    

00801d8a <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801d8a:	55                   	push   %ebp
  801d8b:	89 e5                	mov    %esp,%ebp
  801d8d:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801d90:	8b 45 08             	mov    0x8(%ebp),%eax
  801d93:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801d96:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801d9d:	eb 4a                	jmp    801de9 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801d9f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801da2:	8b 45 08             	mov    0x8(%ebp),%eax
  801da5:	01 c2                	add    %eax,%edx
  801da7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801daa:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dad:	01 c8                	add    %ecx,%eax
  801daf:	8a 00                	mov    (%eax),%al
  801db1:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801db3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801db6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801db9:	01 d0                	add    %edx,%eax
  801dbb:	8a 00                	mov    (%eax),%al
  801dbd:	3c 40                	cmp    $0x40,%al
  801dbf:	7e 25                	jle    801de6 <str2lower+0x5c>
  801dc1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801dc4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dc7:	01 d0                	add    %edx,%eax
  801dc9:	8a 00                	mov    (%eax),%al
  801dcb:	3c 5a                	cmp    $0x5a,%al
  801dcd:	7f 17                	jg     801de6 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801dcf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801dd2:	8b 45 08             	mov    0x8(%ebp),%eax
  801dd5:	01 d0                	add    %edx,%eax
  801dd7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801dda:	8b 55 08             	mov    0x8(%ebp),%edx
  801ddd:	01 ca                	add    %ecx,%edx
  801ddf:	8a 12                	mov    (%edx),%dl
  801de1:	83 c2 20             	add    $0x20,%edx
  801de4:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801de6:	ff 45 fc             	incl   -0x4(%ebp)
  801de9:	ff 75 0c             	pushl  0xc(%ebp)
  801dec:	e8 01 f8 ff ff       	call   8015f2 <strlen>
  801df1:	83 c4 04             	add    $0x4,%esp
  801df4:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801df7:	7f a6                	jg     801d9f <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801df9:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801dfc:	c9                   	leave  
  801dfd:	c3                   	ret    

00801dfe <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801dfe:	55                   	push   %ebp
  801dff:	89 e5                	mov    %esp,%ebp
  801e01:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801e04:	a1 10 40 80 00       	mov    0x804010,%eax
  801e09:	85 c0                	test   %eax,%eax
  801e0b:	74 2d                	je     801e3a <uheap_init+0x3c>
	{
		buddy_init();
  801e0d:	e8 42 0c 00 00       	call   802a54 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801e12:	e8 ec 0a 00 00       	call   802903 <sys_get_uheap_strategy>
  801e17:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801e1c:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801e23:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801e26:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801e2d:	00 00 80 
		__firstTimeFlag = 0;
  801e30:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801e37:	00 00 00 
	}
}
  801e3a:	90                   	nop
  801e3b:	c9                   	leave  
  801e3c:	c3                   	ret    

00801e3d <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801e3d:	55                   	push   %ebp
  801e3e:	89 e5                	mov    %esp,%ebp
  801e40:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801e43:	8b 45 08             	mov    0x8(%ebp),%eax
  801e46:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801e49:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801e4c:	05 00 00 00 80       	add    $0x80000000,%eax
  801e51:	c1 e8 0c             	shr    $0xc,%eax
  801e54:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801e57:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801e5a:	c9                   	leave  
  801e5b:	c3                   	ret    

00801e5c <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801e5c:	55                   	push   %ebp
  801e5d:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801e5f:	8b 45 08             	mov    0x8(%ebp),%eax
  801e62:	05 00 00 08 00       	add    $0x80000,%eax
  801e67:	c1 e0 0c             	shl    $0xc,%eax
}
  801e6a:	5d                   	pop    %ebp
  801e6b:	c3                   	ret    

00801e6c <uremgap>:

void uremgap(uint32 curgap)
{
  801e6c:	55                   	push   %ebp
  801e6d:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801e6f:	8b 45 08             	mov    0x8(%ebp),%eax
  801e72:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801e79:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801e7e:	74 1d                	je     801e9d <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801e80:	8b 45 08             	mov    0x8(%ebp),%eax
  801e83:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801e8a:	8b 55 08             	mov    0x8(%ebp),%edx
  801e8d:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801e94:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801e9b:	eb 0f                	jmp    801eac <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801e9d:	8b 45 08             	mov    0x8(%ebp),%eax
  801ea0:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801ea7:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801eac:	8b 45 08             	mov    0x8(%ebp),%eax
  801eaf:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801eb6:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ebb:	74 1d                	je     801eda <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801ebd:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec0:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801ec7:	8b 55 08             	mov    0x8(%ebp),%edx
  801eca:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801ed1:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801ed8:	eb 0f                	jmp    801ee9 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801eda:	8b 45 08             	mov    0x8(%ebp),%eax
  801edd:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801ee4:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801ee9:	8b 45 08             	mov    0x8(%ebp),%eax
  801eec:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801ef3:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801ef7:	8b 45 08             	mov    0x8(%ebp),%eax
  801efa:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801f01:	00 00 00 a0 
}
  801f05:	90                   	nop
  801f06:	5d                   	pop    %ebp
  801f07:	c3                   	ret    

00801f08 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801f08:	55                   	push   %ebp
  801f09:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801f0b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f0e:	8b 55 08             	mov    0x8(%ebp),%edx
  801f11:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801f18:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801f1f:	75 1a                	jne    801f3b <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801f21:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801f27:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f2a:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801f31:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f34:	a3 08 40 80 00       	mov    %eax,0x804008
  801f39:	eb 21                	jmp    801f5c <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801f3b:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3e:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801f45:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f48:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801f4f:	8b 45 08             	mov    0x8(%ebp),%eax
  801f52:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f55:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801f5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f5f:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801f66:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801f6b:	74 16                	je     801f83 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801f6d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f70:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801f77:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f7a:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801f81:	eb 08                	jmp    801f8b <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801f83:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f86:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801f8b:	90                   	nop
  801f8c:	5d                   	pop    %ebp
  801f8d:	c3                   	ret    

00801f8e <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801f8e:	55                   	push   %ebp
  801f8f:	89 e5                	mov    %esp,%ebp
  801f91:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801f94:	83 ec 0c             	sub    $0xc,%esp
  801f97:	68 00 10 00 00       	push   $0x1000
  801f9c:	e8 6a 00 00 00       	call   80200b <malloc>
  801fa1:	83 c4 10             	add    $0x10,%esp
  801fa4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801fa7:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801fab:	75 07                	jne    801fb4 <create_buddy_space+0x26>
  801fad:	b8 00 00 00 00       	mov    $0x0,%eax
  801fb2:	eb 22                	jmp    801fd6 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801fb4:	83 ec 0c             	sub    $0xc,%esp
  801fb7:	ff 75 f4             	pushl  -0xc(%ebp)
  801fba:	e8 7e fe ff ff       	call   801e3d <ugetindex>
  801fbf:	83 c4 10             	add    $0x10,%esp
  801fc2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801fc5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fc8:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801fcf:	01 00 00 00 
	return va;
  801fd3:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801fd6:	c9                   	leave  
  801fd7:	c3                   	ret    

00801fd8 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801fd8:	55                   	push   %ebp
  801fd9:	89 e5                	mov    %esp,%ebp
  801fdb:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801fde:	ff 75 08             	pushl  0x8(%ebp)
  801fe1:	e8 57 fe ff ff       	call   801e3d <ugetindex>
  801fe6:	83 c4 04             	add    $0x4,%esp
  801fe9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801fec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801fef:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801ff6:	00 00 00 00 
	free(va);
  801ffa:	83 ec 0c             	sub    $0xc,%esp
  801ffd:	ff 75 08             	pushl  0x8(%ebp)
  802000:	e8 4c 02 00 00       	call   802251 <free>
  802005:	83 c4 10             	add    $0x10,%esp
}
  802008:	90                   	nop
  802009:	c9                   	leave  
  80200a:	c3                   	ret    

0080200b <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80200b:	55                   	push   %ebp
  80200c:	89 e5                	mov    %esp,%ebp
  80200e:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802011:	e8 e8 fd ff ff       	call   801dfe <uheap_init>
	if (size == 0) return NULL ;
  802016:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80201a:	75 0a                	jne    802026 <malloc+0x1b>
  80201c:	b8 00 00 00 00       	mov    $0x0,%eax
  802021:	e9 29 02 00 00       	jmp    80224f <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  802026:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  80202d:	77 13                	ja     802042 <malloc+0x37>
  80202f:	83 ec 0c             	sub    $0xc,%esp
  802032:	ff 75 08             	pushl  0x8(%ebp)
  802035:	e8 d4 0a 00 00       	call   802b0e <alloc_block>
  80203a:	83 c4 10             	add    $0x10,%esp
  80203d:	e9 0d 02 00 00       	jmp    80224f <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  802042:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  802049:	76 0a                	jbe    802055 <malloc+0x4a>
  80204b:	b8 00 00 00 00       	mov    $0x0,%eax
  802050:	e9 fa 01 00 00       	jmp    80224f <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  802055:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80205c:	8b 55 08             	mov    0x8(%ebp),%edx
  80205f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802062:	01 d0                	add    %edx,%eax
  802064:	48                   	dec    %eax
  802065:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802068:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80206b:	ba 00 00 00 00       	mov    $0x0,%edx
  802070:	f7 75 ec             	divl   -0x14(%ebp)
  802073:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802076:	29 d0                	sub    %edx,%eax
  802078:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  80207b:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802082:	a1 08 40 80 00       	mov    0x804008,%eax
  802087:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80208a:	eb 4b                	jmp    8020d7 <malloc+0xcc>
	{
		if(usz[cur] == size){
  80208c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80208f:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802096:	3b 45 08             	cmp    0x8(%ebp),%eax
  802099:	75 08                	jne    8020a3 <malloc+0x98>
			mx = cur;
  80209b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80209e:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8020a1:	eb 3d                	jmp    8020e0 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8020a3:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8020aa:	74 18                	je     8020c4 <malloc+0xb9>
  8020ac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020af:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8020b6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020b9:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020c0:	39 c2                	cmp    %eax,%edx
  8020c2:	73 06                	jae    8020ca <malloc+0xbf>
  8020c4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020c7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8020ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020cd:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8020d4:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8020d7:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8020de:	75 ac                	jne    80208c <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8020e0:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8020e7:	0f 84 a3 00 00 00    	je     802190 <malloc+0x185>
  8020ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020f0:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020f7:	3b 45 08             	cmp    0x8(%ebp),%eax
  8020fa:	0f 86 90 00 00 00    	jbe    802190 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  802100:	83 ec 0c             	sub    $0xc,%esp
  802103:	ff 75 f0             	pushl  -0x10(%ebp)
  802106:	e8 51 fd ff ff       	call   801e5c <ugetaddr>
  80210b:	83 c4 10             	add    $0x10,%esp
  80210e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  802111:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802114:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80211b:	2b 45 08             	sub    0x8(%ebp),%eax
  80211e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  802121:	8b 45 08             	mov    0x8(%ebp),%eax
  802124:	c1 e8 0c             	shr    $0xc,%eax
  802127:	89 c2                	mov    %eax,%edx
  802129:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80212c:	01 d0                	add    %edx,%eax
  80212e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  802131:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802134:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80213b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80213e:	83 ec 0c             	sub    $0xc,%esp
  802141:	ff 75 f0             	pushl  -0x10(%ebp)
  802144:	e8 23 fd ff ff       	call   801e6c <uremgap>
  802149:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80214c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80214f:	8b 55 08             	mov    0x8(%ebp),%edx
  802152:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  802159:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80215c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80215f:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  802166:	83 ec 08             	sub    $0x8,%esp
  802169:	ff 75 dc             	pushl  -0x24(%ebp)
  80216c:	ff 75 d8             	pushl  -0x28(%ebp)
  80216f:	e8 94 fd ff ff       	call   801f08 <uaddgap>
  802174:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  802177:	83 ec 08             	sub    $0x8,%esp
  80217a:	ff 75 08             	pushl  0x8(%ebp)
  80217d:	ff 75 e4             	pushl  -0x1c(%ebp)
  802180:	e8 b3 08 00 00       	call   802a38 <sys_allocate_user_mem>
  802185:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802188:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80218b:	e9 bf 00 00 00       	jmp    80224f <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  802190:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802197:	74 51                	je     8021ea <malloc+0x1df>
  802199:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80219c:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8021a3:	3b 45 08             	cmp    0x8(%ebp),%eax
  8021a6:	75 42                	jne    8021ea <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  8021a8:	83 ec 0c             	sub    $0xc,%esp
  8021ab:	ff 75 f0             	pushl  -0x10(%ebp)
  8021ae:	e8 a9 fc ff ff       	call   801e5c <ugetaddr>
  8021b3:	83 c4 10             	add    $0x10,%esp
  8021b6:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8021b9:	83 ec 0c             	sub    $0xc,%esp
  8021bc:	ff 75 f0             	pushl  -0x10(%ebp)
  8021bf:	e8 a8 fc ff ff       	call   801e6c <uremgap>
  8021c4:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8021c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021ca:	8b 55 08             	mov    0x8(%ebp),%edx
  8021cd:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8021d4:	83 ec 08             	sub    $0x8,%esp
  8021d7:	ff 75 08             	pushl  0x8(%ebp)
  8021da:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021dd:	e8 56 08 00 00       	call   802a38 <sys_allocate_user_mem>
  8021e2:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8021e5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021e8:	eb 65                	jmp    80224f <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8021ea:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8021ef:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8021f4:	29 c2                	sub    %eax,%edx
  8021f6:	89 d0                	mov    %edx,%eax
  8021f8:	3b 45 08             	cmp    0x8(%ebp),%eax
  8021fb:	73 07                	jae    802204 <malloc+0x1f9>
  8021fd:	b8 00 00 00 00       	mov    $0x0,%eax
  802202:	eb 4b                	jmp    80224f <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  802204:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802209:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80220c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80220f:	83 ec 0c             	sub    $0xc,%esp
  802212:	50                   	push   %eax
  802213:	e8 25 fc ff ff       	call   801e3d <ugetindex>
  802218:	83 c4 10             	add    $0x10,%esp
  80221b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80221e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802221:	8b 55 08             	mov    0x8(%ebp),%edx
  802224:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  80222b:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  802231:	8b 45 08             	mov    0x8(%ebp),%eax
  802234:	01 d0                	add    %edx,%eax
  802236:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  80223b:	83 ec 08             	sub    $0x8,%esp
  80223e:	ff 75 08             	pushl  0x8(%ebp)
  802241:	ff 75 d0             	pushl  -0x30(%ebp)
  802244:	e8 ef 07 00 00       	call   802a38 <sys_allocate_user_mem>
  802249:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80224c:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  80224f:	c9                   	leave  
  802250:	c3                   	ret    

00802251 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  802251:	55                   	push   %ebp
  802252:	89 e5                	mov    %esp,%ebp
  802254:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  802257:	8b 45 08             	mov    0x8(%ebp),%eax
  80225a:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80225d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802260:	85 c0                	test   %eax,%eax
  802262:	0f 89 fd 01 00 00    	jns    802465 <free+0x214>
  802268:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80226d:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  802270:	0f 83 ef 01 00 00    	jae    802465 <free+0x214>
  802276:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80227a:	0f 84 e5 01 00 00    	je     802465 <free+0x214>
	uint32 index = ugetindex((void*)va);
  802280:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802283:	50                   	push   %eax
  802284:	e8 b4 fb ff ff       	call   801e3d <ugetindex>
  802289:	83 c4 04             	add    $0x4,%esp
  80228c:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  80228f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802292:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  802299:	85 c0                	test   %eax,%eax
  80229b:	74 13                	je     8022b0 <free+0x5f>
		free_block(virtual_address);
  80229d:	83 ec 0c             	sub    $0xc,%esp
  8022a0:	ff 75 08             	pushl  0x8(%ebp)
  8022a3:	e8 1c 0d 00 00       	call   802fc4 <free_block>
  8022a8:	83 c4 10             	add    $0x10,%esp
		return;
  8022ab:	e9 b9 01 00 00       	jmp    802469 <free+0x218>
	}
	uint32 size = usz[index];
  8022b0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022b3:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8022ba:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8022bd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022c0:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8022c3:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8022ca:	a1 08 40 80 00       	mov    0x804008,%eax
  8022cf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8022d2:	eb 1b                	jmp    8022ef <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8022d4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022d7:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8022da:	73 1e                	jae    8022fa <free+0xa9>
  8022dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022df:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8022e2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022e5:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8022ec:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8022ef:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8022f6:	75 dc                	jne    8022d4 <free+0x83>
  8022f8:	eb 01                	jmp    8022fb <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8022fa:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8022fb:	83 ec 08             	sub    $0x8,%esp
  8022fe:	ff 75 e0             	pushl  -0x20(%ebp)
  802301:	ff 75 f0             	pushl  -0x10(%ebp)
  802304:	e8 ff fb ff ff       	call   801f08 <uaddgap>
  802309:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80230c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80230f:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802316:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802319:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80231c:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  802323:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802326:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80232d:	74 55                	je     802384 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80232f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802332:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802339:	c1 e8 0c             	shr    $0xc,%eax
  80233c:	89 c2                	mov    %eax,%edx
  80233e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802341:	01 d0                	add    %edx,%eax
  802343:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802346:	75 3c                	jne    802384 <free+0x133>
			usz[cur] += usz[nxt];
  802348:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80234b:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802352:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802355:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80235c:	01 c2                	add    %eax,%edx
  80235e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802361:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  802368:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80236b:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802372:	00 00 00 00 
			uremgap(nxt);
  802376:	83 ec 0c             	sub    $0xc,%esp
  802379:	ff 75 dc             	pushl  -0x24(%ebp)
  80237c:	e8 eb fa ff ff       	call   801e6c <uremgap>
  802381:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  802384:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80238b:	74 5b                	je     8023e8 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80238d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802390:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802397:	c1 e8 0c             	shr    $0xc,%eax
  80239a:	89 c2                	mov    %eax,%edx
  80239c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80239f:	01 d0                	add    %edx,%eax
  8023a1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8023a4:	75 42                	jne    8023e8 <free+0x197>
			usz[prv] += usz[cur];
  8023a6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023a9:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8023b0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023b3:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8023ba:	01 c2                	add    %eax,%edx
  8023bc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023bf:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  8023c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023c9:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8023d0:	00 00 00 00 
			uremgap(cur);
  8023d4:	83 ec 0c             	sub    $0xc,%esp
  8023d7:	ff 75 e0             	pushl  -0x20(%ebp)
  8023da:	e8 8d fa ff ff       	call   801e6c <uremgap>
  8023df:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  8023e2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023e5:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8023e8:	83 ec 08             	sub    $0x8,%esp
  8023eb:	ff 75 e4             	pushl  -0x1c(%ebp)
  8023ee:	ff 75 ec             	pushl  -0x14(%ebp)
  8023f1:	e8 26 06 00 00       	call   802a1c <sys_free_user_mem>
  8023f6:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8023f9:	eb 5c                	jmp    802457 <free+0x206>
		uint32 tmp = ULastGap;
  8023fb:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802400:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802403:	83 ec 0c             	sub    $0xc,%esp
  802406:	ff 75 d4             	pushl  -0x2c(%ebp)
  802409:	e8 4e fa ff ff       	call   801e5c <ugetaddr>
  80240e:	83 c4 10             	add    $0x10,%esp
  802411:	89 c2                	mov    %eax,%edx
  802413:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802416:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80241d:	01 c2                	add    %eax,%edx
  80241f:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802424:	39 c2                	cmp    %eax,%edx
  802426:	75 40                	jne    802468 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802428:	83 ec 0c             	sub    $0xc,%esp
  80242b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80242e:	e8 29 fa ff ff       	call   801e5c <ugetaddr>
  802433:	83 c4 10             	add    $0x10,%esp
  802436:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  80243b:	83 ec 0c             	sub    $0xc,%esp
  80243e:	ff 75 d4             	pushl  -0x2c(%ebp)
  802441:	e8 26 fa ff ff       	call   801e6c <uremgap>
  802446:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802449:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80244c:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802453:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802457:	a1 0c 40 80 00       	mov    0x80400c,%eax
  80245c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802461:	75 98                	jne    8023fb <free+0x1aa>
  802463:	eb 04                	jmp    802469 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802465:	90                   	nop
  802466:	eb 01                	jmp    802469 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802468:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  802469:	c9                   	leave  
  80246a:	c3                   	ret    

0080246b <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80246b:	55                   	push   %ebp
  80246c:	89 e5                	mov    %esp,%ebp
  80246e:	83 ec 18             	sub    $0x18,%esp
  802471:	8b 45 10             	mov    0x10(%ebp),%eax
  802474:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802477:	e8 82 f9 ff ff       	call   801dfe <uheap_init>
	if (size == 0) return NULL ;
  80247c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802480:	75 07                	jne    802489 <smalloc+0x1e>
  802482:	b8 00 00 00 00       	mov    $0x0,%eax
  802487:	eb 17                	jmp    8024a0 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  802489:	83 ec 04             	sub    $0x4,%esp
  80248c:	68 7c 3d 80 00       	push   $0x803d7c
  802491:	68 e4 00 00 00       	push   $0xe4
  802496:	68 a2 3d 80 00       	push   $0x803da2
  80249b:	e8 a3 e5 ff ff       	call   800a43 <_panic>
}
  8024a0:	c9                   	leave  
  8024a1:	c3                   	ret    

008024a2 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8024a2:	55                   	push   %ebp
  8024a3:	89 e5                	mov    %esp,%ebp
  8024a5:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8024a8:	e8 51 f9 ff ff       	call   801dfe <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8024ad:	83 ec 04             	sub    $0x4,%esp
  8024b0:	68 b0 3d 80 00       	push   $0x803db0
  8024b5:	68 f4 00 00 00       	push   $0xf4
  8024ba:	68 a2 3d 80 00       	push   $0x803da2
  8024bf:	e8 7f e5 ff ff       	call   800a43 <_panic>

008024c4 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8024c4:	55                   	push   %ebp
  8024c5:	89 e5                	mov    %esp,%ebp
  8024c7:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8024ca:	83 ec 04             	sub    $0x4,%esp
  8024cd:	68 d4 3d 80 00       	push   $0x803dd4
  8024d2:	68 03 01 00 00       	push   $0x103
  8024d7:	68 a2 3d 80 00       	push   $0x803da2
  8024dc:	e8 62 e5 ff ff       	call   800a43 <_panic>

008024e1 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8024e1:	55                   	push   %ebp
  8024e2:	89 e5                	mov    %esp,%ebp
  8024e4:	57                   	push   %edi
  8024e5:	56                   	push   %esi
  8024e6:	53                   	push   %ebx
  8024e7:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8024ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ed:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024f0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024f3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8024f6:	8b 7d 18             	mov    0x18(%ebp),%edi
  8024f9:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8024fc:	cd 30                	int    $0x30
  8024fe:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802501:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802504:	83 c4 10             	add    $0x10,%esp
  802507:	5b                   	pop    %ebx
  802508:	5e                   	pop    %esi
  802509:	5f                   	pop    %edi
  80250a:	5d                   	pop    %ebp
  80250b:	c3                   	ret    

0080250c <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80250c:	55                   	push   %ebp
  80250d:	89 e5                	mov    %esp,%ebp
  80250f:	83 ec 04             	sub    $0x4,%esp
  802512:	8b 45 10             	mov    0x10(%ebp),%eax
  802515:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802518:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80251b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80251f:	8b 45 08             	mov    0x8(%ebp),%eax
  802522:	6a 00                	push   $0x0
  802524:	51                   	push   %ecx
  802525:	52                   	push   %edx
  802526:	ff 75 0c             	pushl  0xc(%ebp)
  802529:	50                   	push   %eax
  80252a:	6a 00                	push   $0x0
  80252c:	e8 b0 ff ff ff       	call   8024e1 <syscall>
  802531:	83 c4 18             	add    $0x18,%esp
}
  802534:	90                   	nop
  802535:	c9                   	leave  
  802536:	c3                   	ret    

00802537 <sys_cgetc>:

int
sys_cgetc(void)
{
  802537:	55                   	push   %ebp
  802538:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80253a:	6a 00                	push   $0x0
  80253c:	6a 00                	push   $0x0
  80253e:	6a 00                	push   $0x0
  802540:	6a 00                	push   $0x0
  802542:	6a 00                	push   $0x0
  802544:	6a 02                	push   $0x2
  802546:	e8 96 ff ff ff       	call   8024e1 <syscall>
  80254b:	83 c4 18             	add    $0x18,%esp
}
  80254e:	c9                   	leave  
  80254f:	c3                   	ret    

00802550 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802550:	55                   	push   %ebp
  802551:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802553:	6a 00                	push   $0x0
  802555:	6a 00                	push   $0x0
  802557:	6a 00                	push   $0x0
  802559:	6a 00                	push   $0x0
  80255b:	6a 00                	push   $0x0
  80255d:	6a 03                	push   $0x3
  80255f:	e8 7d ff ff ff       	call   8024e1 <syscall>
  802564:	83 c4 18             	add    $0x18,%esp
}
  802567:	90                   	nop
  802568:	c9                   	leave  
  802569:	c3                   	ret    

0080256a <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80256a:	55                   	push   %ebp
  80256b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80256d:	6a 00                	push   $0x0
  80256f:	6a 00                	push   $0x0
  802571:	6a 00                	push   $0x0
  802573:	6a 00                	push   $0x0
  802575:	6a 00                	push   $0x0
  802577:	6a 04                	push   $0x4
  802579:	e8 63 ff ff ff       	call   8024e1 <syscall>
  80257e:	83 c4 18             	add    $0x18,%esp
}
  802581:	90                   	nop
  802582:	c9                   	leave  
  802583:	c3                   	ret    

00802584 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802584:	55                   	push   %ebp
  802585:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802587:	8b 55 0c             	mov    0xc(%ebp),%edx
  80258a:	8b 45 08             	mov    0x8(%ebp),%eax
  80258d:	6a 00                	push   $0x0
  80258f:	6a 00                	push   $0x0
  802591:	6a 00                	push   $0x0
  802593:	52                   	push   %edx
  802594:	50                   	push   %eax
  802595:	6a 08                	push   $0x8
  802597:	e8 45 ff ff ff       	call   8024e1 <syscall>
  80259c:	83 c4 18             	add    $0x18,%esp
}
  80259f:	c9                   	leave  
  8025a0:	c3                   	ret    

008025a1 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8025a1:	55                   	push   %ebp
  8025a2:	89 e5                	mov    %esp,%ebp
  8025a4:	56                   	push   %esi
  8025a5:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8025a6:	8b 75 18             	mov    0x18(%ebp),%esi
  8025a9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8025ac:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8025af:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b5:	56                   	push   %esi
  8025b6:	53                   	push   %ebx
  8025b7:	51                   	push   %ecx
  8025b8:	52                   	push   %edx
  8025b9:	50                   	push   %eax
  8025ba:	6a 09                	push   $0x9
  8025bc:	e8 20 ff ff ff       	call   8024e1 <syscall>
  8025c1:	83 c4 18             	add    $0x18,%esp
}
  8025c4:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8025c7:	5b                   	pop    %ebx
  8025c8:	5e                   	pop    %esi
  8025c9:	5d                   	pop    %ebp
  8025ca:	c3                   	ret    

008025cb <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8025cb:	55                   	push   %ebp
  8025cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8025ce:	6a 00                	push   $0x0
  8025d0:	6a 00                	push   $0x0
  8025d2:	6a 00                	push   $0x0
  8025d4:	6a 00                	push   $0x0
  8025d6:	ff 75 08             	pushl  0x8(%ebp)
  8025d9:	6a 0a                	push   $0xa
  8025db:	e8 01 ff ff ff       	call   8024e1 <syscall>
  8025e0:	83 c4 18             	add    $0x18,%esp
}
  8025e3:	c9                   	leave  
  8025e4:	c3                   	ret    

008025e5 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8025e5:	55                   	push   %ebp
  8025e6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8025e8:	6a 00                	push   $0x0
  8025ea:	6a 00                	push   $0x0
  8025ec:	6a 00                	push   $0x0
  8025ee:	ff 75 0c             	pushl  0xc(%ebp)
  8025f1:	ff 75 08             	pushl  0x8(%ebp)
  8025f4:	6a 0b                	push   $0xb
  8025f6:	e8 e6 fe ff ff       	call   8024e1 <syscall>
  8025fb:	83 c4 18             	add    $0x18,%esp
}
  8025fe:	c9                   	leave  
  8025ff:	c3                   	ret    

00802600 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802600:	55                   	push   %ebp
  802601:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802603:	6a 00                	push   $0x0
  802605:	6a 00                	push   $0x0
  802607:	6a 00                	push   $0x0
  802609:	6a 00                	push   $0x0
  80260b:	6a 00                	push   $0x0
  80260d:	6a 0c                	push   $0xc
  80260f:	e8 cd fe ff ff       	call   8024e1 <syscall>
  802614:	83 c4 18             	add    $0x18,%esp
}
  802617:	c9                   	leave  
  802618:	c3                   	ret    

00802619 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802619:	55                   	push   %ebp
  80261a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80261c:	6a 00                	push   $0x0
  80261e:	6a 00                	push   $0x0
  802620:	6a 00                	push   $0x0
  802622:	6a 00                	push   $0x0
  802624:	6a 00                	push   $0x0
  802626:	6a 0d                	push   $0xd
  802628:	e8 b4 fe ff ff       	call   8024e1 <syscall>
  80262d:	83 c4 18             	add    $0x18,%esp
}
  802630:	c9                   	leave  
  802631:	c3                   	ret    

00802632 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802632:	55                   	push   %ebp
  802633:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802635:	6a 00                	push   $0x0
  802637:	6a 00                	push   $0x0
  802639:	6a 00                	push   $0x0
  80263b:	6a 00                	push   $0x0
  80263d:	6a 00                	push   $0x0
  80263f:	6a 0e                	push   $0xe
  802641:	e8 9b fe ff ff       	call   8024e1 <syscall>
  802646:	83 c4 18             	add    $0x18,%esp
}
  802649:	c9                   	leave  
  80264a:	c3                   	ret    

0080264b <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80264b:	55                   	push   %ebp
  80264c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80264e:	6a 00                	push   $0x0
  802650:	6a 00                	push   $0x0
  802652:	6a 00                	push   $0x0
  802654:	6a 00                	push   $0x0
  802656:	6a 00                	push   $0x0
  802658:	6a 0f                	push   $0xf
  80265a:	e8 82 fe ff ff       	call   8024e1 <syscall>
  80265f:	83 c4 18             	add    $0x18,%esp
}
  802662:	c9                   	leave  
  802663:	c3                   	ret    

00802664 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802664:	55                   	push   %ebp
  802665:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802667:	6a 00                	push   $0x0
  802669:	6a 00                	push   $0x0
  80266b:	6a 00                	push   $0x0
  80266d:	6a 00                	push   $0x0
  80266f:	ff 75 08             	pushl  0x8(%ebp)
  802672:	6a 10                	push   $0x10
  802674:	e8 68 fe ff ff       	call   8024e1 <syscall>
  802679:	83 c4 18             	add    $0x18,%esp
}
  80267c:	c9                   	leave  
  80267d:	c3                   	ret    

0080267e <sys_scarce_memory>:

void sys_scarce_memory()
{
  80267e:	55                   	push   %ebp
  80267f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802681:	6a 00                	push   $0x0
  802683:	6a 00                	push   $0x0
  802685:	6a 00                	push   $0x0
  802687:	6a 00                	push   $0x0
  802689:	6a 00                	push   $0x0
  80268b:	6a 11                	push   $0x11
  80268d:	e8 4f fe ff ff       	call   8024e1 <syscall>
  802692:	83 c4 18             	add    $0x18,%esp
}
  802695:	90                   	nop
  802696:	c9                   	leave  
  802697:	c3                   	ret    

00802698 <sys_cputc>:

void
sys_cputc(const char c)
{
  802698:	55                   	push   %ebp
  802699:	89 e5                	mov    %esp,%ebp
  80269b:	83 ec 04             	sub    $0x4,%esp
  80269e:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8026a4:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8026a8:	6a 00                	push   $0x0
  8026aa:	6a 00                	push   $0x0
  8026ac:	6a 00                	push   $0x0
  8026ae:	6a 00                	push   $0x0
  8026b0:	50                   	push   %eax
  8026b1:	6a 01                	push   $0x1
  8026b3:	e8 29 fe ff ff       	call   8024e1 <syscall>
  8026b8:	83 c4 18             	add    $0x18,%esp
}
  8026bb:	90                   	nop
  8026bc:	c9                   	leave  
  8026bd:	c3                   	ret    

008026be <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8026be:	55                   	push   %ebp
  8026bf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8026c1:	6a 00                	push   $0x0
  8026c3:	6a 00                	push   $0x0
  8026c5:	6a 00                	push   $0x0
  8026c7:	6a 00                	push   $0x0
  8026c9:	6a 00                	push   $0x0
  8026cb:	6a 14                	push   $0x14
  8026cd:	e8 0f fe ff ff       	call   8024e1 <syscall>
  8026d2:	83 c4 18             	add    $0x18,%esp
}
  8026d5:	90                   	nop
  8026d6:	c9                   	leave  
  8026d7:	c3                   	ret    

008026d8 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8026d8:	55                   	push   %ebp
  8026d9:	89 e5                	mov    %esp,%ebp
  8026db:	83 ec 04             	sub    $0x4,%esp
  8026de:	8b 45 10             	mov    0x10(%ebp),%eax
  8026e1:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8026e4:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8026e7:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8026eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ee:	6a 00                	push   $0x0
  8026f0:	51                   	push   %ecx
  8026f1:	52                   	push   %edx
  8026f2:	ff 75 0c             	pushl  0xc(%ebp)
  8026f5:	50                   	push   %eax
  8026f6:	6a 15                	push   $0x15
  8026f8:	e8 e4 fd ff ff       	call   8024e1 <syscall>
  8026fd:	83 c4 18             	add    $0x18,%esp
}
  802700:	c9                   	leave  
  802701:	c3                   	ret    

00802702 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802702:	55                   	push   %ebp
  802703:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802705:	8b 55 10             	mov    0x10(%ebp),%edx
  802708:	8b 45 0c             	mov    0xc(%ebp),%eax
  80270b:	6a 00                	push   $0x0
  80270d:	6a 00                	push   $0x0
  80270f:	52                   	push   %edx
  802710:	50                   	push   %eax
  802711:	ff 75 08             	pushl  0x8(%ebp)
  802714:	6a 16                	push   $0x16
  802716:	e8 c6 fd ff ff       	call   8024e1 <syscall>
  80271b:	83 c4 18             	add    $0x18,%esp
}
  80271e:	c9                   	leave  
  80271f:	c3                   	ret    

00802720 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802720:	55                   	push   %ebp
  802721:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802723:	8b 55 0c             	mov    0xc(%ebp),%edx
  802726:	8b 45 08             	mov    0x8(%ebp),%eax
  802729:	6a 00                	push   $0x0
  80272b:	6a 00                	push   $0x0
  80272d:	6a 00                	push   $0x0
  80272f:	52                   	push   %edx
  802730:	50                   	push   %eax
  802731:	6a 17                	push   $0x17
  802733:	e8 a9 fd ff ff       	call   8024e1 <syscall>
  802738:	83 c4 18             	add    $0x18,%esp
}
  80273b:	c9                   	leave  
  80273c:	c3                   	ret    

0080273d <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80273d:	55                   	push   %ebp
  80273e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802740:	8b 55 0c             	mov    0xc(%ebp),%edx
  802743:	8b 45 08             	mov    0x8(%ebp),%eax
  802746:	6a 00                	push   $0x0
  802748:	6a 00                	push   $0x0
  80274a:	6a 00                	push   $0x0
  80274c:	52                   	push   %edx
  80274d:	50                   	push   %eax
  80274e:	6a 18                	push   $0x18
  802750:	e8 8c fd ff ff       	call   8024e1 <syscall>
  802755:	83 c4 18             	add    $0x18,%esp
}
  802758:	c9                   	leave  
  802759:	c3                   	ret    

0080275a <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80275a:	55                   	push   %ebp
  80275b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80275d:	8b 45 08             	mov    0x8(%ebp),%eax
  802760:	6a 00                	push   $0x0
  802762:	ff 75 14             	pushl  0x14(%ebp)
  802765:	ff 75 10             	pushl  0x10(%ebp)
  802768:	ff 75 0c             	pushl  0xc(%ebp)
  80276b:	50                   	push   %eax
  80276c:	6a 19                	push   $0x19
  80276e:	e8 6e fd ff ff       	call   8024e1 <syscall>
  802773:	83 c4 18             	add    $0x18,%esp
}
  802776:	c9                   	leave  
  802777:	c3                   	ret    

00802778 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802778:	55                   	push   %ebp
  802779:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80277b:	8b 45 08             	mov    0x8(%ebp),%eax
  80277e:	6a 00                	push   $0x0
  802780:	6a 00                	push   $0x0
  802782:	6a 00                	push   $0x0
  802784:	6a 00                	push   $0x0
  802786:	50                   	push   %eax
  802787:	6a 1a                	push   $0x1a
  802789:	e8 53 fd ff ff       	call   8024e1 <syscall>
  80278e:	83 c4 18             	add    $0x18,%esp
}
  802791:	90                   	nop
  802792:	c9                   	leave  
  802793:	c3                   	ret    

00802794 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802794:	55                   	push   %ebp
  802795:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802797:	8b 45 08             	mov    0x8(%ebp),%eax
  80279a:	6a 00                	push   $0x0
  80279c:	6a 00                	push   $0x0
  80279e:	6a 00                	push   $0x0
  8027a0:	6a 00                	push   $0x0
  8027a2:	50                   	push   %eax
  8027a3:	6a 1b                	push   $0x1b
  8027a5:	e8 37 fd ff ff       	call   8024e1 <syscall>
  8027aa:	83 c4 18             	add    $0x18,%esp
}
  8027ad:	c9                   	leave  
  8027ae:	c3                   	ret    

008027af <sys_getenvid>:

int32 sys_getenvid(void)
{
  8027af:	55                   	push   %ebp
  8027b0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8027b2:	6a 00                	push   $0x0
  8027b4:	6a 00                	push   $0x0
  8027b6:	6a 00                	push   $0x0
  8027b8:	6a 00                	push   $0x0
  8027ba:	6a 00                	push   $0x0
  8027bc:	6a 05                	push   $0x5
  8027be:	e8 1e fd ff ff       	call   8024e1 <syscall>
  8027c3:	83 c4 18             	add    $0x18,%esp
}
  8027c6:	c9                   	leave  
  8027c7:	c3                   	ret    

008027c8 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8027c8:	55                   	push   %ebp
  8027c9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8027cb:	6a 00                	push   $0x0
  8027cd:	6a 00                	push   $0x0
  8027cf:	6a 00                	push   $0x0
  8027d1:	6a 00                	push   $0x0
  8027d3:	6a 00                	push   $0x0
  8027d5:	6a 06                	push   $0x6
  8027d7:	e8 05 fd ff ff       	call   8024e1 <syscall>
  8027dc:	83 c4 18             	add    $0x18,%esp
}
  8027df:	c9                   	leave  
  8027e0:	c3                   	ret    

008027e1 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8027e1:	55                   	push   %ebp
  8027e2:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8027e4:	6a 00                	push   $0x0
  8027e6:	6a 00                	push   $0x0
  8027e8:	6a 00                	push   $0x0
  8027ea:	6a 00                	push   $0x0
  8027ec:	6a 00                	push   $0x0
  8027ee:	6a 07                	push   $0x7
  8027f0:	e8 ec fc ff ff       	call   8024e1 <syscall>
  8027f5:	83 c4 18             	add    $0x18,%esp
}
  8027f8:	c9                   	leave  
  8027f9:	c3                   	ret    

008027fa <sys_exit_env>:


void sys_exit_env(void)
{
  8027fa:	55                   	push   %ebp
  8027fb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8027fd:	6a 00                	push   $0x0
  8027ff:	6a 00                	push   $0x0
  802801:	6a 00                	push   $0x0
  802803:	6a 00                	push   $0x0
  802805:	6a 00                	push   $0x0
  802807:	6a 1c                	push   $0x1c
  802809:	e8 d3 fc ff ff       	call   8024e1 <syscall>
  80280e:	83 c4 18             	add    $0x18,%esp
}
  802811:	90                   	nop
  802812:	c9                   	leave  
  802813:	c3                   	ret    

00802814 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802814:	55                   	push   %ebp
  802815:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802817:	6a 00                	push   $0x0
  802819:	6a 00                	push   $0x0
  80281b:	ff 75 10             	pushl  0x10(%ebp)
  80281e:	ff 75 0c             	pushl  0xc(%ebp)
  802821:	ff 75 08             	pushl  0x8(%ebp)
  802824:	6a 13                	push   $0x13
  802826:	e8 b6 fc ff ff       	call   8024e1 <syscall>
  80282b:	83 c4 18             	add    $0x18,%esp
	return ;
  80282e:	90                   	nop
}
  80282f:	c9                   	leave  
  802830:	c3                   	ret    

00802831 <sys_rcr2>:
uint32 sys_rcr2()
{
  802831:	55                   	push   %ebp
  802832:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802834:	6a 00                	push   $0x0
  802836:	6a 00                	push   $0x0
  802838:	6a 00                	push   $0x0
  80283a:	6a 00                	push   $0x0
  80283c:	6a 00                	push   $0x0
  80283e:	6a 1e                	push   $0x1e
  802840:	e8 9c fc ff ff       	call   8024e1 <syscall>
  802845:	83 c4 18             	add    $0x18,%esp
}
  802848:	c9                   	leave  
  802849:	c3                   	ret    

0080284a <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80284a:	55                   	push   %ebp
  80284b:	89 e5                	mov    %esp,%ebp
  80284d:	83 ec 04             	sub    $0x4,%esp
  802850:	8b 45 08             	mov    0x8(%ebp),%eax
  802853:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802856:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80285a:	6a 00                	push   $0x0
  80285c:	6a 00                	push   $0x0
  80285e:	6a 00                	push   $0x0
  802860:	6a 00                	push   $0x0
  802862:	50                   	push   %eax
  802863:	6a 1f                	push   $0x1f
  802865:	e8 77 fc ff ff       	call   8024e1 <syscall>
  80286a:	83 c4 18             	add    $0x18,%esp
	return ;
  80286d:	90                   	nop
}
  80286e:	c9                   	leave  
  80286f:	c3                   	ret    

00802870 <rsttst>:
void rsttst()
{
  802870:	55                   	push   %ebp
  802871:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802873:	6a 00                	push   $0x0
  802875:	6a 00                	push   $0x0
  802877:	6a 00                	push   $0x0
  802879:	6a 00                	push   $0x0
  80287b:	6a 00                	push   $0x0
  80287d:	6a 21                	push   $0x21
  80287f:	e8 5d fc ff ff       	call   8024e1 <syscall>
  802884:	83 c4 18             	add    $0x18,%esp
	return ;
  802887:	90                   	nop
}
  802888:	c9                   	leave  
  802889:	c3                   	ret    

0080288a <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80288a:	55                   	push   %ebp
  80288b:	89 e5                	mov    %esp,%ebp
  80288d:	83 ec 04             	sub    $0x4,%esp
  802890:	8b 45 14             	mov    0x14(%ebp),%eax
  802893:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802896:	8b 55 18             	mov    0x18(%ebp),%edx
  802899:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80289d:	52                   	push   %edx
  80289e:	50                   	push   %eax
  80289f:	ff 75 10             	pushl  0x10(%ebp)
  8028a2:	ff 75 0c             	pushl  0xc(%ebp)
  8028a5:	ff 75 08             	pushl  0x8(%ebp)
  8028a8:	6a 20                	push   $0x20
  8028aa:	e8 32 fc ff ff       	call   8024e1 <syscall>
  8028af:	83 c4 18             	add    $0x18,%esp
	return ;
  8028b2:	90                   	nop
}
  8028b3:	c9                   	leave  
  8028b4:	c3                   	ret    

008028b5 <chktst>:
void chktst(uint32 n)
{
  8028b5:	55                   	push   %ebp
  8028b6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8028b8:	6a 00                	push   $0x0
  8028ba:	6a 00                	push   $0x0
  8028bc:	6a 00                	push   $0x0
  8028be:	6a 00                	push   $0x0
  8028c0:	ff 75 08             	pushl  0x8(%ebp)
  8028c3:	6a 22                	push   $0x22
  8028c5:	e8 17 fc ff ff       	call   8024e1 <syscall>
  8028ca:	83 c4 18             	add    $0x18,%esp
	return ;
  8028cd:	90                   	nop
}
  8028ce:	c9                   	leave  
  8028cf:	c3                   	ret    

008028d0 <inctst>:

void inctst()
{
  8028d0:	55                   	push   %ebp
  8028d1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8028d3:	6a 00                	push   $0x0
  8028d5:	6a 00                	push   $0x0
  8028d7:	6a 00                	push   $0x0
  8028d9:	6a 00                	push   $0x0
  8028db:	6a 00                	push   $0x0
  8028dd:	6a 23                	push   $0x23
  8028df:	e8 fd fb ff ff       	call   8024e1 <syscall>
  8028e4:	83 c4 18             	add    $0x18,%esp
	return ;
  8028e7:	90                   	nop
}
  8028e8:	c9                   	leave  
  8028e9:	c3                   	ret    

008028ea <gettst>:
uint32 gettst()
{
  8028ea:	55                   	push   %ebp
  8028eb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8028ed:	6a 00                	push   $0x0
  8028ef:	6a 00                	push   $0x0
  8028f1:	6a 00                	push   $0x0
  8028f3:	6a 00                	push   $0x0
  8028f5:	6a 00                	push   $0x0
  8028f7:	6a 24                	push   $0x24
  8028f9:	e8 e3 fb ff ff       	call   8024e1 <syscall>
  8028fe:	83 c4 18             	add    $0x18,%esp
}
  802901:	c9                   	leave  
  802902:	c3                   	ret    

00802903 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802903:	55                   	push   %ebp
  802904:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802906:	6a 00                	push   $0x0
  802908:	6a 00                	push   $0x0
  80290a:	6a 00                	push   $0x0
  80290c:	6a 00                	push   $0x0
  80290e:	6a 00                	push   $0x0
  802910:	6a 25                	push   $0x25
  802912:	e8 ca fb ff ff       	call   8024e1 <syscall>
  802917:	83 c4 18             	add    $0x18,%esp
  80291a:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  80291f:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  802924:	c9                   	leave  
  802925:	c3                   	ret    

00802926 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802926:	55                   	push   %ebp
  802927:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802929:	8b 45 08             	mov    0x8(%ebp),%eax
  80292c:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802931:	6a 00                	push   $0x0
  802933:	6a 00                	push   $0x0
  802935:	6a 00                	push   $0x0
  802937:	6a 00                	push   $0x0
  802939:	ff 75 08             	pushl  0x8(%ebp)
  80293c:	6a 26                	push   $0x26
  80293e:	e8 9e fb ff ff       	call   8024e1 <syscall>
  802943:	83 c4 18             	add    $0x18,%esp
	return ;
  802946:	90                   	nop
}
  802947:	c9                   	leave  
  802948:	c3                   	ret    

00802949 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802949:	55                   	push   %ebp
  80294a:	89 e5                	mov    %esp,%ebp
  80294c:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80294d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802950:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802953:	8b 55 0c             	mov    0xc(%ebp),%edx
  802956:	8b 45 08             	mov    0x8(%ebp),%eax
  802959:	6a 00                	push   $0x0
  80295b:	53                   	push   %ebx
  80295c:	51                   	push   %ecx
  80295d:	52                   	push   %edx
  80295e:	50                   	push   %eax
  80295f:	6a 27                	push   $0x27
  802961:	e8 7b fb ff ff       	call   8024e1 <syscall>
  802966:	83 c4 18             	add    $0x18,%esp
}
  802969:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80296c:	c9                   	leave  
  80296d:	c3                   	ret    

0080296e <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80296e:	55                   	push   %ebp
  80296f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802971:	8b 55 0c             	mov    0xc(%ebp),%edx
  802974:	8b 45 08             	mov    0x8(%ebp),%eax
  802977:	6a 00                	push   $0x0
  802979:	6a 00                	push   $0x0
  80297b:	6a 00                	push   $0x0
  80297d:	52                   	push   %edx
  80297e:	50                   	push   %eax
  80297f:	6a 28                	push   $0x28
  802981:	e8 5b fb ff ff       	call   8024e1 <syscall>
  802986:	83 c4 18             	add    $0x18,%esp
}
  802989:	c9                   	leave  
  80298a:	c3                   	ret    

0080298b <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80298b:	55                   	push   %ebp
  80298c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80298e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802991:	8b 55 0c             	mov    0xc(%ebp),%edx
  802994:	8b 45 08             	mov    0x8(%ebp),%eax
  802997:	6a 00                	push   $0x0
  802999:	51                   	push   %ecx
  80299a:	ff 75 10             	pushl  0x10(%ebp)
  80299d:	52                   	push   %edx
  80299e:	50                   	push   %eax
  80299f:	6a 29                	push   $0x29
  8029a1:	e8 3b fb ff ff       	call   8024e1 <syscall>
  8029a6:	83 c4 18             	add    $0x18,%esp
}
  8029a9:	c9                   	leave  
  8029aa:	c3                   	ret    

008029ab <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8029ab:	55                   	push   %ebp
  8029ac:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8029ae:	6a 00                	push   $0x0
  8029b0:	6a 00                	push   $0x0
  8029b2:	ff 75 10             	pushl  0x10(%ebp)
  8029b5:	ff 75 0c             	pushl  0xc(%ebp)
  8029b8:	ff 75 08             	pushl  0x8(%ebp)
  8029bb:	6a 12                	push   $0x12
  8029bd:	e8 1f fb ff ff       	call   8024e1 <syscall>
  8029c2:	83 c4 18             	add    $0x18,%esp
	return ;
  8029c5:	90                   	nop
}
  8029c6:	c9                   	leave  
  8029c7:	c3                   	ret    

008029c8 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8029c8:	55                   	push   %ebp
  8029c9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8029cb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8029ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8029d1:	6a 00                	push   $0x0
  8029d3:	6a 00                	push   $0x0
  8029d5:	6a 00                	push   $0x0
  8029d7:	52                   	push   %edx
  8029d8:	50                   	push   %eax
  8029d9:	6a 2a                	push   $0x2a
  8029db:	e8 01 fb ff ff       	call   8024e1 <syscall>
  8029e0:	83 c4 18             	add    $0x18,%esp
	return;
  8029e3:	90                   	nop
}
  8029e4:	c9                   	leave  
  8029e5:	c3                   	ret    

008029e6 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8029e6:	55                   	push   %ebp
  8029e7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8029e9:	6a 00                	push   $0x0
  8029eb:	6a 00                	push   $0x0
  8029ed:	6a 00                	push   $0x0
  8029ef:	6a 00                	push   $0x0
  8029f1:	6a 00                	push   $0x0
  8029f3:	6a 2b                	push   $0x2b
  8029f5:	e8 e7 fa ff ff       	call   8024e1 <syscall>
  8029fa:	83 c4 18             	add    $0x18,%esp
}
  8029fd:	c9                   	leave  
  8029fe:	c3                   	ret    

008029ff <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8029ff:	55                   	push   %ebp
  802a00:	89 e5                	mov    %esp,%ebp
  802a02:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802a05:	83 ec 04             	sub    $0x4,%esp
  802a08:	68 f8 3d 80 00       	push   $0x803df8
  802a0d:	68 0a 01 00 00       	push   $0x10a
  802a12:	68 08 3e 80 00       	push   $0x803e08
  802a17:	e8 27 e0 ff ff       	call   800a43 <_panic>

00802a1c <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802a1c:	55                   	push   %ebp
  802a1d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802a1f:	6a 00                	push   $0x0
  802a21:	6a 00                	push   $0x0
  802a23:	6a 00                	push   $0x0
  802a25:	ff 75 0c             	pushl  0xc(%ebp)
  802a28:	ff 75 08             	pushl  0x8(%ebp)
  802a2b:	6a 33                	push   $0x33
  802a2d:	e8 af fa ff ff       	call   8024e1 <syscall>
  802a32:	83 c4 18             	add    $0x18,%esp
	return;
  802a35:	90                   	nop
}
  802a36:	c9                   	leave  
  802a37:	c3                   	ret    

00802a38 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802a38:	55                   	push   %ebp
  802a39:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802a3b:	6a 00                	push   $0x0
  802a3d:	6a 00                	push   $0x0
  802a3f:	6a 00                	push   $0x0
  802a41:	ff 75 0c             	pushl  0xc(%ebp)
  802a44:	ff 75 08             	pushl  0x8(%ebp)
  802a47:	6a 34                	push   $0x34
  802a49:	e8 93 fa ff ff       	call   8024e1 <syscall>
  802a4e:	83 c4 18             	add    $0x18,%esp
	return ;
  802a51:	90                   	nop
}
  802a52:	c9                   	leave  
  802a53:	c3                   	ret    

00802a54 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802a54:	55                   	push   %ebp
  802a55:	89 e5                	mov    %esp,%ebp
  802a57:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802a5a:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802a61:	eb 36                	jmp    802a99 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802a63:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a66:	c1 e0 04             	shl    $0x4,%eax
  802a69:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802a6e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802a74:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a77:	c1 e0 04             	shl    $0x4,%eax
  802a7a:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  802a7f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802a85:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a88:	c1 e0 04             	shl    $0x4,%eax
  802a8b:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802a90:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802a96:	ff 45 fc             	incl   -0x4(%ebp)
  802a99:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802a9d:	7e c4                	jle    802a63 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802a9f:	90                   	nop
  802aa0:	c9                   	leave  
  802aa1:	c3                   	ret    

00802aa2 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802aa2:	55                   	push   %ebp
  802aa3:	89 e5                	mov    %esp,%ebp
  802aa5:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802aa8:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802aaf:	eb 24                	jmp    802ad5 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802ab1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ab4:	c1 e0 04             	shl    $0x4,%eax
  802ab7:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802abc:	8b 00                	mov    (%eax),%eax
  802abe:	83 ec 04             	sub    $0x4,%esp
  802ac1:	50                   	push   %eax
  802ac2:	ff 75 f4             	pushl  -0xc(%ebp)
  802ac5:	68 18 3e 80 00       	push   $0x803e18
  802aca:	e8 42 e2 ff ff       	call   800d11 <cprintf>
  802acf:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802ad2:	ff 45 f4             	incl   -0xc(%ebp)
  802ad5:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802ad9:	7e d6                	jle    802ab1 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802adb:	90                   	nop
  802adc:	c9                   	leave  
  802add:	c3                   	ret    

00802ade <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802ade:	55                   	push   %ebp
  802adf:	89 e5                	mov    %esp,%ebp
  802ae1:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802ae4:	8b 45 08             	mov    0x8(%ebp),%eax
  802ae7:	83 e8 0a             	sub    $0xa,%eax
  802aea:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802aed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802af0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802af3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802af6:	8a 00                	mov    (%eax),%al
  802af8:	0f b6 c0             	movzbl %al,%eax
  802afb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802afe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b01:	ba 01 00 00 00       	mov    $0x1,%edx
  802b06:	88 c1                	mov    %al,%cl
  802b08:	d3 e2                	shl    %cl,%edx
  802b0a:	89 d0                	mov    %edx,%eax

}
  802b0c:	c9                   	leave  
  802b0d:	c3                   	ret    

00802b0e <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802b0e:	55                   	push   %ebp
  802b0f:	89 e5                	mov    %esp,%ebp
  802b11:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802b14:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802b18:	75 0a                	jne    802b24 <alloc_block+0x16>
  802b1a:	b8 00 00 00 00       	mov    $0x0,%eax
  802b1f:	e9 9e 04 00 00       	jmp    802fc2 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802b24:	8b 45 08             	mov    0x8(%ebp),%eax
  802b27:	83 c0 0a             	add    $0xa,%eax
  802b2a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802b2d:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802b34:	eb 1e                	jmp    802b54 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802b36:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b39:	ba 01 00 00 00       	mov    $0x1,%edx
  802b3e:	88 c1                	mov    %al,%cl
  802b40:	d3 e2                	shl    %cl,%edx
  802b42:	89 d0                	mov    %edx,%eax
  802b44:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802b47:	72 08                	jb     802b51 <alloc_block+0x43>
			level=i;
  802b49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802b4c:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802b4f:	eb 09                	jmp    802b5a <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802b51:	ff 45 f0             	incl   -0x10(%ebp)
  802b54:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802b58:	7e dc                	jle    802b36 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802b5a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802b61:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802b64:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802b67:	eb 23                	jmp    802b8c <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802b69:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b6c:	c1 e0 04             	shl    $0x4,%eax
  802b6f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802b74:	8b 00                	mov    (%eax),%eax
  802b76:	85 c0                	test   %eax,%eax
  802b78:	74 0f                	je     802b89 <alloc_block+0x7b>
			found = 1;
  802b7a:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802b81:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802b84:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802b87:	eb 09                	jmp    802b92 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802b89:	ff 45 e4             	incl   -0x1c(%ebp)
  802b8c:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802b90:	7e d7                	jle    802b69 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802b92:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802b96:	0f 85 4e 03 00 00    	jne    802eea <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802b9c:	e8 ed f3 ff ff       	call   801f8e <create_buddy_space>
  802ba1:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802ba4:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802ba8:	75 0a                	jne    802bb4 <alloc_block+0xa6>
  802baa:	b8 00 00 00 00       	mov    $0x0,%eax
  802baf:	e9 0e 04 00 00       	jmp    802fc2 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802bb4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802bb7:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802bba:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802bbd:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802bc0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802bc3:	05 00 08 00 00       	add    $0x800,%eax
  802bc8:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802bcb:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802bce:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802bd1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bd4:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802bd8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bdb:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802bde:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802be1:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802be5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802be8:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802beb:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802bef:	75 14                	jne    802c05 <alloc_block+0xf7>
  802bf1:	83 ec 04             	sub    $0x4,%esp
  802bf4:	68 28 3e 80 00       	push   $0x803e28
  802bf9:	6a 5a                	push   $0x5a
  802bfb:	68 4b 3e 80 00       	push   $0x803e4b
  802c00:	e8 3e de ff ff       	call   800a43 <_panic>
  802c05:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802c0b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c0e:	89 50 02             	mov    %edx,0x2(%eax)
  802c11:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c14:	8b 40 02             	mov    0x2(%eax),%eax
  802c17:	85 c0                	test   %eax,%eax
  802c19:	74 0d                	je     802c28 <alloc_block+0x11a>
  802c1b:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802c20:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802c23:	89 50 06             	mov    %edx,0x6(%eax)
  802c26:	eb 08                	jmp    802c30 <alloc_block+0x122>
  802c28:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c2b:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802c30:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c33:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802c38:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802c3b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c42:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802c47:	40                   	inc    %eax
  802c48:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802c4d:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802c51:	75 14                	jne    802c67 <alloc_block+0x159>
  802c53:	83 ec 04             	sub    $0x4,%esp
  802c56:	68 28 3e 80 00       	push   $0x803e28
  802c5b:	6a 5b                	push   $0x5b
  802c5d:	68 4b 3e 80 00       	push   $0x803e4b
  802c62:	e8 dc dd ff ff       	call   800a43 <_panic>
  802c67:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802c6d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c70:	89 50 02             	mov    %edx,0x2(%eax)
  802c73:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c76:	8b 40 02             	mov    0x2(%eax),%eax
  802c79:	85 c0                	test   %eax,%eax
  802c7b:	74 0d                	je     802c8a <alloc_block+0x17c>
  802c7d:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802c82:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802c85:	89 50 06             	mov    %edx,0x6(%eax)
  802c88:	eb 08                	jmp    802c92 <alloc_block+0x184>
  802c8a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c8d:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802c92:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c95:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802c9a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802c9d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ca4:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802ca9:	40                   	inc    %eax
  802caa:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802caf:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802cb6:	e9 2f 02 00 00       	jmp    802eea <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802cbb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cbe:	c1 e0 04             	shl    $0x4,%eax
  802cc1:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802cc6:	8b 00                	mov    (%eax),%eax
  802cc8:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802ccb:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802ccf:	75 14                	jne    802ce5 <alloc_block+0x1d7>
  802cd1:	83 ec 04             	sub    $0x4,%esp
  802cd4:	68 63 3e 80 00       	push   $0x803e63
  802cd9:	6a 62                	push   $0x62
  802cdb:	68 4b 3e 80 00       	push   $0x803e4b
  802ce0:	e8 5e dd ff ff       	call   800a43 <_panic>
  802ce5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ce8:	8b 40 02             	mov    0x2(%eax),%eax
  802ceb:	85 c0                	test   %eax,%eax
  802ced:	74 11                	je     802d00 <alloc_block+0x1f2>
  802cef:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cf2:	8b 40 02             	mov    0x2(%eax),%eax
  802cf5:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802cf8:	8b 52 06             	mov    0x6(%edx),%edx
  802cfb:	89 50 06             	mov    %edx,0x6(%eax)
  802cfe:	eb 14                	jmp    802d14 <alloc_block+0x206>
  802d00:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d03:	8b 40 06             	mov    0x6(%eax),%eax
  802d06:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d09:	c1 e2 04             	shl    $0x4,%edx
  802d0c:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802d12:	89 02                	mov    %eax,(%edx)
  802d14:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d17:	8b 40 06             	mov    0x6(%eax),%eax
  802d1a:	85 c0                	test   %eax,%eax
  802d1c:	74 11                	je     802d2f <alloc_block+0x221>
  802d1e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d21:	8b 40 06             	mov    0x6(%eax),%eax
  802d24:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d27:	8b 52 02             	mov    0x2(%edx),%edx
  802d2a:	89 50 02             	mov    %edx,0x2(%eax)
  802d2d:	eb 14                	jmp    802d43 <alloc_block+0x235>
  802d2f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d32:	8b 40 02             	mov    0x2(%eax),%eax
  802d35:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802d38:	c1 e2 04             	shl    $0x4,%edx
  802d3b:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802d41:	89 02                	mov    %eax,(%edx)
  802d43:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d46:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d4d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d50:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d57:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d5a:	c1 e0 04             	shl    $0x4,%eax
  802d5d:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802d62:	8b 00                	mov    (%eax),%eax
  802d64:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d67:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d6a:	c1 e0 04             	shl    $0x4,%eax
  802d6d:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802d72:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802d74:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d77:	48                   	dec    %eax
  802d78:	ba 01 00 00 00       	mov    $0x1,%edx
  802d7d:	88 c1                	mov    %al,%cl
  802d7f:	d3 e2                	shl    %cl,%edx
  802d81:	89 d0                	mov    %edx,%eax
  802d83:	89 c2                	mov    %eax,%edx
  802d85:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d88:	31 d0                	xor    %edx,%eax
  802d8a:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802d8d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802d90:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802d93:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d96:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d99:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d9c:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802d9e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802da1:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802da5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802da8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802dac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802daf:	8d 50 ff             	lea    -0x1(%eax),%edx
  802db2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802db5:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802db7:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802dbb:	75 14                	jne    802dd1 <alloc_block+0x2c3>
  802dbd:	83 ec 04             	sub    $0x4,%esp
  802dc0:	68 28 3e 80 00       	push   $0x803e28
  802dc5:	6a 69                	push   $0x69
  802dc7:	68 4b 3e 80 00       	push   $0x803e4b
  802dcc:	e8 72 dc ff ff       	call   800a43 <_panic>
  802dd1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dd4:	48                   	dec    %eax
  802dd5:	c1 e0 04             	shl    $0x4,%eax
  802dd8:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ddd:	8b 10                	mov    (%eax),%edx
  802ddf:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802de2:	89 50 02             	mov    %edx,0x2(%eax)
  802de5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802de8:	8b 40 02             	mov    0x2(%eax),%eax
  802deb:	85 c0                	test   %eax,%eax
  802ded:	74 16                	je     802e05 <alloc_block+0x2f7>
  802def:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802df2:	48                   	dec    %eax
  802df3:	c1 e0 04             	shl    $0x4,%eax
  802df6:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802dfb:	8b 00                	mov    (%eax),%eax
  802dfd:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802e00:	89 50 06             	mov    %edx,0x6(%eax)
  802e03:	eb 12                	jmp    802e17 <alloc_block+0x309>
  802e05:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e08:	48                   	dec    %eax
  802e09:	c1 e0 04             	shl    $0x4,%eax
  802e0c:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802e12:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e15:	89 02                	mov    %eax,(%edx)
  802e17:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e1a:	48                   	dec    %eax
  802e1b:	c1 e0 04             	shl    $0x4,%eax
  802e1e:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802e24:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e27:	89 02                	mov    %eax,(%edx)
  802e29:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e2c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e33:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e36:	48                   	dec    %eax
  802e37:	89 c2                	mov    %eax,%edx
  802e39:	c1 e2 04             	shl    $0x4,%edx
  802e3c:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802e42:	8b 12                	mov    (%edx),%edx
  802e44:	42                   	inc    %edx
  802e45:	c1 e0 04             	shl    $0x4,%eax
  802e48:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802e4d:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802e4f:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802e53:	75 14                	jne    802e69 <alloc_block+0x35b>
  802e55:	83 ec 04             	sub    $0x4,%esp
  802e58:	68 28 3e 80 00       	push   $0x803e28
  802e5d:	6a 6a                	push   $0x6a
  802e5f:	68 4b 3e 80 00       	push   $0x803e4b
  802e64:	e8 da db ff ff       	call   800a43 <_panic>
  802e69:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e6c:	48                   	dec    %eax
  802e6d:	c1 e0 04             	shl    $0x4,%eax
  802e70:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802e75:	8b 10                	mov    (%eax),%edx
  802e77:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e7a:	89 50 02             	mov    %edx,0x2(%eax)
  802e7d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e80:	8b 40 02             	mov    0x2(%eax),%eax
  802e83:	85 c0                	test   %eax,%eax
  802e85:	74 16                	je     802e9d <alloc_block+0x38f>
  802e87:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e8a:	48                   	dec    %eax
  802e8b:	c1 e0 04             	shl    $0x4,%eax
  802e8e:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802e93:	8b 00                	mov    (%eax),%eax
  802e95:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802e98:	89 50 06             	mov    %edx,0x6(%eax)
  802e9b:	eb 12                	jmp    802eaf <alloc_block+0x3a1>
  802e9d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ea0:	48                   	dec    %eax
  802ea1:	c1 e0 04             	shl    $0x4,%eax
  802ea4:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802eaa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ead:	89 02                	mov    %eax,(%edx)
  802eaf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eb2:	48                   	dec    %eax
  802eb3:	c1 e0 04             	shl    $0x4,%eax
  802eb6:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802ebc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ebf:	89 02                	mov    %eax,(%edx)
  802ec1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ec4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ecb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ece:	48                   	dec    %eax
  802ecf:	89 c2                	mov    %eax,%edx
  802ed1:	c1 e2 04             	shl    $0x4,%edx
  802ed4:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802eda:	8b 12                	mov    (%edx),%edx
  802edc:	42                   	inc    %edx
  802edd:	c1 e0 04             	shl    $0x4,%eax
  802ee0:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ee5:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802ee7:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802eea:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eed:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ef0:	0f 87 c5 fd ff ff    	ja     802cbb <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802ef6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ef9:	c1 e0 04             	shl    $0x4,%eax
  802efc:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802f01:	8b 00                	mov    (%eax),%eax
  802f03:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802f06:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802f0a:	75 14                	jne    802f20 <alloc_block+0x412>
  802f0c:	83 ec 04             	sub    $0x4,%esp
  802f0f:	68 63 3e 80 00       	push   $0x803e63
  802f14:	6a 6e                	push   $0x6e
  802f16:	68 4b 3e 80 00       	push   $0x803e4b
  802f1b:	e8 23 db ff ff       	call   800a43 <_panic>
  802f20:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f23:	8b 40 02             	mov    0x2(%eax),%eax
  802f26:	85 c0                	test   %eax,%eax
  802f28:	74 11                	je     802f3b <alloc_block+0x42d>
  802f2a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f2d:	8b 40 02             	mov    0x2(%eax),%eax
  802f30:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802f33:	8b 52 06             	mov    0x6(%edx),%edx
  802f36:	89 50 06             	mov    %edx,0x6(%eax)
  802f39:	eb 14                	jmp    802f4f <alloc_block+0x441>
  802f3b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f3e:	8b 40 06             	mov    0x6(%eax),%eax
  802f41:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f44:	c1 e2 04             	shl    $0x4,%edx
  802f47:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802f4d:	89 02                	mov    %eax,(%edx)
  802f4f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f52:	8b 40 06             	mov    0x6(%eax),%eax
  802f55:	85 c0                	test   %eax,%eax
  802f57:	74 11                	je     802f6a <alloc_block+0x45c>
  802f59:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f5c:	8b 40 06             	mov    0x6(%eax),%eax
  802f5f:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802f62:	8b 52 02             	mov    0x2(%edx),%edx
  802f65:	89 50 02             	mov    %edx,0x2(%eax)
  802f68:	eb 14                	jmp    802f7e <alloc_block+0x470>
  802f6a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f6d:	8b 40 02             	mov    0x2(%eax),%eax
  802f70:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802f73:	c1 e2 04             	shl    $0x4,%edx
  802f76:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802f7c:	89 02                	mov    %eax,(%edx)
  802f7e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f81:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f88:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802f8b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f92:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f95:	c1 e0 04             	shl    $0x4,%eax
  802f98:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802f9d:	8b 00                	mov    (%eax),%eax
  802f9f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802fa2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fa5:	c1 e0 04             	shl    $0x4,%eax
  802fa8:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802fad:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802faf:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fb2:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802fb6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802fb9:	83 c0 0a             	add    $0xa,%eax
  802fbc:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802fbf:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802fc2:	c9                   	leave  
  802fc3:	c3                   	ret    

00802fc4 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802fc4:	55                   	push   %ebp
  802fc5:	89 e5                	mov    %esp,%ebp
  802fc7:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802fca:	8b 45 08             	mov    0x8(%ebp),%eax
  802fcd:	83 e8 0a             	sub    $0xa,%eax
  802fd0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802fd3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fd6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802fd9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fdc:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802fe0:	e9 1a 01 00 00       	jmp    8030ff <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802fe5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fe8:	83 c0 0a             	add    $0xa,%eax
  802feb:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802fee:	ff 75 ec             	pushl  -0x14(%ebp)
  802ff1:	e8 e8 fa ff ff       	call   802ade <get_block_size>
  802ff6:	83 c4 04             	add    $0x4,%esp
  802ff9:	33 45 f4             	xor    -0xc(%ebp),%eax
  802ffc:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802fff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803002:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  803005:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803008:	8a 40 01             	mov    0x1(%eax),%al
  80300b:	3c 01                	cmp    $0x1,%al
  80300d:	0f 85 f9 00 00 00    	jne    80310c <free_block+0x148>
  803013:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803016:	8a 10                	mov    (%eax),%dl
  803018:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80301b:	8a 00                	mov    (%eax),%al
  80301d:	38 c2                	cmp    %al,%dl
  80301f:	0f 85 e7 00 00 00    	jne    80310c <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  803025:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803028:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80302b:	73 06                	jae    803033 <free_block+0x6f>
  80302d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803030:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803033:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  803037:	75 17                	jne    803050 <free_block+0x8c>
  803039:	83 ec 04             	sub    $0x4,%esp
  80303c:	68 63 3e 80 00       	push   $0x803e63
  803041:	68 83 00 00 00       	push   $0x83
  803046:	68 4b 3e 80 00       	push   $0x803e4b
  80304b:	e8 f3 d9 ff ff       	call   800a43 <_panic>
  803050:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803053:	8b 40 02             	mov    0x2(%eax),%eax
  803056:	85 c0                	test   %eax,%eax
  803058:	74 11                	je     80306b <free_block+0xa7>
  80305a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80305d:	8b 40 02             	mov    0x2(%eax),%eax
  803060:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803063:	8b 52 06             	mov    0x6(%edx),%edx
  803066:	89 50 06             	mov    %edx,0x6(%eax)
  803069:	eb 19                	jmp    803084 <free_block+0xc0>
  80306b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80306e:	8a 00                	mov    (%eax),%al
  803070:	0f b6 d0             	movzbl %al,%edx
  803073:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803076:	8b 40 06             	mov    0x6(%eax),%eax
  803079:	c1 e2 04             	shl    $0x4,%edx
  80307c:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  803082:	89 02                	mov    %eax,(%edx)
  803084:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803087:	8b 40 06             	mov    0x6(%eax),%eax
  80308a:	85 c0                	test   %eax,%eax
  80308c:	74 11                	je     80309f <free_block+0xdb>
  80308e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803091:	8b 40 06             	mov    0x6(%eax),%eax
  803094:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803097:	8b 52 02             	mov    0x2(%edx),%edx
  80309a:	89 50 02             	mov    %edx,0x2(%eax)
  80309d:	eb 19                	jmp    8030b8 <free_block+0xf4>
  80309f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030a2:	8a 00                	mov    (%eax),%al
  8030a4:	0f b6 d0             	movzbl %al,%edx
  8030a7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030aa:	8b 40 02             	mov    0x2(%eax),%eax
  8030ad:	c1 e2 04             	shl    $0x4,%edx
  8030b0:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  8030b6:	89 02                	mov    %eax,(%edx)
  8030b8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030bb:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8030c2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030c5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030cc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030cf:	8a 00                	mov    (%eax),%al
  8030d1:	0f b6 c0             	movzbl %al,%eax
  8030d4:	89 c2                	mov    %eax,%edx
  8030d6:	c1 e2 04             	shl    $0x4,%edx
  8030d9:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8030df:	8b 12                	mov    (%edx),%edx
  8030e1:	4a                   	dec    %edx
  8030e2:	c1 e0 04             	shl    $0x4,%eax
  8030e5:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8030ea:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8030ec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030ef:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8030f2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030f5:	8a 00                	mov    (%eax),%al
  8030f7:	8d 50 01             	lea    0x1(%eax),%edx
  8030fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030fd:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8030ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803102:	8a 00                	mov    (%eax),%al
  803104:	3c 0b                	cmp    $0xb,%al
  803106:	0f 86 d9 fe ff ff    	jbe    802fe5 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80310c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80310f:	8a 00                	mov    (%eax),%al
  803111:	3c 0b                	cmp    $0xb,%al
  803113:	76 1c                	jbe    803131 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803115:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803118:	83 c0 0a             	add    $0xa,%eax
  80311b:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  80311e:	83 ec 0c             	sub    $0xc,%esp
  803121:	ff 75 e0             	pushl  -0x20(%ebp)
  803124:	e8 af ee ff ff       	call   801fd8 <delete_buddy_space>
  803129:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80312c:	e9 af 00 00 00       	jmp    8031e0 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803131:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803135:	75 17                	jne    80314e <free_block+0x18a>
  803137:	83 ec 04             	sub    $0x4,%esp
  80313a:	68 28 3e 80 00       	push   $0x803e28
  80313f:	68 8d 00 00 00       	push   $0x8d
  803144:	68 4b 3e 80 00       	push   $0x803e4b
  803149:	e8 f5 d8 ff ff       	call   800a43 <_panic>
  80314e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803151:	8a 00                	mov    (%eax),%al
  803153:	0f b6 c0             	movzbl %al,%eax
  803156:	c1 e0 04             	shl    $0x4,%eax
  803159:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  80315e:	8b 10                	mov    (%eax),%edx
  803160:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803163:	89 50 02             	mov    %edx,0x2(%eax)
  803166:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803169:	8b 40 02             	mov    0x2(%eax),%eax
  80316c:	85 c0                	test   %eax,%eax
  80316e:	74 1a                	je     80318a <free_block+0x1c6>
  803170:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803173:	8a 00                	mov    (%eax),%al
  803175:	0f b6 c0             	movzbl %al,%eax
  803178:	c1 e0 04             	shl    $0x4,%eax
  80317b:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  803180:	8b 00                	mov    (%eax),%eax
  803182:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803185:	89 50 06             	mov    %edx,0x6(%eax)
  803188:	eb 16                	jmp    8031a0 <free_block+0x1dc>
  80318a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80318d:	8a 00                	mov    (%eax),%al
  80318f:	0f b6 c0             	movzbl %al,%eax
  803192:	c1 e0 04             	shl    $0x4,%eax
  803195:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  80319b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80319e:	89 02                	mov    %eax,(%edx)
  8031a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031a3:	8a 00                	mov    (%eax),%al
  8031a5:	0f b6 c0             	movzbl %al,%eax
  8031a8:	c1 e0 04             	shl    $0x4,%eax
  8031ab:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8031b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031b4:	89 02                	mov    %eax,(%edx)
  8031b6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031b9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8031c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031c3:	8a 00                	mov    (%eax),%al
  8031c5:	0f b6 c0             	movzbl %al,%eax
  8031c8:	89 c2                	mov    %eax,%edx
  8031ca:	c1 e2 04             	shl    $0x4,%edx
  8031cd:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8031d3:	8b 12                	mov    (%edx),%edx
  8031d5:	42                   	inc    %edx
  8031d6:	c1 e0 04             	shl    $0x4,%eax
  8031d9:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8031de:	89 10                	mov    %edx,(%eax)
}
  8031e0:	90                   	nop
  8031e1:	c9                   	leave  
  8031e2:	c3                   	ret    

008031e3 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8031e3:	55                   	push   %ebp
  8031e4:	89 e5                	mov    %esp,%ebp
  8031e6:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8031e9:	83 ec 04             	sub    $0x4,%esp
  8031ec:	68 84 3e 80 00       	push   $0x803e84
  8031f1:	68 9c 00 00 00       	push   $0x9c
  8031f6:	68 4b 3e 80 00       	push   $0x803e4b
  8031fb:	e8 43 d8 ff ff       	call   800a43 <_panic>

00803200 <__udivdi3>:
  803200:	55                   	push   %ebp
  803201:	57                   	push   %edi
  803202:	56                   	push   %esi
  803203:	53                   	push   %ebx
  803204:	83 ec 1c             	sub    $0x1c,%esp
  803207:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80320b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80320f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803213:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803217:	89 ca                	mov    %ecx,%edx
  803219:	89 f8                	mov    %edi,%eax
  80321b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80321f:	85 f6                	test   %esi,%esi
  803221:	75 2d                	jne    803250 <__udivdi3+0x50>
  803223:	39 cf                	cmp    %ecx,%edi
  803225:	77 65                	ja     80328c <__udivdi3+0x8c>
  803227:	89 fd                	mov    %edi,%ebp
  803229:	85 ff                	test   %edi,%edi
  80322b:	75 0b                	jne    803238 <__udivdi3+0x38>
  80322d:	b8 01 00 00 00       	mov    $0x1,%eax
  803232:	31 d2                	xor    %edx,%edx
  803234:	f7 f7                	div    %edi
  803236:	89 c5                	mov    %eax,%ebp
  803238:	31 d2                	xor    %edx,%edx
  80323a:	89 c8                	mov    %ecx,%eax
  80323c:	f7 f5                	div    %ebp
  80323e:	89 c1                	mov    %eax,%ecx
  803240:	89 d8                	mov    %ebx,%eax
  803242:	f7 f5                	div    %ebp
  803244:	89 cf                	mov    %ecx,%edi
  803246:	89 fa                	mov    %edi,%edx
  803248:	83 c4 1c             	add    $0x1c,%esp
  80324b:	5b                   	pop    %ebx
  80324c:	5e                   	pop    %esi
  80324d:	5f                   	pop    %edi
  80324e:	5d                   	pop    %ebp
  80324f:	c3                   	ret    
  803250:	39 ce                	cmp    %ecx,%esi
  803252:	77 28                	ja     80327c <__udivdi3+0x7c>
  803254:	0f bd fe             	bsr    %esi,%edi
  803257:	83 f7 1f             	xor    $0x1f,%edi
  80325a:	75 40                	jne    80329c <__udivdi3+0x9c>
  80325c:	39 ce                	cmp    %ecx,%esi
  80325e:	72 0a                	jb     80326a <__udivdi3+0x6a>
  803260:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803264:	0f 87 9e 00 00 00    	ja     803308 <__udivdi3+0x108>
  80326a:	b8 01 00 00 00       	mov    $0x1,%eax
  80326f:	89 fa                	mov    %edi,%edx
  803271:	83 c4 1c             	add    $0x1c,%esp
  803274:	5b                   	pop    %ebx
  803275:	5e                   	pop    %esi
  803276:	5f                   	pop    %edi
  803277:	5d                   	pop    %ebp
  803278:	c3                   	ret    
  803279:	8d 76 00             	lea    0x0(%esi),%esi
  80327c:	31 ff                	xor    %edi,%edi
  80327e:	31 c0                	xor    %eax,%eax
  803280:	89 fa                	mov    %edi,%edx
  803282:	83 c4 1c             	add    $0x1c,%esp
  803285:	5b                   	pop    %ebx
  803286:	5e                   	pop    %esi
  803287:	5f                   	pop    %edi
  803288:	5d                   	pop    %ebp
  803289:	c3                   	ret    
  80328a:	66 90                	xchg   %ax,%ax
  80328c:	89 d8                	mov    %ebx,%eax
  80328e:	f7 f7                	div    %edi
  803290:	31 ff                	xor    %edi,%edi
  803292:	89 fa                	mov    %edi,%edx
  803294:	83 c4 1c             	add    $0x1c,%esp
  803297:	5b                   	pop    %ebx
  803298:	5e                   	pop    %esi
  803299:	5f                   	pop    %edi
  80329a:	5d                   	pop    %ebp
  80329b:	c3                   	ret    
  80329c:	bd 20 00 00 00       	mov    $0x20,%ebp
  8032a1:	89 eb                	mov    %ebp,%ebx
  8032a3:	29 fb                	sub    %edi,%ebx
  8032a5:	89 f9                	mov    %edi,%ecx
  8032a7:	d3 e6                	shl    %cl,%esi
  8032a9:	89 c5                	mov    %eax,%ebp
  8032ab:	88 d9                	mov    %bl,%cl
  8032ad:	d3 ed                	shr    %cl,%ebp
  8032af:	89 e9                	mov    %ebp,%ecx
  8032b1:	09 f1                	or     %esi,%ecx
  8032b3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8032b7:	89 f9                	mov    %edi,%ecx
  8032b9:	d3 e0                	shl    %cl,%eax
  8032bb:	89 c5                	mov    %eax,%ebp
  8032bd:	89 d6                	mov    %edx,%esi
  8032bf:	88 d9                	mov    %bl,%cl
  8032c1:	d3 ee                	shr    %cl,%esi
  8032c3:	89 f9                	mov    %edi,%ecx
  8032c5:	d3 e2                	shl    %cl,%edx
  8032c7:	8b 44 24 08          	mov    0x8(%esp),%eax
  8032cb:	88 d9                	mov    %bl,%cl
  8032cd:	d3 e8                	shr    %cl,%eax
  8032cf:	09 c2                	or     %eax,%edx
  8032d1:	89 d0                	mov    %edx,%eax
  8032d3:	89 f2                	mov    %esi,%edx
  8032d5:	f7 74 24 0c          	divl   0xc(%esp)
  8032d9:	89 d6                	mov    %edx,%esi
  8032db:	89 c3                	mov    %eax,%ebx
  8032dd:	f7 e5                	mul    %ebp
  8032df:	39 d6                	cmp    %edx,%esi
  8032e1:	72 19                	jb     8032fc <__udivdi3+0xfc>
  8032e3:	74 0b                	je     8032f0 <__udivdi3+0xf0>
  8032e5:	89 d8                	mov    %ebx,%eax
  8032e7:	31 ff                	xor    %edi,%edi
  8032e9:	e9 58 ff ff ff       	jmp    803246 <__udivdi3+0x46>
  8032ee:	66 90                	xchg   %ax,%ax
  8032f0:	8b 54 24 08          	mov    0x8(%esp),%edx
  8032f4:	89 f9                	mov    %edi,%ecx
  8032f6:	d3 e2                	shl    %cl,%edx
  8032f8:	39 c2                	cmp    %eax,%edx
  8032fa:	73 e9                	jae    8032e5 <__udivdi3+0xe5>
  8032fc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8032ff:	31 ff                	xor    %edi,%edi
  803301:	e9 40 ff ff ff       	jmp    803246 <__udivdi3+0x46>
  803306:	66 90                	xchg   %ax,%ax
  803308:	31 c0                	xor    %eax,%eax
  80330a:	e9 37 ff ff ff       	jmp    803246 <__udivdi3+0x46>
  80330f:	90                   	nop

00803310 <__umoddi3>:
  803310:	55                   	push   %ebp
  803311:	57                   	push   %edi
  803312:	56                   	push   %esi
  803313:	53                   	push   %ebx
  803314:	83 ec 1c             	sub    $0x1c,%esp
  803317:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80331b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80331f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803323:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803327:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80332b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80332f:	89 f3                	mov    %esi,%ebx
  803331:	89 fa                	mov    %edi,%edx
  803333:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803337:	89 34 24             	mov    %esi,(%esp)
  80333a:	85 c0                	test   %eax,%eax
  80333c:	75 1a                	jne    803358 <__umoddi3+0x48>
  80333e:	39 f7                	cmp    %esi,%edi
  803340:	0f 86 a2 00 00 00    	jbe    8033e8 <__umoddi3+0xd8>
  803346:	89 c8                	mov    %ecx,%eax
  803348:	89 f2                	mov    %esi,%edx
  80334a:	f7 f7                	div    %edi
  80334c:	89 d0                	mov    %edx,%eax
  80334e:	31 d2                	xor    %edx,%edx
  803350:	83 c4 1c             	add    $0x1c,%esp
  803353:	5b                   	pop    %ebx
  803354:	5e                   	pop    %esi
  803355:	5f                   	pop    %edi
  803356:	5d                   	pop    %ebp
  803357:	c3                   	ret    
  803358:	39 f0                	cmp    %esi,%eax
  80335a:	0f 87 ac 00 00 00    	ja     80340c <__umoddi3+0xfc>
  803360:	0f bd e8             	bsr    %eax,%ebp
  803363:	83 f5 1f             	xor    $0x1f,%ebp
  803366:	0f 84 ac 00 00 00    	je     803418 <__umoddi3+0x108>
  80336c:	bf 20 00 00 00       	mov    $0x20,%edi
  803371:	29 ef                	sub    %ebp,%edi
  803373:	89 fe                	mov    %edi,%esi
  803375:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803379:	89 e9                	mov    %ebp,%ecx
  80337b:	d3 e0                	shl    %cl,%eax
  80337d:	89 d7                	mov    %edx,%edi
  80337f:	89 f1                	mov    %esi,%ecx
  803381:	d3 ef                	shr    %cl,%edi
  803383:	09 c7                	or     %eax,%edi
  803385:	89 e9                	mov    %ebp,%ecx
  803387:	d3 e2                	shl    %cl,%edx
  803389:	89 14 24             	mov    %edx,(%esp)
  80338c:	89 d8                	mov    %ebx,%eax
  80338e:	d3 e0                	shl    %cl,%eax
  803390:	89 c2                	mov    %eax,%edx
  803392:	8b 44 24 08          	mov    0x8(%esp),%eax
  803396:	d3 e0                	shl    %cl,%eax
  803398:	89 44 24 04          	mov    %eax,0x4(%esp)
  80339c:	8b 44 24 08          	mov    0x8(%esp),%eax
  8033a0:	89 f1                	mov    %esi,%ecx
  8033a2:	d3 e8                	shr    %cl,%eax
  8033a4:	09 d0                	or     %edx,%eax
  8033a6:	d3 eb                	shr    %cl,%ebx
  8033a8:	89 da                	mov    %ebx,%edx
  8033aa:	f7 f7                	div    %edi
  8033ac:	89 d3                	mov    %edx,%ebx
  8033ae:	f7 24 24             	mull   (%esp)
  8033b1:	89 c6                	mov    %eax,%esi
  8033b3:	89 d1                	mov    %edx,%ecx
  8033b5:	39 d3                	cmp    %edx,%ebx
  8033b7:	0f 82 87 00 00 00    	jb     803444 <__umoddi3+0x134>
  8033bd:	0f 84 91 00 00 00    	je     803454 <__umoddi3+0x144>
  8033c3:	8b 54 24 04          	mov    0x4(%esp),%edx
  8033c7:	29 f2                	sub    %esi,%edx
  8033c9:	19 cb                	sbb    %ecx,%ebx
  8033cb:	89 d8                	mov    %ebx,%eax
  8033cd:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8033d1:	d3 e0                	shl    %cl,%eax
  8033d3:	89 e9                	mov    %ebp,%ecx
  8033d5:	d3 ea                	shr    %cl,%edx
  8033d7:	09 d0                	or     %edx,%eax
  8033d9:	89 e9                	mov    %ebp,%ecx
  8033db:	d3 eb                	shr    %cl,%ebx
  8033dd:	89 da                	mov    %ebx,%edx
  8033df:	83 c4 1c             	add    $0x1c,%esp
  8033e2:	5b                   	pop    %ebx
  8033e3:	5e                   	pop    %esi
  8033e4:	5f                   	pop    %edi
  8033e5:	5d                   	pop    %ebp
  8033e6:	c3                   	ret    
  8033e7:	90                   	nop
  8033e8:	89 fd                	mov    %edi,%ebp
  8033ea:	85 ff                	test   %edi,%edi
  8033ec:	75 0b                	jne    8033f9 <__umoddi3+0xe9>
  8033ee:	b8 01 00 00 00       	mov    $0x1,%eax
  8033f3:	31 d2                	xor    %edx,%edx
  8033f5:	f7 f7                	div    %edi
  8033f7:	89 c5                	mov    %eax,%ebp
  8033f9:	89 f0                	mov    %esi,%eax
  8033fb:	31 d2                	xor    %edx,%edx
  8033fd:	f7 f5                	div    %ebp
  8033ff:	89 c8                	mov    %ecx,%eax
  803401:	f7 f5                	div    %ebp
  803403:	89 d0                	mov    %edx,%eax
  803405:	e9 44 ff ff ff       	jmp    80334e <__umoddi3+0x3e>
  80340a:	66 90                	xchg   %ax,%ax
  80340c:	89 c8                	mov    %ecx,%eax
  80340e:	89 f2                	mov    %esi,%edx
  803410:	83 c4 1c             	add    $0x1c,%esp
  803413:	5b                   	pop    %ebx
  803414:	5e                   	pop    %esi
  803415:	5f                   	pop    %edi
  803416:	5d                   	pop    %ebp
  803417:	c3                   	ret    
  803418:	3b 04 24             	cmp    (%esp),%eax
  80341b:	72 06                	jb     803423 <__umoddi3+0x113>
  80341d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803421:	77 0f                	ja     803432 <__umoddi3+0x122>
  803423:	89 f2                	mov    %esi,%edx
  803425:	29 f9                	sub    %edi,%ecx
  803427:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80342b:	89 14 24             	mov    %edx,(%esp)
  80342e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803432:	8b 44 24 04          	mov    0x4(%esp),%eax
  803436:	8b 14 24             	mov    (%esp),%edx
  803439:	83 c4 1c             	add    $0x1c,%esp
  80343c:	5b                   	pop    %ebx
  80343d:	5e                   	pop    %esi
  80343e:	5f                   	pop    %edi
  80343f:	5d                   	pop    %ebp
  803440:	c3                   	ret    
  803441:	8d 76 00             	lea    0x0(%esi),%esi
  803444:	2b 04 24             	sub    (%esp),%eax
  803447:	19 fa                	sbb    %edi,%edx
  803449:	89 d1                	mov    %edx,%ecx
  80344b:	89 c6                	mov    %eax,%esi
  80344d:	e9 71 ff ff ff       	jmp    8033c3 <__umoddi3+0xb3>
  803452:	66 90                	xchg   %ax,%ax
  803454:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803458:	72 ea                	jb     803444 <__umoddi3+0x134>
  80345a:	89 d9                	mov    %ebx,%ecx
  80345c:	e9 62 ff ff ff       	jmp    8033c3 <__umoddi3+0xb3>
