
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
  800041:	e8 01 26 00 00       	call   802647 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 60 35 80 00       	push   $0x803560
  80004e:	e8 bf 0c 00 00       	call   800d12 <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 62 35 80 00       	push   $0x803562
  80005e:	e8 af 0c 00 00       	call   800d12 <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 78 35 80 00       	push   $0x803578
  80006e:	e8 9f 0c 00 00       	call   800d12 <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 62 35 80 00       	push   $0x803562
  80007e:	e8 8f 0c 00 00       	call   800d12 <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 60 35 80 00       	push   $0x803560
  80008e:	e8 7f 0c 00 00       	call   800d12 <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 90 35 80 00       	push   $0x803590
  8000a5:	e8 41 13 00 00       	call   8013eb <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			cprintf("Chose the initialization method:\n") ;
  8000ad:	83 ec 0c             	sub    $0xc,%esp
  8000b0:	68 b0 35 80 00       	push   $0x8035b0
  8000b5:	e8 58 0c 00 00       	call   800d12 <cprintf>
  8000ba:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000bd:	83 ec 0c             	sub    $0xc,%esp
  8000c0:	68 d2 35 80 00       	push   $0x8035d2
  8000c5:	e8 48 0c 00 00       	call   800d12 <cprintf>
  8000ca:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000cd:	83 ec 0c             	sub    $0xc,%esp
  8000d0:	68 e0 35 80 00       	push   $0x8035e0
  8000d5:	e8 38 0c 00 00       	call   800d12 <cprintf>
  8000da:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000dd:	83 ec 0c             	sub    $0xc,%esp
  8000e0:	68 ef 35 80 00       	push   $0x8035ef
  8000e5:	e8 28 0c 00 00       	call   800d12 <cprintf>
  8000ea:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  8000ed:	83 ec 0c             	sub    $0xc,%esp
  8000f0:	68 ff 35 80 00       	push   $0x8035ff
  8000f5:	e8 18 0c 00 00       	call   800d12 <cprintf>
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
  800134:	e8 28 25 00 00       	call   802661 <sys_unlock_cons>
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
  80016d:	e8 90 18 00 00       	call   801a02 <strtol>
  800172:	83 c4 10             	add    $0x10,%esp
  800175:	89 45 f0             	mov    %eax,-0x10(%ebp)
		Elements = malloc(sizeof(int) * NumOfElements) ;
  800178:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80017b:	c1 e0 02             	shl    $0x2,%eax
  80017e:	83 ec 0c             	sub    $0xc,%esp
  800181:	50                   	push   %eax
  800182:	e8 85 1e 00 00       	call   80200c <malloc>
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
  800200:	68 08 36 80 00       	push   $0x803608
  800205:	e8 7a 0b 00 00       	call   800d84 <atomic_cprintf>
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
  80022a:	68 3c 36 80 00       	push   $0x80363c
  80022f:	6a 4e                	push   $0x4e
  800231:	68 5e 36 80 00       	push   $0x80365e
  800236:	e8 09 08 00 00       	call   800a44 <_panic>
		else
		{
			//sys_lock_cons();
			sys_lock_cons();
  80023b:	e8 07 24 00 00       	call   802647 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800240:	83 ec 0c             	sub    $0xc,%esp
  800243:	68 7c 36 80 00       	push   $0x80367c
  800248:	e8 c5 0a 00 00       	call   800d12 <cprintf>
  80024d:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800250:	83 ec 0c             	sub    $0xc,%esp
  800253:	68 b0 36 80 00       	push   $0x8036b0
  800258:	e8 b5 0a 00 00       	call   800d12 <cprintf>
  80025d:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800260:	83 ec 0c             	sub    $0xc,%esp
  800263:	68 e4 36 80 00       	push   $0x8036e4
  800268:	e8 a5 0a 00 00       	call   800d12 <cprintf>
  80026d:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800270:	e8 ec 23 00 00       	call   802661 <sys_unlock_cons>
			//sys_unlock_cons();
		}

		free(Elements) ;
  800275:	83 ec 0c             	sub    $0xc,%esp
  800278:	ff 75 ec             	pushl  -0x14(%ebp)
  80027b:	e8 d2 1f 00 00       	call   802252 <free>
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
  8002a9:	e8 99 23 00 00       	call   802647 <sys_lock_cons>
		{
			cprintf_colored(TEXT_light_green, "tic = %u - %u\n", tic.hi, tic.low);
  8002ae:	8b 95 e0 fe ff ff    	mov    -0x120(%ebp),%edx
  8002b4:	8b 85 e4 fe ff ff    	mov    -0x11c(%ebp),%eax
  8002ba:	52                   	push   %edx
  8002bb:	50                   	push   %eax
  8002bc:	68 16 37 80 00       	push   $0x803716
  8002c1:	6a 0a                	push   $0xa
  8002c3:	e8 77 0a 00 00       	call   800d3f <cprintf_colored>
  8002c8:	83 c4 10             	add    $0x10,%esp
			cprintf_colored(TEXT_light_red, "toc = %u - %u\n", toc.hi, toc.low);
  8002cb:	8b 95 d8 fe ff ff    	mov    -0x128(%ebp),%edx
  8002d1:	8b 85 dc fe ff ff    	mov    -0x124(%ebp),%eax
  8002d7:	52                   	push   %edx
  8002d8:	50                   	push   %eax
  8002d9:	68 25 37 80 00       	push   $0x803725
  8002de:	6a 0c                	push   $0xc
  8002e0:	e8 5a 0a 00 00       	call   800d3f <cprintf_colored>
  8002e5:	83 c4 10             	add    $0x10,%esp
			Chose = 0 ;
  8002e8:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  8002ec:	eb 42                	jmp    800330 <_main+0x2f8>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  8002ee:	83 ec 0c             	sub    $0xc,%esp
  8002f1:	68 34 37 80 00       	push   $0x803734
  8002f6:	e8 17 0a 00 00       	call   800d12 <cprintf>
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
  80033c:	e8 20 23 00 00       	call   802661 <sys_unlock_cons>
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
  8004d0:	68 60 35 80 00       	push   $0x803560
  8004d5:	e8 38 08 00 00       	call   800d12 <cprintf>
  8004da:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  8004dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004e0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ea:	01 d0                	add    %edx,%eax
  8004ec:	8b 00                	mov    (%eax),%eax
  8004ee:	83 ec 08             	sub    $0x8,%esp
  8004f1:	50                   	push   %eax
  8004f2:	68 52 37 80 00       	push   $0x803752
  8004f7:	e8 16 08 00 00       	call   800d12 <cprintf>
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
  800520:	68 57 37 80 00       	push   $0x803757
  800525:	e8 e8 07 00 00       	call   800d12 <cprintf>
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
  8005c6:	e8 41 1a 00 00       	call   80200c <malloc>
  8005cb:	83 c4 10             	add    $0x10,%esp
  8005ce:	89 45 d8             	mov    %eax,-0x28(%ebp)

	//cprintf("allocate RIGHT\n");
	int* Right = malloc(sizeof(int) * rightCapacity);
  8005d1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005d4:	c1 e0 02             	shl    $0x2,%eax
  8005d7:	83 ec 0c             	sub    $0xc,%esp
  8005da:	50                   	push   %eax
  8005db:	e8 2c 1a 00 00       	call   80200c <malloc>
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
  800788:	e8 c5 1a 00 00       	call   802252 <free>
  80078d:	83 c4 10             	add    $0x10,%esp
	//cprintf("free RIGHT\n");
	free(Right);
  800790:	83 ec 0c             	sub    $0xc,%esp
  800793:	ff 75 d4             	pushl  -0x2c(%ebp)
  800796:	e8 b7 1a 00 00       	call   802252 <free>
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
  8007b5:	e8 d5 1f 00 00       	call   80278f <sys_cputc>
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
  8007c6:	e8 63 1e 00 00       	call   80262e <sys_cgetc>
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
  8007ef:	e8 cb 20 00 00       	call   8028bf <sys_getenvindex>
  8007f4:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8007f7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8007fa:	89 d0                	mov    %edx,%eax
  8007fc:	c1 e0 03             	shl    $0x3,%eax
  8007ff:	01 d0                	add    %edx,%eax
  800801:	c1 e0 07             	shl    $0x7,%eax
  800804:	01 d0                	add    %edx,%eax
  800806:	c1 e0 02             	shl    $0x2,%eax
  800809:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80080e:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800813:	a1 24 40 80 00       	mov    0x804024,%eax
  800818:	8a 40 18             	mov    0x18(%eax),%al
  80081b:	84 c0                	test   %al,%al
  80081d:	74 0d                	je     80082c <libmain+0x49>
		binaryname = myEnv->prog_name;
  80081f:	a1 24 40 80 00       	mov    0x804024,%eax
  800824:	83 c0 18             	add    $0x18,%eax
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
  800854:	0f 84 b8 01 00 00    	je     800a12 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80085a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800860:	bb 98 38 80 00       	mov    $0x803898,%ebx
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
  800898:	e8 22 22 00 00       	call   802abf <sys_utilities>
  80089d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8008a0:	e8 a2 1d 00 00       	call   802647 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8008a5:	83 ec 0c             	sub    $0xc,%esp
  8008a8:	68 74 37 80 00       	push   $0x803774
  8008ad:	e8 60 04 00 00       	call   800d12 <cprintf>
  8008b2:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8008b5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8008b8:	85 c0                	test   %eax,%eax
  8008ba:	74 58                	je     800914 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8008bc:	e8 1c 22 00 00       	call   802add <sys_get_optimal_num_faults>
  8008c1:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8008c4:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8008ca:	bb fc 38 80 00       	mov    $0x8038fc,%ebx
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
  8008f7:	e8 c3 21 00 00       	call   802abf <sys_utilities>
  8008fc:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8008ff:	83 ec 08             	sub    $0x8,%esp
  800902:	ff 75 dc             	pushl  -0x24(%ebp)
  800905:	68 9c 37 80 00       	push   $0x80379c
  80090a:	e8 03 04 00 00       	call   800d12 <cprintf>
  80090f:	83 c4 10             	add    $0x10,%esp
  800912:	eb 59                	jmp    80096d <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800914:	a1 24 40 80 00       	mov    0x804024,%eax
  800919:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80091f:	a1 24 40 80 00       	mov    0x804024,%eax
  800924:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80092a:	83 ec 04             	sub    $0x4,%esp
  80092d:	52                   	push   %edx
  80092e:	50                   	push   %eax
  80092f:	68 c0 37 80 00       	push   $0x8037c0
  800934:	e8 d9 03 00 00       	call   800d12 <cprintf>
  800939:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80093c:	a1 24 40 80 00       	mov    0x804024,%eax
  800941:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800947:	a1 24 40 80 00       	mov    0x804024,%eax
  80094c:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800952:	a1 24 40 80 00       	mov    0x804024,%eax
  800957:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80095d:	51                   	push   %ecx
  80095e:	52                   	push   %edx
  80095f:	50                   	push   %eax
  800960:	68 e8 37 80 00       	push   $0x8037e8
  800965:	e8 a8 03 00 00       	call   800d12 <cprintf>
  80096a:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80096d:	a1 24 40 80 00       	mov    0x804024,%eax
  800972:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800978:	83 ec 08             	sub    $0x8,%esp
  80097b:	50                   	push   %eax
  80097c:	68 40 38 80 00       	push   $0x803840
  800981:	e8 8c 03 00 00       	call   800d12 <cprintf>
  800986:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800989:	83 ec 0c             	sub    $0xc,%esp
  80098c:	68 54 38 80 00       	push   $0x803854
  800991:	e8 7c 03 00 00       	call   800d12 <cprintf>
  800996:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800999:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8009a0:	eb 29                	jmp    8009cb <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8009a2:	a1 24 40 80 00       	mov    0x804024,%eax
  8009a7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8009aa:	81 c2 74 04 00 00    	add    $0x474,%edx
  8009b0:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8009b4:	83 ec 04             	sub    $0x4,%esp
  8009b7:	50                   	push   %eax
  8009b8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009bb:	68 6b 38 80 00       	push   $0x80386b
  8009c0:	e8 4d 03 00 00       	call   800d12 <cprintf>
  8009c5:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8009c8:	ff 45 e4             	incl   -0x1c(%ebp)
  8009cb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009cf:	7e d1                	jle    8009a2 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8009d1:	83 ec 0c             	sub    $0xc,%esp
  8009d4:	68 7a 38 80 00       	push   $0x80387a
  8009d9:	e8 34 03 00 00       	call   800d12 <cprintf>
  8009de:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8009e1:	a1 24 40 80 00       	mov    0x804024,%eax
  8009e6:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8009ec:	83 ec 08             	sub    $0x8,%esp
  8009ef:	50                   	push   %eax
  8009f0:	68 7e 38 80 00       	push   $0x80387e
  8009f5:	e8 18 03 00 00       	call   800d12 <cprintf>
  8009fa:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8009fd:	83 ec 0c             	sub    $0xc,%esp
  800a00:	68 74 37 80 00       	push   $0x803774
  800a05:	e8 08 03 00 00       	call   800d12 <cprintf>
  800a0a:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800a0d:	e8 4f 1c 00 00       	call   802661 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800a12:	e8 1f 00 00 00       	call   800a36 <exit>
}
  800a17:	90                   	nop
  800a18:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800a1b:	5b                   	pop    %ebx
  800a1c:	5e                   	pop    %esi
  800a1d:	5f                   	pop    %edi
  800a1e:	5d                   	pop    %ebp
  800a1f:	c3                   	ret    

00800a20 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800a20:	55                   	push   %ebp
  800a21:	89 e5                	mov    %esp,%ebp
  800a23:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800a26:	83 ec 0c             	sub    $0xc,%esp
  800a29:	6a 00                	push   $0x0
  800a2b:	e8 5b 1e 00 00       	call   80288b <sys_destroy_env>
  800a30:	83 c4 10             	add    $0x10,%esp
}
  800a33:	90                   	nop
  800a34:	c9                   	leave  
  800a35:	c3                   	ret    

00800a36 <exit>:

void
exit(void)
{
  800a36:	55                   	push   %ebp
  800a37:	89 e5                	mov    %esp,%ebp
  800a39:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800a3c:	e8 b0 1e 00 00       	call   8028f1 <sys_exit_env>
}
  800a41:	90                   	nop
  800a42:	c9                   	leave  
  800a43:	c3                   	ret    

00800a44 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800a44:	55                   	push   %ebp
  800a45:	89 e5                	mov    %esp,%ebp
  800a47:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800a4a:	8d 45 10             	lea    0x10(%ebp),%eax
  800a4d:	83 c0 04             	add    $0x4,%eax
  800a50:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800a53:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800a58:	85 c0                	test   %eax,%eax
  800a5a:	74 16                	je     800a72 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800a5c:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800a61:	83 ec 08             	sub    $0x8,%esp
  800a64:	50                   	push   %eax
  800a65:	68 60 39 80 00       	push   $0x803960
  800a6a:	e8 a3 02 00 00       	call   800d12 <cprintf>
  800a6f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a72:	a1 04 40 80 00       	mov    0x804004,%eax
  800a77:	83 ec 0c             	sub    $0xc,%esp
  800a7a:	ff 75 0c             	pushl  0xc(%ebp)
  800a7d:	ff 75 08             	pushl  0x8(%ebp)
  800a80:	50                   	push   %eax
  800a81:	68 68 39 80 00       	push   $0x803968
  800a86:	6a 74                	push   $0x74
  800a88:	e8 b2 02 00 00       	call   800d3f <cprintf_colored>
  800a8d:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a90:	8b 45 10             	mov    0x10(%ebp),%eax
  800a93:	83 ec 08             	sub    $0x8,%esp
  800a96:	ff 75 f4             	pushl  -0xc(%ebp)
  800a99:	50                   	push   %eax
  800a9a:	e8 04 02 00 00       	call   800ca3 <vcprintf>
  800a9f:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800aa2:	83 ec 08             	sub    $0x8,%esp
  800aa5:	6a 00                	push   $0x0
  800aa7:	68 90 39 80 00       	push   $0x803990
  800aac:	e8 f2 01 00 00       	call   800ca3 <vcprintf>
  800ab1:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800ab4:	e8 7d ff ff ff       	call   800a36 <exit>

	// should not return here
	while (1) ;
  800ab9:	eb fe                	jmp    800ab9 <_panic+0x75>

00800abb <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800abb:	55                   	push   %ebp
  800abc:	89 e5                	mov    %esp,%ebp
  800abe:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800ac1:	a1 24 40 80 00       	mov    0x804024,%eax
  800ac6:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800acc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800acf:	39 c2                	cmp    %eax,%edx
  800ad1:	74 14                	je     800ae7 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800ad3:	83 ec 04             	sub    $0x4,%esp
  800ad6:	68 94 39 80 00       	push   $0x803994
  800adb:	6a 26                	push   $0x26
  800add:	68 e0 39 80 00       	push   $0x8039e0
  800ae2:	e8 5d ff ff ff       	call   800a44 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800ae7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800aee:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800af5:	e9 c5 00 00 00       	jmp    800bbf <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800afa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800afd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800b04:	8b 45 08             	mov    0x8(%ebp),%eax
  800b07:	01 d0                	add    %edx,%eax
  800b09:	8b 00                	mov    (%eax),%eax
  800b0b:	85 c0                	test   %eax,%eax
  800b0d:	75 08                	jne    800b17 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800b0f:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800b12:	e9 a5 00 00 00       	jmp    800bbc <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800b17:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b1e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800b25:	eb 69                	jmp    800b90 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800b27:	a1 24 40 80 00       	mov    0x804024,%eax
  800b2c:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b32:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800b35:	89 d0                	mov    %edx,%eax
  800b37:	01 c0                	add    %eax,%eax
  800b39:	01 d0                	add    %edx,%eax
  800b3b:	c1 e0 03             	shl    $0x3,%eax
  800b3e:	01 c8                	add    %ecx,%eax
  800b40:	8a 40 04             	mov    0x4(%eax),%al
  800b43:	84 c0                	test   %al,%al
  800b45:	75 46                	jne    800b8d <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b47:	a1 24 40 80 00       	mov    0x804024,%eax
  800b4c:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b52:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800b55:	89 d0                	mov    %edx,%eax
  800b57:	01 c0                	add    %eax,%eax
  800b59:	01 d0                	add    %edx,%eax
  800b5b:	c1 e0 03             	shl    $0x3,%eax
  800b5e:	01 c8                	add    %ecx,%eax
  800b60:	8b 00                	mov    (%eax),%eax
  800b62:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800b65:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800b68:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800b6d:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800b6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b72:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800b79:	8b 45 08             	mov    0x8(%ebp),%eax
  800b7c:	01 c8                	add    %ecx,%eax
  800b7e:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b80:	39 c2                	cmp    %eax,%edx
  800b82:	75 09                	jne    800b8d <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800b84:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b8b:	eb 15                	jmp    800ba2 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b8d:	ff 45 e8             	incl   -0x18(%ebp)
  800b90:	a1 24 40 80 00       	mov    0x804024,%eax
  800b95:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b9b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b9e:	39 c2                	cmp    %eax,%edx
  800ba0:	77 85                	ja     800b27 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800ba2:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800ba6:	75 14                	jne    800bbc <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800ba8:	83 ec 04             	sub    $0x4,%esp
  800bab:	68 ec 39 80 00       	push   $0x8039ec
  800bb0:	6a 3a                	push   $0x3a
  800bb2:	68 e0 39 80 00       	push   $0x8039e0
  800bb7:	e8 88 fe ff ff       	call   800a44 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800bbc:	ff 45 f0             	incl   -0x10(%ebp)
  800bbf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800bc2:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800bc5:	0f 8c 2f ff ff ff    	jl     800afa <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800bcb:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800bd2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800bd9:	eb 26                	jmp    800c01 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800bdb:	a1 24 40 80 00       	mov    0x804024,%eax
  800be0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800be6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800be9:	89 d0                	mov    %edx,%eax
  800beb:	01 c0                	add    %eax,%eax
  800bed:	01 d0                	add    %edx,%eax
  800bef:	c1 e0 03             	shl    $0x3,%eax
  800bf2:	01 c8                	add    %ecx,%eax
  800bf4:	8a 40 04             	mov    0x4(%eax),%al
  800bf7:	3c 01                	cmp    $0x1,%al
  800bf9:	75 03                	jne    800bfe <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800bfb:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800bfe:	ff 45 e0             	incl   -0x20(%ebp)
  800c01:	a1 24 40 80 00       	mov    0x804024,%eax
  800c06:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800c0c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800c0f:	39 c2                	cmp    %eax,%edx
  800c11:	77 c8                	ja     800bdb <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800c13:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800c16:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800c19:	74 14                	je     800c2f <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800c1b:	83 ec 04             	sub    $0x4,%esp
  800c1e:	68 40 3a 80 00       	push   $0x803a40
  800c23:	6a 44                	push   $0x44
  800c25:	68 e0 39 80 00       	push   $0x8039e0
  800c2a:	e8 15 fe ff ff       	call   800a44 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800c2f:	90                   	nop
  800c30:	c9                   	leave  
  800c31:	c3                   	ret    

00800c32 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800c32:	55                   	push   %ebp
  800c33:	89 e5                	mov    %esp,%ebp
  800c35:	53                   	push   %ebx
  800c36:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800c39:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3c:	8b 00                	mov    (%eax),%eax
  800c3e:	8d 48 01             	lea    0x1(%eax),%ecx
  800c41:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c44:	89 0a                	mov    %ecx,(%edx)
  800c46:	8b 55 08             	mov    0x8(%ebp),%edx
  800c49:	88 d1                	mov    %dl,%cl
  800c4b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c4e:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800c52:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c55:	8b 00                	mov    (%eax),%eax
  800c57:	3d ff 00 00 00       	cmp    $0xff,%eax
  800c5c:	75 30                	jne    800c8e <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800c5e:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800c64:	a0 40 40 80 00       	mov    0x804040,%al
  800c69:	0f b6 c0             	movzbl %al,%eax
  800c6c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c6f:	8b 09                	mov    (%ecx),%ecx
  800c71:	89 cb                	mov    %ecx,%ebx
  800c73:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c76:	83 c1 08             	add    $0x8,%ecx
  800c79:	52                   	push   %edx
  800c7a:	50                   	push   %eax
  800c7b:	53                   	push   %ebx
  800c7c:	51                   	push   %ecx
  800c7d:	e8 81 19 00 00       	call   802603 <sys_cputs>
  800c82:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800c85:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c88:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c8e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c91:	8b 40 04             	mov    0x4(%eax),%eax
  800c94:	8d 50 01             	lea    0x1(%eax),%edx
  800c97:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c9a:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c9d:	90                   	nop
  800c9e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ca1:	c9                   	leave  
  800ca2:	c3                   	ret    

00800ca3 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800ca3:	55                   	push   %ebp
  800ca4:	89 e5                	mov    %esp,%ebp
  800ca6:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800cac:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800cb3:	00 00 00 
	b.cnt = 0;
  800cb6:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800cbd:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800cc0:	ff 75 0c             	pushl  0xc(%ebp)
  800cc3:	ff 75 08             	pushl  0x8(%ebp)
  800cc6:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800ccc:	50                   	push   %eax
  800ccd:	68 32 0c 80 00       	push   $0x800c32
  800cd2:	e8 5a 02 00 00       	call   800f31 <vprintfmt>
  800cd7:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800cda:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800ce0:	a0 40 40 80 00       	mov    0x804040,%al
  800ce5:	0f b6 c0             	movzbl %al,%eax
  800ce8:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800cee:	52                   	push   %edx
  800cef:	50                   	push   %eax
  800cf0:	51                   	push   %ecx
  800cf1:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800cf7:	83 c0 08             	add    $0x8,%eax
  800cfa:	50                   	push   %eax
  800cfb:	e8 03 19 00 00       	call   802603 <sys_cputs>
  800d00:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800d03:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800d0a:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800d10:	c9                   	leave  
  800d11:	c3                   	ret    

00800d12 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800d12:	55                   	push   %ebp
  800d13:	89 e5                	mov    %esp,%ebp
  800d15:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d18:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800d1f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d22:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d25:	8b 45 08             	mov    0x8(%ebp),%eax
  800d28:	83 ec 08             	sub    $0x8,%esp
  800d2b:	ff 75 f4             	pushl  -0xc(%ebp)
  800d2e:	50                   	push   %eax
  800d2f:	e8 6f ff ff ff       	call   800ca3 <vcprintf>
  800d34:	83 c4 10             	add    $0x10,%esp
  800d37:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800d3a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d3d:	c9                   	leave  
  800d3e:	c3                   	ret    

00800d3f <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800d3f:	55                   	push   %ebp
  800d40:	89 e5                	mov    %esp,%ebp
  800d42:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d45:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800d4c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d4f:	c1 e0 08             	shl    $0x8,%eax
  800d52:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800d57:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d5a:	83 c0 04             	add    $0x4,%eax
  800d5d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d60:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d63:	83 ec 08             	sub    $0x8,%esp
  800d66:	ff 75 f4             	pushl  -0xc(%ebp)
  800d69:	50                   	push   %eax
  800d6a:	e8 34 ff ff ff       	call   800ca3 <vcprintf>
  800d6f:	83 c4 10             	add    $0x10,%esp
  800d72:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800d75:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800d7c:	07 00 00 

	return cnt;
  800d7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d82:	c9                   	leave  
  800d83:	c3                   	ret    

00800d84 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800d84:	55                   	push   %ebp
  800d85:	89 e5                	mov    %esp,%ebp
  800d87:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800d8a:	e8 b8 18 00 00       	call   802647 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d8f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d92:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d95:	8b 45 08             	mov    0x8(%ebp),%eax
  800d98:	83 ec 08             	sub    $0x8,%esp
  800d9b:	ff 75 f4             	pushl  -0xc(%ebp)
  800d9e:	50                   	push   %eax
  800d9f:	e8 ff fe ff ff       	call   800ca3 <vcprintf>
  800da4:	83 c4 10             	add    $0x10,%esp
  800da7:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800daa:	e8 b2 18 00 00       	call   802661 <sys_unlock_cons>
	return cnt;
  800daf:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800db2:	c9                   	leave  
  800db3:	c3                   	ret    

00800db4 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800db4:	55                   	push   %ebp
  800db5:	89 e5                	mov    %esp,%ebp
  800db7:	53                   	push   %ebx
  800db8:	83 ec 14             	sub    $0x14,%esp
  800dbb:	8b 45 10             	mov    0x10(%ebp),%eax
  800dbe:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800dc1:	8b 45 14             	mov    0x14(%ebp),%eax
  800dc4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800dc7:	8b 45 18             	mov    0x18(%ebp),%eax
  800dca:	ba 00 00 00 00       	mov    $0x0,%edx
  800dcf:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800dd2:	77 55                	ja     800e29 <printnum+0x75>
  800dd4:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800dd7:	72 05                	jb     800dde <printnum+0x2a>
  800dd9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800ddc:	77 4b                	ja     800e29 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800dde:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800de1:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800de4:	8b 45 18             	mov    0x18(%ebp),%eax
  800de7:	ba 00 00 00 00       	mov    $0x0,%edx
  800dec:	52                   	push   %edx
  800ded:	50                   	push   %eax
  800dee:	ff 75 f4             	pushl  -0xc(%ebp)
  800df1:	ff 75 f0             	pushl  -0x10(%ebp)
  800df4:	e8 ff 24 00 00       	call   8032f8 <__udivdi3>
  800df9:	83 c4 10             	add    $0x10,%esp
  800dfc:	83 ec 04             	sub    $0x4,%esp
  800dff:	ff 75 20             	pushl  0x20(%ebp)
  800e02:	53                   	push   %ebx
  800e03:	ff 75 18             	pushl  0x18(%ebp)
  800e06:	52                   	push   %edx
  800e07:	50                   	push   %eax
  800e08:	ff 75 0c             	pushl  0xc(%ebp)
  800e0b:	ff 75 08             	pushl  0x8(%ebp)
  800e0e:	e8 a1 ff ff ff       	call   800db4 <printnum>
  800e13:	83 c4 20             	add    $0x20,%esp
  800e16:	eb 1a                	jmp    800e32 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800e18:	83 ec 08             	sub    $0x8,%esp
  800e1b:	ff 75 0c             	pushl  0xc(%ebp)
  800e1e:	ff 75 20             	pushl  0x20(%ebp)
  800e21:	8b 45 08             	mov    0x8(%ebp),%eax
  800e24:	ff d0                	call   *%eax
  800e26:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800e29:	ff 4d 1c             	decl   0x1c(%ebp)
  800e2c:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800e30:	7f e6                	jg     800e18 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800e32:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800e35:	bb 00 00 00 00       	mov    $0x0,%ebx
  800e3a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e3d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e40:	53                   	push   %ebx
  800e41:	51                   	push   %ecx
  800e42:	52                   	push   %edx
  800e43:	50                   	push   %eax
  800e44:	e8 bf 25 00 00       	call   803408 <__umoddi3>
  800e49:	83 c4 10             	add    $0x10,%esp
  800e4c:	05 b4 3c 80 00       	add    $0x803cb4,%eax
  800e51:	8a 00                	mov    (%eax),%al
  800e53:	0f be c0             	movsbl %al,%eax
  800e56:	83 ec 08             	sub    $0x8,%esp
  800e59:	ff 75 0c             	pushl  0xc(%ebp)
  800e5c:	50                   	push   %eax
  800e5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e60:	ff d0                	call   *%eax
  800e62:	83 c4 10             	add    $0x10,%esp
}
  800e65:	90                   	nop
  800e66:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800e69:	c9                   	leave  
  800e6a:	c3                   	ret    

00800e6b <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800e6b:	55                   	push   %ebp
  800e6c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e6e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e72:	7e 1c                	jle    800e90 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800e74:	8b 45 08             	mov    0x8(%ebp),%eax
  800e77:	8b 00                	mov    (%eax),%eax
  800e79:	8d 50 08             	lea    0x8(%eax),%edx
  800e7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7f:	89 10                	mov    %edx,(%eax)
  800e81:	8b 45 08             	mov    0x8(%ebp),%eax
  800e84:	8b 00                	mov    (%eax),%eax
  800e86:	83 e8 08             	sub    $0x8,%eax
  800e89:	8b 50 04             	mov    0x4(%eax),%edx
  800e8c:	8b 00                	mov    (%eax),%eax
  800e8e:	eb 40                	jmp    800ed0 <getuint+0x65>
	else if (lflag)
  800e90:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e94:	74 1e                	je     800eb4 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e96:	8b 45 08             	mov    0x8(%ebp),%eax
  800e99:	8b 00                	mov    (%eax),%eax
  800e9b:	8d 50 04             	lea    0x4(%eax),%edx
  800e9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea1:	89 10                	mov    %edx,(%eax)
  800ea3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea6:	8b 00                	mov    (%eax),%eax
  800ea8:	83 e8 04             	sub    $0x4,%eax
  800eab:	8b 00                	mov    (%eax),%eax
  800ead:	ba 00 00 00 00       	mov    $0x0,%edx
  800eb2:	eb 1c                	jmp    800ed0 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800eb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb7:	8b 00                	mov    (%eax),%eax
  800eb9:	8d 50 04             	lea    0x4(%eax),%edx
  800ebc:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebf:	89 10                	mov    %edx,(%eax)
  800ec1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec4:	8b 00                	mov    (%eax),%eax
  800ec6:	83 e8 04             	sub    $0x4,%eax
  800ec9:	8b 00                	mov    (%eax),%eax
  800ecb:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800ed0:	5d                   	pop    %ebp
  800ed1:	c3                   	ret    

00800ed2 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800ed2:	55                   	push   %ebp
  800ed3:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ed5:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ed9:	7e 1c                	jle    800ef7 <getint+0x25>
		return va_arg(*ap, long long);
  800edb:	8b 45 08             	mov    0x8(%ebp),%eax
  800ede:	8b 00                	mov    (%eax),%eax
  800ee0:	8d 50 08             	lea    0x8(%eax),%edx
  800ee3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee6:	89 10                	mov    %edx,(%eax)
  800ee8:	8b 45 08             	mov    0x8(%ebp),%eax
  800eeb:	8b 00                	mov    (%eax),%eax
  800eed:	83 e8 08             	sub    $0x8,%eax
  800ef0:	8b 50 04             	mov    0x4(%eax),%edx
  800ef3:	8b 00                	mov    (%eax),%eax
  800ef5:	eb 38                	jmp    800f2f <getint+0x5d>
	else if (lflag)
  800ef7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800efb:	74 1a                	je     800f17 <getint+0x45>
		return va_arg(*ap, long);
  800efd:	8b 45 08             	mov    0x8(%ebp),%eax
  800f00:	8b 00                	mov    (%eax),%eax
  800f02:	8d 50 04             	lea    0x4(%eax),%edx
  800f05:	8b 45 08             	mov    0x8(%ebp),%eax
  800f08:	89 10                	mov    %edx,(%eax)
  800f0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0d:	8b 00                	mov    (%eax),%eax
  800f0f:	83 e8 04             	sub    $0x4,%eax
  800f12:	8b 00                	mov    (%eax),%eax
  800f14:	99                   	cltd   
  800f15:	eb 18                	jmp    800f2f <getint+0x5d>
	else
		return va_arg(*ap, int);
  800f17:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1a:	8b 00                	mov    (%eax),%eax
  800f1c:	8d 50 04             	lea    0x4(%eax),%edx
  800f1f:	8b 45 08             	mov    0x8(%ebp),%eax
  800f22:	89 10                	mov    %edx,(%eax)
  800f24:	8b 45 08             	mov    0x8(%ebp),%eax
  800f27:	8b 00                	mov    (%eax),%eax
  800f29:	83 e8 04             	sub    $0x4,%eax
  800f2c:	8b 00                	mov    (%eax),%eax
  800f2e:	99                   	cltd   
}
  800f2f:	5d                   	pop    %ebp
  800f30:	c3                   	ret    

00800f31 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800f31:	55                   	push   %ebp
  800f32:	89 e5                	mov    %esp,%ebp
  800f34:	56                   	push   %esi
  800f35:	53                   	push   %ebx
  800f36:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f39:	eb 17                	jmp    800f52 <vprintfmt+0x21>
			if (ch == '\0')
  800f3b:	85 db                	test   %ebx,%ebx
  800f3d:	0f 84 c1 03 00 00    	je     801304 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800f43:	83 ec 08             	sub    $0x8,%esp
  800f46:	ff 75 0c             	pushl  0xc(%ebp)
  800f49:	53                   	push   %ebx
  800f4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800f4d:	ff d0                	call   *%eax
  800f4f:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f52:	8b 45 10             	mov    0x10(%ebp),%eax
  800f55:	8d 50 01             	lea    0x1(%eax),%edx
  800f58:	89 55 10             	mov    %edx,0x10(%ebp)
  800f5b:	8a 00                	mov    (%eax),%al
  800f5d:	0f b6 d8             	movzbl %al,%ebx
  800f60:	83 fb 25             	cmp    $0x25,%ebx
  800f63:	75 d6                	jne    800f3b <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800f65:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800f69:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800f70:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800f77:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800f7e:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800f85:	8b 45 10             	mov    0x10(%ebp),%eax
  800f88:	8d 50 01             	lea    0x1(%eax),%edx
  800f8b:	89 55 10             	mov    %edx,0x10(%ebp)
  800f8e:	8a 00                	mov    (%eax),%al
  800f90:	0f b6 d8             	movzbl %al,%ebx
  800f93:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f96:	83 f8 5b             	cmp    $0x5b,%eax
  800f99:	0f 87 3d 03 00 00    	ja     8012dc <vprintfmt+0x3ab>
  800f9f:	8b 04 85 d8 3c 80 00 	mov    0x803cd8(,%eax,4),%eax
  800fa6:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800fa8:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800fac:	eb d7                	jmp    800f85 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800fae:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800fb2:	eb d1                	jmp    800f85 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800fb4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800fbb:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800fbe:	89 d0                	mov    %edx,%eax
  800fc0:	c1 e0 02             	shl    $0x2,%eax
  800fc3:	01 d0                	add    %edx,%eax
  800fc5:	01 c0                	add    %eax,%eax
  800fc7:	01 d8                	add    %ebx,%eax
  800fc9:	83 e8 30             	sub    $0x30,%eax
  800fcc:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800fcf:	8b 45 10             	mov    0x10(%ebp),%eax
  800fd2:	8a 00                	mov    (%eax),%al
  800fd4:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800fd7:	83 fb 2f             	cmp    $0x2f,%ebx
  800fda:	7e 3e                	jle    80101a <vprintfmt+0xe9>
  800fdc:	83 fb 39             	cmp    $0x39,%ebx
  800fdf:	7f 39                	jg     80101a <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800fe1:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800fe4:	eb d5                	jmp    800fbb <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800fe6:	8b 45 14             	mov    0x14(%ebp),%eax
  800fe9:	83 c0 04             	add    $0x4,%eax
  800fec:	89 45 14             	mov    %eax,0x14(%ebp)
  800fef:	8b 45 14             	mov    0x14(%ebp),%eax
  800ff2:	83 e8 04             	sub    $0x4,%eax
  800ff5:	8b 00                	mov    (%eax),%eax
  800ff7:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800ffa:	eb 1f                	jmp    80101b <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800ffc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801000:	79 83                	jns    800f85 <vprintfmt+0x54>
				width = 0;
  801002:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  801009:	e9 77 ff ff ff       	jmp    800f85 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80100e:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  801015:	e9 6b ff ff ff       	jmp    800f85 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  80101a:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  80101b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80101f:	0f 89 60 ff ff ff    	jns    800f85 <vprintfmt+0x54>
				width = precision, precision = -1;
  801025:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801028:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  80102b:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  801032:	e9 4e ff ff ff       	jmp    800f85 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  801037:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  80103a:	e9 46 ff ff ff       	jmp    800f85 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80103f:	8b 45 14             	mov    0x14(%ebp),%eax
  801042:	83 c0 04             	add    $0x4,%eax
  801045:	89 45 14             	mov    %eax,0x14(%ebp)
  801048:	8b 45 14             	mov    0x14(%ebp),%eax
  80104b:	83 e8 04             	sub    $0x4,%eax
  80104e:	8b 00                	mov    (%eax),%eax
  801050:	83 ec 08             	sub    $0x8,%esp
  801053:	ff 75 0c             	pushl  0xc(%ebp)
  801056:	50                   	push   %eax
  801057:	8b 45 08             	mov    0x8(%ebp),%eax
  80105a:	ff d0                	call   *%eax
  80105c:	83 c4 10             	add    $0x10,%esp
			break;
  80105f:	e9 9b 02 00 00       	jmp    8012ff <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  801064:	8b 45 14             	mov    0x14(%ebp),%eax
  801067:	83 c0 04             	add    $0x4,%eax
  80106a:	89 45 14             	mov    %eax,0x14(%ebp)
  80106d:	8b 45 14             	mov    0x14(%ebp),%eax
  801070:	83 e8 04             	sub    $0x4,%eax
  801073:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  801075:	85 db                	test   %ebx,%ebx
  801077:	79 02                	jns    80107b <vprintfmt+0x14a>
				err = -err;
  801079:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80107b:	83 fb 64             	cmp    $0x64,%ebx
  80107e:	7f 0b                	jg     80108b <vprintfmt+0x15a>
  801080:	8b 34 9d 20 3b 80 00 	mov    0x803b20(,%ebx,4),%esi
  801087:	85 f6                	test   %esi,%esi
  801089:	75 19                	jne    8010a4 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80108b:	53                   	push   %ebx
  80108c:	68 c5 3c 80 00       	push   $0x803cc5
  801091:	ff 75 0c             	pushl  0xc(%ebp)
  801094:	ff 75 08             	pushl  0x8(%ebp)
  801097:	e8 70 02 00 00       	call   80130c <printfmt>
  80109c:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80109f:	e9 5b 02 00 00       	jmp    8012ff <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8010a4:	56                   	push   %esi
  8010a5:	68 ce 3c 80 00       	push   $0x803cce
  8010aa:	ff 75 0c             	pushl  0xc(%ebp)
  8010ad:	ff 75 08             	pushl  0x8(%ebp)
  8010b0:	e8 57 02 00 00       	call   80130c <printfmt>
  8010b5:	83 c4 10             	add    $0x10,%esp
			break;
  8010b8:	e9 42 02 00 00       	jmp    8012ff <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8010bd:	8b 45 14             	mov    0x14(%ebp),%eax
  8010c0:	83 c0 04             	add    $0x4,%eax
  8010c3:	89 45 14             	mov    %eax,0x14(%ebp)
  8010c6:	8b 45 14             	mov    0x14(%ebp),%eax
  8010c9:	83 e8 04             	sub    $0x4,%eax
  8010cc:	8b 30                	mov    (%eax),%esi
  8010ce:	85 f6                	test   %esi,%esi
  8010d0:	75 05                	jne    8010d7 <vprintfmt+0x1a6>
				p = "(null)";
  8010d2:	be d1 3c 80 00       	mov    $0x803cd1,%esi
			if (width > 0 && padc != '-')
  8010d7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010db:	7e 6d                	jle    80114a <vprintfmt+0x219>
  8010dd:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8010e1:	74 67                	je     80114a <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8010e3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8010e6:	83 ec 08             	sub    $0x8,%esp
  8010e9:	50                   	push   %eax
  8010ea:	56                   	push   %esi
  8010eb:	e8 26 05 00 00       	call   801616 <strnlen>
  8010f0:	83 c4 10             	add    $0x10,%esp
  8010f3:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8010f6:	eb 16                	jmp    80110e <vprintfmt+0x1dd>
					putch(padc, putdat);
  8010f8:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8010fc:	83 ec 08             	sub    $0x8,%esp
  8010ff:	ff 75 0c             	pushl  0xc(%ebp)
  801102:	50                   	push   %eax
  801103:	8b 45 08             	mov    0x8(%ebp),%eax
  801106:	ff d0                	call   *%eax
  801108:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80110b:	ff 4d e4             	decl   -0x1c(%ebp)
  80110e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801112:	7f e4                	jg     8010f8 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801114:	eb 34                	jmp    80114a <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  801116:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80111a:	74 1c                	je     801138 <vprintfmt+0x207>
  80111c:	83 fb 1f             	cmp    $0x1f,%ebx
  80111f:	7e 05                	jle    801126 <vprintfmt+0x1f5>
  801121:	83 fb 7e             	cmp    $0x7e,%ebx
  801124:	7e 12                	jle    801138 <vprintfmt+0x207>
					putch('?', putdat);
  801126:	83 ec 08             	sub    $0x8,%esp
  801129:	ff 75 0c             	pushl  0xc(%ebp)
  80112c:	6a 3f                	push   $0x3f
  80112e:	8b 45 08             	mov    0x8(%ebp),%eax
  801131:	ff d0                	call   *%eax
  801133:	83 c4 10             	add    $0x10,%esp
  801136:	eb 0f                	jmp    801147 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  801138:	83 ec 08             	sub    $0x8,%esp
  80113b:	ff 75 0c             	pushl  0xc(%ebp)
  80113e:	53                   	push   %ebx
  80113f:	8b 45 08             	mov    0x8(%ebp),%eax
  801142:	ff d0                	call   *%eax
  801144:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801147:	ff 4d e4             	decl   -0x1c(%ebp)
  80114a:	89 f0                	mov    %esi,%eax
  80114c:	8d 70 01             	lea    0x1(%eax),%esi
  80114f:	8a 00                	mov    (%eax),%al
  801151:	0f be d8             	movsbl %al,%ebx
  801154:	85 db                	test   %ebx,%ebx
  801156:	74 24                	je     80117c <vprintfmt+0x24b>
  801158:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80115c:	78 b8                	js     801116 <vprintfmt+0x1e5>
  80115e:	ff 4d e0             	decl   -0x20(%ebp)
  801161:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801165:	79 af                	jns    801116 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801167:	eb 13                	jmp    80117c <vprintfmt+0x24b>
				putch(' ', putdat);
  801169:	83 ec 08             	sub    $0x8,%esp
  80116c:	ff 75 0c             	pushl  0xc(%ebp)
  80116f:	6a 20                	push   $0x20
  801171:	8b 45 08             	mov    0x8(%ebp),%eax
  801174:	ff d0                	call   *%eax
  801176:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801179:	ff 4d e4             	decl   -0x1c(%ebp)
  80117c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801180:	7f e7                	jg     801169 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  801182:	e9 78 01 00 00       	jmp    8012ff <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  801187:	83 ec 08             	sub    $0x8,%esp
  80118a:	ff 75 e8             	pushl  -0x18(%ebp)
  80118d:	8d 45 14             	lea    0x14(%ebp),%eax
  801190:	50                   	push   %eax
  801191:	e8 3c fd ff ff       	call   800ed2 <getint>
  801196:	83 c4 10             	add    $0x10,%esp
  801199:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80119c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80119f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011a2:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011a5:	85 d2                	test   %edx,%edx
  8011a7:	79 23                	jns    8011cc <vprintfmt+0x29b>
				putch('-', putdat);
  8011a9:	83 ec 08             	sub    $0x8,%esp
  8011ac:	ff 75 0c             	pushl  0xc(%ebp)
  8011af:	6a 2d                	push   $0x2d
  8011b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b4:	ff d0                	call   *%eax
  8011b6:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8011b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011bc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011bf:	f7 d8                	neg    %eax
  8011c1:	83 d2 00             	adc    $0x0,%edx
  8011c4:	f7 da                	neg    %edx
  8011c6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011c9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8011cc:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8011d3:	e9 bc 00 00 00       	jmp    801294 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8011d8:	83 ec 08             	sub    $0x8,%esp
  8011db:	ff 75 e8             	pushl  -0x18(%ebp)
  8011de:	8d 45 14             	lea    0x14(%ebp),%eax
  8011e1:	50                   	push   %eax
  8011e2:	e8 84 fc ff ff       	call   800e6b <getuint>
  8011e7:	83 c4 10             	add    $0x10,%esp
  8011ea:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011ed:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8011f0:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8011f7:	e9 98 00 00 00       	jmp    801294 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8011fc:	83 ec 08             	sub    $0x8,%esp
  8011ff:	ff 75 0c             	pushl  0xc(%ebp)
  801202:	6a 58                	push   $0x58
  801204:	8b 45 08             	mov    0x8(%ebp),%eax
  801207:	ff d0                	call   *%eax
  801209:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80120c:	83 ec 08             	sub    $0x8,%esp
  80120f:	ff 75 0c             	pushl  0xc(%ebp)
  801212:	6a 58                	push   $0x58
  801214:	8b 45 08             	mov    0x8(%ebp),%eax
  801217:	ff d0                	call   *%eax
  801219:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80121c:	83 ec 08             	sub    $0x8,%esp
  80121f:	ff 75 0c             	pushl  0xc(%ebp)
  801222:	6a 58                	push   $0x58
  801224:	8b 45 08             	mov    0x8(%ebp),%eax
  801227:	ff d0                	call   *%eax
  801229:	83 c4 10             	add    $0x10,%esp
			break;
  80122c:	e9 ce 00 00 00       	jmp    8012ff <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801231:	83 ec 08             	sub    $0x8,%esp
  801234:	ff 75 0c             	pushl  0xc(%ebp)
  801237:	6a 30                	push   $0x30
  801239:	8b 45 08             	mov    0x8(%ebp),%eax
  80123c:	ff d0                	call   *%eax
  80123e:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801241:	83 ec 08             	sub    $0x8,%esp
  801244:	ff 75 0c             	pushl  0xc(%ebp)
  801247:	6a 78                	push   $0x78
  801249:	8b 45 08             	mov    0x8(%ebp),%eax
  80124c:	ff d0                	call   *%eax
  80124e:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801251:	8b 45 14             	mov    0x14(%ebp),%eax
  801254:	83 c0 04             	add    $0x4,%eax
  801257:	89 45 14             	mov    %eax,0x14(%ebp)
  80125a:	8b 45 14             	mov    0x14(%ebp),%eax
  80125d:	83 e8 04             	sub    $0x4,%eax
  801260:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801262:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801265:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80126c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801273:	eb 1f                	jmp    801294 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801275:	83 ec 08             	sub    $0x8,%esp
  801278:	ff 75 e8             	pushl  -0x18(%ebp)
  80127b:	8d 45 14             	lea    0x14(%ebp),%eax
  80127e:	50                   	push   %eax
  80127f:	e8 e7 fb ff ff       	call   800e6b <getuint>
  801284:	83 c4 10             	add    $0x10,%esp
  801287:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80128a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80128d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801294:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801298:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80129b:	83 ec 04             	sub    $0x4,%esp
  80129e:	52                   	push   %edx
  80129f:	ff 75 e4             	pushl  -0x1c(%ebp)
  8012a2:	50                   	push   %eax
  8012a3:	ff 75 f4             	pushl  -0xc(%ebp)
  8012a6:	ff 75 f0             	pushl  -0x10(%ebp)
  8012a9:	ff 75 0c             	pushl  0xc(%ebp)
  8012ac:	ff 75 08             	pushl  0x8(%ebp)
  8012af:	e8 00 fb ff ff       	call   800db4 <printnum>
  8012b4:	83 c4 20             	add    $0x20,%esp
			break;
  8012b7:	eb 46                	jmp    8012ff <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8012b9:	83 ec 08             	sub    $0x8,%esp
  8012bc:	ff 75 0c             	pushl  0xc(%ebp)
  8012bf:	53                   	push   %ebx
  8012c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c3:	ff d0                	call   *%eax
  8012c5:	83 c4 10             	add    $0x10,%esp
			break;
  8012c8:	eb 35                	jmp    8012ff <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8012ca:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  8012d1:	eb 2c                	jmp    8012ff <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8012d3:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  8012da:	eb 23                	jmp    8012ff <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8012dc:	83 ec 08             	sub    $0x8,%esp
  8012df:	ff 75 0c             	pushl  0xc(%ebp)
  8012e2:	6a 25                	push   $0x25
  8012e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e7:	ff d0                	call   *%eax
  8012e9:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8012ec:	ff 4d 10             	decl   0x10(%ebp)
  8012ef:	eb 03                	jmp    8012f4 <vprintfmt+0x3c3>
  8012f1:	ff 4d 10             	decl   0x10(%ebp)
  8012f4:	8b 45 10             	mov    0x10(%ebp),%eax
  8012f7:	48                   	dec    %eax
  8012f8:	8a 00                	mov    (%eax),%al
  8012fa:	3c 25                	cmp    $0x25,%al
  8012fc:	75 f3                	jne    8012f1 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8012fe:	90                   	nop
		}
	}
  8012ff:	e9 35 fc ff ff       	jmp    800f39 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801304:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801305:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801308:	5b                   	pop    %ebx
  801309:	5e                   	pop    %esi
  80130a:	5d                   	pop    %ebp
  80130b:	c3                   	ret    

0080130c <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80130c:	55                   	push   %ebp
  80130d:	89 e5                	mov    %esp,%ebp
  80130f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801312:	8d 45 10             	lea    0x10(%ebp),%eax
  801315:	83 c0 04             	add    $0x4,%eax
  801318:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80131b:	8b 45 10             	mov    0x10(%ebp),%eax
  80131e:	ff 75 f4             	pushl  -0xc(%ebp)
  801321:	50                   	push   %eax
  801322:	ff 75 0c             	pushl  0xc(%ebp)
  801325:	ff 75 08             	pushl  0x8(%ebp)
  801328:	e8 04 fc ff ff       	call   800f31 <vprintfmt>
  80132d:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801330:	90                   	nop
  801331:	c9                   	leave  
  801332:	c3                   	ret    

00801333 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801333:	55                   	push   %ebp
  801334:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801336:	8b 45 0c             	mov    0xc(%ebp),%eax
  801339:	8b 40 08             	mov    0x8(%eax),%eax
  80133c:	8d 50 01             	lea    0x1(%eax),%edx
  80133f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801342:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801345:	8b 45 0c             	mov    0xc(%ebp),%eax
  801348:	8b 10                	mov    (%eax),%edx
  80134a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80134d:	8b 40 04             	mov    0x4(%eax),%eax
  801350:	39 c2                	cmp    %eax,%edx
  801352:	73 12                	jae    801366 <sprintputch+0x33>
		*b->buf++ = ch;
  801354:	8b 45 0c             	mov    0xc(%ebp),%eax
  801357:	8b 00                	mov    (%eax),%eax
  801359:	8d 48 01             	lea    0x1(%eax),%ecx
  80135c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80135f:	89 0a                	mov    %ecx,(%edx)
  801361:	8b 55 08             	mov    0x8(%ebp),%edx
  801364:	88 10                	mov    %dl,(%eax)
}
  801366:	90                   	nop
  801367:	5d                   	pop    %ebp
  801368:	c3                   	ret    

00801369 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801369:	55                   	push   %ebp
  80136a:	89 e5                	mov    %esp,%ebp
  80136c:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80136f:	8b 45 08             	mov    0x8(%ebp),%eax
  801372:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801375:	8b 45 0c             	mov    0xc(%ebp),%eax
  801378:	8d 50 ff             	lea    -0x1(%eax),%edx
  80137b:	8b 45 08             	mov    0x8(%ebp),%eax
  80137e:	01 d0                	add    %edx,%eax
  801380:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801383:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80138a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80138e:	74 06                	je     801396 <vsnprintf+0x2d>
  801390:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801394:	7f 07                	jg     80139d <vsnprintf+0x34>
		return -E_INVAL;
  801396:	b8 03 00 00 00       	mov    $0x3,%eax
  80139b:	eb 20                	jmp    8013bd <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80139d:	ff 75 14             	pushl  0x14(%ebp)
  8013a0:	ff 75 10             	pushl  0x10(%ebp)
  8013a3:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8013a6:	50                   	push   %eax
  8013a7:	68 33 13 80 00       	push   $0x801333
  8013ac:	e8 80 fb ff ff       	call   800f31 <vprintfmt>
  8013b1:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8013b4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8013b7:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8013ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8013bd:	c9                   	leave  
  8013be:	c3                   	ret    

008013bf <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8013bf:	55                   	push   %ebp
  8013c0:	89 e5                	mov    %esp,%ebp
  8013c2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8013c5:	8d 45 10             	lea    0x10(%ebp),%eax
  8013c8:	83 c0 04             	add    $0x4,%eax
  8013cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8013ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8013d1:	ff 75 f4             	pushl  -0xc(%ebp)
  8013d4:	50                   	push   %eax
  8013d5:	ff 75 0c             	pushl  0xc(%ebp)
  8013d8:	ff 75 08             	pushl  0x8(%ebp)
  8013db:	e8 89 ff ff ff       	call   801369 <vsnprintf>
  8013e0:	83 c4 10             	add    $0x10,%esp
  8013e3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8013e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8013e9:	c9                   	leave  
  8013ea:	c3                   	ret    

008013eb <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  8013eb:	55                   	push   %ebp
  8013ec:	89 e5                	mov    %esp,%ebp
  8013ee:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  8013f1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013f5:	74 13                	je     80140a <readline+0x1f>
		cprintf("%s", prompt);
  8013f7:	83 ec 08             	sub    $0x8,%esp
  8013fa:	ff 75 08             	pushl  0x8(%ebp)
  8013fd:	68 48 3e 80 00       	push   $0x803e48
  801402:	e8 0b f9 ff ff       	call   800d12 <cprintf>
  801407:	83 c4 10             	add    $0x10,%esp

	i = 0;
  80140a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  801411:	83 ec 0c             	sub    $0xc,%esp
  801414:	6a 00                	push   $0x0
  801416:	e8 be f3 ff ff       	call   8007d9 <iscons>
  80141b:	83 c4 10             	add    $0x10,%esp
  80141e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  801421:	e8 9a f3 ff ff       	call   8007c0 <getchar>
  801426:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  801429:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80142d:	79 22                	jns    801451 <readline+0x66>
			if (c != -E_EOF)
  80142f:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801433:	0f 84 ad 00 00 00    	je     8014e6 <readline+0xfb>
				cprintf("read error: %e\n", c);
  801439:	83 ec 08             	sub    $0x8,%esp
  80143c:	ff 75 ec             	pushl  -0x14(%ebp)
  80143f:	68 4b 3e 80 00       	push   $0x803e4b
  801444:	e8 c9 f8 ff ff       	call   800d12 <cprintf>
  801449:	83 c4 10             	add    $0x10,%esp
			break;
  80144c:	e9 95 00 00 00       	jmp    8014e6 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  801451:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801455:	7e 34                	jle    80148b <readline+0xa0>
  801457:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  80145e:	7f 2b                	jg     80148b <readline+0xa0>
			if (echoing)
  801460:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801464:	74 0e                	je     801474 <readline+0x89>
				cputchar(c);
  801466:	83 ec 0c             	sub    $0xc,%esp
  801469:	ff 75 ec             	pushl  -0x14(%ebp)
  80146c:	e8 30 f3 ff ff       	call   8007a1 <cputchar>
  801471:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  801474:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801477:	8d 50 01             	lea    0x1(%eax),%edx
  80147a:	89 55 f4             	mov    %edx,-0xc(%ebp)
  80147d:	89 c2                	mov    %eax,%edx
  80147f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801482:	01 d0                	add    %edx,%eax
  801484:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801487:	88 10                	mov    %dl,(%eax)
  801489:	eb 56                	jmp    8014e1 <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  80148b:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  80148f:	75 1f                	jne    8014b0 <readline+0xc5>
  801491:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801495:	7e 19                	jle    8014b0 <readline+0xc5>
			if (echoing)
  801497:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80149b:	74 0e                	je     8014ab <readline+0xc0>
				cputchar(c);
  80149d:	83 ec 0c             	sub    $0xc,%esp
  8014a0:	ff 75 ec             	pushl  -0x14(%ebp)
  8014a3:	e8 f9 f2 ff ff       	call   8007a1 <cputchar>
  8014a8:	83 c4 10             	add    $0x10,%esp

			i--;
  8014ab:	ff 4d f4             	decl   -0xc(%ebp)
  8014ae:	eb 31                	jmp    8014e1 <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  8014b0:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8014b4:	74 0a                	je     8014c0 <readline+0xd5>
  8014b6:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8014ba:	0f 85 61 ff ff ff    	jne    801421 <readline+0x36>
			if (echoing)
  8014c0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014c4:	74 0e                	je     8014d4 <readline+0xe9>
				cputchar(c);
  8014c6:	83 ec 0c             	sub    $0xc,%esp
  8014c9:	ff 75 ec             	pushl  -0x14(%ebp)
  8014cc:	e8 d0 f2 ff ff       	call   8007a1 <cputchar>
  8014d1:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  8014d4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014da:	01 d0                	add    %edx,%eax
  8014dc:	c6 00 00             	movb   $0x0,(%eax)
			break;
  8014df:	eb 06                	jmp    8014e7 <readline+0xfc>
		}
	}
  8014e1:	e9 3b ff ff ff       	jmp    801421 <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  8014e6:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  8014e7:	90                   	nop
  8014e8:	c9                   	leave  
  8014e9:	c3                   	ret    

008014ea <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  8014ea:	55                   	push   %ebp
  8014eb:	89 e5                	mov    %esp,%ebp
  8014ed:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  8014f0:	e8 52 11 00 00       	call   802647 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  8014f5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8014f9:	74 13                	je     80150e <atomic_readline+0x24>
			cprintf("%s", prompt);
  8014fb:	83 ec 08             	sub    $0x8,%esp
  8014fe:	ff 75 08             	pushl  0x8(%ebp)
  801501:	68 48 3e 80 00       	push   $0x803e48
  801506:	e8 07 f8 ff ff       	call   800d12 <cprintf>
  80150b:	83 c4 10             	add    $0x10,%esp

		i = 0;
  80150e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  801515:	83 ec 0c             	sub    $0xc,%esp
  801518:	6a 00                	push   $0x0
  80151a:	e8 ba f2 ff ff       	call   8007d9 <iscons>
  80151f:	83 c4 10             	add    $0x10,%esp
  801522:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  801525:	e8 96 f2 ff ff       	call   8007c0 <getchar>
  80152a:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  80152d:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801531:	79 22                	jns    801555 <atomic_readline+0x6b>
				if (c != -E_EOF)
  801533:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801537:	0f 84 ad 00 00 00    	je     8015ea <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  80153d:	83 ec 08             	sub    $0x8,%esp
  801540:	ff 75 ec             	pushl  -0x14(%ebp)
  801543:	68 4b 3e 80 00       	push   $0x803e4b
  801548:	e8 c5 f7 ff ff       	call   800d12 <cprintf>
  80154d:	83 c4 10             	add    $0x10,%esp
				break;
  801550:	e9 95 00 00 00       	jmp    8015ea <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  801555:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801559:	7e 34                	jle    80158f <atomic_readline+0xa5>
  80155b:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  801562:	7f 2b                	jg     80158f <atomic_readline+0xa5>
				if (echoing)
  801564:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801568:	74 0e                	je     801578 <atomic_readline+0x8e>
					cputchar(c);
  80156a:	83 ec 0c             	sub    $0xc,%esp
  80156d:	ff 75 ec             	pushl  -0x14(%ebp)
  801570:	e8 2c f2 ff ff       	call   8007a1 <cputchar>
  801575:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  801578:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80157b:	8d 50 01             	lea    0x1(%eax),%edx
  80157e:	89 55 f4             	mov    %edx,-0xc(%ebp)
  801581:	89 c2                	mov    %eax,%edx
  801583:	8b 45 0c             	mov    0xc(%ebp),%eax
  801586:	01 d0                	add    %edx,%eax
  801588:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80158b:	88 10                	mov    %dl,(%eax)
  80158d:	eb 56                	jmp    8015e5 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  80158f:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  801593:	75 1f                	jne    8015b4 <atomic_readline+0xca>
  801595:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801599:	7e 19                	jle    8015b4 <atomic_readline+0xca>
				if (echoing)
  80159b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80159f:	74 0e                	je     8015af <atomic_readline+0xc5>
					cputchar(c);
  8015a1:	83 ec 0c             	sub    $0xc,%esp
  8015a4:	ff 75 ec             	pushl  -0x14(%ebp)
  8015a7:	e8 f5 f1 ff ff       	call   8007a1 <cputchar>
  8015ac:	83 c4 10             	add    $0x10,%esp
				i--;
  8015af:	ff 4d f4             	decl   -0xc(%ebp)
  8015b2:	eb 31                	jmp    8015e5 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  8015b4:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8015b8:	74 0a                	je     8015c4 <atomic_readline+0xda>
  8015ba:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8015be:	0f 85 61 ff ff ff    	jne    801525 <atomic_readline+0x3b>
				if (echoing)
  8015c4:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8015c8:	74 0e                	je     8015d8 <atomic_readline+0xee>
					cputchar(c);
  8015ca:	83 ec 0c             	sub    $0xc,%esp
  8015cd:	ff 75 ec             	pushl  -0x14(%ebp)
  8015d0:	e8 cc f1 ff ff       	call   8007a1 <cputchar>
  8015d5:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  8015d8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015de:	01 d0                	add    %edx,%eax
  8015e0:	c6 00 00             	movb   $0x0,(%eax)
				break;
  8015e3:	eb 06                	jmp    8015eb <atomic_readline+0x101>
			}
		}
  8015e5:	e9 3b ff ff ff       	jmp    801525 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  8015ea:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  8015eb:	e8 71 10 00 00       	call   802661 <sys_unlock_cons>
}
  8015f0:	90                   	nop
  8015f1:	c9                   	leave  
  8015f2:	c3                   	ret    

008015f3 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8015f3:	55                   	push   %ebp
  8015f4:	89 e5                	mov    %esp,%ebp
  8015f6:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8015f9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801600:	eb 06                	jmp    801608 <strlen+0x15>
		n++;
  801602:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801605:	ff 45 08             	incl   0x8(%ebp)
  801608:	8b 45 08             	mov    0x8(%ebp),%eax
  80160b:	8a 00                	mov    (%eax),%al
  80160d:	84 c0                	test   %al,%al
  80160f:	75 f1                	jne    801602 <strlen+0xf>
		n++;
	return n;
  801611:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801614:	c9                   	leave  
  801615:	c3                   	ret    

00801616 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801616:	55                   	push   %ebp
  801617:	89 e5                	mov    %esp,%ebp
  801619:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80161c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801623:	eb 09                	jmp    80162e <strnlen+0x18>
		n++;
  801625:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801628:	ff 45 08             	incl   0x8(%ebp)
  80162b:	ff 4d 0c             	decl   0xc(%ebp)
  80162e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801632:	74 09                	je     80163d <strnlen+0x27>
  801634:	8b 45 08             	mov    0x8(%ebp),%eax
  801637:	8a 00                	mov    (%eax),%al
  801639:	84 c0                	test   %al,%al
  80163b:	75 e8                	jne    801625 <strnlen+0xf>
		n++;
	return n;
  80163d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801640:	c9                   	leave  
  801641:	c3                   	ret    

00801642 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801642:	55                   	push   %ebp
  801643:	89 e5                	mov    %esp,%ebp
  801645:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801648:	8b 45 08             	mov    0x8(%ebp),%eax
  80164b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80164e:	90                   	nop
  80164f:	8b 45 08             	mov    0x8(%ebp),%eax
  801652:	8d 50 01             	lea    0x1(%eax),%edx
  801655:	89 55 08             	mov    %edx,0x8(%ebp)
  801658:	8b 55 0c             	mov    0xc(%ebp),%edx
  80165b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80165e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801661:	8a 12                	mov    (%edx),%dl
  801663:	88 10                	mov    %dl,(%eax)
  801665:	8a 00                	mov    (%eax),%al
  801667:	84 c0                	test   %al,%al
  801669:	75 e4                	jne    80164f <strcpy+0xd>
		/* do nothing */;
	return ret;
  80166b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80166e:	c9                   	leave  
  80166f:	c3                   	ret    

00801670 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801670:	55                   	push   %ebp
  801671:	89 e5                	mov    %esp,%ebp
  801673:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801676:	8b 45 08             	mov    0x8(%ebp),%eax
  801679:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80167c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801683:	eb 1f                	jmp    8016a4 <strncpy+0x34>
		*dst++ = *src;
  801685:	8b 45 08             	mov    0x8(%ebp),%eax
  801688:	8d 50 01             	lea    0x1(%eax),%edx
  80168b:	89 55 08             	mov    %edx,0x8(%ebp)
  80168e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801691:	8a 12                	mov    (%edx),%dl
  801693:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801695:	8b 45 0c             	mov    0xc(%ebp),%eax
  801698:	8a 00                	mov    (%eax),%al
  80169a:	84 c0                	test   %al,%al
  80169c:	74 03                	je     8016a1 <strncpy+0x31>
			src++;
  80169e:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8016a1:	ff 45 fc             	incl   -0x4(%ebp)
  8016a4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016a7:	3b 45 10             	cmp    0x10(%ebp),%eax
  8016aa:	72 d9                	jb     801685 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8016ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016af:	c9                   	leave  
  8016b0:	c3                   	ret    

008016b1 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8016b1:	55                   	push   %ebp
  8016b2:	89 e5                	mov    %esp,%ebp
  8016b4:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8016b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ba:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8016bd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016c1:	74 30                	je     8016f3 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8016c3:	eb 16                	jmp    8016db <strlcpy+0x2a>
			*dst++ = *src++;
  8016c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c8:	8d 50 01             	lea    0x1(%eax),%edx
  8016cb:	89 55 08             	mov    %edx,0x8(%ebp)
  8016ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016d1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016d4:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8016d7:	8a 12                	mov    (%edx),%dl
  8016d9:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8016db:	ff 4d 10             	decl   0x10(%ebp)
  8016de:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016e2:	74 09                	je     8016ed <strlcpy+0x3c>
  8016e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e7:	8a 00                	mov    (%eax),%al
  8016e9:	84 c0                	test   %al,%al
  8016eb:	75 d8                	jne    8016c5 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8016ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f0:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8016f3:	8b 55 08             	mov    0x8(%ebp),%edx
  8016f6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016f9:	29 c2                	sub    %eax,%edx
  8016fb:	89 d0                	mov    %edx,%eax
}
  8016fd:	c9                   	leave  
  8016fe:	c3                   	ret    

008016ff <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8016ff:	55                   	push   %ebp
  801700:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801702:	eb 06                	jmp    80170a <strcmp+0xb>
		p++, q++;
  801704:	ff 45 08             	incl   0x8(%ebp)
  801707:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80170a:	8b 45 08             	mov    0x8(%ebp),%eax
  80170d:	8a 00                	mov    (%eax),%al
  80170f:	84 c0                	test   %al,%al
  801711:	74 0e                	je     801721 <strcmp+0x22>
  801713:	8b 45 08             	mov    0x8(%ebp),%eax
  801716:	8a 10                	mov    (%eax),%dl
  801718:	8b 45 0c             	mov    0xc(%ebp),%eax
  80171b:	8a 00                	mov    (%eax),%al
  80171d:	38 c2                	cmp    %al,%dl
  80171f:	74 e3                	je     801704 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801721:	8b 45 08             	mov    0x8(%ebp),%eax
  801724:	8a 00                	mov    (%eax),%al
  801726:	0f b6 d0             	movzbl %al,%edx
  801729:	8b 45 0c             	mov    0xc(%ebp),%eax
  80172c:	8a 00                	mov    (%eax),%al
  80172e:	0f b6 c0             	movzbl %al,%eax
  801731:	29 c2                	sub    %eax,%edx
  801733:	89 d0                	mov    %edx,%eax
}
  801735:	5d                   	pop    %ebp
  801736:	c3                   	ret    

00801737 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801737:	55                   	push   %ebp
  801738:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80173a:	eb 09                	jmp    801745 <strncmp+0xe>
		n--, p++, q++;
  80173c:	ff 4d 10             	decl   0x10(%ebp)
  80173f:	ff 45 08             	incl   0x8(%ebp)
  801742:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801745:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801749:	74 17                	je     801762 <strncmp+0x2b>
  80174b:	8b 45 08             	mov    0x8(%ebp),%eax
  80174e:	8a 00                	mov    (%eax),%al
  801750:	84 c0                	test   %al,%al
  801752:	74 0e                	je     801762 <strncmp+0x2b>
  801754:	8b 45 08             	mov    0x8(%ebp),%eax
  801757:	8a 10                	mov    (%eax),%dl
  801759:	8b 45 0c             	mov    0xc(%ebp),%eax
  80175c:	8a 00                	mov    (%eax),%al
  80175e:	38 c2                	cmp    %al,%dl
  801760:	74 da                	je     80173c <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801762:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801766:	75 07                	jne    80176f <strncmp+0x38>
		return 0;
  801768:	b8 00 00 00 00       	mov    $0x0,%eax
  80176d:	eb 14                	jmp    801783 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80176f:	8b 45 08             	mov    0x8(%ebp),%eax
  801772:	8a 00                	mov    (%eax),%al
  801774:	0f b6 d0             	movzbl %al,%edx
  801777:	8b 45 0c             	mov    0xc(%ebp),%eax
  80177a:	8a 00                	mov    (%eax),%al
  80177c:	0f b6 c0             	movzbl %al,%eax
  80177f:	29 c2                	sub    %eax,%edx
  801781:	89 d0                	mov    %edx,%eax
}
  801783:	5d                   	pop    %ebp
  801784:	c3                   	ret    

00801785 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801785:	55                   	push   %ebp
  801786:	89 e5                	mov    %esp,%ebp
  801788:	83 ec 04             	sub    $0x4,%esp
  80178b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80178e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801791:	eb 12                	jmp    8017a5 <strchr+0x20>
		if (*s == c)
  801793:	8b 45 08             	mov    0x8(%ebp),%eax
  801796:	8a 00                	mov    (%eax),%al
  801798:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80179b:	75 05                	jne    8017a2 <strchr+0x1d>
			return (char *) s;
  80179d:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a0:	eb 11                	jmp    8017b3 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8017a2:	ff 45 08             	incl   0x8(%ebp)
  8017a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a8:	8a 00                	mov    (%eax),%al
  8017aa:	84 c0                	test   %al,%al
  8017ac:	75 e5                	jne    801793 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8017ae:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8017b3:	c9                   	leave  
  8017b4:	c3                   	ret    

008017b5 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8017b5:	55                   	push   %ebp
  8017b6:	89 e5                	mov    %esp,%ebp
  8017b8:	83 ec 04             	sub    $0x4,%esp
  8017bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017be:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8017c1:	eb 0d                	jmp    8017d0 <strfind+0x1b>
		if (*s == c)
  8017c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c6:	8a 00                	mov    (%eax),%al
  8017c8:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8017cb:	74 0e                	je     8017db <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8017cd:	ff 45 08             	incl   0x8(%ebp)
  8017d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d3:	8a 00                	mov    (%eax),%al
  8017d5:	84 c0                	test   %al,%al
  8017d7:	75 ea                	jne    8017c3 <strfind+0xe>
  8017d9:	eb 01                	jmp    8017dc <strfind+0x27>
		if (*s == c)
			break;
  8017db:	90                   	nop
	return (char *) s;
  8017dc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017df:	c9                   	leave  
  8017e0:	c3                   	ret    

008017e1 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8017e1:	55                   	push   %ebp
  8017e2:	89 e5                	mov    %esp,%ebp
  8017e4:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8017e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ea:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8017ed:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8017f1:	76 63                	jbe    801856 <memset+0x75>
		uint64 data_block = c;
  8017f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017f6:	99                   	cltd   
  8017f7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8017fa:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8017fd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801800:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801803:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801807:	c1 e0 08             	shl    $0x8,%eax
  80180a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80180d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801810:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801813:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801816:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80181a:	c1 e0 10             	shl    $0x10,%eax
  80181d:	09 45 f0             	or     %eax,-0x10(%ebp)
  801820:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801823:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801826:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801829:	89 c2                	mov    %eax,%edx
  80182b:	b8 00 00 00 00       	mov    $0x0,%eax
  801830:	09 45 f0             	or     %eax,-0x10(%ebp)
  801833:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801836:	eb 18                	jmp    801850 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801838:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80183b:	8d 41 08             	lea    0x8(%ecx),%eax
  80183e:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801841:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801844:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801847:	89 01                	mov    %eax,(%ecx)
  801849:	89 51 04             	mov    %edx,0x4(%ecx)
  80184c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801850:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801854:	77 e2                	ja     801838 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801856:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80185a:	74 23                	je     80187f <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80185c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80185f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801862:	eb 0e                	jmp    801872 <memset+0x91>
			*p8++ = (uint8)c;
  801864:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801867:	8d 50 01             	lea    0x1(%eax),%edx
  80186a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80186d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801870:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801872:	8b 45 10             	mov    0x10(%ebp),%eax
  801875:	8d 50 ff             	lea    -0x1(%eax),%edx
  801878:	89 55 10             	mov    %edx,0x10(%ebp)
  80187b:	85 c0                	test   %eax,%eax
  80187d:	75 e5                	jne    801864 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80187f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801882:	c9                   	leave  
  801883:	c3                   	ret    

00801884 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801884:	55                   	push   %ebp
  801885:	89 e5                	mov    %esp,%ebp
  801887:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80188a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80188d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801890:	8b 45 08             	mov    0x8(%ebp),%eax
  801893:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801896:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80189a:	76 24                	jbe    8018c0 <memcpy+0x3c>
		while(n >= 8){
  80189c:	eb 1c                	jmp    8018ba <memcpy+0x36>
			*d64 = *s64;
  80189e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018a1:	8b 50 04             	mov    0x4(%eax),%edx
  8018a4:	8b 00                	mov    (%eax),%eax
  8018a6:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8018a9:	89 01                	mov    %eax,(%ecx)
  8018ab:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8018ae:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8018b2:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8018b6:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8018ba:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018be:	77 de                	ja     80189e <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8018c0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018c4:	74 31                	je     8018f7 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8018c6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018c9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8018cc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018cf:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8018d2:	eb 16                	jmp    8018ea <memcpy+0x66>
			*d8++ = *s8++;
  8018d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018d7:	8d 50 01             	lea    0x1(%eax),%edx
  8018da:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8018dd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018e0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8018e3:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8018e6:	8a 12                	mov    (%edx),%dl
  8018e8:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8018ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8018ed:	8d 50 ff             	lea    -0x1(%eax),%edx
  8018f0:	89 55 10             	mov    %edx,0x10(%ebp)
  8018f3:	85 c0                	test   %eax,%eax
  8018f5:	75 dd                	jne    8018d4 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8018f7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8018fa:	c9                   	leave  
  8018fb:	c3                   	ret    

008018fc <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8018fc:	55                   	push   %ebp
  8018fd:	89 e5                	mov    %esp,%ebp
  8018ff:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801902:	8b 45 0c             	mov    0xc(%ebp),%eax
  801905:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801908:	8b 45 08             	mov    0x8(%ebp),%eax
  80190b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80190e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801911:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801914:	73 50                	jae    801966 <memmove+0x6a>
  801916:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801919:	8b 45 10             	mov    0x10(%ebp),%eax
  80191c:	01 d0                	add    %edx,%eax
  80191e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801921:	76 43                	jbe    801966 <memmove+0x6a>
		s += n;
  801923:	8b 45 10             	mov    0x10(%ebp),%eax
  801926:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801929:	8b 45 10             	mov    0x10(%ebp),%eax
  80192c:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80192f:	eb 10                	jmp    801941 <memmove+0x45>
			*--d = *--s;
  801931:	ff 4d f8             	decl   -0x8(%ebp)
  801934:	ff 4d fc             	decl   -0x4(%ebp)
  801937:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80193a:	8a 10                	mov    (%eax),%dl
  80193c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80193f:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801941:	8b 45 10             	mov    0x10(%ebp),%eax
  801944:	8d 50 ff             	lea    -0x1(%eax),%edx
  801947:	89 55 10             	mov    %edx,0x10(%ebp)
  80194a:	85 c0                	test   %eax,%eax
  80194c:	75 e3                	jne    801931 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80194e:	eb 23                	jmp    801973 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801950:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801953:	8d 50 01             	lea    0x1(%eax),%edx
  801956:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801959:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80195c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80195f:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801962:	8a 12                	mov    (%edx),%dl
  801964:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801966:	8b 45 10             	mov    0x10(%ebp),%eax
  801969:	8d 50 ff             	lea    -0x1(%eax),%edx
  80196c:	89 55 10             	mov    %edx,0x10(%ebp)
  80196f:	85 c0                	test   %eax,%eax
  801971:	75 dd                	jne    801950 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801973:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801976:	c9                   	leave  
  801977:	c3                   	ret    

00801978 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801978:	55                   	push   %ebp
  801979:	89 e5                	mov    %esp,%ebp
  80197b:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80197e:	8b 45 08             	mov    0x8(%ebp),%eax
  801981:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801984:	8b 45 0c             	mov    0xc(%ebp),%eax
  801987:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80198a:	eb 2a                	jmp    8019b6 <memcmp+0x3e>
		if (*s1 != *s2)
  80198c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80198f:	8a 10                	mov    (%eax),%dl
  801991:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801994:	8a 00                	mov    (%eax),%al
  801996:	38 c2                	cmp    %al,%dl
  801998:	74 16                	je     8019b0 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80199a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80199d:	8a 00                	mov    (%eax),%al
  80199f:	0f b6 d0             	movzbl %al,%edx
  8019a2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019a5:	8a 00                	mov    (%eax),%al
  8019a7:	0f b6 c0             	movzbl %al,%eax
  8019aa:	29 c2                	sub    %eax,%edx
  8019ac:	89 d0                	mov    %edx,%eax
  8019ae:	eb 18                	jmp    8019c8 <memcmp+0x50>
		s1++, s2++;
  8019b0:	ff 45 fc             	incl   -0x4(%ebp)
  8019b3:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8019b6:	8b 45 10             	mov    0x10(%ebp),%eax
  8019b9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019bc:	89 55 10             	mov    %edx,0x10(%ebp)
  8019bf:	85 c0                	test   %eax,%eax
  8019c1:	75 c9                	jne    80198c <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8019c3:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8019c8:	c9                   	leave  
  8019c9:	c3                   	ret    

008019ca <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8019ca:	55                   	push   %ebp
  8019cb:	89 e5                	mov    %esp,%ebp
  8019cd:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8019d0:	8b 55 08             	mov    0x8(%ebp),%edx
  8019d3:	8b 45 10             	mov    0x10(%ebp),%eax
  8019d6:	01 d0                	add    %edx,%eax
  8019d8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8019db:	eb 15                	jmp    8019f2 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8019dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8019e0:	8a 00                	mov    (%eax),%al
  8019e2:	0f b6 d0             	movzbl %al,%edx
  8019e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019e8:	0f b6 c0             	movzbl %al,%eax
  8019eb:	39 c2                	cmp    %eax,%edx
  8019ed:	74 0d                	je     8019fc <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8019ef:	ff 45 08             	incl   0x8(%ebp)
  8019f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f5:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8019f8:	72 e3                	jb     8019dd <memfind+0x13>
  8019fa:	eb 01                	jmp    8019fd <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8019fc:	90                   	nop
	return (void *) s;
  8019fd:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801a00:	c9                   	leave  
  801a01:	c3                   	ret    

00801a02 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801a02:	55                   	push   %ebp
  801a03:	89 e5                	mov    %esp,%ebp
  801a05:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801a08:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801a0f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a16:	eb 03                	jmp    801a1b <strtol+0x19>
		s++;
  801a18:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a1b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a1e:	8a 00                	mov    (%eax),%al
  801a20:	3c 20                	cmp    $0x20,%al
  801a22:	74 f4                	je     801a18 <strtol+0x16>
  801a24:	8b 45 08             	mov    0x8(%ebp),%eax
  801a27:	8a 00                	mov    (%eax),%al
  801a29:	3c 09                	cmp    $0x9,%al
  801a2b:	74 eb                	je     801a18 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801a2d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a30:	8a 00                	mov    (%eax),%al
  801a32:	3c 2b                	cmp    $0x2b,%al
  801a34:	75 05                	jne    801a3b <strtol+0x39>
		s++;
  801a36:	ff 45 08             	incl   0x8(%ebp)
  801a39:	eb 13                	jmp    801a4e <strtol+0x4c>
	else if (*s == '-')
  801a3b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a3e:	8a 00                	mov    (%eax),%al
  801a40:	3c 2d                	cmp    $0x2d,%al
  801a42:	75 0a                	jne    801a4e <strtol+0x4c>
		s++, neg = 1;
  801a44:	ff 45 08             	incl   0x8(%ebp)
  801a47:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801a4e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a52:	74 06                	je     801a5a <strtol+0x58>
  801a54:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801a58:	75 20                	jne    801a7a <strtol+0x78>
  801a5a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5d:	8a 00                	mov    (%eax),%al
  801a5f:	3c 30                	cmp    $0x30,%al
  801a61:	75 17                	jne    801a7a <strtol+0x78>
  801a63:	8b 45 08             	mov    0x8(%ebp),%eax
  801a66:	40                   	inc    %eax
  801a67:	8a 00                	mov    (%eax),%al
  801a69:	3c 78                	cmp    $0x78,%al
  801a6b:	75 0d                	jne    801a7a <strtol+0x78>
		s += 2, base = 16;
  801a6d:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801a71:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801a78:	eb 28                	jmp    801aa2 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801a7a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a7e:	75 15                	jne    801a95 <strtol+0x93>
  801a80:	8b 45 08             	mov    0x8(%ebp),%eax
  801a83:	8a 00                	mov    (%eax),%al
  801a85:	3c 30                	cmp    $0x30,%al
  801a87:	75 0c                	jne    801a95 <strtol+0x93>
		s++, base = 8;
  801a89:	ff 45 08             	incl   0x8(%ebp)
  801a8c:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801a93:	eb 0d                	jmp    801aa2 <strtol+0xa0>
	else if (base == 0)
  801a95:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a99:	75 07                	jne    801aa2 <strtol+0xa0>
		base = 10;
  801a9b:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801aa2:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa5:	8a 00                	mov    (%eax),%al
  801aa7:	3c 2f                	cmp    $0x2f,%al
  801aa9:	7e 19                	jle    801ac4 <strtol+0xc2>
  801aab:	8b 45 08             	mov    0x8(%ebp),%eax
  801aae:	8a 00                	mov    (%eax),%al
  801ab0:	3c 39                	cmp    $0x39,%al
  801ab2:	7f 10                	jg     801ac4 <strtol+0xc2>
			dig = *s - '0';
  801ab4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab7:	8a 00                	mov    (%eax),%al
  801ab9:	0f be c0             	movsbl %al,%eax
  801abc:	83 e8 30             	sub    $0x30,%eax
  801abf:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ac2:	eb 42                	jmp    801b06 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801ac4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac7:	8a 00                	mov    (%eax),%al
  801ac9:	3c 60                	cmp    $0x60,%al
  801acb:	7e 19                	jle    801ae6 <strtol+0xe4>
  801acd:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad0:	8a 00                	mov    (%eax),%al
  801ad2:	3c 7a                	cmp    $0x7a,%al
  801ad4:	7f 10                	jg     801ae6 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801ad6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad9:	8a 00                	mov    (%eax),%al
  801adb:	0f be c0             	movsbl %al,%eax
  801ade:	83 e8 57             	sub    $0x57,%eax
  801ae1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ae4:	eb 20                	jmp    801b06 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801ae6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae9:	8a 00                	mov    (%eax),%al
  801aeb:	3c 40                	cmp    $0x40,%al
  801aed:	7e 39                	jle    801b28 <strtol+0x126>
  801aef:	8b 45 08             	mov    0x8(%ebp),%eax
  801af2:	8a 00                	mov    (%eax),%al
  801af4:	3c 5a                	cmp    $0x5a,%al
  801af6:	7f 30                	jg     801b28 <strtol+0x126>
			dig = *s - 'A' + 10;
  801af8:	8b 45 08             	mov    0x8(%ebp),%eax
  801afb:	8a 00                	mov    (%eax),%al
  801afd:	0f be c0             	movsbl %al,%eax
  801b00:	83 e8 37             	sub    $0x37,%eax
  801b03:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801b06:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b09:	3b 45 10             	cmp    0x10(%ebp),%eax
  801b0c:	7d 19                	jge    801b27 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801b0e:	ff 45 08             	incl   0x8(%ebp)
  801b11:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b14:	0f af 45 10          	imul   0x10(%ebp),%eax
  801b18:	89 c2                	mov    %eax,%edx
  801b1a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b1d:	01 d0                	add    %edx,%eax
  801b1f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801b22:	e9 7b ff ff ff       	jmp    801aa2 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801b27:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801b28:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b2c:	74 08                	je     801b36 <strtol+0x134>
		*endptr = (char *) s;
  801b2e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b31:	8b 55 08             	mov    0x8(%ebp),%edx
  801b34:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801b36:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801b3a:	74 07                	je     801b43 <strtol+0x141>
  801b3c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b3f:	f7 d8                	neg    %eax
  801b41:	eb 03                	jmp    801b46 <strtol+0x144>
  801b43:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b46:	c9                   	leave  
  801b47:	c3                   	ret    

00801b48 <ltostr>:

void
ltostr(long value, char *str)
{
  801b48:	55                   	push   %ebp
  801b49:	89 e5                	mov    %esp,%ebp
  801b4b:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801b4e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801b55:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801b5c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801b60:	79 13                	jns    801b75 <ltostr+0x2d>
	{
		neg = 1;
  801b62:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801b69:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b6c:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801b6f:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801b72:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801b75:	8b 45 08             	mov    0x8(%ebp),%eax
  801b78:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801b7d:	99                   	cltd   
  801b7e:	f7 f9                	idiv   %ecx
  801b80:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801b83:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b86:	8d 50 01             	lea    0x1(%eax),%edx
  801b89:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801b8c:	89 c2                	mov    %eax,%edx
  801b8e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b91:	01 d0                	add    %edx,%eax
  801b93:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801b96:	83 c2 30             	add    $0x30,%edx
  801b99:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801b9b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801b9e:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801ba3:	f7 e9                	imul   %ecx
  801ba5:	c1 fa 02             	sar    $0x2,%edx
  801ba8:	89 c8                	mov    %ecx,%eax
  801baa:	c1 f8 1f             	sar    $0x1f,%eax
  801bad:	29 c2                	sub    %eax,%edx
  801baf:	89 d0                	mov    %edx,%eax
  801bb1:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801bb4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bb8:	75 bb                	jne    801b75 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801bba:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801bc1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801bc4:	48                   	dec    %eax
  801bc5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801bc8:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801bcc:	74 3d                	je     801c0b <ltostr+0xc3>
		start = 1 ;
  801bce:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801bd5:	eb 34                	jmp    801c0b <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801bd7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801bda:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bdd:	01 d0                	add    %edx,%eax
  801bdf:	8a 00                	mov    (%eax),%al
  801be1:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801be4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801be7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bea:	01 c2                	add    %eax,%edx
  801bec:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801bef:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf2:	01 c8                	add    %ecx,%eax
  801bf4:	8a 00                	mov    (%eax),%al
  801bf6:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801bf8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801bfb:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bfe:	01 c2                	add    %eax,%edx
  801c00:	8a 45 eb             	mov    -0x15(%ebp),%al
  801c03:	88 02                	mov    %al,(%edx)
		start++ ;
  801c05:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801c08:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801c0b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c0e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c11:	7c c4                	jl     801bd7 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801c13:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801c16:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c19:	01 d0                	add    %edx,%eax
  801c1b:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801c1e:	90                   	nop
  801c1f:	c9                   	leave  
  801c20:	c3                   	ret    

00801c21 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801c21:	55                   	push   %ebp
  801c22:	89 e5                	mov    %esp,%ebp
  801c24:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801c27:	ff 75 08             	pushl  0x8(%ebp)
  801c2a:	e8 c4 f9 ff ff       	call   8015f3 <strlen>
  801c2f:	83 c4 04             	add    $0x4,%esp
  801c32:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801c35:	ff 75 0c             	pushl  0xc(%ebp)
  801c38:	e8 b6 f9 ff ff       	call   8015f3 <strlen>
  801c3d:	83 c4 04             	add    $0x4,%esp
  801c40:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801c43:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801c4a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801c51:	eb 17                	jmp    801c6a <strcconcat+0x49>
		final[s] = str1[s] ;
  801c53:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c56:	8b 45 10             	mov    0x10(%ebp),%eax
  801c59:	01 c2                	add    %eax,%edx
  801c5b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c5e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c61:	01 c8                	add    %ecx,%eax
  801c63:	8a 00                	mov    (%eax),%al
  801c65:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801c67:	ff 45 fc             	incl   -0x4(%ebp)
  801c6a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c6d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801c70:	7c e1                	jl     801c53 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801c72:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801c79:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801c80:	eb 1f                	jmp    801ca1 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801c82:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c85:	8d 50 01             	lea    0x1(%eax),%edx
  801c88:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801c8b:	89 c2                	mov    %eax,%edx
  801c8d:	8b 45 10             	mov    0x10(%ebp),%eax
  801c90:	01 c2                	add    %eax,%edx
  801c92:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801c95:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c98:	01 c8                	add    %ecx,%eax
  801c9a:	8a 00                	mov    (%eax),%al
  801c9c:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801c9e:	ff 45 f8             	incl   -0x8(%ebp)
  801ca1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ca4:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801ca7:	7c d9                	jl     801c82 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801ca9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801cac:	8b 45 10             	mov    0x10(%ebp),%eax
  801caf:	01 d0                	add    %edx,%eax
  801cb1:	c6 00 00             	movb   $0x0,(%eax)
}
  801cb4:	90                   	nop
  801cb5:	c9                   	leave  
  801cb6:	c3                   	ret    

00801cb7 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801cb7:	55                   	push   %ebp
  801cb8:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801cba:	8b 45 14             	mov    0x14(%ebp),%eax
  801cbd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801cc3:	8b 45 14             	mov    0x14(%ebp),%eax
  801cc6:	8b 00                	mov    (%eax),%eax
  801cc8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ccf:	8b 45 10             	mov    0x10(%ebp),%eax
  801cd2:	01 d0                	add    %edx,%eax
  801cd4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801cda:	eb 0c                	jmp    801ce8 <strsplit+0x31>
			*string++ = 0;
  801cdc:	8b 45 08             	mov    0x8(%ebp),%eax
  801cdf:	8d 50 01             	lea    0x1(%eax),%edx
  801ce2:	89 55 08             	mov    %edx,0x8(%ebp)
  801ce5:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801ce8:	8b 45 08             	mov    0x8(%ebp),%eax
  801ceb:	8a 00                	mov    (%eax),%al
  801ced:	84 c0                	test   %al,%al
  801cef:	74 18                	je     801d09 <strsplit+0x52>
  801cf1:	8b 45 08             	mov    0x8(%ebp),%eax
  801cf4:	8a 00                	mov    (%eax),%al
  801cf6:	0f be c0             	movsbl %al,%eax
  801cf9:	50                   	push   %eax
  801cfa:	ff 75 0c             	pushl  0xc(%ebp)
  801cfd:	e8 83 fa ff ff       	call   801785 <strchr>
  801d02:	83 c4 08             	add    $0x8,%esp
  801d05:	85 c0                	test   %eax,%eax
  801d07:	75 d3                	jne    801cdc <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801d09:	8b 45 08             	mov    0x8(%ebp),%eax
  801d0c:	8a 00                	mov    (%eax),%al
  801d0e:	84 c0                	test   %al,%al
  801d10:	74 5a                	je     801d6c <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801d12:	8b 45 14             	mov    0x14(%ebp),%eax
  801d15:	8b 00                	mov    (%eax),%eax
  801d17:	83 f8 0f             	cmp    $0xf,%eax
  801d1a:	75 07                	jne    801d23 <strsplit+0x6c>
		{
			return 0;
  801d1c:	b8 00 00 00 00       	mov    $0x0,%eax
  801d21:	eb 66                	jmp    801d89 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801d23:	8b 45 14             	mov    0x14(%ebp),%eax
  801d26:	8b 00                	mov    (%eax),%eax
  801d28:	8d 48 01             	lea    0x1(%eax),%ecx
  801d2b:	8b 55 14             	mov    0x14(%ebp),%edx
  801d2e:	89 0a                	mov    %ecx,(%edx)
  801d30:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d37:	8b 45 10             	mov    0x10(%ebp),%eax
  801d3a:	01 c2                	add    %eax,%edx
  801d3c:	8b 45 08             	mov    0x8(%ebp),%eax
  801d3f:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d41:	eb 03                	jmp    801d46 <strsplit+0x8f>
			string++;
  801d43:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d46:	8b 45 08             	mov    0x8(%ebp),%eax
  801d49:	8a 00                	mov    (%eax),%al
  801d4b:	84 c0                	test   %al,%al
  801d4d:	74 8b                	je     801cda <strsplit+0x23>
  801d4f:	8b 45 08             	mov    0x8(%ebp),%eax
  801d52:	8a 00                	mov    (%eax),%al
  801d54:	0f be c0             	movsbl %al,%eax
  801d57:	50                   	push   %eax
  801d58:	ff 75 0c             	pushl  0xc(%ebp)
  801d5b:	e8 25 fa ff ff       	call   801785 <strchr>
  801d60:	83 c4 08             	add    $0x8,%esp
  801d63:	85 c0                	test   %eax,%eax
  801d65:	74 dc                	je     801d43 <strsplit+0x8c>
			string++;
	}
  801d67:	e9 6e ff ff ff       	jmp    801cda <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801d6c:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801d6d:	8b 45 14             	mov    0x14(%ebp),%eax
  801d70:	8b 00                	mov    (%eax),%eax
  801d72:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d79:	8b 45 10             	mov    0x10(%ebp),%eax
  801d7c:	01 d0                	add    %edx,%eax
  801d7e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801d84:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801d89:	c9                   	leave  
  801d8a:	c3                   	ret    

00801d8b <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801d8b:	55                   	push   %ebp
  801d8c:	89 e5                	mov    %esp,%ebp
  801d8e:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801d91:	8b 45 08             	mov    0x8(%ebp),%eax
  801d94:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801d97:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801d9e:	eb 4a                	jmp    801dea <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801da0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801da3:	8b 45 08             	mov    0x8(%ebp),%eax
  801da6:	01 c2                	add    %eax,%edx
  801da8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801dab:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dae:	01 c8                	add    %ecx,%eax
  801db0:	8a 00                	mov    (%eax),%al
  801db2:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801db4:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801db7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dba:	01 d0                	add    %edx,%eax
  801dbc:	8a 00                	mov    (%eax),%al
  801dbe:	3c 40                	cmp    $0x40,%al
  801dc0:	7e 25                	jle    801de7 <str2lower+0x5c>
  801dc2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801dc5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dc8:	01 d0                	add    %edx,%eax
  801dca:	8a 00                	mov    (%eax),%al
  801dcc:	3c 5a                	cmp    $0x5a,%al
  801dce:	7f 17                	jg     801de7 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801dd0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801dd3:	8b 45 08             	mov    0x8(%ebp),%eax
  801dd6:	01 d0                	add    %edx,%eax
  801dd8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801ddb:	8b 55 08             	mov    0x8(%ebp),%edx
  801dde:	01 ca                	add    %ecx,%edx
  801de0:	8a 12                	mov    (%edx),%dl
  801de2:	83 c2 20             	add    $0x20,%edx
  801de5:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801de7:	ff 45 fc             	incl   -0x4(%ebp)
  801dea:	ff 75 0c             	pushl  0xc(%ebp)
  801ded:	e8 01 f8 ff ff       	call   8015f3 <strlen>
  801df2:	83 c4 04             	add    $0x4,%esp
  801df5:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801df8:	7f a6                	jg     801da0 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801dfa:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801dfd:	c9                   	leave  
  801dfe:	c3                   	ret    

00801dff <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801dff:	55                   	push   %ebp
  801e00:	89 e5                	mov    %esp,%ebp
  801e02:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801e05:	a1 10 40 80 00       	mov    0x804010,%eax
  801e0a:	85 c0                	test   %eax,%eax
  801e0c:	74 2d                	je     801e3b <uheap_init+0x3c>
	{
		buddy_init();
  801e0e:	e8 38 0d 00 00       	call   802b4b <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801e13:	e8 e2 0b 00 00       	call   8029fa <sys_get_uheap_strategy>
  801e18:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801e1d:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801e24:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801e27:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801e2e:	00 00 80 
		__firstTimeFlag = 0;
  801e31:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801e38:	00 00 00 
	}
}
  801e3b:	90                   	nop
  801e3c:	c9                   	leave  
  801e3d:	c3                   	ret    

00801e3e <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801e3e:	55                   	push   %ebp
  801e3f:	89 e5                	mov    %esp,%ebp
  801e41:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801e44:	8b 45 08             	mov    0x8(%ebp),%eax
  801e47:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801e4a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801e4d:	05 00 00 00 80       	add    $0x80000000,%eax
  801e52:	c1 e8 0c             	shr    $0xc,%eax
  801e55:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801e58:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801e5b:	c9                   	leave  
  801e5c:	c3                   	ret    

00801e5d <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801e5d:	55                   	push   %ebp
  801e5e:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801e60:	8b 45 08             	mov    0x8(%ebp),%eax
  801e63:	05 00 00 08 00       	add    $0x80000,%eax
  801e68:	c1 e0 0c             	shl    $0xc,%eax
}
  801e6b:	5d                   	pop    %ebp
  801e6c:	c3                   	ret    

00801e6d <uremgap>:

void uremgap(uint32 curgap)
{
  801e6d:	55                   	push   %ebp
  801e6e:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801e70:	8b 45 08             	mov    0x8(%ebp),%eax
  801e73:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801e7a:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801e7f:	74 1d                	je     801e9e <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801e81:	8b 45 08             	mov    0x8(%ebp),%eax
  801e84:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801e8b:	8b 55 08             	mov    0x8(%ebp),%edx
  801e8e:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801e95:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801e9c:	eb 0f                	jmp    801ead <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801e9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801ea1:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801ea8:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801ead:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb0:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801eb7:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ebc:	74 1d                	je     801edb <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801ebe:	8b 45 08             	mov    0x8(%ebp),%eax
  801ec1:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801ec8:	8b 55 08             	mov    0x8(%ebp),%edx
  801ecb:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801ed2:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801ed9:	eb 0f                	jmp    801eea <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801edb:	8b 45 08             	mov    0x8(%ebp),%eax
  801ede:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801ee5:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801eea:	8b 45 08             	mov    0x8(%ebp),%eax
  801eed:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801ef4:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801ef8:	8b 45 08             	mov    0x8(%ebp),%eax
  801efb:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801f02:	00 00 00 a0 
}
  801f06:	90                   	nop
  801f07:	5d                   	pop    %ebp
  801f08:	c3                   	ret    

00801f09 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801f09:	55                   	push   %ebp
  801f0a:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801f0c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f0f:	8b 55 08             	mov    0x8(%ebp),%edx
  801f12:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801f19:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801f20:	75 1a                	jne    801f3c <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801f22:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801f28:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f2b:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801f32:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f35:	a3 08 40 80 00       	mov    %eax,0x804008
  801f3a:	eb 21                	jmp    801f5d <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801f3c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f3f:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801f46:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f49:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801f50:	8b 45 08             	mov    0x8(%ebp),%eax
  801f53:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f56:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801f5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f60:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801f67:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801f6c:	74 16                	je     801f84 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801f6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f71:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801f78:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f7b:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801f82:	eb 08                	jmp    801f8c <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801f84:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f87:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801f8c:	90                   	nop
  801f8d:	5d                   	pop    %ebp
  801f8e:	c3                   	ret    

00801f8f <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801f8f:	55                   	push   %ebp
  801f90:	89 e5                	mov    %esp,%ebp
  801f92:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801f95:	83 ec 0c             	sub    $0xc,%esp
  801f98:	68 00 10 00 00       	push   $0x1000
  801f9d:	e8 6a 00 00 00       	call   80200c <malloc>
  801fa2:	83 c4 10             	add    $0x10,%esp
  801fa5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801fa8:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801fac:	75 07                	jne    801fb5 <create_buddy_space+0x26>
  801fae:	b8 00 00 00 00       	mov    $0x0,%eax
  801fb3:	eb 22                	jmp    801fd7 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801fb5:	83 ec 0c             	sub    $0xc,%esp
  801fb8:	ff 75 f4             	pushl  -0xc(%ebp)
  801fbb:	e8 7e fe ff ff       	call   801e3e <ugetindex>
  801fc0:	83 c4 10             	add    $0x10,%esp
  801fc3:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801fc6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fc9:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801fd0:	01 00 00 00 
	return va;
  801fd4:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801fd7:	c9                   	leave  
  801fd8:	c3                   	ret    

00801fd9 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801fd9:	55                   	push   %ebp
  801fda:	89 e5                	mov    %esp,%ebp
  801fdc:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801fdf:	ff 75 08             	pushl  0x8(%ebp)
  801fe2:	e8 57 fe ff ff       	call   801e3e <ugetindex>
  801fe7:	83 c4 04             	add    $0x4,%esp
  801fea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801fed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ff0:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801ff7:	00 00 00 00 
	free(va);
  801ffb:	83 ec 0c             	sub    $0xc,%esp
  801ffe:	ff 75 08             	pushl  0x8(%ebp)
  802001:	e8 4c 02 00 00       	call   802252 <free>
  802006:	83 c4 10             	add    $0x10,%esp
}
  802009:	90                   	nop
  80200a:	c9                   	leave  
  80200b:	c3                   	ret    

0080200c <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  80200c:	55                   	push   %ebp
  80200d:	89 e5                	mov    %esp,%ebp
  80200f:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802012:	e8 e8 fd ff ff       	call   801dff <uheap_init>
	if (size == 0) return NULL ;
  802017:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80201b:	75 0a                	jne    802027 <malloc+0x1b>
  80201d:	b8 00 00 00 00       	mov    $0x0,%eax
  802022:	e9 29 02 00 00       	jmp    802250 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  802027:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  80202e:	77 13                	ja     802043 <malloc+0x37>
  802030:	83 ec 0c             	sub    $0xc,%esp
  802033:	ff 75 08             	pushl  0x8(%ebp)
  802036:	e8 ca 0b 00 00       	call   802c05 <alloc_block>
  80203b:	83 c4 10             	add    $0x10,%esp
  80203e:	e9 0d 02 00 00       	jmp    802250 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  802043:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  80204a:	76 0a                	jbe    802056 <malloc+0x4a>
  80204c:	b8 00 00 00 00       	mov    $0x0,%eax
  802051:	e9 fa 01 00 00       	jmp    802250 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  802056:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80205d:	8b 55 08             	mov    0x8(%ebp),%edx
  802060:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802063:	01 d0                	add    %edx,%eax
  802065:	48                   	dec    %eax
  802066:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802069:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80206c:	ba 00 00 00 00       	mov    $0x0,%edx
  802071:	f7 75 ec             	divl   -0x14(%ebp)
  802074:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802077:	29 d0                	sub    %edx,%eax
  802079:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  80207c:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  802083:	a1 08 40 80 00       	mov    0x804008,%eax
  802088:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80208b:	eb 4b                	jmp    8020d8 <malloc+0xcc>
	{
		if(usz[cur] == size){
  80208d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802090:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802097:	3b 45 08             	cmp    0x8(%ebp),%eax
  80209a:	75 08                	jne    8020a4 <malloc+0x98>
			mx = cur;
  80209c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80209f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8020a2:	eb 3d                	jmp    8020e1 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8020a4:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8020ab:	74 18                	je     8020c5 <malloc+0xb9>
  8020ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020b0:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8020b7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020ba:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020c1:	39 c2                	cmp    %eax,%edx
  8020c3:	73 06                	jae    8020cb <malloc+0xbf>
  8020c5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020c8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8020cb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020ce:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8020d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8020d8:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8020df:	75 ac                	jne    80208d <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  8020e1:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8020e8:	0f 84 a3 00 00 00    	je     802191 <malloc+0x185>
  8020ee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020f1:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020f8:	3b 45 08             	cmp    0x8(%ebp),%eax
  8020fb:	0f 86 90 00 00 00    	jbe    802191 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  802101:	83 ec 0c             	sub    $0xc,%esp
  802104:	ff 75 f0             	pushl  -0x10(%ebp)
  802107:	e8 51 fd ff ff       	call   801e5d <ugetaddr>
  80210c:	83 c4 10             	add    $0x10,%esp
  80210f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  802112:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802115:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80211c:	2b 45 08             	sub    0x8(%ebp),%eax
  80211f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  802122:	8b 45 08             	mov    0x8(%ebp),%eax
  802125:	c1 e8 0c             	shr    $0xc,%eax
  802128:	89 c2                	mov    %eax,%edx
  80212a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80212d:	01 d0                	add    %edx,%eax
  80212f:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  802132:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802135:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80213c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  80213f:	83 ec 0c             	sub    $0xc,%esp
  802142:	ff 75 f0             	pushl  -0x10(%ebp)
  802145:	e8 23 fd ff ff       	call   801e6d <uremgap>
  80214a:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80214d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802150:	8b 55 08             	mov    0x8(%ebp),%edx
  802153:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  80215a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80215d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802160:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  802167:	83 ec 08             	sub    $0x8,%esp
  80216a:	ff 75 dc             	pushl  -0x24(%ebp)
  80216d:	ff 75 d8             	pushl  -0x28(%ebp)
  802170:	e8 94 fd ff ff       	call   801f09 <uaddgap>
  802175:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  802178:	83 ec 08             	sub    $0x8,%esp
  80217b:	ff 75 08             	pushl  0x8(%ebp)
  80217e:	ff 75 e4             	pushl  -0x1c(%ebp)
  802181:	e8 a9 09 00 00       	call   802b2f <sys_allocate_user_mem>
  802186:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802189:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80218c:	e9 bf 00 00 00       	jmp    802250 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  802191:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802198:	74 51                	je     8021eb <malloc+0x1df>
  80219a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80219d:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8021a4:	3b 45 08             	cmp    0x8(%ebp),%eax
  8021a7:	75 42                	jne    8021eb <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  8021a9:	83 ec 0c             	sub    $0xc,%esp
  8021ac:	ff 75 f0             	pushl  -0x10(%ebp)
  8021af:	e8 a9 fc ff ff       	call   801e5d <ugetaddr>
  8021b4:	83 c4 10             	add    $0x10,%esp
  8021b7:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8021ba:	83 ec 0c             	sub    $0xc,%esp
  8021bd:	ff 75 f0             	pushl  -0x10(%ebp)
  8021c0:	e8 a8 fc ff ff       	call   801e6d <uremgap>
  8021c5:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8021c8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021cb:	8b 55 08             	mov    0x8(%ebp),%edx
  8021ce:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  8021d5:	83 ec 08             	sub    $0x8,%esp
  8021d8:	ff 75 08             	pushl  0x8(%ebp)
  8021db:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021de:	e8 4c 09 00 00       	call   802b2f <sys_allocate_user_mem>
  8021e3:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8021e6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021e9:	eb 65                	jmp    802250 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  8021eb:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8021f0:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  8021f5:	29 c2                	sub    %eax,%edx
  8021f7:	89 d0                	mov    %edx,%eax
  8021f9:	3b 45 08             	cmp    0x8(%ebp),%eax
  8021fc:	73 07                	jae    802205 <malloc+0x1f9>
  8021fe:	b8 00 00 00 00       	mov    $0x0,%eax
  802203:	eb 4b                	jmp    802250 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  802205:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80220a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80220d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802210:	83 ec 0c             	sub    $0xc,%esp
  802213:	50                   	push   %eax
  802214:	e8 25 fc ff ff       	call   801e3e <ugetindex>
  802219:	83 c4 10             	add    $0x10,%esp
  80221c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  80221f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802222:	8b 55 08             	mov    0x8(%ebp),%edx
  802225:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  80222c:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  802232:	8b 45 08             	mov    0x8(%ebp),%eax
  802235:	01 d0                	add    %edx,%eax
  802237:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  80223c:	83 ec 08             	sub    $0x8,%esp
  80223f:	ff 75 08             	pushl  0x8(%ebp)
  802242:	ff 75 d0             	pushl  -0x30(%ebp)
  802245:	e8 e5 08 00 00       	call   802b2f <sys_allocate_user_mem>
  80224a:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80224d:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  802250:	c9                   	leave  
  802251:	c3                   	ret    

00802252 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  802252:	55                   	push   %ebp
  802253:	89 e5                	mov    %esp,%ebp
  802255:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  802258:	8b 45 08             	mov    0x8(%ebp),%eax
  80225b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80225e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802261:	85 c0                	test   %eax,%eax
  802263:	0f 89 fd 01 00 00    	jns    802466 <free+0x214>
  802269:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80226e:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  802271:	0f 83 ef 01 00 00    	jae    802466 <free+0x214>
  802277:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80227b:	0f 84 e5 01 00 00    	je     802466 <free+0x214>
	uint32 index = ugetindex((void*)va);
  802281:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802284:	50                   	push   %eax
  802285:	e8 b4 fb ff ff       	call   801e3e <ugetindex>
  80228a:	83 c4 04             	add    $0x4,%esp
  80228d:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802290:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802293:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  80229a:	85 c0                	test   %eax,%eax
  80229c:	74 13                	je     8022b1 <free+0x5f>
		free_block(virtual_address);
  80229e:	83 ec 0c             	sub    $0xc,%esp
  8022a1:	ff 75 08             	pushl  0x8(%ebp)
  8022a4:	e8 12 0e 00 00       	call   8030bb <free_block>
  8022a9:	83 c4 10             	add    $0x10,%esp
		return;
  8022ac:	e9 b9 01 00 00       	jmp    80246a <free+0x218>
	}
	uint32 size = usz[index];
  8022b1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022b4:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8022bb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8022be:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022c1:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8022c4:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8022cb:	a1 08 40 80 00       	mov    0x804008,%eax
  8022d0:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8022d3:	eb 1b                	jmp    8022f0 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  8022d5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022d8:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8022db:	73 1e                	jae    8022fb <free+0xa9>
  8022dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022e0:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8022e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8022e6:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8022ed:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8022f0:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8022f7:	75 dc                	jne    8022d5 <free+0x83>
  8022f9:	eb 01                	jmp    8022fc <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8022fb:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8022fc:	83 ec 08             	sub    $0x8,%esp
  8022ff:	ff 75 e0             	pushl  -0x20(%ebp)
  802302:	ff 75 f0             	pushl  -0x10(%ebp)
  802305:	e8 ff fb ff ff       	call   801f09 <uaddgap>
  80230a:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80230d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802310:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802317:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80231a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80231d:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  802324:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802327:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80232e:	74 55                	je     802385 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802330:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802333:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80233a:	c1 e8 0c             	shr    $0xc,%eax
  80233d:	89 c2                	mov    %eax,%edx
  80233f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802342:	01 d0                	add    %edx,%eax
  802344:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802347:	75 3c                	jne    802385 <free+0x133>
			usz[cur] += usz[nxt];
  802349:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80234c:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802353:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802356:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80235d:	01 c2                	add    %eax,%edx
  80235f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802362:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  802369:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80236c:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802373:	00 00 00 00 
			uremgap(nxt);
  802377:	83 ec 0c             	sub    $0xc,%esp
  80237a:	ff 75 dc             	pushl  -0x24(%ebp)
  80237d:	e8 eb fa ff ff       	call   801e6d <uremgap>
  802382:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  802385:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80238c:	74 5b                	je     8023e9 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80238e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802391:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802398:	c1 e8 0c             	shr    $0xc,%eax
  80239b:	89 c2                	mov    %eax,%edx
  80239d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023a0:	01 d0                	add    %edx,%eax
  8023a2:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8023a5:	75 42                	jne    8023e9 <free+0x197>
			usz[prv] += usz[cur];
  8023a7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023aa:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8023b1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023b4:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8023bb:	01 c2                	add    %eax,%edx
  8023bd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023c0:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  8023c7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023ca:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8023d1:	00 00 00 00 
			uremgap(cur);
  8023d5:	83 ec 0c             	sub    $0xc,%esp
  8023d8:	ff 75 e0             	pushl  -0x20(%ebp)
  8023db:	e8 8d fa ff ff       	call   801e6d <uremgap>
  8023e0:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  8023e3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023e6:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8023e9:	83 ec 08             	sub    $0x8,%esp
  8023ec:	ff 75 e4             	pushl  -0x1c(%ebp)
  8023ef:	ff 75 ec             	pushl  -0x14(%ebp)
  8023f2:	e8 1c 07 00 00       	call   802b13 <sys_free_user_mem>
  8023f7:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8023fa:	eb 5c                	jmp    802458 <free+0x206>
		uint32 tmp = ULastGap;
  8023fc:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802401:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802404:	83 ec 0c             	sub    $0xc,%esp
  802407:	ff 75 d4             	pushl  -0x2c(%ebp)
  80240a:	e8 4e fa ff ff       	call   801e5d <ugetaddr>
  80240f:	83 c4 10             	add    $0x10,%esp
  802412:	89 c2                	mov    %eax,%edx
  802414:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802417:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80241e:	01 c2                	add    %eax,%edx
  802420:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802425:	39 c2                	cmp    %eax,%edx
  802427:	75 40                	jne    802469 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802429:	83 ec 0c             	sub    $0xc,%esp
  80242c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80242f:	e8 29 fa ff ff       	call   801e5d <ugetaddr>
  802434:	83 c4 10             	add    $0x10,%esp
  802437:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  80243c:	83 ec 0c             	sub    $0xc,%esp
  80243f:	ff 75 d4             	pushl  -0x2c(%ebp)
  802442:	e8 26 fa ff ff       	call   801e6d <uremgap>
  802447:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  80244a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80244d:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802454:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802458:	a1 0c 40 80 00       	mov    0x80400c,%eax
  80245d:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802462:	75 98                	jne    8023fc <free+0x1aa>
  802464:	eb 04                	jmp    80246a <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802466:	90                   	nop
  802467:	eb 01                	jmp    80246a <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802469:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  80246a:	c9                   	leave  
  80246b:	c3                   	ret    

0080246c <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80246c:	55                   	push   %ebp
  80246d:	89 e5                	mov    %esp,%ebp
  80246f:	83 ec 38             	sub    $0x38,%esp
  802472:	8b 45 10             	mov    0x10(%ebp),%eax
  802475:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802478:	e8 82 f9 ff ff       	call   801dff <uheap_init>
	if (size == 0) return NULL ;
  80247d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802481:	75 0a                	jne    80248d <smalloc+0x21>
  802483:	b8 00 00 00 00       	mov    $0x0,%eax
  802488:	e9 87 00 00 00       	jmp    802514 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80248d:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  802494:	8b 55 0c             	mov    0xc(%ebp),%edx
  802497:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80249a:	01 d0                	add    %edx,%eax
  80249c:	48                   	dec    %eax
  80249d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024a3:	ba 00 00 00 00       	mov    $0x0,%edx
  8024a8:	f7 75 f4             	divl   -0xc(%ebp)
  8024ab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024ae:	29 d0                	sub    %edx,%eax
  8024b0:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8024b3:	83 ec 0c             	sub    $0xc,%esp
  8024b6:	ff 75 ec             	pushl  -0x14(%ebp)
  8024b9:	e8 4e fb ff ff       	call   80200c <malloc>
  8024be:	83 c4 10             	add    $0x10,%esp
  8024c1:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8024c4:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8024c8:	75 07                	jne    8024d1 <smalloc+0x65>
  8024ca:	b8 00 00 00 00       	mov    $0x0,%eax
  8024cf:	eb 43                	jmp    802514 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  8024d1:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  8024d5:	ff 75 e8             	pushl  -0x18(%ebp)
  8024d8:	50                   	push   %eax
  8024d9:	ff 75 0c             	pushl  0xc(%ebp)
  8024dc:	ff 75 08             	pushl  0x8(%ebp)
  8024df:	e8 eb 02 00 00       	call   8027cf <sys_create_shared_object>
  8024e4:	83 c4 10             	add    $0x10,%esp
  8024e7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  8024ea:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  8024ee:	74 0c                	je     8024fc <smalloc+0x90>
  8024f0:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  8024f4:	74 06                	je     8024fc <smalloc+0x90>
  8024f6:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  8024fa:	75 15                	jne    802511 <smalloc+0xa5>
		free(va);
  8024fc:	83 ec 0c             	sub    $0xc,%esp
  8024ff:	ff 75 e8             	pushl  -0x18(%ebp)
  802502:	e8 4b fd ff ff       	call   802252 <free>
  802507:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80250a:	b8 00 00 00 00       	mov    $0x0,%eax
  80250f:	eb 03                	jmp    802514 <smalloc+0xa8>
	}
	return va;
  802511:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802514:	c9                   	leave  
  802515:	c3                   	ret    

00802516 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802516:	55                   	push   %ebp
  802517:	89 e5                	mov    %esp,%ebp
  802519:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80251c:	e8 de f8 ff ff       	call   801dff <uheap_init>
	//==============================================================
	int size = 0;
  802521:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802528:	8b 45 08             	mov    0x8(%ebp),%eax
  80252b:	83 ec 04             	sub    $0x4,%esp
  80252e:	8d 55 e0             	lea    -0x20(%ebp),%edx
  802531:	52                   	push   %edx
  802532:	ff 75 0c             	pushl  0xc(%ebp)
  802535:	50                   	push   %eax
  802536:	e8 be 02 00 00       	call   8027f9 <sys_get_share_info>
  80253b:	83 c4 10             	add    $0x10,%esp
  80253e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  802541:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  802545:	75 07                	jne    80254e <sget+0x38>
  802547:	b8 00 00 00 00       	mov    $0x0,%eax
  80254c:	eb 6b                	jmp    8025b9 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80254e:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802555:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802558:	89 c2                	mov    %eax,%edx
  80255a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80255d:	01 d0                	add    %edx,%eax
  80255f:	48                   	dec    %eax
  802560:	89 45 ec             	mov    %eax,-0x14(%ebp)
  802563:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802566:	ba 00 00 00 00       	mov    $0x0,%edx
  80256b:	f7 75 f0             	divl   -0x10(%ebp)
  80256e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802571:	29 d0                	sub    %edx,%eax
  802573:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802576:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802579:	83 ec 0c             	sub    $0xc,%esp
  80257c:	50                   	push   %eax
  80257d:	e8 8a fa ff ff       	call   80200c <malloc>
  802582:	83 c4 10             	add    $0x10,%esp
  802585:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802588:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80258c:	75 07                	jne    802595 <sget+0x7f>
  80258e:	b8 00 00 00 00       	mov    $0x0,%eax
  802593:	eb 24                	jmp    8025b9 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  802595:	83 ec 08             	sub    $0x8,%esp
  802598:	ff 75 e8             	pushl  -0x18(%ebp)
  80259b:	ff 75 f4             	pushl  -0xc(%ebp)
  80259e:	e8 74 02 00 00       	call   802817 <sys_get_shared_object>
  8025a3:	83 c4 10             	add    $0x10,%esp
  8025a6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8025a9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025ad:	75 05                	jne    8025b4 <sget+0x9e>
  8025af:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8025b2:	eb 05                	jmp    8025b9 <sget+0xa3>
	else return NULL;
  8025b4:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8025b9:	c9                   	leave  
  8025ba:	c3                   	ret    

008025bb <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  8025bb:	55                   	push   %ebp
  8025bc:	89 e5                	mov    %esp,%ebp
  8025be:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  8025c1:	83 ec 04             	sub    $0x4,%esp
  8025c4:	68 5c 3e 80 00       	push   $0x803e5c
  8025c9:	68 0b 01 00 00       	push   $0x10b
  8025ce:	68 80 3e 80 00       	push   $0x803e80
  8025d3:	e8 6c e4 ff ff       	call   800a44 <_panic>

008025d8 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8025d8:	55                   	push   %ebp
  8025d9:	89 e5                	mov    %esp,%ebp
  8025db:	57                   	push   %edi
  8025dc:	56                   	push   %esi
  8025dd:	53                   	push   %ebx
  8025de:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8025e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025e7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8025ea:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8025ed:	8b 7d 18             	mov    0x18(%ebp),%edi
  8025f0:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8025f3:	cd 30                	int    $0x30
  8025f5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8025f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8025fb:	83 c4 10             	add    $0x10,%esp
  8025fe:	5b                   	pop    %ebx
  8025ff:	5e                   	pop    %esi
  802600:	5f                   	pop    %edi
  802601:	5d                   	pop    %ebp
  802602:	c3                   	ret    

00802603 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802603:	55                   	push   %ebp
  802604:	89 e5                	mov    %esp,%ebp
  802606:	83 ec 04             	sub    $0x4,%esp
  802609:	8b 45 10             	mov    0x10(%ebp),%eax
  80260c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80260f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802612:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802616:	8b 45 08             	mov    0x8(%ebp),%eax
  802619:	6a 00                	push   $0x0
  80261b:	51                   	push   %ecx
  80261c:	52                   	push   %edx
  80261d:	ff 75 0c             	pushl  0xc(%ebp)
  802620:	50                   	push   %eax
  802621:	6a 00                	push   $0x0
  802623:	e8 b0 ff ff ff       	call   8025d8 <syscall>
  802628:	83 c4 18             	add    $0x18,%esp
}
  80262b:	90                   	nop
  80262c:	c9                   	leave  
  80262d:	c3                   	ret    

0080262e <sys_cgetc>:

int
sys_cgetc(void)
{
  80262e:	55                   	push   %ebp
  80262f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802631:	6a 00                	push   $0x0
  802633:	6a 00                	push   $0x0
  802635:	6a 00                	push   $0x0
  802637:	6a 00                	push   $0x0
  802639:	6a 00                	push   $0x0
  80263b:	6a 02                	push   $0x2
  80263d:	e8 96 ff ff ff       	call   8025d8 <syscall>
  802642:	83 c4 18             	add    $0x18,%esp
}
  802645:	c9                   	leave  
  802646:	c3                   	ret    

00802647 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802647:	55                   	push   %ebp
  802648:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80264a:	6a 00                	push   $0x0
  80264c:	6a 00                	push   $0x0
  80264e:	6a 00                	push   $0x0
  802650:	6a 00                	push   $0x0
  802652:	6a 00                	push   $0x0
  802654:	6a 03                	push   $0x3
  802656:	e8 7d ff ff ff       	call   8025d8 <syscall>
  80265b:	83 c4 18             	add    $0x18,%esp
}
  80265e:	90                   	nop
  80265f:	c9                   	leave  
  802660:	c3                   	ret    

00802661 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802661:	55                   	push   %ebp
  802662:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802664:	6a 00                	push   $0x0
  802666:	6a 00                	push   $0x0
  802668:	6a 00                	push   $0x0
  80266a:	6a 00                	push   $0x0
  80266c:	6a 00                	push   $0x0
  80266e:	6a 04                	push   $0x4
  802670:	e8 63 ff ff ff       	call   8025d8 <syscall>
  802675:	83 c4 18             	add    $0x18,%esp
}
  802678:	90                   	nop
  802679:	c9                   	leave  
  80267a:	c3                   	ret    

0080267b <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80267b:	55                   	push   %ebp
  80267c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80267e:	8b 55 0c             	mov    0xc(%ebp),%edx
  802681:	8b 45 08             	mov    0x8(%ebp),%eax
  802684:	6a 00                	push   $0x0
  802686:	6a 00                	push   $0x0
  802688:	6a 00                	push   $0x0
  80268a:	52                   	push   %edx
  80268b:	50                   	push   %eax
  80268c:	6a 08                	push   $0x8
  80268e:	e8 45 ff ff ff       	call   8025d8 <syscall>
  802693:	83 c4 18             	add    $0x18,%esp
}
  802696:	c9                   	leave  
  802697:	c3                   	ret    

00802698 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802698:	55                   	push   %ebp
  802699:	89 e5                	mov    %esp,%ebp
  80269b:	56                   	push   %esi
  80269c:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80269d:	8b 75 18             	mov    0x18(%ebp),%esi
  8026a0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8026a3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8026a6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ac:	56                   	push   %esi
  8026ad:	53                   	push   %ebx
  8026ae:	51                   	push   %ecx
  8026af:	52                   	push   %edx
  8026b0:	50                   	push   %eax
  8026b1:	6a 09                	push   $0x9
  8026b3:	e8 20 ff ff ff       	call   8025d8 <syscall>
  8026b8:	83 c4 18             	add    $0x18,%esp
}
  8026bb:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8026be:	5b                   	pop    %ebx
  8026bf:	5e                   	pop    %esi
  8026c0:	5d                   	pop    %ebp
  8026c1:	c3                   	ret    

008026c2 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8026c2:	55                   	push   %ebp
  8026c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8026c5:	6a 00                	push   $0x0
  8026c7:	6a 00                	push   $0x0
  8026c9:	6a 00                	push   $0x0
  8026cb:	6a 00                	push   $0x0
  8026cd:	ff 75 08             	pushl  0x8(%ebp)
  8026d0:	6a 0a                	push   $0xa
  8026d2:	e8 01 ff ff ff       	call   8025d8 <syscall>
  8026d7:	83 c4 18             	add    $0x18,%esp
}
  8026da:	c9                   	leave  
  8026db:	c3                   	ret    

008026dc <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8026dc:	55                   	push   %ebp
  8026dd:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8026df:	6a 00                	push   $0x0
  8026e1:	6a 00                	push   $0x0
  8026e3:	6a 00                	push   $0x0
  8026e5:	ff 75 0c             	pushl  0xc(%ebp)
  8026e8:	ff 75 08             	pushl  0x8(%ebp)
  8026eb:	6a 0b                	push   $0xb
  8026ed:	e8 e6 fe ff ff       	call   8025d8 <syscall>
  8026f2:	83 c4 18             	add    $0x18,%esp
}
  8026f5:	c9                   	leave  
  8026f6:	c3                   	ret    

008026f7 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8026f7:	55                   	push   %ebp
  8026f8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8026fa:	6a 00                	push   $0x0
  8026fc:	6a 00                	push   $0x0
  8026fe:	6a 00                	push   $0x0
  802700:	6a 00                	push   $0x0
  802702:	6a 00                	push   $0x0
  802704:	6a 0c                	push   $0xc
  802706:	e8 cd fe ff ff       	call   8025d8 <syscall>
  80270b:	83 c4 18             	add    $0x18,%esp
}
  80270e:	c9                   	leave  
  80270f:	c3                   	ret    

00802710 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802710:	55                   	push   %ebp
  802711:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802713:	6a 00                	push   $0x0
  802715:	6a 00                	push   $0x0
  802717:	6a 00                	push   $0x0
  802719:	6a 00                	push   $0x0
  80271b:	6a 00                	push   $0x0
  80271d:	6a 0d                	push   $0xd
  80271f:	e8 b4 fe ff ff       	call   8025d8 <syscall>
  802724:	83 c4 18             	add    $0x18,%esp
}
  802727:	c9                   	leave  
  802728:	c3                   	ret    

00802729 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802729:	55                   	push   %ebp
  80272a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80272c:	6a 00                	push   $0x0
  80272e:	6a 00                	push   $0x0
  802730:	6a 00                	push   $0x0
  802732:	6a 00                	push   $0x0
  802734:	6a 00                	push   $0x0
  802736:	6a 0e                	push   $0xe
  802738:	e8 9b fe ff ff       	call   8025d8 <syscall>
  80273d:	83 c4 18             	add    $0x18,%esp
}
  802740:	c9                   	leave  
  802741:	c3                   	ret    

00802742 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802742:	55                   	push   %ebp
  802743:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802745:	6a 00                	push   $0x0
  802747:	6a 00                	push   $0x0
  802749:	6a 00                	push   $0x0
  80274b:	6a 00                	push   $0x0
  80274d:	6a 00                	push   $0x0
  80274f:	6a 0f                	push   $0xf
  802751:	e8 82 fe ff ff       	call   8025d8 <syscall>
  802756:	83 c4 18             	add    $0x18,%esp
}
  802759:	c9                   	leave  
  80275a:	c3                   	ret    

0080275b <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80275b:	55                   	push   %ebp
  80275c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80275e:	6a 00                	push   $0x0
  802760:	6a 00                	push   $0x0
  802762:	6a 00                	push   $0x0
  802764:	6a 00                	push   $0x0
  802766:	ff 75 08             	pushl  0x8(%ebp)
  802769:	6a 10                	push   $0x10
  80276b:	e8 68 fe ff ff       	call   8025d8 <syscall>
  802770:	83 c4 18             	add    $0x18,%esp
}
  802773:	c9                   	leave  
  802774:	c3                   	ret    

00802775 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802775:	55                   	push   %ebp
  802776:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802778:	6a 00                	push   $0x0
  80277a:	6a 00                	push   $0x0
  80277c:	6a 00                	push   $0x0
  80277e:	6a 00                	push   $0x0
  802780:	6a 00                	push   $0x0
  802782:	6a 11                	push   $0x11
  802784:	e8 4f fe ff ff       	call   8025d8 <syscall>
  802789:	83 c4 18             	add    $0x18,%esp
}
  80278c:	90                   	nop
  80278d:	c9                   	leave  
  80278e:	c3                   	ret    

0080278f <sys_cputc>:

void
sys_cputc(const char c)
{
  80278f:	55                   	push   %ebp
  802790:	89 e5                	mov    %esp,%ebp
  802792:	83 ec 04             	sub    $0x4,%esp
  802795:	8b 45 08             	mov    0x8(%ebp),%eax
  802798:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80279b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80279f:	6a 00                	push   $0x0
  8027a1:	6a 00                	push   $0x0
  8027a3:	6a 00                	push   $0x0
  8027a5:	6a 00                	push   $0x0
  8027a7:	50                   	push   %eax
  8027a8:	6a 01                	push   $0x1
  8027aa:	e8 29 fe ff ff       	call   8025d8 <syscall>
  8027af:	83 c4 18             	add    $0x18,%esp
}
  8027b2:	90                   	nop
  8027b3:	c9                   	leave  
  8027b4:	c3                   	ret    

008027b5 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8027b5:	55                   	push   %ebp
  8027b6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8027b8:	6a 00                	push   $0x0
  8027ba:	6a 00                	push   $0x0
  8027bc:	6a 00                	push   $0x0
  8027be:	6a 00                	push   $0x0
  8027c0:	6a 00                	push   $0x0
  8027c2:	6a 14                	push   $0x14
  8027c4:	e8 0f fe ff ff       	call   8025d8 <syscall>
  8027c9:	83 c4 18             	add    $0x18,%esp
}
  8027cc:	90                   	nop
  8027cd:	c9                   	leave  
  8027ce:	c3                   	ret    

008027cf <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8027cf:	55                   	push   %ebp
  8027d0:	89 e5                	mov    %esp,%ebp
  8027d2:	83 ec 04             	sub    $0x4,%esp
  8027d5:	8b 45 10             	mov    0x10(%ebp),%eax
  8027d8:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8027db:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8027de:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8027e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8027e5:	6a 00                	push   $0x0
  8027e7:	51                   	push   %ecx
  8027e8:	52                   	push   %edx
  8027e9:	ff 75 0c             	pushl  0xc(%ebp)
  8027ec:	50                   	push   %eax
  8027ed:	6a 15                	push   $0x15
  8027ef:	e8 e4 fd ff ff       	call   8025d8 <syscall>
  8027f4:	83 c4 18             	add    $0x18,%esp
}
  8027f7:	c9                   	leave  
  8027f8:	c3                   	ret    

008027f9 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8027f9:	55                   	push   %ebp
  8027fa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8027fc:	8b 55 10             	mov    0x10(%ebp),%edx
  8027ff:	8b 45 0c             	mov    0xc(%ebp),%eax
  802802:	6a 00                	push   $0x0
  802804:	6a 00                	push   $0x0
  802806:	52                   	push   %edx
  802807:	50                   	push   %eax
  802808:	ff 75 08             	pushl  0x8(%ebp)
  80280b:	6a 16                	push   $0x16
  80280d:	e8 c6 fd ff ff       	call   8025d8 <syscall>
  802812:	83 c4 18             	add    $0x18,%esp
}
  802815:	c9                   	leave  
  802816:	c3                   	ret    

00802817 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802817:	55                   	push   %ebp
  802818:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80281a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80281d:	8b 45 08             	mov    0x8(%ebp),%eax
  802820:	6a 00                	push   $0x0
  802822:	6a 00                	push   $0x0
  802824:	6a 00                	push   $0x0
  802826:	52                   	push   %edx
  802827:	50                   	push   %eax
  802828:	6a 17                	push   $0x17
  80282a:	e8 a9 fd ff ff       	call   8025d8 <syscall>
  80282f:	83 c4 18             	add    $0x18,%esp
}
  802832:	c9                   	leave  
  802833:	c3                   	ret    

00802834 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802834:	55                   	push   %ebp
  802835:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802837:	8b 55 0c             	mov    0xc(%ebp),%edx
  80283a:	8b 45 08             	mov    0x8(%ebp),%eax
  80283d:	6a 00                	push   $0x0
  80283f:	6a 00                	push   $0x0
  802841:	6a 00                	push   $0x0
  802843:	52                   	push   %edx
  802844:	50                   	push   %eax
  802845:	6a 18                	push   $0x18
  802847:	e8 8c fd ff ff       	call   8025d8 <syscall>
  80284c:	83 c4 18             	add    $0x18,%esp
}
  80284f:	c9                   	leave  
  802850:	c3                   	ret    

00802851 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802851:	55                   	push   %ebp
  802852:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802854:	8b 45 08             	mov    0x8(%ebp),%eax
  802857:	6a 00                	push   $0x0
  802859:	ff 75 14             	pushl  0x14(%ebp)
  80285c:	ff 75 10             	pushl  0x10(%ebp)
  80285f:	ff 75 0c             	pushl  0xc(%ebp)
  802862:	50                   	push   %eax
  802863:	6a 19                	push   $0x19
  802865:	e8 6e fd ff ff       	call   8025d8 <syscall>
  80286a:	83 c4 18             	add    $0x18,%esp
}
  80286d:	c9                   	leave  
  80286e:	c3                   	ret    

0080286f <sys_run_env>:

void sys_run_env(int32 envId)
{
  80286f:	55                   	push   %ebp
  802870:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802872:	8b 45 08             	mov    0x8(%ebp),%eax
  802875:	6a 00                	push   $0x0
  802877:	6a 00                	push   $0x0
  802879:	6a 00                	push   $0x0
  80287b:	6a 00                	push   $0x0
  80287d:	50                   	push   %eax
  80287e:	6a 1a                	push   $0x1a
  802880:	e8 53 fd ff ff       	call   8025d8 <syscall>
  802885:	83 c4 18             	add    $0x18,%esp
}
  802888:	90                   	nop
  802889:	c9                   	leave  
  80288a:	c3                   	ret    

0080288b <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80288b:	55                   	push   %ebp
  80288c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80288e:	8b 45 08             	mov    0x8(%ebp),%eax
  802891:	6a 00                	push   $0x0
  802893:	6a 00                	push   $0x0
  802895:	6a 00                	push   $0x0
  802897:	6a 00                	push   $0x0
  802899:	50                   	push   %eax
  80289a:	6a 1b                	push   $0x1b
  80289c:	e8 37 fd ff ff       	call   8025d8 <syscall>
  8028a1:	83 c4 18             	add    $0x18,%esp
}
  8028a4:	c9                   	leave  
  8028a5:	c3                   	ret    

008028a6 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8028a6:	55                   	push   %ebp
  8028a7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8028a9:	6a 00                	push   $0x0
  8028ab:	6a 00                	push   $0x0
  8028ad:	6a 00                	push   $0x0
  8028af:	6a 00                	push   $0x0
  8028b1:	6a 00                	push   $0x0
  8028b3:	6a 05                	push   $0x5
  8028b5:	e8 1e fd ff ff       	call   8025d8 <syscall>
  8028ba:	83 c4 18             	add    $0x18,%esp
}
  8028bd:	c9                   	leave  
  8028be:	c3                   	ret    

008028bf <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8028bf:	55                   	push   %ebp
  8028c0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8028c2:	6a 00                	push   $0x0
  8028c4:	6a 00                	push   $0x0
  8028c6:	6a 00                	push   $0x0
  8028c8:	6a 00                	push   $0x0
  8028ca:	6a 00                	push   $0x0
  8028cc:	6a 06                	push   $0x6
  8028ce:	e8 05 fd ff ff       	call   8025d8 <syscall>
  8028d3:	83 c4 18             	add    $0x18,%esp
}
  8028d6:	c9                   	leave  
  8028d7:	c3                   	ret    

008028d8 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8028d8:	55                   	push   %ebp
  8028d9:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8028db:	6a 00                	push   $0x0
  8028dd:	6a 00                	push   $0x0
  8028df:	6a 00                	push   $0x0
  8028e1:	6a 00                	push   $0x0
  8028e3:	6a 00                	push   $0x0
  8028e5:	6a 07                	push   $0x7
  8028e7:	e8 ec fc ff ff       	call   8025d8 <syscall>
  8028ec:	83 c4 18             	add    $0x18,%esp
}
  8028ef:	c9                   	leave  
  8028f0:	c3                   	ret    

008028f1 <sys_exit_env>:


void sys_exit_env(void)
{
  8028f1:	55                   	push   %ebp
  8028f2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8028f4:	6a 00                	push   $0x0
  8028f6:	6a 00                	push   $0x0
  8028f8:	6a 00                	push   $0x0
  8028fa:	6a 00                	push   $0x0
  8028fc:	6a 00                	push   $0x0
  8028fe:	6a 1c                	push   $0x1c
  802900:	e8 d3 fc ff ff       	call   8025d8 <syscall>
  802905:	83 c4 18             	add    $0x18,%esp
}
  802908:	90                   	nop
  802909:	c9                   	leave  
  80290a:	c3                   	ret    

0080290b <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80290b:	55                   	push   %ebp
  80290c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80290e:	6a 00                	push   $0x0
  802910:	6a 00                	push   $0x0
  802912:	ff 75 10             	pushl  0x10(%ebp)
  802915:	ff 75 0c             	pushl  0xc(%ebp)
  802918:	ff 75 08             	pushl  0x8(%ebp)
  80291b:	6a 13                	push   $0x13
  80291d:	e8 b6 fc ff ff       	call   8025d8 <syscall>
  802922:	83 c4 18             	add    $0x18,%esp
	return ;
  802925:	90                   	nop
}
  802926:	c9                   	leave  
  802927:	c3                   	ret    

00802928 <sys_rcr2>:
uint32 sys_rcr2()
{
  802928:	55                   	push   %ebp
  802929:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80292b:	6a 00                	push   $0x0
  80292d:	6a 00                	push   $0x0
  80292f:	6a 00                	push   $0x0
  802931:	6a 00                	push   $0x0
  802933:	6a 00                	push   $0x0
  802935:	6a 1e                	push   $0x1e
  802937:	e8 9c fc ff ff       	call   8025d8 <syscall>
  80293c:	83 c4 18             	add    $0x18,%esp
}
  80293f:	c9                   	leave  
  802940:	c3                   	ret    

00802941 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802941:	55                   	push   %ebp
  802942:	89 e5                	mov    %esp,%ebp
  802944:	83 ec 04             	sub    $0x4,%esp
  802947:	8b 45 08             	mov    0x8(%ebp),%eax
  80294a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80294d:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802951:	6a 00                	push   $0x0
  802953:	6a 00                	push   $0x0
  802955:	6a 00                	push   $0x0
  802957:	6a 00                	push   $0x0
  802959:	50                   	push   %eax
  80295a:	6a 1f                	push   $0x1f
  80295c:	e8 77 fc ff ff       	call   8025d8 <syscall>
  802961:	83 c4 18             	add    $0x18,%esp
	return ;
  802964:	90                   	nop
}
  802965:	c9                   	leave  
  802966:	c3                   	ret    

00802967 <rsttst>:
void rsttst()
{
  802967:	55                   	push   %ebp
  802968:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80296a:	6a 00                	push   $0x0
  80296c:	6a 00                	push   $0x0
  80296e:	6a 00                	push   $0x0
  802970:	6a 00                	push   $0x0
  802972:	6a 00                	push   $0x0
  802974:	6a 21                	push   $0x21
  802976:	e8 5d fc ff ff       	call   8025d8 <syscall>
  80297b:	83 c4 18             	add    $0x18,%esp
	return ;
  80297e:	90                   	nop
}
  80297f:	c9                   	leave  
  802980:	c3                   	ret    

00802981 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802981:	55                   	push   %ebp
  802982:	89 e5                	mov    %esp,%ebp
  802984:	83 ec 04             	sub    $0x4,%esp
  802987:	8b 45 14             	mov    0x14(%ebp),%eax
  80298a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80298d:	8b 55 18             	mov    0x18(%ebp),%edx
  802990:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802994:	52                   	push   %edx
  802995:	50                   	push   %eax
  802996:	ff 75 10             	pushl  0x10(%ebp)
  802999:	ff 75 0c             	pushl  0xc(%ebp)
  80299c:	ff 75 08             	pushl  0x8(%ebp)
  80299f:	6a 20                	push   $0x20
  8029a1:	e8 32 fc ff ff       	call   8025d8 <syscall>
  8029a6:	83 c4 18             	add    $0x18,%esp
	return ;
  8029a9:	90                   	nop
}
  8029aa:	c9                   	leave  
  8029ab:	c3                   	ret    

008029ac <chktst>:
void chktst(uint32 n)
{
  8029ac:	55                   	push   %ebp
  8029ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8029af:	6a 00                	push   $0x0
  8029b1:	6a 00                	push   $0x0
  8029b3:	6a 00                	push   $0x0
  8029b5:	6a 00                	push   $0x0
  8029b7:	ff 75 08             	pushl  0x8(%ebp)
  8029ba:	6a 22                	push   $0x22
  8029bc:	e8 17 fc ff ff       	call   8025d8 <syscall>
  8029c1:	83 c4 18             	add    $0x18,%esp
	return ;
  8029c4:	90                   	nop
}
  8029c5:	c9                   	leave  
  8029c6:	c3                   	ret    

008029c7 <inctst>:

void inctst()
{
  8029c7:	55                   	push   %ebp
  8029c8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8029ca:	6a 00                	push   $0x0
  8029cc:	6a 00                	push   $0x0
  8029ce:	6a 00                	push   $0x0
  8029d0:	6a 00                	push   $0x0
  8029d2:	6a 00                	push   $0x0
  8029d4:	6a 23                	push   $0x23
  8029d6:	e8 fd fb ff ff       	call   8025d8 <syscall>
  8029db:	83 c4 18             	add    $0x18,%esp
	return ;
  8029de:	90                   	nop
}
  8029df:	c9                   	leave  
  8029e0:	c3                   	ret    

008029e1 <gettst>:
uint32 gettst()
{
  8029e1:	55                   	push   %ebp
  8029e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8029e4:	6a 00                	push   $0x0
  8029e6:	6a 00                	push   $0x0
  8029e8:	6a 00                	push   $0x0
  8029ea:	6a 00                	push   $0x0
  8029ec:	6a 00                	push   $0x0
  8029ee:	6a 24                	push   $0x24
  8029f0:	e8 e3 fb ff ff       	call   8025d8 <syscall>
  8029f5:	83 c4 18             	add    $0x18,%esp
}
  8029f8:	c9                   	leave  
  8029f9:	c3                   	ret    

008029fa <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8029fa:	55                   	push   %ebp
  8029fb:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8029fd:	6a 00                	push   $0x0
  8029ff:	6a 00                	push   $0x0
  802a01:	6a 00                	push   $0x0
  802a03:	6a 00                	push   $0x0
  802a05:	6a 00                	push   $0x0
  802a07:	6a 25                	push   $0x25
  802a09:	e8 ca fb ff ff       	call   8025d8 <syscall>
  802a0e:	83 c4 18             	add    $0x18,%esp
  802a11:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  802a16:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  802a1b:	c9                   	leave  
  802a1c:	c3                   	ret    

00802a1d <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802a1d:	55                   	push   %ebp
  802a1e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802a20:	8b 45 08             	mov    0x8(%ebp),%eax
  802a23:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802a28:	6a 00                	push   $0x0
  802a2a:	6a 00                	push   $0x0
  802a2c:	6a 00                	push   $0x0
  802a2e:	6a 00                	push   $0x0
  802a30:	ff 75 08             	pushl  0x8(%ebp)
  802a33:	6a 26                	push   $0x26
  802a35:	e8 9e fb ff ff       	call   8025d8 <syscall>
  802a3a:	83 c4 18             	add    $0x18,%esp
	return ;
  802a3d:	90                   	nop
}
  802a3e:	c9                   	leave  
  802a3f:	c3                   	ret    

00802a40 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802a40:	55                   	push   %ebp
  802a41:	89 e5                	mov    %esp,%ebp
  802a43:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802a44:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802a47:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802a4a:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a4d:	8b 45 08             	mov    0x8(%ebp),%eax
  802a50:	6a 00                	push   $0x0
  802a52:	53                   	push   %ebx
  802a53:	51                   	push   %ecx
  802a54:	52                   	push   %edx
  802a55:	50                   	push   %eax
  802a56:	6a 27                	push   $0x27
  802a58:	e8 7b fb ff ff       	call   8025d8 <syscall>
  802a5d:	83 c4 18             	add    $0x18,%esp
}
  802a60:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802a63:	c9                   	leave  
  802a64:	c3                   	ret    

00802a65 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802a65:	55                   	push   %ebp
  802a66:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802a68:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a6b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a6e:	6a 00                	push   $0x0
  802a70:	6a 00                	push   $0x0
  802a72:	6a 00                	push   $0x0
  802a74:	52                   	push   %edx
  802a75:	50                   	push   %eax
  802a76:	6a 28                	push   $0x28
  802a78:	e8 5b fb ff ff       	call   8025d8 <syscall>
  802a7d:	83 c4 18             	add    $0x18,%esp
}
  802a80:	c9                   	leave  
  802a81:	c3                   	ret    

00802a82 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802a82:	55                   	push   %ebp
  802a83:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802a85:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802a88:	8b 55 0c             	mov    0xc(%ebp),%edx
  802a8b:	8b 45 08             	mov    0x8(%ebp),%eax
  802a8e:	6a 00                	push   $0x0
  802a90:	51                   	push   %ecx
  802a91:	ff 75 10             	pushl  0x10(%ebp)
  802a94:	52                   	push   %edx
  802a95:	50                   	push   %eax
  802a96:	6a 29                	push   $0x29
  802a98:	e8 3b fb ff ff       	call   8025d8 <syscall>
  802a9d:	83 c4 18             	add    $0x18,%esp
}
  802aa0:	c9                   	leave  
  802aa1:	c3                   	ret    

00802aa2 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802aa2:	55                   	push   %ebp
  802aa3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802aa5:	6a 00                	push   $0x0
  802aa7:	6a 00                	push   $0x0
  802aa9:	ff 75 10             	pushl  0x10(%ebp)
  802aac:	ff 75 0c             	pushl  0xc(%ebp)
  802aaf:	ff 75 08             	pushl  0x8(%ebp)
  802ab2:	6a 12                	push   $0x12
  802ab4:	e8 1f fb ff ff       	call   8025d8 <syscall>
  802ab9:	83 c4 18             	add    $0x18,%esp
	return ;
  802abc:	90                   	nop
}
  802abd:	c9                   	leave  
  802abe:	c3                   	ret    

00802abf <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802abf:	55                   	push   %ebp
  802ac0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802ac2:	8b 55 0c             	mov    0xc(%ebp),%edx
  802ac5:	8b 45 08             	mov    0x8(%ebp),%eax
  802ac8:	6a 00                	push   $0x0
  802aca:	6a 00                	push   $0x0
  802acc:	6a 00                	push   $0x0
  802ace:	52                   	push   %edx
  802acf:	50                   	push   %eax
  802ad0:	6a 2a                	push   $0x2a
  802ad2:	e8 01 fb ff ff       	call   8025d8 <syscall>
  802ad7:	83 c4 18             	add    $0x18,%esp
	return;
  802ada:	90                   	nop
}
  802adb:	c9                   	leave  
  802adc:	c3                   	ret    

00802add <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802add:	55                   	push   %ebp
  802ade:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802ae0:	6a 00                	push   $0x0
  802ae2:	6a 00                	push   $0x0
  802ae4:	6a 00                	push   $0x0
  802ae6:	6a 00                	push   $0x0
  802ae8:	6a 00                	push   $0x0
  802aea:	6a 2b                	push   $0x2b
  802aec:	e8 e7 fa ff ff       	call   8025d8 <syscall>
  802af1:	83 c4 18             	add    $0x18,%esp
}
  802af4:	c9                   	leave  
  802af5:	c3                   	ret    

00802af6 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802af6:	55                   	push   %ebp
  802af7:	89 e5                	mov    %esp,%ebp
  802af9:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802afc:	83 ec 04             	sub    $0x4,%esp
  802aff:	68 8c 3e 80 00       	push   $0x803e8c
  802b04:	68 0a 01 00 00       	push   $0x10a
  802b09:	68 9c 3e 80 00       	push   $0x803e9c
  802b0e:	e8 31 df ff ff       	call   800a44 <_panic>

00802b13 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802b13:	55                   	push   %ebp
  802b14:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802b16:	6a 00                	push   $0x0
  802b18:	6a 00                	push   $0x0
  802b1a:	6a 00                	push   $0x0
  802b1c:	ff 75 0c             	pushl  0xc(%ebp)
  802b1f:	ff 75 08             	pushl  0x8(%ebp)
  802b22:	6a 33                	push   $0x33
  802b24:	e8 af fa ff ff       	call   8025d8 <syscall>
  802b29:	83 c4 18             	add    $0x18,%esp
	return;
  802b2c:	90                   	nop
}
  802b2d:	c9                   	leave  
  802b2e:	c3                   	ret    

00802b2f <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802b2f:	55                   	push   %ebp
  802b30:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802b32:	6a 00                	push   $0x0
  802b34:	6a 00                	push   $0x0
  802b36:	6a 00                	push   $0x0
  802b38:	ff 75 0c             	pushl  0xc(%ebp)
  802b3b:	ff 75 08             	pushl  0x8(%ebp)
  802b3e:	6a 34                	push   $0x34
  802b40:	e8 93 fa ff ff       	call   8025d8 <syscall>
  802b45:	83 c4 18             	add    $0x18,%esp
	return ;
  802b48:	90                   	nop
}
  802b49:	c9                   	leave  
  802b4a:	c3                   	ret    

00802b4b <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802b4b:	55                   	push   %ebp
  802b4c:	89 e5                	mov    %esp,%ebp
  802b4e:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802b51:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802b58:	eb 36                	jmp    802b90 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802b5a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b5d:	c1 e0 04             	shl    $0x4,%eax
  802b60:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b65:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802b6b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b6e:	c1 e0 04             	shl    $0x4,%eax
  802b71:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  802b76:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802b7c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802b7f:	c1 e0 04             	shl    $0x4,%eax
  802b82:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802b87:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802b8d:	ff 45 fc             	incl   -0x4(%ebp)
  802b90:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802b94:	7e c4                	jle    802b5a <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802b96:	90                   	nop
  802b97:	c9                   	leave  
  802b98:	c3                   	ret    

00802b99 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802b99:	55                   	push   %ebp
  802b9a:	89 e5                	mov    %esp,%ebp
  802b9c:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802b9f:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802ba6:	eb 24                	jmp    802bcc <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802ba8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bab:	c1 e0 04             	shl    $0x4,%eax
  802bae:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802bb3:	8b 00                	mov    (%eax),%eax
  802bb5:	83 ec 04             	sub    $0x4,%esp
  802bb8:	50                   	push   %eax
  802bb9:	ff 75 f4             	pushl  -0xc(%ebp)
  802bbc:	68 ac 3e 80 00       	push   $0x803eac
  802bc1:	e8 4c e1 ff ff       	call   800d12 <cprintf>
  802bc6:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802bc9:	ff 45 f4             	incl   -0xc(%ebp)
  802bcc:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802bd0:	7e d6                	jle    802ba8 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802bd2:	90                   	nop
  802bd3:	c9                   	leave  
  802bd4:	c3                   	ret    

00802bd5 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802bd5:	55                   	push   %ebp
  802bd6:	89 e5                	mov    %esp,%ebp
  802bd8:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802bdb:	8b 45 08             	mov    0x8(%ebp),%eax
  802bde:	83 e8 0a             	sub    $0xa,%eax
  802be1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802be4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802be7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802bea:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802bed:	8a 00                	mov    (%eax),%al
  802bef:	0f b6 c0             	movzbl %al,%eax
  802bf2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802bf5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802bf8:	ba 01 00 00 00       	mov    $0x1,%edx
  802bfd:	88 c1                	mov    %al,%cl
  802bff:	d3 e2                	shl    %cl,%edx
  802c01:	89 d0                	mov    %edx,%eax

}
  802c03:	c9                   	leave  
  802c04:	c3                   	ret    

00802c05 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802c05:	55                   	push   %ebp
  802c06:	89 e5                	mov    %esp,%ebp
  802c08:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802c0b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802c0f:	75 0a                	jne    802c1b <alloc_block+0x16>
  802c11:	b8 00 00 00 00       	mov    $0x0,%eax
  802c16:	e9 9e 04 00 00       	jmp    8030b9 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802c1b:	8b 45 08             	mov    0x8(%ebp),%eax
  802c1e:	83 c0 0a             	add    $0xa,%eax
  802c21:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802c24:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802c2b:	eb 1e                	jmp    802c4b <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802c2d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c30:	ba 01 00 00 00       	mov    $0x1,%edx
  802c35:	88 c1                	mov    %al,%cl
  802c37:	d3 e2                	shl    %cl,%edx
  802c39:	89 d0                	mov    %edx,%eax
  802c3b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802c3e:	72 08                	jb     802c48 <alloc_block+0x43>
			level=i;
  802c40:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802c43:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802c46:	eb 09                	jmp    802c51 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802c48:	ff 45 f0             	incl   -0x10(%ebp)
  802c4b:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802c4f:	7e dc                	jle    802c2d <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802c51:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802c58:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c5b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802c5e:	eb 23                	jmp    802c83 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802c60:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c63:	c1 e0 04             	shl    $0x4,%eax
  802c66:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c6b:	8b 00                	mov    (%eax),%eax
  802c6d:	85 c0                	test   %eax,%eax
  802c6f:	74 0f                	je     802c80 <alloc_block+0x7b>
			found = 1;
  802c71:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802c78:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802c7b:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802c7e:	eb 09                	jmp    802c89 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802c80:	ff 45 e4             	incl   -0x1c(%ebp)
  802c83:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802c87:	7e d7                	jle    802c60 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802c89:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802c8d:	0f 85 4e 03 00 00    	jne    802fe1 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802c93:	e8 f7 f2 ff ff       	call   801f8f <create_buddy_space>
  802c98:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802c9b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802c9f:	75 0a                	jne    802cab <alloc_block+0xa6>
  802ca1:	b8 00 00 00 00       	mov    $0x0,%eax
  802ca6:	e9 0e 04 00 00       	jmp    8030b9 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802cab:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802cae:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802cb1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802cb4:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802cb7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802cba:	05 00 08 00 00       	add    $0x800,%eax
  802cbf:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802cc2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802cc5:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802cc8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ccb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802ccf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802cd2:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802cd5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802cd8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802cdc:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802cdf:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802ce2:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802ce6:	75 14                	jne    802cfc <alloc_block+0xf7>
  802ce8:	83 ec 04             	sub    $0x4,%esp
  802ceb:	68 bc 3e 80 00       	push   $0x803ebc
  802cf0:	6a 5a                	push   $0x5a
  802cf2:	68 df 3e 80 00       	push   $0x803edf
  802cf7:	e8 48 dd ff ff       	call   800a44 <_panic>
  802cfc:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802d02:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d05:	89 50 02             	mov    %edx,0x2(%eax)
  802d08:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d0b:	8b 40 02             	mov    0x2(%eax),%eax
  802d0e:	85 c0                	test   %eax,%eax
  802d10:	74 0d                	je     802d1f <alloc_block+0x11a>
  802d12:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802d17:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802d1a:	89 50 06             	mov    %edx,0x6(%eax)
  802d1d:	eb 08                	jmp    802d27 <alloc_block+0x122>
  802d1f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d22:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802d27:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d2a:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802d2f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802d32:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d39:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802d3e:	40                   	inc    %eax
  802d3f:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802d44:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802d48:	75 14                	jne    802d5e <alloc_block+0x159>
  802d4a:	83 ec 04             	sub    $0x4,%esp
  802d4d:	68 bc 3e 80 00       	push   $0x803ebc
  802d52:	6a 5b                	push   $0x5b
  802d54:	68 df 3e 80 00       	push   $0x803edf
  802d59:	e8 e6 dc ff ff       	call   800a44 <_panic>
  802d5e:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802d64:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d67:	89 50 02             	mov    %edx,0x2(%eax)
  802d6a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d6d:	8b 40 02             	mov    0x2(%eax),%eax
  802d70:	85 c0                	test   %eax,%eax
  802d72:	74 0d                	je     802d81 <alloc_block+0x17c>
  802d74:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802d79:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802d7c:	89 50 06             	mov    %edx,0x6(%eax)
  802d7f:	eb 08                	jmp    802d89 <alloc_block+0x184>
  802d81:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d84:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802d89:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d8c:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802d91:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d94:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d9b:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802da0:	40                   	inc    %eax
  802da1:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802da6:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802dad:	e9 2f 02 00 00       	jmp    802fe1 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802db2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802db5:	c1 e0 04             	shl    $0x4,%eax
  802db8:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802dbd:	8b 00                	mov    (%eax),%eax
  802dbf:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802dc2:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802dc6:	75 14                	jne    802ddc <alloc_block+0x1d7>
  802dc8:	83 ec 04             	sub    $0x4,%esp
  802dcb:	68 f7 3e 80 00       	push   $0x803ef7
  802dd0:	6a 62                	push   $0x62
  802dd2:	68 df 3e 80 00       	push   $0x803edf
  802dd7:	e8 68 dc ff ff       	call   800a44 <_panic>
  802ddc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ddf:	8b 40 02             	mov    0x2(%eax),%eax
  802de2:	85 c0                	test   %eax,%eax
  802de4:	74 11                	je     802df7 <alloc_block+0x1f2>
  802de6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802de9:	8b 40 02             	mov    0x2(%eax),%eax
  802dec:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802def:	8b 52 06             	mov    0x6(%edx),%edx
  802df2:	89 50 06             	mov    %edx,0x6(%eax)
  802df5:	eb 14                	jmp    802e0b <alloc_block+0x206>
  802df7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dfa:	8b 40 06             	mov    0x6(%eax),%eax
  802dfd:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802e00:	c1 e2 04             	shl    $0x4,%edx
  802e03:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802e09:	89 02                	mov    %eax,(%edx)
  802e0b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e0e:	8b 40 06             	mov    0x6(%eax),%eax
  802e11:	85 c0                	test   %eax,%eax
  802e13:	74 11                	je     802e26 <alloc_block+0x221>
  802e15:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e18:	8b 40 06             	mov    0x6(%eax),%eax
  802e1b:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802e1e:	8b 52 02             	mov    0x2(%edx),%edx
  802e21:	89 50 02             	mov    %edx,0x2(%eax)
  802e24:	eb 14                	jmp    802e3a <alloc_block+0x235>
  802e26:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e29:	8b 40 02             	mov    0x2(%eax),%eax
  802e2c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802e2f:	c1 e2 04             	shl    $0x4,%edx
  802e32:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802e38:	89 02                	mov    %eax,(%edx)
  802e3a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e3d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e44:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e47:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e4e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e51:	c1 e0 04             	shl    $0x4,%eax
  802e54:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802e59:	8b 00                	mov    (%eax),%eax
  802e5b:	8d 50 ff             	lea    -0x1(%eax),%edx
  802e5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e61:	c1 e0 04             	shl    $0x4,%eax
  802e64:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802e69:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802e6b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e6e:	48                   	dec    %eax
  802e6f:	ba 01 00 00 00       	mov    $0x1,%edx
  802e74:	88 c1                	mov    %al,%cl
  802e76:	d3 e2                	shl    %cl,%edx
  802e78:	89 d0                	mov    %edx,%eax
  802e7a:	89 c2                	mov    %eax,%edx
  802e7c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e7f:	31 d0                	xor    %edx,%eax
  802e81:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802e84:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802e87:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802e8a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e8d:	8d 50 ff             	lea    -0x1(%eax),%edx
  802e90:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e93:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802e95:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802e98:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802e9c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802e9f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802ea3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ea6:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ea9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802eac:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802eae:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802eb2:	75 14                	jne    802ec8 <alloc_block+0x2c3>
  802eb4:	83 ec 04             	sub    $0x4,%esp
  802eb7:	68 bc 3e 80 00       	push   $0x803ebc
  802ebc:	6a 69                	push   $0x69
  802ebe:	68 df 3e 80 00       	push   $0x803edf
  802ec3:	e8 7c db ff ff       	call   800a44 <_panic>
  802ec8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ecb:	48                   	dec    %eax
  802ecc:	c1 e0 04             	shl    $0x4,%eax
  802ecf:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ed4:	8b 10                	mov    (%eax),%edx
  802ed6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ed9:	89 50 02             	mov    %edx,0x2(%eax)
  802edc:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802edf:	8b 40 02             	mov    0x2(%eax),%eax
  802ee2:	85 c0                	test   %eax,%eax
  802ee4:	74 16                	je     802efc <alloc_block+0x2f7>
  802ee6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ee9:	48                   	dec    %eax
  802eea:	c1 e0 04             	shl    $0x4,%eax
  802eed:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ef2:	8b 00                	mov    (%eax),%eax
  802ef4:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802ef7:	89 50 06             	mov    %edx,0x6(%eax)
  802efa:	eb 12                	jmp    802f0e <alloc_block+0x309>
  802efc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802eff:	48                   	dec    %eax
  802f00:	c1 e0 04             	shl    $0x4,%eax
  802f03:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802f09:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f0c:	89 02                	mov    %eax,(%edx)
  802f0e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f11:	48                   	dec    %eax
  802f12:	c1 e0 04             	shl    $0x4,%eax
  802f15:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802f1b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f1e:	89 02                	mov    %eax,(%edx)
  802f20:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f23:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f2a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f2d:	48                   	dec    %eax
  802f2e:	89 c2                	mov    %eax,%edx
  802f30:	c1 e2 04             	shl    $0x4,%edx
  802f33:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802f39:	8b 12                	mov    (%edx),%edx
  802f3b:	42                   	inc    %edx
  802f3c:	c1 e0 04             	shl    $0x4,%eax
  802f3f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802f44:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802f46:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802f4a:	75 14                	jne    802f60 <alloc_block+0x35b>
  802f4c:	83 ec 04             	sub    $0x4,%esp
  802f4f:	68 bc 3e 80 00       	push   $0x803ebc
  802f54:	6a 6a                	push   $0x6a
  802f56:	68 df 3e 80 00       	push   $0x803edf
  802f5b:	e8 e4 da ff ff       	call   800a44 <_panic>
  802f60:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f63:	48                   	dec    %eax
  802f64:	c1 e0 04             	shl    $0x4,%eax
  802f67:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802f6c:	8b 10                	mov    (%eax),%edx
  802f6e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f71:	89 50 02             	mov    %edx,0x2(%eax)
  802f74:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f77:	8b 40 02             	mov    0x2(%eax),%eax
  802f7a:	85 c0                	test   %eax,%eax
  802f7c:	74 16                	je     802f94 <alloc_block+0x38f>
  802f7e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f81:	48                   	dec    %eax
  802f82:	c1 e0 04             	shl    $0x4,%eax
  802f85:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802f8a:	8b 00                	mov    (%eax),%eax
  802f8c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802f8f:	89 50 06             	mov    %edx,0x6(%eax)
  802f92:	eb 12                	jmp    802fa6 <alloc_block+0x3a1>
  802f94:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f97:	48                   	dec    %eax
  802f98:	c1 e0 04             	shl    $0x4,%eax
  802f9b:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802fa1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fa4:	89 02                	mov    %eax,(%edx)
  802fa6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fa9:	48                   	dec    %eax
  802faa:	c1 e0 04             	shl    $0x4,%eax
  802fad:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802fb3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fb6:	89 02                	mov    %eax,(%edx)
  802fb8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802fbb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fc2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fc5:	48                   	dec    %eax
  802fc6:	89 c2                	mov    %eax,%edx
  802fc8:	c1 e2 04             	shl    $0x4,%edx
  802fcb:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802fd1:	8b 12                	mov    (%edx),%edx
  802fd3:	42                   	inc    %edx
  802fd4:	c1 e0 04             	shl    $0x4,%eax
  802fd7:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802fdc:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802fde:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802fe1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fe4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802fe7:	0f 87 c5 fd ff ff    	ja     802db2 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802fed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ff0:	c1 e0 04             	shl    $0x4,%eax
  802ff3:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ff8:	8b 00                	mov    (%eax),%eax
  802ffa:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802ffd:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  803001:	75 14                	jne    803017 <alloc_block+0x412>
  803003:	83 ec 04             	sub    $0x4,%esp
  803006:	68 f7 3e 80 00       	push   $0x803ef7
  80300b:	6a 6e                	push   $0x6e
  80300d:	68 df 3e 80 00       	push   $0x803edf
  803012:	e8 2d da ff ff       	call   800a44 <_panic>
  803017:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80301a:	8b 40 02             	mov    0x2(%eax),%eax
  80301d:	85 c0                	test   %eax,%eax
  80301f:	74 11                	je     803032 <alloc_block+0x42d>
  803021:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803024:	8b 40 02             	mov    0x2(%eax),%eax
  803027:	8b 55 bc             	mov    -0x44(%ebp),%edx
  80302a:	8b 52 06             	mov    0x6(%edx),%edx
  80302d:	89 50 06             	mov    %edx,0x6(%eax)
  803030:	eb 14                	jmp    803046 <alloc_block+0x441>
  803032:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803035:	8b 40 06             	mov    0x6(%eax),%eax
  803038:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80303b:	c1 e2 04             	shl    $0x4,%edx
  80303e:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  803044:	89 02                	mov    %eax,(%edx)
  803046:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803049:	8b 40 06             	mov    0x6(%eax),%eax
  80304c:	85 c0                	test   %eax,%eax
  80304e:	74 11                	je     803061 <alloc_block+0x45c>
  803050:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803053:	8b 40 06             	mov    0x6(%eax),%eax
  803056:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803059:	8b 52 02             	mov    0x2(%edx),%edx
  80305c:	89 50 02             	mov    %edx,0x2(%eax)
  80305f:	eb 14                	jmp    803075 <alloc_block+0x470>
  803061:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803064:	8b 40 02             	mov    0x2(%eax),%eax
  803067:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80306a:	c1 e2 04             	shl    $0x4,%edx
  80306d:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  803073:	89 02                	mov    %eax,(%edx)
  803075:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803078:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80307f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803082:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803089:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80308c:	c1 e0 04             	shl    $0x4,%eax
  80308f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  803094:	8b 00                	mov    (%eax),%eax
  803096:	8d 50 ff             	lea    -0x1(%eax),%edx
  803099:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80309c:	c1 e0 04             	shl    $0x4,%eax
  80309f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8030a4:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  8030a6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030a9:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  8030ad:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030b0:	83 c0 0a             	add    $0xa,%eax
  8030b3:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  8030b6:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  8030b9:	c9                   	leave  
  8030ba:	c3                   	ret    

008030bb <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  8030bb:	55                   	push   %ebp
  8030bc:	89 e5                	mov    %esp,%ebp
  8030be:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  8030c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8030c4:	83 e8 0a             	sub    $0xa,%eax
  8030c7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  8030ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030cd:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  8030d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030d3:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8030d7:	e9 1a 01 00 00       	jmp    8031f6 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8030dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030df:	83 c0 0a             	add    $0xa,%eax
  8030e2:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8030e5:	ff 75 ec             	pushl  -0x14(%ebp)
  8030e8:	e8 e8 fa ff ff       	call   802bd5 <get_block_size>
  8030ed:	83 c4 04             	add    $0x4,%esp
  8030f0:	33 45 f4             	xor    -0xc(%ebp),%eax
  8030f3:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8030f6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8030f9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8030fc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030ff:	8a 40 01             	mov    0x1(%eax),%al
  803102:	3c 01                	cmp    $0x1,%al
  803104:	0f 85 f9 00 00 00    	jne    803203 <free_block+0x148>
  80310a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80310d:	8a 10                	mov    (%eax),%dl
  80310f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803112:	8a 00                	mov    (%eax),%al
  803114:	38 c2                	cmp    %al,%dl
  803116:	0f 85 e7 00 00 00    	jne    803203 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  80311c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80311f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803122:	73 06                	jae    80312a <free_block+0x6f>
  803124:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803127:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80312a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80312e:	75 17                	jne    803147 <free_block+0x8c>
  803130:	83 ec 04             	sub    $0x4,%esp
  803133:	68 f7 3e 80 00       	push   $0x803ef7
  803138:	68 83 00 00 00       	push   $0x83
  80313d:	68 df 3e 80 00       	push   $0x803edf
  803142:	e8 fd d8 ff ff       	call   800a44 <_panic>
  803147:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80314a:	8b 40 02             	mov    0x2(%eax),%eax
  80314d:	85 c0                	test   %eax,%eax
  80314f:	74 11                	je     803162 <free_block+0xa7>
  803151:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803154:	8b 40 02             	mov    0x2(%eax),%eax
  803157:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80315a:	8b 52 06             	mov    0x6(%edx),%edx
  80315d:	89 50 06             	mov    %edx,0x6(%eax)
  803160:	eb 19                	jmp    80317b <free_block+0xc0>
  803162:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803165:	8a 00                	mov    (%eax),%al
  803167:	0f b6 d0             	movzbl %al,%edx
  80316a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80316d:	8b 40 06             	mov    0x6(%eax),%eax
  803170:	c1 e2 04             	shl    $0x4,%edx
  803173:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  803179:	89 02                	mov    %eax,(%edx)
  80317b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80317e:	8b 40 06             	mov    0x6(%eax),%eax
  803181:	85 c0                	test   %eax,%eax
  803183:	74 11                	je     803196 <free_block+0xdb>
  803185:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803188:	8b 40 06             	mov    0x6(%eax),%eax
  80318b:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80318e:	8b 52 02             	mov    0x2(%edx),%edx
  803191:	89 50 02             	mov    %edx,0x2(%eax)
  803194:	eb 19                	jmp    8031af <free_block+0xf4>
  803196:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803199:	8a 00                	mov    (%eax),%al
  80319b:	0f b6 d0             	movzbl %al,%edx
  80319e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031a1:	8b 40 02             	mov    0x2(%eax),%eax
  8031a4:	c1 e2 04             	shl    $0x4,%edx
  8031a7:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  8031ad:	89 02                	mov    %eax,(%edx)
  8031af:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031b2:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8031b9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031bc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8031c3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031c6:	8a 00                	mov    (%eax),%al
  8031c8:	0f b6 c0             	movzbl %al,%eax
  8031cb:	89 c2                	mov    %eax,%edx
  8031cd:	c1 e2 04             	shl    $0x4,%edx
  8031d0:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8031d6:	8b 12                	mov    (%edx),%edx
  8031d8:	4a                   	dec    %edx
  8031d9:	c1 e0 04             	shl    $0x4,%eax
  8031dc:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8031e1:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8031e3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031e6:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8031e9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031ec:	8a 00                	mov    (%eax),%al
  8031ee:	8d 50 01             	lea    0x1(%eax),%edx
  8031f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031f4:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8031f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031f9:	8a 00                	mov    (%eax),%al
  8031fb:	3c 0b                	cmp    $0xb,%al
  8031fd:	0f 86 d9 fe ff ff    	jbe    8030dc <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803203:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803206:	8a 00                	mov    (%eax),%al
  803208:	3c 0b                	cmp    $0xb,%al
  80320a:	76 1c                	jbe    803228 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80320c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80320f:	83 c0 0a             	add    $0xa,%eax
  803212:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803215:	83 ec 0c             	sub    $0xc,%esp
  803218:	ff 75 e0             	pushl  -0x20(%ebp)
  80321b:	e8 b9 ed ff ff       	call   801fd9 <delete_buddy_space>
  803220:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803223:	e9 af 00 00 00       	jmp    8032d7 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803228:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80322c:	75 17                	jne    803245 <free_block+0x18a>
  80322e:	83 ec 04             	sub    $0x4,%esp
  803231:	68 bc 3e 80 00       	push   $0x803ebc
  803236:	68 8d 00 00 00       	push   $0x8d
  80323b:	68 df 3e 80 00       	push   $0x803edf
  803240:	e8 ff d7 ff ff       	call   800a44 <_panic>
  803245:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803248:	8a 00                	mov    (%eax),%al
  80324a:	0f b6 c0             	movzbl %al,%eax
  80324d:	c1 e0 04             	shl    $0x4,%eax
  803250:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  803255:	8b 10                	mov    (%eax),%edx
  803257:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80325a:	89 50 02             	mov    %edx,0x2(%eax)
  80325d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803260:	8b 40 02             	mov    0x2(%eax),%eax
  803263:	85 c0                	test   %eax,%eax
  803265:	74 1a                	je     803281 <free_block+0x1c6>
  803267:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80326a:	8a 00                	mov    (%eax),%al
  80326c:	0f b6 c0             	movzbl %al,%eax
  80326f:	c1 e0 04             	shl    $0x4,%eax
  803272:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  803277:	8b 00                	mov    (%eax),%eax
  803279:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80327c:	89 50 06             	mov    %edx,0x6(%eax)
  80327f:	eb 16                	jmp    803297 <free_block+0x1dc>
  803281:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803284:	8a 00                	mov    (%eax),%al
  803286:	0f b6 c0             	movzbl %al,%eax
  803289:	c1 e0 04             	shl    $0x4,%eax
  80328c:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  803292:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803295:	89 02                	mov    %eax,(%edx)
  803297:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80329a:	8a 00                	mov    (%eax),%al
  80329c:	0f b6 c0             	movzbl %al,%eax
  80329f:	c1 e0 04             	shl    $0x4,%eax
  8032a2:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  8032a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032ab:	89 02                	mov    %eax,(%edx)
  8032ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032b0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8032b7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032ba:	8a 00                	mov    (%eax),%al
  8032bc:	0f b6 c0             	movzbl %al,%eax
  8032bf:	89 c2                	mov    %eax,%edx
  8032c1:	c1 e2 04             	shl    $0x4,%edx
  8032c4:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  8032ca:	8b 12                	mov    (%edx),%edx
  8032cc:	42                   	inc    %edx
  8032cd:	c1 e0 04             	shl    $0x4,%eax
  8032d0:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8032d5:	89 10                	mov    %edx,(%eax)
}
  8032d7:	90                   	nop
  8032d8:	c9                   	leave  
  8032d9:	c3                   	ret    

008032da <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8032da:	55                   	push   %ebp
  8032db:	89 e5                	mov    %esp,%ebp
  8032dd:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  8032e0:	83 ec 04             	sub    $0x4,%esp
  8032e3:	68 18 3f 80 00       	push   $0x803f18
  8032e8:	68 9c 00 00 00       	push   $0x9c
  8032ed:	68 df 3e 80 00       	push   $0x803edf
  8032f2:	e8 4d d7 ff ff       	call   800a44 <_panic>
  8032f7:	90                   	nop

008032f8 <__udivdi3>:
  8032f8:	55                   	push   %ebp
  8032f9:	57                   	push   %edi
  8032fa:	56                   	push   %esi
  8032fb:	53                   	push   %ebx
  8032fc:	83 ec 1c             	sub    $0x1c,%esp
  8032ff:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803303:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803307:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80330b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80330f:	89 ca                	mov    %ecx,%edx
  803311:	89 f8                	mov    %edi,%eax
  803313:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803317:	85 f6                	test   %esi,%esi
  803319:	75 2d                	jne    803348 <__udivdi3+0x50>
  80331b:	39 cf                	cmp    %ecx,%edi
  80331d:	77 65                	ja     803384 <__udivdi3+0x8c>
  80331f:	89 fd                	mov    %edi,%ebp
  803321:	85 ff                	test   %edi,%edi
  803323:	75 0b                	jne    803330 <__udivdi3+0x38>
  803325:	b8 01 00 00 00       	mov    $0x1,%eax
  80332a:	31 d2                	xor    %edx,%edx
  80332c:	f7 f7                	div    %edi
  80332e:	89 c5                	mov    %eax,%ebp
  803330:	31 d2                	xor    %edx,%edx
  803332:	89 c8                	mov    %ecx,%eax
  803334:	f7 f5                	div    %ebp
  803336:	89 c1                	mov    %eax,%ecx
  803338:	89 d8                	mov    %ebx,%eax
  80333a:	f7 f5                	div    %ebp
  80333c:	89 cf                	mov    %ecx,%edi
  80333e:	89 fa                	mov    %edi,%edx
  803340:	83 c4 1c             	add    $0x1c,%esp
  803343:	5b                   	pop    %ebx
  803344:	5e                   	pop    %esi
  803345:	5f                   	pop    %edi
  803346:	5d                   	pop    %ebp
  803347:	c3                   	ret    
  803348:	39 ce                	cmp    %ecx,%esi
  80334a:	77 28                	ja     803374 <__udivdi3+0x7c>
  80334c:	0f bd fe             	bsr    %esi,%edi
  80334f:	83 f7 1f             	xor    $0x1f,%edi
  803352:	75 40                	jne    803394 <__udivdi3+0x9c>
  803354:	39 ce                	cmp    %ecx,%esi
  803356:	72 0a                	jb     803362 <__udivdi3+0x6a>
  803358:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80335c:	0f 87 9e 00 00 00    	ja     803400 <__udivdi3+0x108>
  803362:	b8 01 00 00 00       	mov    $0x1,%eax
  803367:	89 fa                	mov    %edi,%edx
  803369:	83 c4 1c             	add    $0x1c,%esp
  80336c:	5b                   	pop    %ebx
  80336d:	5e                   	pop    %esi
  80336e:	5f                   	pop    %edi
  80336f:	5d                   	pop    %ebp
  803370:	c3                   	ret    
  803371:	8d 76 00             	lea    0x0(%esi),%esi
  803374:	31 ff                	xor    %edi,%edi
  803376:	31 c0                	xor    %eax,%eax
  803378:	89 fa                	mov    %edi,%edx
  80337a:	83 c4 1c             	add    $0x1c,%esp
  80337d:	5b                   	pop    %ebx
  80337e:	5e                   	pop    %esi
  80337f:	5f                   	pop    %edi
  803380:	5d                   	pop    %ebp
  803381:	c3                   	ret    
  803382:	66 90                	xchg   %ax,%ax
  803384:	89 d8                	mov    %ebx,%eax
  803386:	f7 f7                	div    %edi
  803388:	31 ff                	xor    %edi,%edi
  80338a:	89 fa                	mov    %edi,%edx
  80338c:	83 c4 1c             	add    $0x1c,%esp
  80338f:	5b                   	pop    %ebx
  803390:	5e                   	pop    %esi
  803391:	5f                   	pop    %edi
  803392:	5d                   	pop    %ebp
  803393:	c3                   	ret    
  803394:	bd 20 00 00 00       	mov    $0x20,%ebp
  803399:	89 eb                	mov    %ebp,%ebx
  80339b:	29 fb                	sub    %edi,%ebx
  80339d:	89 f9                	mov    %edi,%ecx
  80339f:	d3 e6                	shl    %cl,%esi
  8033a1:	89 c5                	mov    %eax,%ebp
  8033a3:	88 d9                	mov    %bl,%cl
  8033a5:	d3 ed                	shr    %cl,%ebp
  8033a7:	89 e9                	mov    %ebp,%ecx
  8033a9:	09 f1                	or     %esi,%ecx
  8033ab:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8033af:	89 f9                	mov    %edi,%ecx
  8033b1:	d3 e0                	shl    %cl,%eax
  8033b3:	89 c5                	mov    %eax,%ebp
  8033b5:	89 d6                	mov    %edx,%esi
  8033b7:	88 d9                	mov    %bl,%cl
  8033b9:	d3 ee                	shr    %cl,%esi
  8033bb:	89 f9                	mov    %edi,%ecx
  8033bd:	d3 e2                	shl    %cl,%edx
  8033bf:	8b 44 24 08          	mov    0x8(%esp),%eax
  8033c3:	88 d9                	mov    %bl,%cl
  8033c5:	d3 e8                	shr    %cl,%eax
  8033c7:	09 c2                	or     %eax,%edx
  8033c9:	89 d0                	mov    %edx,%eax
  8033cb:	89 f2                	mov    %esi,%edx
  8033cd:	f7 74 24 0c          	divl   0xc(%esp)
  8033d1:	89 d6                	mov    %edx,%esi
  8033d3:	89 c3                	mov    %eax,%ebx
  8033d5:	f7 e5                	mul    %ebp
  8033d7:	39 d6                	cmp    %edx,%esi
  8033d9:	72 19                	jb     8033f4 <__udivdi3+0xfc>
  8033db:	74 0b                	je     8033e8 <__udivdi3+0xf0>
  8033dd:	89 d8                	mov    %ebx,%eax
  8033df:	31 ff                	xor    %edi,%edi
  8033e1:	e9 58 ff ff ff       	jmp    80333e <__udivdi3+0x46>
  8033e6:	66 90                	xchg   %ax,%ax
  8033e8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8033ec:	89 f9                	mov    %edi,%ecx
  8033ee:	d3 e2                	shl    %cl,%edx
  8033f0:	39 c2                	cmp    %eax,%edx
  8033f2:	73 e9                	jae    8033dd <__udivdi3+0xe5>
  8033f4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8033f7:	31 ff                	xor    %edi,%edi
  8033f9:	e9 40 ff ff ff       	jmp    80333e <__udivdi3+0x46>
  8033fe:	66 90                	xchg   %ax,%ax
  803400:	31 c0                	xor    %eax,%eax
  803402:	e9 37 ff ff ff       	jmp    80333e <__udivdi3+0x46>
  803407:	90                   	nop

00803408 <__umoddi3>:
  803408:	55                   	push   %ebp
  803409:	57                   	push   %edi
  80340a:	56                   	push   %esi
  80340b:	53                   	push   %ebx
  80340c:	83 ec 1c             	sub    $0x1c,%esp
  80340f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803413:	8b 74 24 34          	mov    0x34(%esp),%esi
  803417:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80341b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80341f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803423:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803427:	89 f3                	mov    %esi,%ebx
  803429:	89 fa                	mov    %edi,%edx
  80342b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80342f:	89 34 24             	mov    %esi,(%esp)
  803432:	85 c0                	test   %eax,%eax
  803434:	75 1a                	jne    803450 <__umoddi3+0x48>
  803436:	39 f7                	cmp    %esi,%edi
  803438:	0f 86 a2 00 00 00    	jbe    8034e0 <__umoddi3+0xd8>
  80343e:	89 c8                	mov    %ecx,%eax
  803440:	89 f2                	mov    %esi,%edx
  803442:	f7 f7                	div    %edi
  803444:	89 d0                	mov    %edx,%eax
  803446:	31 d2                	xor    %edx,%edx
  803448:	83 c4 1c             	add    $0x1c,%esp
  80344b:	5b                   	pop    %ebx
  80344c:	5e                   	pop    %esi
  80344d:	5f                   	pop    %edi
  80344e:	5d                   	pop    %ebp
  80344f:	c3                   	ret    
  803450:	39 f0                	cmp    %esi,%eax
  803452:	0f 87 ac 00 00 00    	ja     803504 <__umoddi3+0xfc>
  803458:	0f bd e8             	bsr    %eax,%ebp
  80345b:	83 f5 1f             	xor    $0x1f,%ebp
  80345e:	0f 84 ac 00 00 00    	je     803510 <__umoddi3+0x108>
  803464:	bf 20 00 00 00       	mov    $0x20,%edi
  803469:	29 ef                	sub    %ebp,%edi
  80346b:	89 fe                	mov    %edi,%esi
  80346d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803471:	89 e9                	mov    %ebp,%ecx
  803473:	d3 e0                	shl    %cl,%eax
  803475:	89 d7                	mov    %edx,%edi
  803477:	89 f1                	mov    %esi,%ecx
  803479:	d3 ef                	shr    %cl,%edi
  80347b:	09 c7                	or     %eax,%edi
  80347d:	89 e9                	mov    %ebp,%ecx
  80347f:	d3 e2                	shl    %cl,%edx
  803481:	89 14 24             	mov    %edx,(%esp)
  803484:	89 d8                	mov    %ebx,%eax
  803486:	d3 e0                	shl    %cl,%eax
  803488:	89 c2                	mov    %eax,%edx
  80348a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80348e:	d3 e0                	shl    %cl,%eax
  803490:	89 44 24 04          	mov    %eax,0x4(%esp)
  803494:	8b 44 24 08          	mov    0x8(%esp),%eax
  803498:	89 f1                	mov    %esi,%ecx
  80349a:	d3 e8                	shr    %cl,%eax
  80349c:	09 d0                	or     %edx,%eax
  80349e:	d3 eb                	shr    %cl,%ebx
  8034a0:	89 da                	mov    %ebx,%edx
  8034a2:	f7 f7                	div    %edi
  8034a4:	89 d3                	mov    %edx,%ebx
  8034a6:	f7 24 24             	mull   (%esp)
  8034a9:	89 c6                	mov    %eax,%esi
  8034ab:	89 d1                	mov    %edx,%ecx
  8034ad:	39 d3                	cmp    %edx,%ebx
  8034af:	0f 82 87 00 00 00    	jb     80353c <__umoddi3+0x134>
  8034b5:	0f 84 91 00 00 00    	je     80354c <__umoddi3+0x144>
  8034bb:	8b 54 24 04          	mov    0x4(%esp),%edx
  8034bf:	29 f2                	sub    %esi,%edx
  8034c1:	19 cb                	sbb    %ecx,%ebx
  8034c3:	89 d8                	mov    %ebx,%eax
  8034c5:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  8034c9:	d3 e0                	shl    %cl,%eax
  8034cb:	89 e9                	mov    %ebp,%ecx
  8034cd:	d3 ea                	shr    %cl,%edx
  8034cf:	09 d0                	or     %edx,%eax
  8034d1:	89 e9                	mov    %ebp,%ecx
  8034d3:	d3 eb                	shr    %cl,%ebx
  8034d5:	89 da                	mov    %ebx,%edx
  8034d7:	83 c4 1c             	add    $0x1c,%esp
  8034da:	5b                   	pop    %ebx
  8034db:	5e                   	pop    %esi
  8034dc:	5f                   	pop    %edi
  8034dd:	5d                   	pop    %ebp
  8034de:	c3                   	ret    
  8034df:	90                   	nop
  8034e0:	89 fd                	mov    %edi,%ebp
  8034e2:	85 ff                	test   %edi,%edi
  8034e4:	75 0b                	jne    8034f1 <__umoddi3+0xe9>
  8034e6:	b8 01 00 00 00       	mov    $0x1,%eax
  8034eb:	31 d2                	xor    %edx,%edx
  8034ed:	f7 f7                	div    %edi
  8034ef:	89 c5                	mov    %eax,%ebp
  8034f1:	89 f0                	mov    %esi,%eax
  8034f3:	31 d2                	xor    %edx,%edx
  8034f5:	f7 f5                	div    %ebp
  8034f7:	89 c8                	mov    %ecx,%eax
  8034f9:	f7 f5                	div    %ebp
  8034fb:	89 d0                	mov    %edx,%eax
  8034fd:	e9 44 ff ff ff       	jmp    803446 <__umoddi3+0x3e>
  803502:	66 90                	xchg   %ax,%ax
  803504:	89 c8                	mov    %ecx,%eax
  803506:	89 f2                	mov    %esi,%edx
  803508:	83 c4 1c             	add    $0x1c,%esp
  80350b:	5b                   	pop    %ebx
  80350c:	5e                   	pop    %esi
  80350d:	5f                   	pop    %edi
  80350e:	5d                   	pop    %ebp
  80350f:	c3                   	ret    
  803510:	3b 04 24             	cmp    (%esp),%eax
  803513:	72 06                	jb     80351b <__umoddi3+0x113>
  803515:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803519:	77 0f                	ja     80352a <__umoddi3+0x122>
  80351b:	89 f2                	mov    %esi,%edx
  80351d:	29 f9                	sub    %edi,%ecx
  80351f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803523:	89 14 24             	mov    %edx,(%esp)
  803526:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80352a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80352e:	8b 14 24             	mov    (%esp),%edx
  803531:	83 c4 1c             	add    $0x1c,%esp
  803534:	5b                   	pop    %ebx
  803535:	5e                   	pop    %esi
  803536:	5f                   	pop    %edi
  803537:	5d                   	pop    %ebp
  803538:	c3                   	ret    
  803539:	8d 76 00             	lea    0x0(%esi),%esi
  80353c:	2b 04 24             	sub    (%esp),%eax
  80353f:	19 fa                	sbb    %edi,%edx
  803541:	89 d1                	mov    %edx,%ecx
  803543:	89 c6                	mov    %eax,%esi
  803545:	e9 71 ff ff ff       	jmp    8034bb <__umoddi3+0xb3>
  80354a:	66 90                	xchg   %ax,%ax
  80354c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803550:	72 ea                	jb     80353c <__umoddi3+0x134>
  803552:	89 d9                	mov    %ebx,%ecx
  803554:	e9 62 ff ff ff       	jmp    8034bb <__umoddi3+0xb3>
