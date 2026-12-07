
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
  800041:	e8 ce 26 00 00       	call   802714 <sys_lock_cons>
		{
			cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 e0 39 80 00       	push   $0x8039e0
  80004e:	e8 db 0c 00 00       	call   800d2e <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 e2 39 80 00       	push   $0x8039e2
  80005e:	e8 cb 0c 00 00       	call   800d2e <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 f8 39 80 00       	push   $0x8039f8
  80006e:	e8 bb 0c 00 00       	call   800d2e <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 e2 39 80 00       	push   $0x8039e2
  80007e:	e8 ab 0c 00 00       	call   800d2e <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 e0 39 80 00       	push   $0x8039e0
  80008e:	e8 9b 0c 00 00       	call   800d2e <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
			readline("Enter the number of elements: ", Line);
  800096:	83 ec 08             	sub    $0x8,%esp
  800099:	8d 85 e9 fe ff ff    	lea    -0x117(%ebp),%eax
  80009f:	50                   	push   %eax
  8000a0:	68 10 3a 80 00       	push   $0x803a10
  8000a5:	e8 5d 13 00 00       	call   801407 <readline>
  8000aa:	83 c4 10             	add    $0x10,%esp
			cprintf("Chose the initialization method:\n") ;
  8000ad:	83 ec 0c             	sub    $0xc,%esp
  8000b0:	68 30 3a 80 00       	push   $0x803a30
  8000b5:	e8 74 0c 00 00       	call   800d2e <cprintf>
  8000ba:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000bd:	83 ec 0c             	sub    $0xc,%esp
  8000c0:	68 52 3a 80 00       	push   $0x803a52
  8000c5:	e8 64 0c 00 00       	call   800d2e <cprintf>
  8000ca:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000cd:	83 ec 0c             	sub    $0xc,%esp
  8000d0:	68 60 3a 80 00       	push   $0x803a60
  8000d5:	e8 54 0c 00 00       	call   800d2e <cprintf>
  8000da:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000dd:	83 ec 0c             	sub    $0xc,%esp
  8000e0:	68 6f 3a 80 00       	push   $0x803a6f
  8000e5:	e8 44 0c 00 00       	call   800d2e <cprintf>
  8000ea:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  8000ed:	83 ec 0c             	sub    $0xc,%esp
  8000f0:	68 7f 3a 80 00       	push   $0x803a7f
  8000f5:	e8 34 0c 00 00       	call   800d2e <cprintf>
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
  800134:	e8 f5 25 00 00       	call   80272e <sys_unlock_cons>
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
  80016d:	e8 ac 18 00 00       	call   801a1e <strtol>
  800172:	83 c4 10             	add    $0x10,%esp
  800175:	89 45 f0             	mov    %eax,-0x10(%ebp)
		Elements = malloc(sizeof(int) * NumOfElements) ;
  800178:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80017b:	c1 e0 02             	shl    $0x2,%eax
  80017e:	83 ec 0c             	sub    $0xc,%esp
  800181:	50                   	push   %eax
  800182:	e8 b2 1e 00 00       	call   802039 <malloc>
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
  800200:	68 88 3a 80 00       	push   $0x803a88
  800205:	e8 96 0b 00 00       	call   800da0 <atomic_cprintf>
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
  80022a:	68 bc 3a 80 00       	push   $0x803abc
  80022f:	6a 4e                	push   $0x4e
  800231:	68 de 3a 80 00       	push   $0x803ade
  800236:	e8 25 08 00 00       	call   800a60 <_panic>
		else
		{
			//sys_lock_cons();
			sys_lock_cons();
  80023b:	e8 d4 24 00 00       	call   802714 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  800240:	83 ec 0c             	sub    $0xc,%esp
  800243:	68 fc 3a 80 00       	push   $0x803afc
  800248:	e8 e1 0a 00 00       	call   800d2e <cprintf>
  80024d:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  800250:	83 ec 0c             	sub    $0xc,%esp
  800253:	68 30 3b 80 00       	push   $0x803b30
  800258:	e8 d1 0a 00 00       	call   800d2e <cprintf>
  80025d:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  800260:	83 ec 0c             	sub    $0xc,%esp
  800263:	68 64 3b 80 00       	push   $0x803b64
  800268:	e8 c1 0a 00 00       	call   800d2e <cprintf>
  80026d:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  800270:	e8 b9 24 00 00       	call   80272e <sys_unlock_cons>
			//sys_unlock_cons();
		}

		free(Elements) ;
  800275:	83 ec 0c             	sub    $0xc,%esp
  800278:	ff 75 ec             	pushl  -0x14(%ebp)
  80027b:	e8 03 20 00 00       	call   802283 <free>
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
  8002a9:	e8 66 24 00 00       	call   802714 <sys_lock_cons>
		{
			cprintf_colored(TEXT_light_green, "tic = %u - %u\n", tic.hi, tic.low);
  8002ae:	8b 95 e0 fe ff ff    	mov    -0x120(%ebp),%edx
  8002b4:	8b 85 e4 fe ff ff    	mov    -0x11c(%ebp),%eax
  8002ba:	52                   	push   %edx
  8002bb:	50                   	push   %eax
  8002bc:	68 96 3b 80 00       	push   $0x803b96
  8002c1:	6a 0a                	push   $0xa
  8002c3:	e8 93 0a 00 00       	call   800d5b <cprintf_colored>
  8002c8:	83 c4 10             	add    $0x10,%esp
			cprintf_colored(TEXT_light_red, "toc = %u - %u\n", toc.hi, toc.low);
  8002cb:	8b 95 d8 fe ff ff    	mov    -0x128(%ebp),%edx
  8002d1:	8b 85 dc fe ff ff    	mov    -0x124(%ebp),%eax
  8002d7:	52                   	push   %edx
  8002d8:	50                   	push   %eax
  8002d9:	68 a5 3b 80 00       	push   $0x803ba5
  8002de:	6a 0c                	push   $0xc
  8002e0:	e8 76 0a 00 00       	call   800d5b <cprintf_colored>
  8002e5:	83 c4 10             	add    $0x10,%esp
			Chose = 0 ;
  8002e8:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  8002ec:	eb 42                	jmp    800330 <_main+0x2f8>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  8002ee:	83 ec 0c             	sub    $0xc,%esp
  8002f1:	68 b4 3b 80 00       	push   $0x803bb4
  8002f6:	e8 33 0a 00 00       	call   800d2e <cprintf>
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
  80033c:	e8 ed 23 00 00       	call   80272e <sys_unlock_cons>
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
  8004d0:	68 e0 39 80 00       	push   $0x8039e0
  8004d5:	e8 54 08 00 00       	call   800d2e <cprintf>
  8004da:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  8004dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004e0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8004ea:	01 d0                	add    %edx,%eax
  8004ec:	8b 00                	mov    (%eax),%eax
  8004ee:	83 ec 08             	sub    $0x8,%esp
  8004f1:	50                   	push   %eax
  8004f2:	68 d2 3b 80 00       	push   $0x803bd2
  8004f7:	e8 32 08 00 00       	call   800d2e <cprintf>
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
  800520:	68 d7 3b 80 00       	push   $0x803bd7
  800525:	e8 04 08 00 00       	call   800d2e <cprintf>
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
  8005c6:	e8 6e 1a 00 00       	call   802039 <malloc>
  8005cb:	83 c4 10             	add    $0x10,%esp
  8005ce:	89 45 d8             	mov    %eax,-0x28(%ebp)

	//cprintf("allocate RIGHT\n");
	int* Right = malloc(sizeof(int) * rightCapacity);
  8005d1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005d4:	c1 e0 02             	shl    $0x2,%eax
  8005d7:	83 ec 0c             	sub    $0xc,%esp
  8005da:	50                   	push   %eax
  8005db:	e8 59 1a 00 00       	call   802039 <malloc>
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
  800788:	e8 f6 1a 00 00       	call   802283 <free>
  80078d:	83 c4 10             	add    $0x10,%esp
	//cprintf("free RIGHT\n");
	free(Right);
  800790:	83 ec 0c             	sub    $0xc,%esp
  800793:	ff 75 d4             	pushl  -0x2c(%ebp)
  800796:	e8 e8 1a 00 00       	call   802283 <free>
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
  8007b5:	e8 a2 20 00 00       	call   80285c <sys_cputc>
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
  8007c6:	e8 30 1f 00 00       	call   8026fb <sys_cgetc>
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
  8007ef:	e8 98 21 00 00       	call   80298c <sys_getenvindex>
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
  80080e:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800813:	a1 24 50 80 00       	mov    0x805024,%eax
  800818:	8a 40 18             	mov    0x18(%eax),%al
  80081b:	84 c0                	test   %al,%al
  80081d:	74 0d                	je     80082c <libmain+0x49>
		binaryname = myEnv->prog_name;
  80081f:	a1 24 50 80 00       	mov    0x805024,%eax
  800824:	83 c0 18             	add    $0x18,%eax
  800827:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80082c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800830:	7e 0a                	jle    80083c <libmain+0x59>
		binaryname = argv[0];
  800832:	8b 45 0c             	mov    0xc(%ebp),%eax
  800835:	8b 00                	mov    (%eax),%eax
  800837:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  80083c:	83 ec 08             	sub    $0x8,%esp
  80083f:	ff 75 0c             	pushl  0xc(%ebp)
  800842:	ff 75 08             	pushl  0x8(%ebp)
  800845:	e8 ee f7 ff ff       	call   800038 <_main>
  80084a:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80084d:	a1 00 50 80 00       	mov    0x805000,%eax
  800852:	85 c0                	test   %eax,%eax
  800854:	0f 84 d4 01 00 00    	je     800a2e <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  80085a:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800860:	bb 57 3d 80 00       	mov    $0x803d57,%ebx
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
  800898:	e8 ef 22 00 00       	call   802b8c <sys_utilities>
  80089d:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8008a0:	e8 6f 1e 00 00       	call   802714 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8008a5:	83 ec 0c             	sub    $0xc,%esp
  8008a8:	68 f4 3b 80 00       	push   $0x803bf4
  8008ad:	e8 7c 04 00 00       	call   800d2e <cprintf>
  8008b2:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8008b5:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8008b8:	85 c0                	test   %eax,%eax
  8008ba:	74 58                	je     800914 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8008bc:	e8 e9 22 00 00       	call   802baa <sys_get_optimal_num_faults>
  8008c1:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8008c4:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8008ca:	bb bb 3d 80 00       	mov    $0x803dbb,%ebx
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
  8008f7:	e8 90 22 00 00       	call   802b8c <sys_utilities>
  8008fc:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8008ff:	83 ec 08             	sub    $0x8,%esp
  800902:	ff 75 dc             	pushl  -0x24(%ebp)
  800905:	68 1c 3c 80 00       	push   $0x803c1c
  80090a:	e8 1f 04 00 00       	call   800d2e <cprintf>
  80090f:	83 c4 10             	add    $0x10,%esp
  800912:	eb 59                	jmp    80096d <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800914:	a1 24 50 80 00       	mov    0x805024,%eax
  800919:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80091f:	a1 24 50 80 00       	mov    0x805024,%eax
  800924:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  80092a:	83 ec 04             	sub    $0x4,%esp
  80092d:	52                   	push   %edx
  80092e:	50                   	push   %eax
  80092f:	68 40 3c 80 00       	push   $0x803c40
  800934:	e8 f5 03 00 00       	call   800d2e <cprintf>
  800939:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80093c:	a1 24 50 80 00       	mov    0x805024,%eax
  800941:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800947:	a1 24 50 80 00       	mov    0x805024,%eax
  80094c:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800952:	a1 24 50 80 00       	mov    0x805024,%eax
  800957:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80095d:	51                   	push   %ecx
  80095e:	52                   	push   %edx
  80095f:	50                   	push   %eax
  800960:	68 6c 3c 80 00       	push   $0x803c6c
  800965:	e8 c4 03 00 00       	call   800d2e <cprintf>
  80096a:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80096d:	a1 24 50 80 00       	mov    0x805024,%eax
  800972:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800978:	83 ec 08             	sub    $0x8,%esp
  80097b:	50                   	push   %eax
  80097c:	68 c9 3c 80 00       	push   $0x803cc9
  800981:	e8 a8 03 00 00       	call   800d2e <cprintf>
  800986:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800989:	83 ec 0c             	sub    $0xc,%esp
  80098c:	68 e2 3c 80 00       	push   $0x803ce2
  800991:	e8 98 03 00 00       	call   800d2e <cprintf>
  800996:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800999:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8009a0:	eb 29                	jmp    8009cb <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8009a2:	a1 24 50 80 00       	mov    0x805024,%eax
  8009a7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8009aa:	81 c2 74 04 00 00    	add    $0x474,%edx
  8009b0:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8009b4:	83 ec 04             	sub    $0x4,%esp
  8009b7:	50                   	push   %eax
  8009b8:	ff 75 e4             	pushl  -0x1c(%ebp)
  8009bb:	68 fe 3c 80 00       	push   $0x803cfe
  8009c0:	e8 69 03 00 00       	call   800d2e <cprintf>
  8009c5:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8009c8:	ff 45 e4             	incl   -0x1c(%ebp)
  8009cb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8009cf:	7e d1                	jle    8009a2 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8009d1:	83 ec 0c             	sub    $0xc,%esp
  8009d4:	68 0d 3d 80 00       	push   $0x803d0d
  8009d9:	e8 50 03 00 00       	call   800d2e <cprintf>
  8009de:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8009e1:	a1 24 50 80 00       	mov    0x805024,%eax
  8009e6:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8009ec:	83 ec 08             	sub    $0x8,%esp
  8009ef:	50                   	push   %eax
  8009f0:	68 14 3d 80 00       	push   $0x803d14
  8009f5:	e8 34 03 00 00       	call   800d2e <cprintf>
  8009fa:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8009fd:	a1 24 50 80 00       	mov    0x805024,%eax
  800a02:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800a08:	83 ec 08             	sub    $0x8,%esp
  800a0b:	50                   	push   %eax
  800a0c:	68 34 3d 80 00       	push   $0x803d34
  800a11:	e8 18 03 00 00       	call   800d2e <cprintf>
  800a16:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800a19:	83 ec 0c             	sub    $0xc,%esp
  800a1c:	68 f4 3b 80 00       	push   $0x803bf4
  800a21:	e8 08 03 00 00       	call   800d2e <cprintf>
  800a26:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800a29:	e8 00 1d 00 00       	call   80272e <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800a2e:	e8 1f 00 00 00       	call   800a52 <exit>
}
  800a33:	90                   	nop
  800a34:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800a37:	5b                   	pop    %ebx
  800a38:	5e                   	pop    %esi
  800a39:	5f                   	pop    %edi
  800a3a:	5d                   	pop    %ebp
  800a3b:	c3                   	ret    

00800a3c <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800a3c:	55                   	push   %ebp
  800a3d:	89 e5                	mov    %esp,%ebp
  800a3f:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800a42:	83 ec 0c             	sub    $0xc,%esp
  800a45:	6a 00                	push   $0x0
  800a47:	e8 0c 1f 00 00       	call   802958 <sys_destroy_env>
  800a4c:	83 c4 10             	add    $0x10,%esp
}
  800a4f:	90                   	nop
  800a50:	c9                   	leave  
  800a51:	c3                   	ret    

00800a52 <exit>:

void
exit(void)
{
  800a52:	55                   	push   %ebp
  800a53:	89 e5                	mov    %esp,%ebp
  800a55:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800a58:	e8 61 1f 00 00       	call   8029be <sys_exit_env>
}
  800a5d:	90                   	nop
  800a5e:	c9                   	leave  
  800a5f:	c3                   	ret    

00800a60 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800a60:	55                   	push   %ebp
  800a61:	89 e5                	mov    %esp,%ebp
  800a63:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800a66:	8d 45 10             	lea    0x10(%ebp),%eax
  800a69:	83 c0 04             	add    $0x4,%eax
  800a6c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800a6f:	a1 28 51 80 00       	mov    0x805128,%eax
  800a74:	85 c0                	test   %eax,%eax
  800a76:	74 16                	je     800a8e <_panic+0x2e>
		cprintf("%s: ", argv0);
  800a78:	a1 28 51 80 00       	mov    0x805128,%eax
  800a7d:	83 ec 08             	sub    $0x8,%esp
  800a80:	50                   	push   %eax
  800a81:	68 20 3e 80 00       	push   $0x803e20
  800a86:	e8 a3 02 00 00       	call   800d2e <cprintf>
  800a8b:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a8e:	a1 04 50 80 00       	mov    0x805004,%eax
  800a93:	83 ec 0c             	sub    $0xc,%esp
  800a96:	ff 75 0c             	pushl  0xc(%ebp)
  800a99:	ff 75 08             	pushl  0x8(%ebp)
  800a9c:	50                   	push   %eax
  800a9d:	68 28 3e 80 00       	push   $0x803e28
  800aa2:	6a 74                	push   $0x74
  800aa4:	e8 b2 02 00 00       	call   800d5b <cprintf_colored>
  800aa9:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800aac:	8b 45 10             	mov    0x10(%ebp),%eax
  800aaf:	83 ec 08             	sub    $0x8,%esp
  800ab2:	ff 75 f4             	pushl  -0xc(%ebp)
  800ab5:	50                   	push   %eax
  800ab6:	e8 04 02 00 00       	call   800cbf <vcprintf>
  800abb:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800abe:	83 ec 08             	sub    $0x8,%esp
  800ac1:	6a 00                	push   $0x0
  800ac3:	68 50 3e 80 00       	push   $0x803e50
  800ac8:	e8 f2 01 00 00       	call   800cbf <vcprintf>
  800acd:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800ad0:	e8 7d ff ff ff       	call   800a52 <exit>

	// should not return here
	while (1) ;
  800ad5:	eb fe                	jmp    800ad5 <_panic+0x75>

00800ad7 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800ad7:	55                   	push   %ebp
  800ad8:	89 e5                	mov    %esp,%ebp
  800ada:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800add:	a1 24 50 80 00       	mov    0x805024,%eax
  800ae2:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800ae8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800aeb:	39 c2                	cmp    %eax,%edx
  800aed:	74 14                	je     800b03 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800aef:	83 ec 04             	sub    $0x4,%esp
  800af2:	68 54 3e 80 00       	push   $0x803e54
  800af7:	6a 26                	push   $0x26
  800af9:	68 a0 3e 80 00       	push   $0x803ea0
  800afe:	e8 5d ff ff ff       	call   800a60 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800b03:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800b0a:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800b11:	e9 c5 00 00 00       	jmp    800bdb <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800b16:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b19:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800b20:	8b 45 08             	mov    0x8(%ebp),%eax
  800b23:	01 d0                	add    %edx,%eax
  800b25:	8b 00                	mov    (%eax),%eax
  800b27:	85 c0                	test   %eax,%eax
  800b29:	75 08                	jne    800b33 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800b2b:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800b2e:	e9 a5 00 00 00       	jmp    800bd8 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800b33:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b3a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800b41:	eb 69                	jmp    800bac <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800b43:	a1 24 50 80 00       	mov    0x805024,%eax
  800b48:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b4e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800b51:	89 d0                	mov    %edx,%eax
  800b53:	01 c0                	add    %eax,%eax
  800b55:	01 d0                	add    %edx,%eax
  800b57:	c1 e0 03             	shl    $0x3,%eax
  800b5a:	01 c8                	add    %ecx,%eax
  800b5c:	8a 40 04             	mov    0x4(%eax),%al
  800b5f:	84 c0                	test   %al,%al
  800b61:	75 46                	jne    800ba9 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b63:	a1 24 50 80 00       	mov    0x805024,%eax
  800b68:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b6e:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800b71:	89 d0                	mov    %edx,%eax
  800b73:	01 c0                	add    %eax,%eax
  800b75:	01 d0                	add    %edx,%eax
  800b77:	c1 e0 03             	shl    $0x3,%eax
  800b7a:	01 c8                	add    %ecx,%eax
  800b7c:	8b 00                	mov    (%eax),%eax
  800b7e:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800b81:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800b84:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800b89:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800b8b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b8e:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800b95:	8b 45 08             	mov    0x8(%ebp),%eax
  800b98:	01 c8                	add    %ecx,%eax
  800b9a:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b9c:	39 c2                	cmp    %eax,%edx
  800b9e:	75 09                	jne    800ba9 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800ba0:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800ba7:	eb 15                	jmp    800bbe <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ba9:	ff 45 e8             	incl   -0x18(%ebp)
  800bac:	a1 24 50 80 00       	mov    0x805024,%eax
  800bb1:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800bb7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800bba:	39 c2                	cmp    %eax,%edx
  800bbc:	77 85                	ja     800b43 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800bbe:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800bc2:	75 14                	jne    800bd8 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800bc4:	83 ec 04             	sub    $0x4,%esp
  800bc7:	68 ac 3e 80 00       	push   $0x803eac
  800bcc:	6a 3a                	push   $0x3a
  800bce:	68 a0 3e 80 00       	push   $0x803ea0
  800bd3:	e8 88 fe ff ff       	call   800a60 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800bd8:	ff 45 f0             	incl   -0x10(%ebp)
  800bdb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800bde:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800be1:	0f 8c 2f ff ff ff    	jl     800b16 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800be7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800bee:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800bf5:	eb 26                	jmp    800c1d <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800bf7:	a1 24 50 80 00       	mov    0x805024,%eax
  800bfc:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800c02:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800c05:	89 d0                	mov    %edx,%eax
  800c07:	01 c0                	add    %eax,%eax
  800c09:	01 d0                	add    %edx,%eax
  800c0b:	c1 e0 03             	shl    $0x3,%eax
  800c0e:	01 c8                	add    %ecx,%eax
  800c10:	8a 40 04             	mov    0x4(%eax),%al
  800c13:	3c 01                	cmp    $0x1,%al
  800c15:	75 03                	jne    800c1a <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800c17:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800c1a:	ff 45 e0             	incl   -0x20(%ebp)
  800c1d:	a1 24 50 80 00       	mov    0x805024,%eax
  800c22:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800c28:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800c2b:	39 c2                	cmp    %eax,%edx
  800c2d:	77 c8                	ja     800bf7 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800c2f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800c32:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800c35:	74 14                	je     800c4b <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800c37:	83 ec 04             	sub    $0x4,%esp
  800c3a:	68 00 3f 80 00       	push   $0x803f00
  800c3f:	6a 44                	push   $0x44
  800c41:	68 a0 3e 80 00       	push   $0x803ea0
  800c46:	e8 15 fe ff ff       	call   800a60 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800c4b:	90                   	nop
  800c4c:	c9                   	leave  
  800c4d:	c3                   	ret    

00800c4e <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800c4e:	55                   	push   %ebp
  800c4f:	89 e5                	mov    %esp,%ebp
  800c51:	53                   	push   %ebx
  800c52:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800c55:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c58:	8b 00                	mov    (%eax),%eax
  800c5a:	8d 48 01             	lea    0x1(%eax),%ecx
  800c5d:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c60:	89 0a                	mov    %ecx,(%edx)
  800c62:	8b 55 08             	mov    0x8(%ebp),%edx
  800c65:	88 d1                	mov    %dl,%cl
  800c67:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c6a:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800c6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c71:	8b 00                	mov    (%eax),%eax
  800c73:	3d ff 00 00 00       	cmp    $0xff,%eax
  800c78:	75 30                	jne    800caa <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800c7a:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800c80:	a0 40 50 80 00       	mov    0x805040,%al
  800c85:	0f b6 c0             	movzbl %al,%eax
  800c88:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c8b:	8b 09                	mov    (%ecx),%ecx
  800c8d:	89 cb                	mov    %ecx,%ebx
  800c8f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c92:	83 c1 08             	add    $0x8,%ecx
  800c95:	52                   	push   %edx
  800c96:	50                   	push   %eax
  800c97:	53                   	push   %ebx
  800c98:	51                   	push   %ecx
  800c99:	e8 32 1a 00 00       	call   8026d0 <sys_cputs>
  800c9e:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800ca1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ca4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800caa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cad:	8b 40 04             	mov    0x4(%eax),%eax
  800cb0:	8d 50 01             	lea    0x1(%eax),%edx
  800cb3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb6:	89 50 04             	mov    %edx,0x4(%eax)
}
  800cb9:	90                   	nop
  800cba:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800cbd:	c9                   	leave  
  800cbe:	c3                   	ret    

00800cbf <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800cbf:	55                   	push   %ebp
  800cc0:	89 e5                	mov    %esp,%ebp
  800cc2:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800cc8:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800ccf:	00 00 00 
	b.cnt = 0;
  800cd2:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800cd9:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800cdc:	ff 75 0c             	pushl  0xc(%ebp)
  800cdf:	ff 75 08             	pushl  0x8(%ebp)
  800ce2:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800ce8:	50                   	push   %eax
  800ce9:	68 4e 0c 80 00       	push   $0x800c4e
  800cee:	e8 5a 02 00 00       	call   800f4d <vprintfmt>
  800cf3:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800cf6:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800cfc:	a0 40 50 80 00       	mov    0x805040,%al
  800d01:	0f b6 c0             	movzbl %al,%eax
  800d04:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800d0a:	52                   	push   %edx
  800d0b:	50                   	push   %eax
  800d0c:	51                   	push   %ecx
  800d0d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800d13:	83 c0 08             	add    $0x8,%eax
  800d16:	50                   	push   %eax
  800d17:	e8 b4 19 00 00       	call   8026d0 <sys_cputs>
  800d1c:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800d1f:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
	return b.cnt;
  800d26:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800d2c:	c9                   	leave  
  800d2d:	c3                   	ret    

00800d2e <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800d2e:	55                   	push   %ebp
  800d2f:	89 e5                	mov    %esp,%ebp
  800d31:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d34:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	va_start(ap, fmt);
  800d3b:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d3e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d41:	8b 45 08             	mov    0x8(%ebp),%eax
  800d44:	83 ec 08             	sub    $0x8,%esp
  800d47:	ff 75 f4             	pushl  -0xc(%ebp)
  800d4a:	50                   	push   %eax
  800d4b:	e8 6f ff ff ff       	call   800cbf <vcprintf>
  800d50:	83 c4 10             	add    $0x10,%esp
  800d53:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800d56:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d59:	c9                   	leave  
  800d5a:	c3                   	ret    

00800d5b <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800d5b:	55                   	push   %ebp
  800d5c:	89 e5                	mov    %esp,%ebp
  800d5e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d61:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800d68:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6b:	c1 e0 08             	shl    $0x8,%eax
  800d6e:	a3 2c 51 80 00       	mov    %eax,0x80512c
	va_start(ap, fmt);
  800d73:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d76:	83 c0 04             	add    $0x4,%eax
  800d79:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d7f:	83 ec 08             	sub    $0x8,%esp
  800d82:	ff 75 f4             	pushl  -0xc(%ebp)
  800d85:	50                   	push   %eax
  800d86:	e8 34 ff ff ff       	call   800cbf <vcprintf>
  800d8b:	83 c4 10             	add    $0x10,%esp
  800d8e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800d91:	c7 05 2c 51 80 00 00 	movl   $0x700,0x80512c
  800d98:	07 00 00 

	return cnt;
  800d9b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d9e:	c9                   	leave  
  800d9f:	c3                   	ret    

00800da0 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800da0:	55                   	push   %ebp
  800da1:	89 e5                	mov    %esp,%ebp
  800da3:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800da6:	e8 69 19 00 00       	call   802714 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800dab:	8d 45 0c             	lea    0xc(%ebp),%eax
  800dae:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800db1:	8b 45 08             	mov    0x8(%ebp),%eax
  800db4:	83 ec 08             	sub    $0x8,%esp
  800db7:	ff 75 f4             	pushl  -0xc(%ebp)
  800dba:	50                   	push   %eax
  800dbb:	e8 ff fe ff ff       	call   800cbf <vcprintf>
  800dc0:	83 c4 10             	add    $0x10,%esp
  800dc3:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800dc6:	e8 63 19 00 00       	call   80272e <sys_unlock_cons>
	return cnt;
  800dcb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800dce:	c9                   	leave  
  800dcf:	c3                   	ret    

00800dd0 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800dd0:	55                   	push   %ebp
  800dd1:	89 e5                	mov    %esp,%ebp
  800dd3:	53                   	push   %ebx
  800dd4:	83 ec 14             	sub    $0x14,%esp
  800dd7:	8b 45 10             	mov    0x10(%ebp),%eax
  800dda:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ddd:	8b 45 14             	mov    0x14(%ebp),%eax
  800de0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800de3:	8b 45 18             	mov    0x18(%ebp),%eax
  800de6:	ba 00 00 00 00       	mov    $0x0,%edx
  800deb:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800dee:	77 55                	ja     800e45 <printnum+0x75>
  800df0:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800df3:	72 05                	jb     800dfa <printnum+0x2a>
  800df5:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800df8:	77 4b                	ja     800e45 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800dfa:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800dfd:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800e00:	8b 45 18             	mov    0x18(%ebp),%eax
  800e03:	ba 00 00 00 00       	mov    $0x0,%edx
  800e08:	52                   	push   %edx
  800e09:	50                   	push   %eax
  800e0a:	ff 75 f4             	pushl  -0xc(%ebp)
  800e0d:	ff 75 f0             	pushl  -0x10(%ebp)
  800e10:	e8 5b 29 00 00       	call   803770 <__udivdi3>
  800e15:	83 c4 10             	add    $0x10,%esp
  800e18:	83 ec 04             	sub    $0x4,%esp
  800e1b:	ff 75 20             	pushl  0x20(%ebp)
  800e1e:	53                   	push   %ebx
  800e1f:	ff 75 18             	pushl  0x18(%ebp)
  800e22:	52                   	push   %edx
  800e23:	50                   	push   %eax
  800e24:	ff 75 0c             	pushl  0xc(%ebp)
  800e27:	ff 75 08             	pushl  0x8(%ebp)
  800e2a:	e8 a1 ff ff ff       	call   800dd0 <printnum>
  800e2f:	83 c4 20             	add    $0x20,%esp
  800e32:	eb 1a                	jmp    800e4e <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800e34:	83 ec 08             	sub    $0x8,%esp
  800e37:	ff 75 0c             	pushl  0xc(%ebp)
  800e3a:	ff 75 20             	pushl  0x20(%ebp)
  800e3d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e40:	ff d0                	call   *%eax
  800e42:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800e45:	ff 4d 1c             	decl   0x1c(%ebp)
  800e48:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800e4c:	7f e6                	jg     800e34 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800e4e:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800e51:	bb 00 00 00 00       	mov    $0x0,%ebx
  800e56:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800e59:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800e5c:	53                   	push   %ebx
  800e5d:	51                   	push   %ecx
  800e5e:	52                   	push   %edx
  800e5f:	50                   	push   %eax
  800e60:	e8 1b 2a 00 00       	call   803880 <__umoddi3>
  800e65:	83 c4 10             	add    $0x10,%esp
  800e68:	05 74 41 80 00       	add    $0x804174,%eax
  800e6d:	8a 00                	mov    (%eax),%al
  800e6f:	0f be c0             	movsbl %al,%eax
  800e72:	83 ec 08             	sub    $0x8,%esp
  800e75:	ff 75 0c             	pushl  0xc(%ebp)
  800e78:	50                   	push   %eax
  800e79:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7c:	ff d0                	call   *%eax
  800e7e:	83 c4 10             	add    $0x10,%esp
}
  800e81:	90                   	nop
  800e82:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800e85:	c9                   	leave  
  800e86:	c3                   	ret    

00800e87 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800e87:	55                   	push   %ebp
  800e88:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e8a:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e8e:	7e 1c                	jle    800eac <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800e90:	8b 45 08             	mov    0x8(%ebp),%eax
  800e93:	8b 00                	mov    (%eax),%eax
  800e95:	8d 50 08             	lea    0x8(%eax),%edx
  800e98:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9b:	89 10                	mov    %edx,(%eax)
  800e9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea0:	8b 00                	mov    (%eax),%eax
  800ea2:	83 e8 08             	sub    $0x8,%eax
  800ea5:	8b 50 04             	mov    0x4(%eax),%edx
  800ea8:	8b 00                	mov    (%eax),%eax
  800eaa:	eb 40                	jmp    800eec <getuint+0x65>
	else if (lflag)
  800eac:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800eb0:	74 1e                	je     800ed0 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800eb2:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb5:	8b 00                	mov    (%eax),%eax
  800eb7:	8d 50 04             	lea    0x4(%eax),%edx
  800eba:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebd:	89 10                	mov    %edx,(%eax)
  800ebf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec2:	8b 00                	mov    (%eax),%eax
  800ec4:	83 e8 04             	sub    $0x4,%eax
  800ec7:	8b 00                	mov    (%eax),%eax
  800ec9:	ba 00 00 00 00       	mov    $0x0,%edx
  800ece:	eb 1c                	jmp    800eec <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800ed0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed3:	8b 00                	mov    (%eax),%eax
  800ed5:	8d 50 04             	lea    0x4(%eax),%edx
  800ed8:	8b 45 08             	mov    0x8(%ebp),%eax
  800edb:	89 10                	mov    %edx,(%eax)
  800edd:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee0:	8b 00                	mov    (%eax),%eax
  800ee2:	83 e8 04             	sub    $0x4,%eax
  800ee5:	8b 00                	mov    (%eax),%eax
  800ee7:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800eec:	5d                   	pop    %ebp
  800eed:	c3                   	ret    

00800eee <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800eee:	55                   	push   %ebp
  800eef:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800ef1:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ef5:	7e 1c                	jle    800f13 <getint+0x25>
		return va_arg(*ap, long long);
  800ef7:	8b 45 08             	mov    0x8(%ebp),%eax
  800efa:	8b 00                	mov    (%eax),%eax
  800efc:	8d 50 08             	lea    0x8(%eax),%edx
  800eff:	8b 45 08             	mov    0x8(%ebp),%eax
  800f02:	89 10                	mov    %edx,(%eax)
  800f04:	8b 45 08             	mov    0x8(%ebp),%eax
  800f07:	8b 00                	mov    (%eax),%eax
  800f09:	83 e8 08             	sub    $0x8,%eax
  800f0c:	8b 50 04             	mov    0x4(%eax),%edx
  800f0f:	8b 00                	mov    (%eax),%eax
  800f11:	eb 38                	jmp    800f4b <getint+0x5d>
	else if (lflag)
  800f13:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800f17:	74 1a                	je     800f33 <getint+0x45>
		return va_arg(*ap, long);
  800f19:	8b 45 08             	mov    0x8(%ebp),%eax
  800f1c:	8b 00                	mov    (%eax),%eax
  800f1e:	8d 50 04             	lea    0x4(%eax),%edx
  800f21:	8b 45 08             	mov    0x8(%ebp),%eax
  800f24:	89 10                	mov    %edx,(%eax)
  800f26:	8b 45 08             	mov    0x8(%ebp),%eax
  800f29:	8b 00                	mov    (%eax),%eax
  800f2b:	83 e8 04             	sub    $0x4,%eax
  800f2e:	8b 00                	mov    (%eax),%eax
  800f30:	99                   	cltd   
  800f31:	eb 18                	jmp    800f4b <getint+0x5d>
	else
		return va_arg(*ap, int);
  800f33:	8b 45 08             	mov    0x8(%ebp),%eax
  800f36:	8b 00                	mov    (%eax),%eax
  800f38:	8d 50 04             	lea    0x4(%eax),%edx
  800f3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800f3e:	89 10                	mov    %edx,(%eax)
  800f40:	8b 45 08             	mov    0x8(%ebp),%eax
  800f43:	8b 00                	mov    (%eax),%eax
  800f45:	83 e8 04             	sub    $0x4,%eax
  800f48:	8b 00                	mov    (%eax),%eax
  800f4a:	99                   	cltd   
}
  800f4b:	5d                   	pop    %ebp
  800f4c:	c3                   	ret    

00800f4d <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800f4d:	55                   	push   %ebp
  800f4e:	89 e5                	mov    %esp,%ebp
  800f50:	56                   	push   %esi
  800f51:	53                   	push   %ebx
  800f52:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f55:	eb 17                	jmp    800f6e <vprintfmt+0x21>
			if (ch == '\0')
  800f57:	85 db                	test   %ebx,%ebx
  800f59:	0f 84 c1 03 00 00    	je     801320 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800f5f:	83 ec 08             	sub    $0x8,%esp
  800f62:	ff 75 0c             	pushl  0xc(%ebp)
  800f65:	53                   	push   %ebx
  800f66:	8b 45 08             	mov    0x8(%ebp),%eax
  800f69:	ff d0                	call   *%eax
  800f6b:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f6e:	8b 45 10             	mov    0x10(%ebp),%eax
  800f71:	8d 50 01             	lea    0x1(%eax),%edx
  800f74:	89 55 10             	mov    %edx,0x10(%ebp)
  800f77:	8a 00                	mov    (%eax),%al
  800f79:	0f b6 d8             	movzbl %al,%ebx
  800f7c:	83 fb 25             	cmp    $0x25,%ebx
  800f7f:	75 d6                	jne    800f57 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800f81:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800f85:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800f8c:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800f93:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800f9a:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800fa1:	8b 45 10             	mov    0x10(%ebp),%eax
  800fa4:	8d 50 01             	lea    0x1(%eax),%edx
  800fa7:	89 55 10             	mov    %edx,0x10(%ebp)
  800faa:	8a 00                	mov    (%eax),%al
  800fac:	0f b6 d8             	movzbl %al,%ebx
  800faf:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800fb2:	83 f8 5b             	cmp    $0x5b,%eax
  800fb5:	0f 87 3d 03 00 00    	ja     8012f8 <vprintfmt+0x3ab>
  800fbb:	8b 04 85 98 41 80 00 	mov    0x804198(,%eax,4),%eax
  800fc2:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800fc4:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800fc8:	eb d7                	jmp    800fa1 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800fca:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800fce:	eb d1                	jmp    800fa1 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800fd0:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800fd7:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800fda:	89 d0                	mov    %edx,%eax
  800fdc:	c1 e0 02             	shl    $0x2,%eax
  800fdf:	01 d0                	add    %edx,%eax
  800fe1:	01 c0                	add    %eax,%eax
  800fe3:	01 d8                	add    %ebx,%eax
  800fe5:	83 e8 30             	sub    $0x30,%eax
  800fe8:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800feb:	8b 45 10             	mov    0x10(%ebp),%eax
  800fee:	8a 00                	mov    (%eax),%al
  800ff0:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800ff3:	83 fb 2f             	cmp    $0x2f,%ebx
  800ff6:	7e 3e                	jle    801036 <vprintfmt+0xe9>
  800ff8:	83 fb 39             	cmp    $0x39,%ebx
  800ffb:	7f 39                	jg     801036 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ffd:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  801000:	eb d5                	jmp    800fd7 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  801002:	8b 45 14             	mov    0x14(%ebp),%eax
  801005:	83 c0 04             	add    $0x4,%eax
  801008:	89 45 14             	mov    %eax,0x14(%ebp)
  80100b:	8b 45 14             	mov    0x14(%ebp),%eax
  80100e:	83 e8 04             	sub    $0x4,%eax
  801011:	8b 00                	mov    (%eax),%eax
  801013:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  801016:	eb 1f                	jmp    801037 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  801018:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80101c:	79 83                	jns    800fa1 <vprintfmt+0x54>
				width = 0;
  80101e:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  801025:	e9 77 ff ff ff       	jmp    800fa1 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  80102a:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  801031:	e9 6b ff ff ff       	jmp    800fa1 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  801036:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  801037:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80103b:	0f 89 60 ff ff ff    	jns    800fa1 <vprintfmt+0x54>
				width = precision, precision = -1;
  801041:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801044:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  801047:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  80104e:	e9 4e ff ff ff       	jmp    800fa1 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  801053:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  801056:	e9 46 ff ff ff       	jmp    800fa1 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  80105b:	8b 45 14             	mov    0x14(%ebp),%eax
  80105e:	83 c0 04             	add    $0x4,%eax
  801061:	89 45 14             	mov    %eax,0x14(%ebp)
  801064:	8b 45 14             	mov    0x14(%ebp),%eax
  801067:	83 e8 04             	sub    $0x4,%eax
  80106a:	8b 00                	mov    (%eax),%eax
  80106c:	83 ec 08             	sub    $0x8,%esp
  80106f:	ff 75 0c             	pushl  0xc(%ebp)
  801072:	50                   	push   %eax
  801073:	8b 45 08             	mov    0x8(%ebp),%eax
  801076:	ff d0                	call   *%eax
  801078:	83 c4 10             	add    $0x10,%esp
			break;
  80107b:	e9 9b 02 00 00       	jmp    80131b <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  801080:	8b 45 14             	mov    0x14(%ebp),%eax
  801083:	83 c0 04             	add    $0x4,%eax
  801086:	89 45 14             	mov    %eax,0x14(%ebp)
  801089:	8b 45 14             	mov    0x14(%ebp),%eax
  80108c:	83 e8 04             	sub    $0x4,%eax
  80108f:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  801091:	85 db                	test   %ebx,%ebx
  801093:	79 02                	jns    801097 <vprintfmt+0x14a>
				err = -err;
  801095:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  801097:	83 fb 64             	cmp    $0x64,%ebx
  80109a:	7f 0b                	jg     8010a7 <vprintfmt+0x15a>
  80109c:	8b 34 9d e0 3f 80 00 	mov    0x803fe0(,%ebx,4),%esi
  8010a3:	85 f6                	test   %esi,%esi
  8010a5:	75 19                	jne    8010c0 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  8010a7:	53                   	push   %ebx
  8010a8:	68 85 41 80 00       	push   $0x804185
  8010ad:	ff 75 0c             	pushl  0xc(%ebp)
  8010b0:	ff 75 08             	pushl  0x8(%ebp)
  8010b3:	e8 70 02 00 00       	call   801328 <printfmt>
  8010b8:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  8010bb:	e9 5b 02 00 00       	jmp    80131b <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  8010c0:	56                   	push   %esi
  8010c1:	68 8e 41 80 00       	push   $0x80418e
  8010c6:	ff 75 0c             	pushl  0xc(%ebp)
  8010c9:	ff 75 08             	pushl  0x8(%ebp)
  8010cc:	e8 57 02 00 00       	call   801328 <printfmt>
  8010d1:	83 c4 10             	add    $0x10,%esp
			break;
  8010d4:	e9 42 02 00 00       	jmp    80131b <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  8010d9:	8b 45 14             	mov    0x14(%ebp),%eax
  8010dc:	83 c0 04             	add    $0x4,%eax
  8010df:	89 45 14             	mov    %eax,0x14(%ebp)
  8010e2:	8b 45 14             	mov    0x14(%ebp),%eax
  8010e5:	83 e8 04             	sub    $0x4,%eax
  8010e8:	8b 30                	mov    (%eax),%esi
  8010ea:	85 f6                	test   %esi,%esi
  8010ec:	75 05                	jne    8010f3 <vprintfmt+0x1a6>
				p = "(null)";
  8010ee:	be 91 41 80 00       	mov    $0x804191,%esi
			if (width > 0 && padc != '-')
  8010f3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010f7:	7e 6d                	jle    801166 <vprintfmt+0x219>
  8010f9:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  8010fd:	74 67                	je     801166 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8010ff:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801102:	83 ec 08             	sub    $0x8,%esp
  801105:	50                   	push   %eax
  801106:	56                   	push   %esi
  801107:	e8 26 05 00 00       	call   801632 <strnlen>
  80110c:	83 c4 10             	add    $0x10,%esp
  80110f:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801112:	eb 16                	jmp    80112a <vprintfmt+0x1dd>
					putch(padc, putdat);
  801114:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801118:	83 ec 08             	sub    $0x8,%esp
  80111b:	ff 75 0c             	pushl  0xc(%ebp)
  80111e:	50                   	push   %eax
  80111f:	8b 45 08             	mov    0x8(%ebp),%eax
  801122:	ff d0                	call   *%eax
  801124:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801127:	ff 4d e4             	decl   -0x1c(%ebp)
  80112a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80112e:	7f e4                	jg     801114 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801130:	eb 34                	jmp    801166 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  801132:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801136:	74 1c                	je     801154 <vprintfmt+0x207>
  801138:	83 fb 1f             	cmp    $0x1f,%ebx
  80113b:	7e 05                	jle    801142 <vprintfmt+0x1f5>
  80113d:	83 fb 7e             	cmp    $0x7e,%ebx
  801140:	7e 12                	jle    801154 <vprintfmt+0x207>
					putch('?', putdat);
  801142:	83 ec 08             	sub    $0x8,%esp
  801145:	ff 75 0c             	pushl  0xc(%ebp)
  801148:	6a 3f                	push   $0x3f
  80114a:	8b 45 08             	mov    0x8(%ebp),%eax
  80114d:	ff d0                	call   *%eax
  80114f:	83 c4 10             	add    $0x10,%esp
  801152:	eb 0f                	jmp    801163 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  801154:	83 ec 08             	sub    $0x8,%esp
  801157:	ff 75 0c             	pushl  0xc(%ebp)
  80115a:	53                   	push   %ebx
  80115b:	8b 45 08             	mov    0x8(%ebp),%eax
  80115e:	ff d0                	call   *%eax
  801160:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801163:	ff 4d e4             	decl   -0x1c(%ebp)
  801166:	89 f0                	mov    %esi,%eax
  801168:	8d 70 01             	lea    0x1(%eax),%esi
  80116b:	8a 00                	mov    (%eax),%al
  80116d:	0f be d8             	movsbl %al,%ebx
  801170:	85 db                	test   %ebx,%ebx
  801172:	74 24                	je     801198 <vprintfmt+0x24b>
  801174:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801178:	78 b8                	js     801132 <vprintfmt+0x1e5>
  80117a:	ff 4d e0             	decl   -0x20(%ebp)
  80117d:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801181:	79 af                	jns    801132 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801183:	eb 13                	jmp    801198 <vprintfmt+0x24b>
				putch(' ', putdat);
  801185:	83 ec 08             	sub    $0x8,%esp
  801188:	ff 75 0c             	pushl  0xc(%ebp)
  80118b:	6a 20                	push   $0x20
  80118d:	8b 45 08             	mov    0x8(%ebp),%eax
  801190:	ff d0                	call   *%eax
  801192:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801195:	ff 4d e4             	decl   -0x1c(%ebp)
  801198:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80119c:	7f e7                	jg     801185 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80119e:	e9 78 01 00 00       	jmp    80131b <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8011a3:	83 ec 08             	sub    $0x8,%esp
  8011a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8011a9:	8d 45 14             	lea    0x14(%ebp),%eax
  8011ac:	50                   	push   %eax
  8011ad:	e8 3c fd ff ff       	call   800eee <getint>
  8011b2:	83 c4 10             	add    $0x10,%esp
  8011b5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011b8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8011bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011be:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011c1:	85 d2                	test   %edx,%edx
  8011c3:	79 23                	jns    8011e8 <vprintfmt+0x29b>
				putch('-', putdat);
  8011c5:	83 ec 08             	sub    $0x8,%esp
  8011c8:	ff 75 0c             	pushl  0xc(%ebp)
  8011cb:	6a 2d                	push   $0x2d
  8011cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d0:	ff d0                	call   *%eax
  8011d2:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8011d5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8011d8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8011db:	f7 d8                	neg    %eax
  8011dd:	83 d2 00             	adc    $0x0,%edx
  8011e0:	f7 da                	neg    %edx
  8011e2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011e5:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8011e8:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8011ef:	e9 bc 00 00 00       	jmp    8012b0 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  8011f4:	83 ec 08             	sub    $0x8,%esp
  8011f7:	ff 75 e8             	pushl  -0x18(%ebp)
  8011fa:	8d 45 14             	lea    0x14(%ebp),%eax
  8011fd:	50                   	push   %eax
  8011fe:	e8 84 fc ff ff       	call   800e87 <getuint>
  801203:	83 c4 10             	add    $0x10,%esp
  801206:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801209:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80120c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801213:	e9 98 00 00 00       	jmp    8012b0 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801218:	83 ec 08             	sub    $0x8,%esp
  80121b:	ff 75 0c             	pushl  0xc(%ebp)
  80121e:	6a 58                	push   $0x58
  801220:	8b 45 08             	mov    0x8(%ebp),%eax
  801223:	ff d0                	call   *%eax
  801225:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801228:	83 ec 08             	sub    $0x8,%esp
  80122b:	ff 75 0c             	pushl  0xc(%ebp)
  80122e:	6a 58                	push   $0x58
  801230:	8b 45 08             	mov    0x8(%ebp),%eax
  801233:	ff d0                	call   *%eax
  801235:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801238:	83 ec 08             	sub    $0x8,%esp
  80123b:	ff 75 0c             	pushl  0xc(%ebp)
  80123e:	6a 58                	push   $0x58
  801240:	8b 45 08             	mov    0x8(%ebp),%eax
  801243:	ff d0                	call   *%eax
  801245:	83 c4 10             	add    $0x10,%esp
			break;
  801248:	e9 ce 00 00 00       	jmp    80131b <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80124d:	83 ec 08             	sub    $0x8,%esp
  801250:	ff 75 0c             	pushl  0xc(%ebp)
  801253:	6a 30                	push   $0x30
  801255:	8b 45 08             	mov    0x8(%ebp),%eax
  801258:	ff d0                	call   *%eax
  80125a:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80125d:	83 ec 08             	sub    $0x8,%esp
  801260:	ff 75 0c             	pushl  0xc(%ebp)
  801263:	6a 78                	push   $0x78
  801265:	8b 45 08             	mov    0x8(%ebp),%eax
  801268:	ff d0                	call   *%eax
  80126a:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80126d:	8b 45 14             	mov    0x14(%ebp),%eax
  801270:	83 c0 04             	add    $0x4,%eax
  801273:	89 45 14             	mov    %eax,0x14(%ebp)
  801276:	8b 45 14             	mov    0x14(%ebp),%eax
  801279:	83 e8 04             	sub    $0x4,%eax
  80127c:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80127e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801281:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  801288:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80128f:	eb 1f                	jmp    8012b0 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801291:	83 ec 08             	sub    $0x8,%esp
  801294:	ff 75 e8             	pushl  -0x18(%ebp)
  801297:	8d 45 14             	lea    0x14(%ebp),%eax
  80129a:	50                   	push   %eax
  80129b:	e8 e7 fb ff ff       	call   800e87 <getuint>
  8012a0:	83 c4 10             	add    $0x10,%esp
  8012a3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012a6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8012a9:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8012b0:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8012b4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8012b7:	83 ec 04             	sub    $0x4,%esp
  8012ba:	52                   	push   %edx
  8012bb:	ff 75 e4             	pushl  -0x1c(%ebp)
  8012be:	50                   	push   %eax
  8012bf:	ff 75 f4             	pushl  -0xc(%ebp)
  8012c2:	ff 75 f0             	pushl  -0x10(%ebp)
  8012c5:	ff 75 0c             	pushl  0xc(%ebp)
  8012c8:	ff 75 08             	pushl  0x8(%ebp)
  8012cb:	e8 00 fb ff ff       	call   800dd0 <printnum>
  8012d0:	83 c4 20             	add    $0x20,%esp
			break;
  8012d3:	eb 46                	jmp    80131b <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8012d5:	83 ec 08             	sub    $0x8,%esp
  8012d8:	ff 75 0c             	pushl  0xc(%ebp)
  8012db:	53                   	push   %ebx
  8012dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012df:	ff d0                	call   *%eax
  8012e1:	83 c4 10             	add    $0x10,%esp
			break;
  8012e4:	eb 35                	jmp    80131b <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8012e6:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  8012ed:	eb 2c                	jmp    80131b <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8012ef:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
			break;
  8012f6:	eb 23                	jmp    80131b <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8012f8:	83 ec 08             	sub    $0x8,%esp
  8012fb:	ff 75 0c             	pushl  0xc(%ebp)
  8012fe:	6a 25                	push   $0x25
  801300:	8b 45 08             	mov    0x8(%ebp),%eax
  801303:	ff d0                	call   *%eax
  801305:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801308:	ff 4d 10             	decl   0x10(%ebp)
  80130b:	eb 03                	jmp    801310 <vprintfmt+0x3c3>
  80130d:	ff 4d 10             	decl   0x10(%ebp)
  801310:	8b 45 10             	mov    0x10(%ebp),%eax
  801313:	48                   	dec    %eax
  801314:	8a 00                	mov    (%eax),%al
  801316:	3c 25                	cmp    $0x25,%al
  801318:	75 f3                	jne    80130d <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80131a:	90                   	nop
		}
	}
  80131b:	e9 35 fc ff ff       	jmp    800f55 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801320:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801321:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801324:	5b                   	pop    %ebx
  801325:	5e                   	pop    %esi
  801326:	5d                   	pop    %ebp
  801327:	c3                   	ret    

00801328 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801328:	55                   	push   %ebp
  801329:	89 e5                	mov    %esp,%ebp
  80132b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80132e:	8d 45 10             	lea    0x10(%ebp),%eax
  801331:	83 c0 04             	add    $0x4,%eax
  801334:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801337:	8b 45 10             	mov    0x10(%ebp),%eax
  80133a:	ff 75 f4             	pushl  -0xc(%ebp)
  80133d:	50                   	push   %eax
  80133e:	ff 75 0c             	pushl  0xc(%ebp)
  801341:	ff 75 08             	pushl  0x8(%ebp)
  801344:	e8 04 fc ff ff       	call   800f4d <vprintfmt>
  801349:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80134c:	90                   	nop
  80134d:	c9                   	leave  
  80134e:	c3                   	ret    

0080134f <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80134f:	55                   	push   %ebp
  801350:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801352:	8b 45 0c             	mov    0xc(%ebp),%eax
  801355:	8b 40 08             	mov    0x8(%eax),%eax
  801358:	8d 50 01             	lea    0x1(%eax),%edx
  80135b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80135e:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801361:	8b 45 0c             	mov    0xc(%ebp),%eax
  801364:	8b 10                	mov    (%eax),%edx
  801366:	8b 45 0c             	mov    0xc(%ebp),%eax
  801369:	8b 40 04             	mov    0x4(%eax),%eax
  80136c:	39 c2                	cmp    %eax,%edx
  80136e:	73 12                	jae    801382 <sprintputch+0x33>
		*b->buf++ = ch;
  801370:	8b 45 0c             	mov    0xc(%ebp),%eax
  801373:	8b 00                	mov    (%eax),%eax
  801375:	8d 48 01             	lea    0x1(%eax),%ecx
  801378:	8b 55 0c             	mov    0xc(%ebp),%edx
  80137b:	89 0a                	mov    %ecx,(%edx)
  80137d:	8b 55 08             	mov    0x8(%ebp),%edx
  801380:	88 10                	mov    %dl,(%eax)
}
  801382:	90                   	nop
  801383:	5d                   	pop    %ebp
  801384:	c3                   	ret    

00801385 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801385:	55                   	push   %ebp
  801386:	89 e5                	mov    %esp,%ebp
  801388:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80138b:	8b 45 08             	mov    0x8(%ebp),%eax
  80138e:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801391:	8b 45 0c             	mov    0xc(%ebp),%eax
  801394:	8d 50 ff             	lea    -0x1(%eax),%edx
  801397:	8b 45 08             	mov    0x8(%ebp),%eax
  80139a:	01 d0                	add    %edx,%eax
  80139c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80139f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8013a6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8013aa:	74 06                	je     8013b2 <vsnprintf+0x2d>
  8013ac:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013b0:	7f 07                	jg     8013b9 <vsnprintf+0x34>
		return -E_INVAL;
  8013b2:	b8 03 00 00 00       	mov    $0x3,%eax
  8013b7:	eb 20                	jmp    8013d9 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8013b9:	ff 75 14             	pushl  0x14(%ebp)
  8013bc:	ff 75 10             	pushl  0x10(%ebp)
  8013bf:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8013c2:	50                   	push   %eax
  8013c3:	68 4f 13 80 00       	push   $0x80134f
  8013c8:	e8 80 fb ff ff       	call   800f4d <vprintfmt>
  8013cd:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8013d0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8013d3:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8013d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8013d9:	c9                   	leave  
  8013da:	c3                   	ret    

008013db <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8013db:	55                   	push   %ebp
  8013dc:	89 e5                	mov    %esp,%ebp
  8013de:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8013e1:	8d 45 10             	lea    0x10(%ebp),%eax
  8013e4:	83 c0 04             	add    $0x4,%eax
  8013e7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8013ea:	8b 45 10             	mov    0x10(%ebp),%eax
  8013ed:	ff 75 f4             	pushl  -0xc(%ebp)
  8013f0:	50                   	push   %eax
  8013f1:	ff 75 0c             	pushl  0xc(%ebp)
  8013f4:	ff 75 08             	pushl  0x8(%ebp)
  8013f7:	e8 89 ff ff ff       	call   801385 <vsnprintf>
  8013fc:	83 c4 10             	add    $0x10,%esp
  8013ff:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801402:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801405:	c9                   	leave  
  801406:	c3                   	ret    

00801407 <readline>:
#include <inc/lib.h>

//static char buf[BUFLEN];

void readline(const char *prompt, char* buf)
{
  801407:	55                   	push   %ebp
  801408:	89 e5                	mov    %esp,%ebp
  80140a:	83 ec 18             	sub    $0x18,%esp
	int i, c, echoing;

	if (prompt != NULL)
  80140d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801411:	74 13                	je     801426 <readline+0x1f>
		cprintf("%s", prompt);
  801413:	83 ec 08             	sub    $0x8,%esp
  801416:	ff 75 08             	pushl  0x8(%ebp)
  801419:	68 08 43 80 00       	push   $0x804308
  80141e:	e8 0b f9 ff ff       	call   800d2e <cprintf>
  801423:	83 c4 10             	add    $0x10,%esp

	i = 0;
  801426:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	echoing = iscons(0);
  80142d:	83 ec 0c             	sub    $0xc,%esp
  801430:	6a 00                	push   $0x0
  801432:	e8 a2 f3 ff ff       	call   8007d9 <iscons>
  801437:	83 c4 10             	add    $0x10,%esp
  80143a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	while (1) {
		c = getchar();
  80143d:	e8 7e f3 ff ff       	call   8007c0 <getchar>
  801442:	89 45 ec             	mov    %eax,-0x14(%ebp)
		if (c < 0) {
  801445:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801449:	79 22                	jns    80146d <readline+0x66>
			if (c != -E_EOF)
  80144b:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  80144f:	0f 84 ad 00 00 00    	je     801502 <readline+0xfb>
				cprintf("read error: %e\n", c);
  801455:	83 ec 08             	sub    $0x8,%esp
  801458:	ff 75 ec             	pushl  -0x14(%ebp)
  80145b:	68 0b 43 80 00       	push   $0x80430b
  801460:	e8 c9 f8 ff ff       	call   800d2e <cprintf>
  801465:	83 c4 10             	add    $0x10,%esp
			break;
  801468:	e9 95 00 00 00       	jmp    801502 <readline+0xfb>
		} else if (c >= ' ' && i < BUFLEN-1) {
  80146d:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801471:	7e 34                	jle    8014a7 <readline+0xa0>
  801473:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  80147a:	7f 2b                	jg     8014a7 <readline+0xa0>
			if (echoing)
  80147c:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801480:	74 0e                	je     801490 <readline+0x89>
				cputchar(c);
  801482:	83 ec 0c             	sub    $0xc,%esp
  801485:	ff 75 ec             	pushl  -0x14(%ebp)
  801488:	e8 14 f3 ff ff       	call   8007a1 <cputchar>
  80148d:	83 c4 10             	add    $0x10,%esp
			buf[i++] = c;
  801490:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801493:	8d 50 01             	lea    0x1(%eax),%edx
  801496:	89 55 f4             	mov    %edx,-0xc(%ebp)
  801499:	89 c2                	mov    %eax,%edx
  80149b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149e:	01 d0                	add    %edx,%eax
  8014a0:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8014a3:	88 10                	mov    %dl,(%eax)
  8014a5:	eb 56                	jmp    8014fd <readline+0xf6>
		} else if (c == '\b' && i > 0) {
  8014a7:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8014ab:	75 1f                	jne    8014cc <readline+0xc5>
  8014ad:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8014b1:	7e 19                	jle    8014cc <readline+0xc5>
			if (echoing)
  8014b3:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014b7:	74 0e                	je     8014c7 <readline+0xc0>
				cputchar(c);
  8014b9:	83 ec 0c             	sub    $0xc,%esp
  8014bc:	ff 75 ec             	pushl  -0x14(%ebp)
  8014bf:	e8 dd f2 ff ff       	call   8007a1 <cputchar>
  8014c4:	83 c4 10             	add    $0x10,%esp

			i--;
  8014c7:	ff 4d f4             	decl   -0xc(%ebp)
  8014ca:	eb 31                	jmp    8014fd <readline+0xf6>
		} else if (c == '\n' || c == '\r') {
  8014cc:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8014d0:	74 0a                	je     8014dc <readline+0xd5>
  8014d2:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8014d6:	0f 85 61 ff ff ff    	jne    80143d <readline+0x36>
			if (echoing)
  8014dc:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8014e0:	74 0e                	je     8014f0 <readline+0xe9>
				cputchar(c);
  8014e2:	83 ec 0c             	sub    $0xc,%esp
  8014e5:	ff 75 ec             	pushl  -0x14(%ebp)
  8014e8:	e8 b4 f2 ff ff       	call   8007a1 <cputchar>
  8014ed:	83 c4 10             	add    $0x10,%esp

			buf[i] = 0;
  8014f0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f6:	01 d0                	add    %edx,%eax
  8014f8:	c6 00 00             	movb   $0x0,(%eax)
			break;
  8014fb:	eb 06                	jmp    801503 <readline+0xfc>
		}
	}
  8014fd:	e9 3b ff ff ff       	jmp    80143d <readline+0x36>
	while (1) {
		c = getchar();
		if (c < 0) {
			if (c != -E_EOF)
				cprintf("read error: %e\n", c);
			break;
  801502:	90                   	nop

			buf[i] = 0;
			break;
		}
	}
}
  801503:	90                   	nop
  801504:	c9                   	leave  
  801505:	c3                   	ret    

00801506 <atomic_readline>:

void atomic_readline(const char *prompt, char* buf)
{
  801506:	55                   	push   %ebp
  801507:	89 e5                	mov    %esp,%ebp
  801509:	83 ec 18             	sub    $0x18,%esp
	sys_lock_cons();
  80150c:	e8 03 12 00 00       	call   802714 <sys_lock_cons>
	{
		int i, c, echoing;

		if (prompt != NULL)
  801511:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801515:	74 13                	je     80152a <atomic_readline+0x24>
			cprintf("%s", prompt);
  801517:	83 ec 08             	sub    $0x8,%esp
  80151a:	ff 75 08             	pushl  0x8(%ebp)
  80151d:	68 08 43 80 00       	push   $0x804308
  801522:	e8 07 f8 ff ff       	call   800d2e <cprintf>
  801527:	83 c4 10             	add    $0x10,%esp

		i = 0;
  80152a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
		echoing = iscons(0);
  801531:	83 ec 0c             	sub    $0xc,%esp
  801534:	6a 00                	push   $0x0
  801536:	e8 9e f2 ff ff       	call   8007d9 <iscons>
  80153b:	83 c4 10             	add    $0x10,%esp
  80153e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (1) {
			c = getchar();
  801541:	e8 7a f2 ff ff       	call   8007c0 <getchar>
  801546:	89 45 ec             	mov    %eax,-0x14(%ebp)
			if (c < 0) {
  801549:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80154d:	79 22                	jns    801571 <atomic_readline+0x6b>
				if (c != -E_EOF)
  80154f:	83 7d ec 07          	cmpl   $0x7,-0x14(%ebp)
  801553:	0f 84 ad 00 00 00    	je     801606 <atomic_readline+0x100>
					cprintf("read error: %e\n", c);
  801559:	83 ec 08             	sub    $0x8,%esp
  80155c:	ff 75 ec             	pushl  -0x14(%ebp)
  80155f:	68 0b 43 80 00       	push   $0x80430b
  801564:	e8 c5 f7 ff ff       	call   800d2e <cprintf>
  801569:	83 c4 10             	add    $0x10,%esp
				break;
  80156c:	e9 95 00 00 00       	jmp    801606 <atomic_readline+0x100>
			} else if (c >= ' ' && i < BUFLEN-1) {
  801571:	83 7d ec 1f          	cmpl   $0x1f,-0x14(%ebp)
  801575:	7e 34                	jle    8015ab <atomic_readline+0xa5>
  801577:	81 7d f4 fe 03 00 00 	cmpl   $0x3fe,-0xc(%ebp)
  80157e:	7f 2b                	jg     8015ab <atomic_readline+0xa5>
				if (echoing)
  801580:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  801584:	74 0e                	je     801594 <atomic_readline+0x8e>
					cputchar(c);
  801586:	83 ec 0c             	sub    $0xc,%esp
  801589:	ff 75 ec             	pushl  -0x14(%ebp)
  80158c:	e8 10 f2 ff ff       	call   8007a1 <cputchar>
  801591:	83 c4 10             	add    $0x10,%esp
				buf[i++] = c;
  801594:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801597:	8d 50 01             	lea    0x1(%eax),%edx
  80159a:	89 55 f4             	mov    %edx,-0xc(%ebp)
  80159d:	89 c2                	mov    %eax,%edx
  80159f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015a2:	01 d0                	add    %edx,%eax
  8015a4:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8015a7:	88 10                	mov    %dl,(%eax)
  8015a9:	eb 56                	jmp    801601 <atomic_readline+0xfb>
			} else if (c == '\b' && i > 0) {
  8015ab:	83 7d ec 08          	cmpl   $0x8,-0x14(%ebp)
  8015af:	75 1f                	jne    8015d0 <atomic_readline+0xca>
  8015b1:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8015b5:	7e 19                	jle    8015d0 <atomic_readline+0xca>
				if (echoing)
  8015b7:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8015bb:	74 0e                	je     8015cb <atomic_readline+0xc5>
					cputchar(c);
  8015bd:	83 ec 0c             	sub    $0xc,%esp
  8015c0:	ff 75 ec             	pushl  -0x14(%ebp)
  8015c3:	e8 d9 f1 ff ff       	call   8007a1 <cputchar>
  8015c8:	83 c4 10             	add    $0x10,%esp
				i--;
  8015cb:	ff 4d f4             	decl   -0xc(%ebp)
  8015ce:	eb 31                	jmp    801601 <atomic_readline+0xfb>
			} else if (c == '\n' || c == '\r') {
  8015d0:	83 7d ec 0a          	cmpl   $0xa,-0x14(%ebp)
  8015d4:	74 0a                	je     8015e0 <atomic_readline+0xda>
  8015d6:	83 7d ec 0d          	cmpl   $0xd,-0x14(%ebp)
  8015da:	0f 85 61 ff ff ff    	jne    801541 <atomic_readline+0x3b>
				if (echoing)
  8015e0:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8015e4:	74 0e                	je     8015f4 <atomic_readline+0xee>
					cputchar(c);
  8015e6:	83 ec 0c             	sub    $0xc,%esp
  8015e9:	ff 75 ec             	pushl  -0x14(%ebp)
  8015ec:	e8 b0 f1 ff ff       	call   8007a1 <cputchar>
  8015f1:	83 c4 10             	add    $0x10,%esp
				buf[i] = 0;
  8015f4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015fa:	01 d0                	add    %edx,%eax
  8015fc:	c6 00 00             	movb   $0x0,(%eax)
				break;
  8015ff:	eb 06                	jmp    801607 <atomic_readline+0x101>
			}
		}
  801601:	e9 3b ff ff ff       	jmp    801541 <atomic_readline+0x3b>
		while (1) {
			c = getchar();
			if (c < 0) {
				if (c != -E_EOF)
					cprintf("read error: %e\n", c);
				break;
  801606:	90                   	nop
				buf[i] = 0;
				break;
			}
		}
	}
	sys_unlock_cons();
  801607:	e8 22 11 00 00       	call   80272e <sys_unlock_cons>
}
  80160c:	90                   	nop
  80160d:	c9                   	leave  
  80160e:	c3                   	ret    

0080160f <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80160f:	55                   	push   %ebp
  801610:	89 e5                	mov    %esp,%ebp
  801612:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801615:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80161c:	eb 06                	jmp    801624 <strlen+0x15>
		n++;
  80161e:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801621:	ff 45 08             	incl   0x8(%ebp)
  801624:	8b 45 08             	mov    0x8(%ebp),%eax
  801627:	8a 00                	mov    (%eax),%al
  801629:	84 c0                	test   %al,%al
  80162b:	75 f1                	jne    80161e <strlen+0xf>
		n++;
	return n;
  80162d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801630:	c9                   	leave  
  801631:	c3                   	ret    

00801632 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801632:	55                   	push   %ebp
  801633:	89 e5                	mov    %esp,%ebp
  801635:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801638:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80163f:	eb 09                	jmp    80164a <strnlen+0x18>
		n++;
  801641:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801644:	ff 45 08             	incl   0x8(%ebp)
  801647:	ff 4d 0c             	decl   0xc(%ebp)
  80164a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80164e:	74 09                	je     801659 <strnlen+0x27>
  801650:	8b 45 08             	mov    0x8(%ebp),%eax
  801653:	8a 00                	mov    (%eax),%al
  801655:	84 c0                	test   %al,%al
  801657:	75 e8                	jne    801641 <strnlen+0xf>
		n++;
	return n;
  801659:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80165c:	c9                   	leave  
  80165d:	c3                   	ret    

0080165e <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80165e:	55                   	push   %ebp
  80165f:	89 e5                	mov    %esp,%ebp
  801661:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801664:	8b 45 08             	mov    0x8(%ebp),%eax
  801667:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80166a:	90                   	nop
  80166b:	8b 45 08             	mov    0x8(%ebp),%eax
  80166e:	8d 50 01             	lea    0x1(%eax),%edx
  801671:	89 55 08             	mov    %edx,0x8(%ebp)
  801674:	8b 55 0c             	mov    0xc(%ebp),%edx
  801677:	8d 4a 01             	lea    0x1(%edx),%ecx
  80167a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80167d:	8a 12                	mov    (%edx),%dl
  80167f:	88 10                	mov    %dl,(%eax)
  801681:	8a 00                	mov    (%eax),%al
  801683:	84 c0                	test   %al,%al
  801685:	75 e4                	jne    80166b <strcpy+0xd>
		/* do nothing */;
	return ret;
  801687:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80168a:	c9                   	leave  
  80168b:	c3                   	ret    

0080168c <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80168c:	55                   	push   %ebp
  80168d:	89 e5                	mov    %esp,%ebp
  80168f:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801692:	8b 45 08             	mov    0x8(%ebp),%eax
  801695:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801698:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80169f:	eb 1f                	jmp    8016c0 <strncpy+0x34>
		*dst++ = *src;
  8016a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a4:	8d 50 01             	lea    0x1(%eax),%edx
  8016a7:	89 55 08             	mov    %edx,0x8(%ebp)
  8016aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016ad:	8a 12                	mov    (%edx),%dl
  8016af:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8016b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016b4:	8a 00                	mov    (%eax),%al
  8016b6:	84 c0                	test   %al,%al
  8016b8:	74 03                	je     8016bd <strncpy+0x31>
			src++;
  8016ba:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8016bd:	ff 45 fc             	incl   -0x4(%ebp)
  8016c0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016c3:	3b 45 10             	cmp    0x10(%ebp),%eax
  8016c6:	72 d9                	jb     8016a1 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8016c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8016cb:	c9                   	leave  
  8016cc:	c3                   	ret    

008016cd <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8016cd:	55                   	push   %ebp
  8016ce:	89 e5                	mov    %esp,%ebp
  8016d0:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8016d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8016d9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016dd:	74 30                	je     80170f <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8016df:	eb 16                	jmp    8016f7 <strlcpy+0x2a>
			*dst++ = *src++;
  8016e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e4:	8d 50 01             	lea    0x1(%eax),%edx
  8016e7:	89 55 08             	mov    %edx,0x8(%ebp)
  8016ea:	8b 55 0c             	mov    0xc(%ebp),%edx
  8016ed:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016f0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8016f3:	8a 12                	mov    (%edx),%dl
  8016f5:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8016f7:	ff 4d 10             	decl   0x10(%ebp)
  8016fa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8016fe:	74 09                	je     801709 <strlcpy+0x3c>
  801700:	8b 45 0c             	mov    0xc(%ebp),%eax
  801703:	8a 00                	mov    (%eax),%al
  801705:	84 c0                	test   %al,%al
  801707:	75 d8                	jne    8016e1 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801709:	8b 45 08             	mov    0x8(%ebp),%eax
  80170c:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80170f:	8b 55 08             	mov    0x8(%ebp),%edx
  801712:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801715:	29 c2                	sub    %eax,%edx
  801717:	89 d0                	mov    %edx,%eax
}
  801719:	c9                   	leave  
  80171a:	c3                   	ret    

0080171b <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80171b:	55                   	push   %ebp
  80171c:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80171e:	eb 06                	jmp    801726 <strcmp+0xb>
		p++, q++;
  801720:	ff 45 08             	incl   0x8(%ebp)
  801723:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801726:	8b 45 08             	mov    0x8(%ebp),%eax
  801729:	8a 00                	mov    (%eax),%al
  80172b:	84 c0                	test   %al,%al
  80172d:	74 0e                	je     80173d <strcmp+0x22>
  80172f:	8b 45 08             	mov    0x8(%ebp),%eax
  801732:	8a 10                	mov    (%eax),%dl
  801734:	8b 45 0c             	mov    0xc(%ebp),%eax
  801737:	8a 00                	mov    (%eax),%al
  801739:	38 c2                	cmp    %al,%dl
  80173b:	74 e3                	je     801720 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80173d:	8b 45 08             	mov    0x8(%ebp),%eax
  801740:	8a 00                	mov    (%eax),%al
  801742:	0f b6 d0             	movzbl %al,%edx
  801745:	8b 45 0c             	mov    0xc(%ebp),%eax
  801748:	8a 00                	mov    (%eax),%al
  80174a:	0f b6 c0             	movzbl %al,%eax
  80174d:	29 c2                	sub    %eax,%edx
  80174f:	89 d0                	mov    %edx,%eax
}
  801751:	5d                   	pop    %ebp
  801752:	c3                   	ret    

00801753 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801753:	55                   	push   %ebp
  801754:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801756:	eb 09                	jmp    801761 <strncmp+0xe>
		n--, p++, q++;
  801758:	ff 4d 10             	decl   0x10(%ebp)
  80175b:	ff 45 08             	incl   0x8(%ebp)
  80175e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801761:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801765:	74 17                	je     80177e <strncmp+0x2b>
  801767:	8b 45 08             	mov    0x8(%ebp),%eax
  80176a:	8a 00                	mov    (%eax),%al
  80176c:	84 c0                	test   %al,%al
  80176e:	74 0e                	je     80177e <strncmp+0x2b>
  801770:	8b 45 08             	mov    0x8(%ebp),%eax
  801773:	8a 10                	mov    (%eax),%dl
  801775:	8b 45 0c             	mov    0xc(%ebp),%eax
  801778:	8a 00                	mov    (%eax),%al
  80177a:	38 c2                	cmp    %al,%dl
  80177c:	74 da                	je     801758 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80177e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801782:	75 07                	jne    80178b <strncmp+0x38>
		return 0;
  801784:	b8 00 00 00 00       	mov    $0x0,%eax
  801789:	eb 14                	jmp    80179f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80178b:	8b 45 08             	mov    0x8(%ebp),%eax
  80178e:	8a 00                	mov    (%eax),%al
  801790:	0f b6 d0             	movzbl %al,%edx
  801793:	8b 45 0c             	mov    0xc(%ebp),%eax
  801796:	8a 00                	mov    (%eax),%al
  801798:	0f b6 c0             	movzbl %al,%eax
  80179b:	29 c2                	sub    %eax,%edx
  80179d:	89 d0                	mov    %edx,%eax
}
  80179f:	5d                   	pop    %ebp
  8017a0:	c3                   	ret    

008017a1 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8017a1:	55                   	push   %ebp
  8017a2:	89 e5                	mov    %esp,%ebp
  8017a4:	83 ec 04             	sub    $0x4,%esp
  8017a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017aa:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8017ad:	eb 12                	jmp    8017c1 <strchr+0x20>
		if (*s == c)
  8017af:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b2:	8a 00                	mov    (%eax),%al
  8017b4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8017b7:	75 05                	jne    8017be <strchr+0x1d>
			return (char *) s;
  8017b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bc:	eb 11                	jmp    8017cf <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8017be:	ff 45 08             	incl   0x8(%ebp)
  8017c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c4:	8a 00                	mov    (%eax),%al
  8017c6:	84 c0                	test   %al,%al
  8017c8:	75 e5                	jne    8017af <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8017ca:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8017cf:	c9                   	leave  
  8017d0:	c3                   	ret    

008017d1 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8017d1:	55                   	push   %ebp
  8017d2:	89 e5                	mov    %esp,%ebp
  8017d4:	83 ec 04             	sub    $0x4,%esp
  8017d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017da:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8017dd:	eb 0d                	jmp    8017ec <strfind+0x1b>
		if (*s == c)
  8017df:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e2:	8a 00                	mov    (%eax),%al
  8017e4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8017e7:	74 0e                	je     8017f7 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8017e9:	ff 45 08             	incl   0x8(%ebp)
  8017ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ef:	8a 00                	mov    (%eax),%al
  8017f1:	84 c0                	test   %al,%al
  8017f3:	75 ea                	jne    8017df <strfind+0xe>
  8017f5:	eb 01                	jmp    8017f8 <strfind+0x27>
		if (*s == c)
			break;
  8017f7:	90                   	nop
	return (char *) s;
  8017f8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017fb:	c9                   	leave  
  8017fc:	c3                   	ret    

008017fd <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8017fd:	55                   	push   %ebp
  8017fe:	89 e5                	mov    %esp,%ebp
  801800:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801803:	8b 45 08             	mov    0x8(%ebp),%eax
  801806:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801809:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80180d:	76 63                	jbe    801872 <memset+0x75>
		uint64 data_block = c;
  80180f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801812:	99                   	cltd   
  801813:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801816:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801819:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80181c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80181f:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801823:	c1 e0 08             	shl    $0x8,%eax
  801826:	09 45 f0             	or     %eax,-0x10(%ebp)
  801829:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80182c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80182f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801832:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801836:	c1 e0 10             	shl    $0x10,%eax
  801839:	09 45 f0             	or     %eax,-0x10(%ebp)
  80183c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80183f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801842:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801845:	89 c2                	mov    %eax,%edx
  801847:	b8 00 00 00 00       	mov    $0x0,%eax
  80184c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80184f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801852:	eb 18                	jmp    80186c <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801854:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801857:	8d 41 08             	lea    0x8(%ecx),%eax
  80185a:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80185d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801860:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801863:	89 01                	mov    %eax,(%ecx)
  801865:	89 51 04             	mov    %edx,0x4(%ecx)
  801868:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80186c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801870:	77 e2                	ja     801854 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801872:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801876:	74 23                	je     80189b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801878:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80187b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80187e:	eb 0e                	jmp    80188e <memset+0x91>
			*p8++ = (uint8)c;
  801880:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801883:	8d 50 01             	lea    0x1(%eax),%edx
  801886:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801889:	8b 55 0c             	mov    0xc(%ebp),%edx
  80188c:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80188e:	8b 45 10             	mov    0x10(%ebp),%eax
  801891:	8d 50 ff             	lea    -0x1(%eax),%edx
  801894:	89 55 10             	mov    %edx,0x10(%ebp)
  801897:	85 c0                	test   %eax,%eax
  801899:	75 e5                	jne    801880 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80189b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80189e:	c9                   	leave  
  80189f:	c3                   	ret    

008018a0 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8018a0:	55                   	push   %ebp
  8018a1:	89 e5                	mov    %esp,%ebp
  8018a3:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8018a6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018a9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8018ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8018af:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8018b2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018b6:	76 24                	jbe    8018dc <memcpy+0x3c>
		while(n >= 8){
  8018b8:	eb 1c                	jmp    8018d6 <memcpy+0x36>
			*d64 = *s64;
  8018ba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018bd:	8b 50 04             	mov    0x4(%eax),%edx
  8018c0:	8b 00                	mov    (%eax),%eax
  8018c2:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8018c5:	89 01                	mov    %eax,(%ecx)
  8018c7:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8018ca:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8018ce:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8018d2:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8018d6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8018da:	77 de                	ja     8018ba <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8018dc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8018e0:	74 31                	je     801913 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8018e2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8018e5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8018e8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018eb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8018ee:	eb 16                	jmp    801906 <memcpy+0x66>
			*d8++ = *s8++;
  8018f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8018f3:	8d 50 01             	lea    0x1(%eax),%edx
  8018f6:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8018f9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8018fc:	8d 4a 01             	lea    0x1(%edx),%ecx
  8018ff:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801902:	8a 12                	mov    (%edx),%dl
  801904:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801906:	8b 45 10             	mov    0x10(%ebp),%eax
  801909:	8d 50 ff             	lea    -0x1(%eax),%edx
  80190c:	89 55 10             	mov    %edx,0x10(%ebp)
  80190f:	85 c0                	test   %eax,%eax
  801911:	75 dd                	jne    8018f0 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801913:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801916:	c9                   	leave  
  801917:	c3                   	ret    

00801918 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801918:	55                   	push   %ebp
  801919:	89 e5                	mov    %esp,%ebp
  80191b:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80191e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801921:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801924:	8b 45 08             	mov    0x8(%ebp),%eax
  801927:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80192a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80192d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801930:	73 50                	jae    801982 <memmove+0x6a>
  801932:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801935:	8b 45 10             	mov    0x10(%ebp),%eax
  801938:	01 d0                	add    %edx,%eax
  80193a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80193d:	76 43                	jbe    801982 <memmove+0x6a>
		s += n;
  80193f:	8b 45 10             	mov    0x10(%ebp),%eax
  801942:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801945:	8b 45 10             	mov    0x10(%ebp),%eax
  801948:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80194b:	eb 10                	jmp    80195d <memmove+0x45>
			*--d = *--s;
  80194d:	ff 4d f8             	decl   -0x8(%ebp)
  801950:	ff 4d fc             	decl   -0x4(%ebp)
  801953:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801956:	8a 10                	mov    (%eax),%dl
  801958:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80195b:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80195d:	8b 45 10             	mov    0x10(%ebp),%eax
  801960:	8d 50 ff             	lea    -0x1(%eax),%edx
  801963:	89 55 10             	mov    %edx,0x10(%ebp)
  801966:	85 c0                	test   %eax,%eax
  801968:	75 e3                	jne    80194d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80196a:	eb 23                	jmp    80198f <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80196c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80196f:	8d 50 01             	lea    0x1(%eax),%edx
  801972:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801975:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801978:	8d 4a 01             	lea    0x1(%edx),%ecx
  80197b:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80197e:	8a 12                	mov    (%edx),%dl
  801980:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801982:	8b 45 10             	mov    0x10(%ebp),%eax
  801985:	8d 50 ff             	lea    -0x1(%eax),%edx
  801988:	89 55 10             	mov    %edx,0x10(%ebp)
  80198b:	85 c0                	test   %eax,%eax
  80198d:	75 dd                	jne    80196c <memmove+0x54>
			*d++ = *s++;

	return dst;
  80198f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801992:	c9                   	leave  
  801993:	c3                   	ret    

00801994 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801994:	55                   	push   %ebp
  801995:	89 e5                	mov    %esp,%ebp
  801997:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80199a:	8b 45 08             	mov    0x8(%ebp),%eax
  80199d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8019a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019a3:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8019a6:	eb 2a                	jmp    8019d2 <memcmp+0x3e>
		if (*s1 != *s2)
  8019a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019ab:	8a 10                	mov    (%eax),%dl
  8019ad:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019b0:	8a 00                	mov    (%eax),%al
  8019b2:	38 c2                	cmp    %al,%dl
  8019b4:	74 16                	je     8019cc <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8019b6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019b9:	8a 00                	mov    (%eax),%al
  8019bb:	0f b6 d0             	movzbl %al,%edx
  8019be:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019c1:	8a 00                	mov    (%eax),%al
  8019c3:	0f b6 c0             	movzbl %al,%eax
  8019c6:	29 c2                	sub    %eax,%edx
  8019c8:	89 d0                	mov    %edx,%eax
  8019ca:	eb 18                	jmp    8019e4 <memcmp+0x50>
		s1++, s2++;
  8019cc:	ff 45 fc             	incl   -0x4(%ebp)
  8019cf:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8019d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8019d5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8019d8:	89 55 10             	mov    %edx,0x10(%ebp)
  8019db:	85 c0                	test   %eax,%eax
  8019dd:	75 c9                	jne    8019a8 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8019df:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8019e4:	c9                   	leave  
  8019e5:	c3                   	ret    

008019e6 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8019e6:	55                   	push   %ebp
  8019e7:	89 e5                	mov    %esp,%ebp
  8019e9:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8019ec:	8b 55 08             	mov    0x8(%ebp),%edx
  8019ef:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f2:	01 d0                	add    %edx,%eax
  8019f4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8019f7:	eb 15                	jmp    801a0e <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8019f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8019fc:	8a 00                	mov    (%eax),%al
  8019fe:	0f b6 d0             	movzbl %al,%edx
  801a01:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a04:	0f b6 c0             	movzbl %al,%eax
  801a07:	39 c2                	cmp    %eax,%edx
  801a09:	74 0d                	je     801a18 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801a0b:	ff 45 08             	incl   0x8(%ebp)
  801a0e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a11:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801a14:	72 e3                	jb     8019f9 <memfind+0x13>
  801a16:	eb 01                	jmp    801a19 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801a18:	90                   	nop
	return (void *) s;
  801a19:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801a1c:	c9                   	leave  
  801a1d:	c3                   	ret    

00801a1e <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801a1e:	55                   	push   %ebp
  801a1f:	89 e5                	mov    %esp,%ebp
  801a21:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801a24:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801a2b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a32:	eb 03                	jmp    801a37 <strtol+0x19>
		s++;
  801a34:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801a37:	8b 45 08             	mov    0x8(%ebp),%eax
  801a3a:	8a 00                	mov    (%eax),%al
  801a3c:	3c 20                	cmp    $0x20,%al
  801a3e:	74 f4                	je     801a34 <strtol+0x16>
  801a40:	8b 45 08             	mov    0x8(%ebp),%eax
  801a43:	8a 00                	mov    (%eax),%al
  801a45:	3c 09                	cmp    $0x9,%al
  801a47:	74 eb                	je     801a34 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801a49:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4c:	8a 00                	mov    (%eax),%al
  801a4e:	3c 2b                	cmp    $0x2b,%al
  801a50:	75 05                	jne    801a57 <strtol+0x39>
		s++;
  801a52:	ff 45 08             	incl   0x8(%ebp)
  801a55:	eb 13                	jmp    801a6a <strtol+0x4c>
	else if (*s == '-')
  801a57:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5a:	8a 00                	mov    (%eax),%al
  801a5c:	3c 2d                	cmp    $0x2d,%al
  801a5e:	75 0a                	jne    801a6a <strtol+0x4c>
		s++, neg = 1;
  801a60:	ff 45 08             	incl   0x8(%ebp)
  801a63:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801a6a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a6e:	74 06                	je     801a76 <strtol+0x58>
  801a70:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801a74:	75 20                	jne    801a96 <strtol+0x78>
  801a76:	8b 45 08             	mov    0x8(%ebp),%eax
  801a79:	8a 00                	mov    (%eax),%al
  801a7b:	3c 30                	cmp    $0x30,%al
  801a7d:	75 17                	jne    801a96 <strtol+0x78>
  801a7f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a82:	40                   	inc    %eax
  801a83:	8a 00                	mov    (%eax),%al
  801a85:	3c 78                	cmp    $0x78,%al
  801a87:	75 0d                	jne    801a96 <strtol+0x78>
		s += 2, base = 16;
  801a89:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801a8d:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801a94:	eb 28                	jmp    801abe <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801a96:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801a9a:	75 15                	jne    801ab1 <strtol+0x93>
  801a9c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a9f:	8a 00                	mov    (%eax),%al
  801aa1:	3c 30                	cmp    $0x30,%al
  801aa3:	75 0c                	jne    801ab1 <strtol+0x93>
		s++, base = 8;
  801aa5:	ff 45 08             	incl   0x8(%ebp)
  801aa8:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801aaf:	eb 0d                	jmp    801abe <strtol+0xa0>
	else if (base == 0)
  801ab1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801ab5:	75 07                	jne    801abe <strtol+0xa0>
		base = 10;
  801ab7:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801abe:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac1:	8a 00                	mov    (%eax),%al
  801ac3:	3c 2f                	cmp    $0x2f,%al
  801ac5:	7e 19                	jle    801ae0 <strtol+0xc2>
  801ac7:	8b 45 08             	mov    0x8(%ebp),%eax
  801aca:	8a 00                	mov    (%eax),%al
  801acc:	3c 39                	cmp    $0x39,%al
  801ace:	7f 10                	jg     801ae0 <strtol+0xc2>
			dig = *s - '0';
  801ad0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad3:	8a 00                	mov    (%eax),%al
  801ad5:	0f be c0             	movsbl %al,%eax
  801ad8:	83 e8 30             	sub    $0x30,%eax
  801adb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ade:	eb 42                	jmp    801b22 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801ae0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae3:	8a 00                	mov    (%eax),%al
  801ae5:	3c 60                	cmp    $0x60,%al
  801ae7:	7e 19                	jle    801b02 <strtol+0xe4>
  801ae9:	8b 45 08             	mov    0x8(%ebp),%eax
  801aec:	8a 00                	mov    (%eax),%al
  801aee:	3c 7a                	cmp    $0x7a,%al
  801af0:	7f 10                	jg     801b02 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801af2:	8b 45 08             	mov    0x8(%ebp),%eax
  801af5:	8a 00                	mov    (%eax),%al
  801af7:	0f be c0             	movsbl %al,%eax
  801afa:	83 e8 57             	sub    $0x57,%eax
  801afd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801b00:	eb 20                	jmp    801b22 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801b02:	8b 45 08             	mov    0x8(%ebp),%eax
  801b05:	8a 00                	mov    (%eax),%al
  801b07:	3c 40                	cmp    $0x40,%al
  801b09:	7e 39                	jle    801b44 <strtol+0x126>
  801b0b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b0e:	8a 00                	mov    (%eax),%al
  801b10:	3c 5a                	cmp    $0x5a,%al
  801b12:	7f 30                	jg     801b44 <strtol+0x126>
			dig = *s - 'A' + 10;
  801b14:	8b 45 08             	mov    0x8(%ebp),%eax
  801b17:	8a 00                	mov    (%eax),%al
  801b19:	0f be c0             	movsbl %al,%eax
  801b1c:	83 e8 37             	sub    $0x37,%eax
  801b1f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801b22:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b25:	3b 45 10             	cmp    0x10(%ebp),%eax
  801b28:	7d 19                	jge    801b43 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801b2a:	ff 45 08             	incl   0x8(%ebp)
  801b2d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b30:	0f af 45 10          	imul   0x10(%ebp),%eax
  801b34:	89 c2                	mov    %eax,%edx
  801b36:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801b39:	01 d0                	add    %edx,%eax
  801b3b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801b3e:	e9 7b ff ff ff       	jmp    801abe <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801b43:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801b44:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801b48:	74 08                	je     801b52 <strtol+0x134>
		*endptr = (char *) s;
  801b4a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b4d:	8b 55 08             	mov    0x8(%ebp),%edx
  801b50:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801b52:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801b56:	74 07                	je     801b5f <strtol+0x141>
  801b58:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801b5b:	f7 d8                	neg    %eax
  801b5d:	eb 03                	jmp    801b62 <strtol+0x144>
  801b5f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b62:	c9                   	leave  
  801b63:	c3                   	ret    

00801b64 <ltostr>:

void
ltostr(long value, char *str)
{
  801b64:	55                   	push   %ebp
  801b65:	89 e5                	mov    %esp,%ebp
  801b67:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801b6a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801b71:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801b78:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801b7c:	79 13                	jns    801b91 <ltostr+0x2d>
	{
		neg = 1;
  801b7e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801b85:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b88:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801b8b:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801b8e:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801b91:	8b 45 08             	mov    0x8(%ebp),%eax
  801b94:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801b99:	99                   	cltd   
  801b9a:	f7 f9                	idiv   %ecx
  801b9c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801b9f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801ba2:	8d 50 01             	lea    0x1(%eax),%edx
  801ba5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801ba8:	89 c2                	mov    %eax,%edx
  801baa:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bad:	01 d0                	add    %edx,%eax
  801baf:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801bb2:	83 c2 30             	add    $0x30,%edx
  801bb5:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801bb7:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801bba:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801bbf:	f7 e9                	imul   %ecx
  801bc1:	c1 fa 02             	sar    $0x2,%edx
  801bc4:	89 c8                	mov    %ecx,%eax
  801bc6:	c1 f8 1f             	sar    $0x1f,%eax
  801bc9:	29 c2                	sub    %eax,%edx
  801bcb:	89 d0                	mov    %edx,%eax
  801bcd:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801bd0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801bd4:	75 bb                	jne    801b91 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801bd6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801bdd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801be0:	48                   	dec    %eax
  801be1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801be4:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801be8:	74 3d                	je     801c27 <ltostr+0xc3>
		start = 1 ;
  801bea:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801bf1:	eb 34                	jmp    801c27 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801bf3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801bf6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801bf9:	01 d0                	add    %edx,%eax
  801bfb:	8a 00                	mov    (%eax),%al
  801bfd:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801c00:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801c03:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c06:	01 c2                	add    %eax,%edx
  801c08:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801c0b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c0e:	01 c8                	add    %ecx,%eax
  801c10:	8a 00                	mov    (%eax),%al
  801c12:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801c14:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801c17:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c1a:	01 c2                	add    %eax,%edx
  801c1c:	8a 45 eb             	mov    -0x15(%ebp),%al
  801c1f:	88 02                	mov    %al,(%edx)
		start++ ;
  801c21:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801c24:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801c27:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801c2a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801c2d:	7c c4                	jl     801bf3 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801c2f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801c32:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c35:	01 d0                	add    %edx,%eax
  801c37:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801c3a:	90                   	nop
  801c3b:	c9                   	leave  
  801c3c:	c3                   	ret    

00801c3d <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801c3d:	55                   	push   %ebp
  801c3e:	89 e5                	mov    %esp,%ebp
  801c40:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801c43:	ff 75 08             	pushl  0x8(%ebp)
  801c46:	e8 c4 f9 ff ff       	call   80160f <strlen>
  801c4b:	83 c4 04             	add    $0x4,%esp
  801c4e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801c51:	ff 75 0c             	pushl  0xc(%ebp)
  801c54:	e8 b6 f9 ff ff       	call   80160f <strlen>
  801c59:	83 c4 04             	add    $0x4,%esp
  801c5c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801c5f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801c66:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801c6d:	eb 17                	jmp    801c86 <strcconcat+0x49>
		final[s] = str1[s] ;
  801c6f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801c72:	8b 45 10             	mov    0x10(%ebp),%eax
  801c75:	01 c2                	add    %eax,%edx
  801c77:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801c7a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c7d:	01 c8                	add    %ecx,%eax
  801c7f:	8a 00                	mov    (%eax),%al
  801c81:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801c83:	ff 45 fc             	incl   -0x4(%ebp)
  801c86:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c89:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801c8c:	7c e1                	jl     801c6f <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801c8e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801c95:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801c9c:	eb 1f                	jmp    801cbd <strcconcat+0x80>
		final[s++] = str2[i] ;
  801c9e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801ca1:	8d 50 01             	lea    0x1(%eax),%edx
  801ca4:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801ca7:	89 c2                	mov    %eax,%edx
  801ca9:	8b 45 10             	mov    0x10(%ebp),%eax
  801cac:	01 c2                	add    %eax,%edx
  801cae:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801cb1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cb4:	01 c8                	add    %ecx,%eax
  801cb6:	8a 00                	mov    (%eax),%al
  801cb8:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801cba:	ff 45 f8             	incl   -0x8(%ebp)
  801cbd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801cc0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801cc3:	7c d9                	jl     801c9e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801cc5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801cc8:	8b 45 10             	mov    0x10(%ebp),%eax
  801ccb:	01 d0                	add    %edx,%eax
  801ccd:	c6 00 00             	movb   $0x0,(%eax)
}
  801cd0:	90                   	nop
  801cd1:	c9                   	leave  
  801cd2:	c3                   	ret    

00801cd3 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801cd3:	55                   	push   %ebp
  801cd4:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801cd6:	8b 45 14             	mov    0x14(%ebp),%eax
  801cd9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801cdf:	8b 45 14             	mov    0x14(%ebp),%eax
  801ce2:	8b 00                	mov    (%eax),%eax
  801ce4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ceb:	8b 45 10             	mov    0x10(%ebp),%eax
  801cee:	01 d0                	add    %edx,%eax
  801cf0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801cf6:	eb 0c                	jmp    801d04 <strsplit+0x31>
			*string++ = 0;
  801cf8:	8b 45 08             	mov    0x8(%ebp),%eax
  801cfb:	8d 50 01             	lea    0x1(%eax),%edx
  801cfe:	89 55 08             	mov    %edx,0x8(%ebp)
  801d01:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801d04:	8b 45 08             	mov    0x8(%ebp),%eax
  801d07:	8a 00                	mov    (%eax),%al
  801d09:	84 c0                	test   %al,%al
  801d0b:	74 18                	je     801d25 <strsplit+0x52>
  801d0d:	8b 45 08             	mov    0x8(%ebp),%eax
  801d10:	8a 00                	mov    (%eax),%al
  801d12:	0f be c0             	movsbl %al,%eax
  801d15:	50                   	push   %eax
  801d16:	ff 75 0c             	pushl  0xc(%ebp)
  801d19:	e8 83 fa ff ff       	call   8017a1 <strchr>
  801d1e:	83 c4 08             	add    $0x8,%esp
  801d21:	85 c0                	test   %eax,%eax
  801d23:	75 d3                	jne    801cf8 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801d25:	8b 45 08             	mov    0x8(%ebp),%eax
  801d28:	8a 00                	mov    (%eax),%al
  801d2a:	84 c0                	test   %al,%al
  801d2c:	74 5a                	je     801d88 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801d2e:	8b 45 14             	mov    0x14(%ebp),%eax
  801d31:	8b 00                	mov    (%eax),%eax
  801d33:	83 f8 0f             	cmp    $0xf,%eax
  801d36:	75 07                	jne    801d3f <strsplit+0x6c>
		{
			return 0;
  801d38:	b8 00 00 00 00       	mov    $0x0,%eax
  801d3d:	eb 66                	jmp    801da5 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801d3f:	8b 45 14             	mov    0x14(%ebp),%eax
  801d42:	8b 00                	mov    (%eax),%eax
  801d44:	8d 48 01             	lea    0x1(%eax),%ecx
  801d47:	8b 55 14             	mov    0x14(%ebp),%edx
  801d4a:	89 0a                	mov    %ecx,(%edx)
  801d4c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d53:	8b 45 10             	mov    0x10(%ebp),%eax
  801d56:	01 c2                	add    %eax,%edx
  801d58:	8b 45 08             	mov    0x8(%ebp),%eax
  801d5b:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d5d:	eb 03                	jmp    801d62 <strsplit+0x8f>
			string++;
  801d5f:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801d62:	8b 45 08             	mov    0x8(%ebp),%eax
  801d65:	8a 00                	mov    (%eax),%al
  801d67:	84 c0                	test   %al,%al
  801d69:	74 8b                	je     801cf6 <strsplit+0x23>
  801d6b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d6e:	8a 00                	mov    (%eax),%al
  801d70:	0f be c0             	movsbl %al,%eax
  801d73:	50                   	push   %eax
  801d74:	ff 75 0c             	pushl  0xc(%ebp)
  801d77:	e8 25 fa ff ff       	call   8017a1 <strchr>
  801d7c:	83 c4 08             	add    $0x8,%esp
  801d7f:	85 c0                	test   %eax,%eax
  801d81:	74 dc                	je     801d5f <strsplit+0x8c>
			string++;
	}
  801d83:	e9 6e ff ff ff       	jmp    801cf6 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801d88:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801d89:	8b 45 14             	mov    0x14(%ebp),%eax
  801d8c:	8b 00                	mov    (%eax),%eax
  801d8e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801d95:	8b 45 10             	mov    0x10(%ebp),%eax
  801d98:	01 d0                	add    %edx,%eax
  801d9a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801da0:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801da5:	c9                   	leave  
  801da6:	c3                   	ret    

00801da7 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801da7:	55                   	push   %ebp
  801da8:	89 e5                	mov    %esp,%ebp
  801daa:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801dad:	8b 45 08             	mov    0x8(%ebp),%eax
  801db0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801db3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801dba:	eb 4a                	jmp    801e06 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801dbc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801dbf:	8b 45 08             	mov    0x8(%ebp),%eax
  801dc2:	01 c2                	add    %eax,%edx
  801dc4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801dc7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dca:	01 c8                	add    %ecx,%eax
  801dcc:	8a 00                	mov    (%eax),%al
  801dce:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801dd0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801dd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801dd6:	01 d0                	add    %edx,%eax
  801dd8:	8a 00                	mov    (%eax),%al
  801dda:	3c 40                	cmp    $0x40,%al
  801ddc:	7e 25                	jle    801e03 <str2lower+0x5c>
  801dde:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801de1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801de4:	01 d0                	add    %edx,%eax
  801de6:	8a 00                	mov    (%eax),%al
  801de8:	3c 5a                	cmp    $0x5a,%al
  801dea:	7f 17                	jg     801e03 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801dec:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801def:	8b 45 08             	mov    0x8(%ebp),%eax
  801df2:	01 d0                	add    %edx,%eax
  801df4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801df7:	8b 55 08             	mov    0x8(%ebp),%edx
  801dfa:	01 ca                	add    %ecx,%edx
  801dfc:	8a 12                	mov    (%edx),%dl
  801dfe:	83 c2 20             	add    $0x20,%edx
  801e01:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801e03:	ff 45 fc             	incl   -0x4(%ebp)
  801e06:	ff 75 0c             	pushl  0xc(%ebp)
  801e09:	e8 01 f8 ff ff       	call   80160f <strlen>
  801e0e:	83 c4 04             	add    $0x4,%esp
  801e11:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801e14:	7f a6                	jg     801dbc <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801e16:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801e19:	c9                   	leave  
  801e1a:	c3                   	ret    

00801e1b <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801e1b:	55                   	push   %ebp
  801e1c:	89 e5                	mov    %esp,%ebp
  801e1e:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801e21:	a1 10 50 80 00       	mov    0x805010,%eax
  801e26:	85 c0                	test   %eax,%eax
  801e28:	74 2d                	je     801e57 <uheap_init+0x3c>
	{
		buddy_init();
  801e2a:	e8 e9 0d 00 00       	call   802c18 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801e2f:	e8 93 0c 00 00       	call   802ac7 <sys_get_uheap_strategy>
  801e34:	a3 48 50 80 00       	mov    %eax,0x805048
		uheapPageAllocStart = USER_HEAP_START;
  801e39:	c7 05 20 51 80 00 00 	movl   $0x80000000,0x805120
  801e40:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801e43:	c7 05 4c 50 80 00 00 	movl   $0x80000000,0x80504c
  801e4a:	00 00 80 
		__firstTimeFlag = 0;
  801e4d:	c7 05 10 50 80 00 00 	movl   $0x0,0x805010
  801e54:	00 00 00 
	}
}
  801e57:	90                   	nop
  801e58:	c9                   	leave  
  801e59:	c3                   	ret    

00801e5a <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801e5a:	55                   	push   %ebp
  801e5b:	89 e5                	mov    %esp,%ebp
  801e5d:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801e60:	8b 45 08             	mov    0x8(%ebp),%eax
  801e63:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801e66:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801e69:	05 00 00 00 80       	add    $0x80000000,%eax
  801e6e:	c1 e8 0c             	shr    $0xc,%eax
  801e71:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801e74:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801e77:	c9                   	leave  
  801e78:	c3                   	ret    

00801e79 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801e79:	55                   	push   %ebp
  801e7a:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801e7c:	8b 45 08             	mov    0x8(%ebp),%eax
  801e7f:	05 00 00 08 00       	add    $0x80000,%eax
  801e84:	c1 e0 0c             	shl    $0xc,%eax
}
  801e87:	5d                   	pop    %ebp
  801e88:	c3                   	ret    

00801e89 <uremgap>:

void uremgap(uint32 curgap)
{
  801e89:	55                   	push   %ebp
  801e8a:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801e8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801e8f:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801e96:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801e9b:	74 1d                	je     801eba <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801e9d:	8b 45 08             	mov    0x8(%ebp),%eax
  801ea0:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801ea7:	8b 55 08             	mov    0x8(%ebp),%edx
  801eaa:	8b 14 95 a0 51 98 00 	mov    0x9851a0(,%edx,4),%edx
  801eb1:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
  801eb8:	eb 0f                	jmp    801ec9 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801eba:	8b 45 08             	mov    0x8(%ebp),%eax
  801ebd:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801ec4:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801ec9:	8b 45 08             	mov    0x8(%ebp),%eax
  801ecc:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801ed3:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801ed8:	74 1d                	je     801ef7 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801eda:	8b 45 08             	mov    0x8(%ebp),%eax
  801edd:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801ee4:	8b 55 08             	mov    0x8(%ebp),%edx
  801ee7:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801eee:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801ef5:	eb 0f                	jmp    801f06 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801ef7:	8b 45 08             	mov    0x8(%ebp),%eax
  801efa:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f01:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801f06:	8b 45 08             	mov    0x8(%ebp),%eax
  801f09:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801f10:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801f14:	8b 45 08             	mov    0x8(%ebp),%eax
  801f17:	c7 04 85 a0 51 98 00 	movl   $0xa0000000,0x9851a0(,%eax,4)
  801f1e:	00 00 00 a0 
}
  801f22:	90                   	nop
  801f23:	5d                   	pop    %ebp
  801f24:	c3                   	ret    

00801f25 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801f25:	55                   	push   %ebp
  801f26:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801f28:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f2b:	8b 55 08             	mov    0x8(%ebp),%edx
  801f2e:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)

    if (idxafter == UMAXXING)
  801f35:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801f3c:	75 1a                	jne    801f58 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801f3e:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801f44:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f47:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        UFirstGap = curgap;
  801f4e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f51:	a3 08 50 80 00       	mov    %eax,0x805008
  801f56:	eb 21                	jmp    801f79 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801f58:	8b 45 08             	mov    0x8(%ebp),%eax
  801f5b:	8b 14 85 80 51 90 00 	mov    0x905180(,%eax,4),%edx
  801f62:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f65:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        unext[idxafter] = curgap;
  801f6c:	8b 45 08             	mov    0x8(%ebp),%eax
  801f6f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f72:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801f79:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f7c:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f83:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801f88:	74 16                	je     801fa0 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801f8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801f8d:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801f94:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f97:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801f9e:	eb 08                	jmp    801fa8 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801fa0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801fa3:	a3 0c 50 80 00       	mov    %eax,0x80500c
}
  801fa8:	90                   	nop
  801fa9:	5d                   	pop    %ebp
  801faa:	c3                   	ret    

00801fab <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801fab:	55                   	push   %ebp
  801fac:	89 e5                	mov    %esp,%ebp
  801fae:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801fb1:	83 ec 0c             	sub    $0xc,%esp
  801fb4:	68 00 10 00 00       	push   $0x1000
  801fb9:	e8 7b 00 00 00       	call   802039 <malloc>
  801fbe:	83 c4 10             	add    $0x10,%esp
  801fc1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801fc4:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801fc8:	75 07                	jne    801fd1 <create_buddy_space+0x26>
  801fca:	b8 00 00 00 00       	mov    $0x0,%eax
  801fcf:	eb 22                	jmp    801ff3 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801fd1:	83 ec 0c             	sub    $0xc,%esp
  801fd4:	ff 75 f4             	pushl  -0xc(%ebp)
  801fd7:	e8 7e fe ff ff       	call   801e5a <ugetindex>
  801fdc:	83 c4 10             	add    $0x10,%esp
  801fdf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801fe2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801fe5:	c7 04 85 c0 51 a0 00 	movl   $0x1,0xa051c0(,%eax,4)
  801fec:	01 00 00 00 
	return va;
  801ff0:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801ff3:	c9                   	leave  
  801ff4:	c3                   	ret    

00801ff5 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801ff5:	55                   	push   %ebp
  801ff6:	89 e5                	mov    %esp,%ebp
  801ff8:	83 ec 18             	sub    $0x18,%esp
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  801ffb:	8b 45 08             	mov    0x8(%ebp),%eax
  801ffe:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802001:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802004:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  802009:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  80200c:	ff 75 08             	pushl  0x8(%ebp)
  80200f:	e8 46 fe ff ff       	call   801e5a <ugetindex>
  802014:	83 c4 04             	add    $0x4,%esp
  802017:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  80201a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80201d:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  802024:	00 00 00 00 
	free(va);
  802028:	83 ec 0c             	sub    $0xc,%esp
  80202b:	ff 75 08             	pushl  0x8(%ebp)
  80202e:	e8 50 02 00 00       	call   802283 <free>
  802033:	83 c4 10             	add    $0x10,%esp
}
  802036:	90                   	nop
  802037:	c9                   	leave  
  802038:	c3                   	ret    

00802039 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  802039:	55                   	push   %ebp
  80203a:	89 e5                	mov    %esp,%ebp
  80203c:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80203f:	e8 d7 fd ff ff       	call   801e1b <uheap_init>
	if (size == 0) return NULL ;
  802044:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802048:	75 0a                	jne    802054 <malloc+0x1b>
  80204a:	b8 00 00 00 00       	mov    $0x0,%eax
  80204f:	e9 2d 02 00 00       	jmp    802281 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  802054:	8b 45 08             	mov    0x8(%ebp),%eax
  802057:	83 c0 0a             	add    $0xa,%eax
  80205a:	3d 00 08 00 00       	cmp    $0x800,%eax
  80205f:	77 13                	ja     802074 <malloc+0x3b>
  802061:	83 ec 0c             	sub    $0xc,%esp
  802064:	ff 75 08             	pushl  0x8(%ebp)
  802067:	e8 66 0c 00 00       	call   802cd2 <alloc_block>
  80206c:	83 c4 10             	add    $0x10,%esp
  80206f:	e9 0d 02 00 00       	jmp    802281 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  802074:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  80207b:	8b 55 08             	mov    0x8(%ebp),%edx
  80207e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802081:	01 d0                	add    %edx,%eax
  802083:	48                   	dec    %eax
  802084:	89 45 e8             	mov    %eax,-0x18(%ebp)
  802087:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80208a:	ba 00 00 00 00       	mov    $0x0,%edx
  80208f:	f7 75 ec             	divl   -0x14(%ebp)
  802092:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802095:	29 d0                	sub    %edx,%eax
  802097:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  80209a:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  8020a1:	76 0a                	jbe    8020ad <malloc+0x74>
  8020a3:	b8 00 00 00 00       	mov    $0x0,%eax
  8020a8:	e9 d4 01 00 00       	jmp    802281 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  8020ad:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8020b4:	a1 08 50 80 00       	mov    0x805008,%eax
  8020b9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8020bc:	eb 4b                	jmp    802109 <malloc+0xd0>
	{
		if(usz[cur] == size){
  8020be:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020c1:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020c8:	3b 45 08             	cmp    0x8(%ebp),%eax
  8020cb:	75 08                	jne    8020d5 <malloc+0x9c>
			mx = cur;
  8020cd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020d0:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  8020d3:	eb 3d                	jmp    802112 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  8020d5:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8020dc:	74 18                	je     8020f6 <malloc+0xbd>
  8020de:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8020e1:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  8020e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020eb:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020f2:	39 c2                	cmp    %eax,%edx
  8020f4:	73 06                	jae    8020fc <malloc+0xc3>
  8020f6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020f9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  8020fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8020ff:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802106:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802109:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802110:	75 ac                	jne    8020be <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  802112:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  802119:	0f 84 a3 00 00 00    	je     8021c2 <malloc+0x189>
  80211f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802122:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802129:	3b 45 08             	cmp    0x8(%ebp),%eax
  80212c:	0f 86 90 00 00 00    	jbe    8021c2 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  802132:	83 ec 0c             	sub    $0xc,%esp
  802135:	ff 75 f0             	pushl  -0x10(%ebp)
  802138:	e8 3c fd ff ff       	call   801e79 <ugetaddr>
  80213d:	83 c4 10             	add    $0x10,%esp
  802140:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  802143:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802146:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80214d:	2b 45 08             	sub    0x8(%ebp),%eax
  802150:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  802153:	8b 45 08             	mov    0x8(%ebp),%eax
  802156:	c1 e8 0c             	shr    $0xc,%eax
  802159:	89 c2                	mov    %eax,%edx
  80215b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80215e:	01 d0                	add    %edx,%eax
  802160:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  802163:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802166:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  80216d:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  802170:	83 ec 0c             	sub    $0xc,%esp
  802173:	ff 75 f0             	pushl  -0x10(%ebp)
  802176:	e8 0e fd ff ff       	call   801e89 <uremgap>
  80217b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  80217e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802181:	8b 55 08             	mov    0x8(%ebp),%edx
  802184:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  80218b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80218e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  802191:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  802198:	83 ec 08             	sub    $0x8,%esp
  80219b:	ff 75 dc             	pushl  -0x24(%ebp)
  80219e:	ff 75 d8             	pushl  -0x28(%ebp)
  8021a1:	e8 7f fd ff ff       	call   801f25 <uaddgap>
  8021a6:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  8021a9:	83 ec 08             	sub    $0x8,%esp
  8021ac:	ff 75 08             	pushl  0x8(%ebp)
  8021af:	ff 75 e4             	pushl  -0x1c(%ebp)
  8021b2:	e8 45 0a 00 00       	call   802bfc <sys_allocate_user_mem>
  8021b7:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  8021ba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8021bd:	e9 bf 00 00 00       	jmp    802281 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  8021c2:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  8021c9:	74 51                	je     80221c <malloc+0x1e3>
  8021cb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021ce:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8021d5:	3b 45 08             	cmp    0x8(%ebp),%eax
  8021d8:	75 42                	jne    80221c <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  8021da:	83 ec 0c             	sub    $0xc,%esp
  8021dd:	ff 75 f0             	pushl  -0x10(%ebp)
  8021e0:	e8 94 fc ff ff       	call   801e79 <ugetaddr>
  8021e5:	83 c4 10             	add    $0x10,%esp
  8021e8:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  8021eb:	83 ec 0c             	sub    $0xc,%esp
  8021ee:	ff 75 f0             	pushl  -0x10(%ebp)
  8021f1:	e8 93 fc ff ff       	call   801e89 <uremgap>
  8021f6:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  8021f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021fc:	8b 55 08             	mov    0x8(%ebp),%edx
  8021ff:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  802206:	83 ec 08             	sub    $0x8,%esp
  802209:	ff 75 08             	pushl  0x8(%ebp)
  80220c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80220f:	e8 e8 09 00 00       	call   802bfc <sys_allocate_user_mem>
  802214:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802217:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80221a:	eb 65                	jmp    802281 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  80221c:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802221:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  802226:	29 c2                	sub    %eax,%edx
  802228:	89 d0                	mov    %edx,%eax
  80222a:	3b 45 08             	cmp    0x8(%ebp),%eax
  80222d:	73 07                	jae    802236 <malloc+0x1fd>
  80222f:	b8 00 00 00 00       	mov    $0x0,%eax
  802234:	eb 4b                	jmp    802281 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  802236:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80223b:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  80223e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802241:	83 ec 0c             	sub    $0xc,%esp
  802244:	50                   	push   %eax
  802245:	e8 10 fc ff ff       	call   801e5a <ugetindex>
  80224a:	83 c4 10             	add    $0x10,%esp
  80224d:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  802250:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802253:	8b 55 08             	mov    0x8(%ebp),%edx
  802256:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  80225d:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  802263:	8b 45 08             	mov    0x8(%ebp),%eax
  802266:	01 d0                	add    %edx,%eax
  802268:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  80226d:	83 ec 08             	sub    $0x8,%esp
  802270:	ff 75 08             	pushl  0x8(%ebp)
  802273:	ff 75 d0             	pushl  -0x30(%ebp)
  802276:	e8 81 09 00 00       	call   802bfc <sys_allocate_user_mem>
  80227b:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  80227e:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  802281:	c9                   	leave  
  802282:	c3                   	ret    

00802283 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  802283:	55                   	push   %ebp
  802284:	89 e5                	mov    %esp,%ebp
  802286:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  802289:	8b 45 08             	mov    0x8(%ebp),%eax
  80228c:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80228f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802292:	85 c0                	test   %eax,%eax
  802294:	0f 89 fd 01 00 00    	jns    802497 <free+0x214>
  80229a:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80229f:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  8022a2:	0f 83 ef 01 00 00    	jae    802497 <free+0x214>
  8022a8:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8022ac:	0f 84 e5 01 00 00    	je     802497 <free+0x214>
	uint32 index = ugetindex((void*)va);
  8022b2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022b5:	50                   	push   %eax
  8022b6:	e8 9f fb ff ff       	call   801e5a <ugetindex>
  8022bb:	83 c4 04             	add    $0x4,%esp
  8022be:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  8022c1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022c4:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  8022cb:	85 c0                	test   %eax,%eax
  8022cd:	74 13                	je     8022e2 <free+0x5f>
		free_block(virtual_address);
  8022cf:	83 ec 0c             	sub    $0xc,%esp
  8022d2:	ff 75 08             	pushl  0x8(%ebp)
  8022d5:	e8 ae 0e 00 00       	call   803188 <free_block>
  8022da:	83 c4 10             	add    $0x10,%esp
		return;
  8022dd:	e9 b9 01 00 00       	jmp    80249b <free+0x218>
	}
	uint32 size = usz[index];
  8022e2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022e5:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8022ec:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  8022ef:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022f2:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  8022f5:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  8022fc:	a1 08 50 80 00       	mov    0x805008,%eax
  802301:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802304:	eb 1b                	jmp    802321 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802306:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802309:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80230c:	73 1e                	jae    80232c <free+0xa9>
  80230e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802311:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802314:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802317:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80231e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802321:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802328:	75 dc                	jne    802306 <free+0x83>
  80232a:	eb 01                	jmp    80232d <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80232c:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80232d:	83 ec 08             	sub    $0x8,%esp
  802330:	ff 75 e0             	pushl  -0x20(%ebp)
  802333:	ff 75 f0             	pushl  -0x10(%ebp)
  802336:	e8 ea fb ff ff       	call   801f25 <uaddgap>
  80233b:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80233e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802341:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802348:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80234b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80234e:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  802355:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802358:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80235f:	74 55                	je     8023b6 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802361:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802364:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80236b:	c1 e8 0c             	shr    $0xc,%eax
  80236e:	89 c2                	mov    %eax,%edx
  802370:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802373:	01 d0                	add    %edx,%eax
  802375:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802378:	75 3c                	jne    8023b6 <free+0x133>
			usz[cur] += usz[nxt];
  80237a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80237d:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802384:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802387:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80238e:	01 c2                	add    %eax,%edx
  802390:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802393:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  80239a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80239d:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8023a4:	00 00 00 00 
			uremgap(nxt);
  8023a8:	83 ec 0c             	sub    $0xc,%esp
  8023ab:	ff 75 dc             	pushl  -0x24(%ebp)
  8023ae:	e8 d6 fa ff ff       	call   801e89 <uremgap>
  8023b3:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8023b6:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8023bd:	74 5b                	je     80241a <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8023bf:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023c2:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8023c9:	c1 e8 0c             	shr    $0xc,%eax
  8023cc:	89 c2                	mov    %eax,%edx
  8023ce:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023d1:	01 d0                	add    %edx,%eax
  8023d3:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8023d6:	75 42                	jne    80241a <free+0x197>
			usz[prv] += usz[cur];
  8023d8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023db:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  8023e2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023e5:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8023ec:	01 c2                	add    %eax,%edx
  8023ee:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8023f1:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  8023f8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8023fb:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802402:	00 00 00 00 
			uremgap(cur);
  802406:	83 ec 0c             	sub    $0xc,%esp
  802409:	ff 75 e0             	pushl  -0x20(%ebp)
  80240c:	e8 78 fa ff ff       	call   801e89 <uremgap>
  802411:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802414:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802417:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80241a:	83 ec 08             	sub    $0x8,%esp
  80241d:	ff 75 e4             	pushl  -0x1c(%ebp)
  802420:	ff 75 ec             	pushl  -0x14(%ebp)
  802423:	e8 b8 07 00 00       	call   802be0 <sys_free_user_mem>
  802428:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80242b:	eb 5c                	jmp    802489 <free+0x206>
		uint32 tmp = ULastGap;
  80242d:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802432:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802435:	83 ec 0c             	sub    $0xc,%esp
  802438:	ff 75 d4             	pushl  -0x2c(%ebp)
  80243b:	e8 39 fa ff ff       	call   801e79 <ugetaddr>
  802440:	83 c4 10             	add    $0x10,%esp
  802443:	89 c2                	mov    %eax,%edx
  802445:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802448:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80244f:	01 c2                	add    %eax,%edx
  802451:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802456:	39 c2                	cmp    %eax,%edx
  802458:	75 40                	jne    80249a <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  80245a:	83 ec 0c             	sub    $0xc,%esp
  80245d:	ff 75 d4             	pushl  -0x2c(%ebp)
  802460:	e8 14 fa ff ff       	call   801e79 <ugetaddr>
  802465:	83 c4 10             	add    $0x10,%esp
  802468:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  80246d:	83 ec 0c             	sub    $0xc,%esp
  802470:	ff 75 d4             	pushl  -0x2c(%ebp)
  802473:	e8 11 fa ff ff       	call   801e89 <uremgap>
  802478:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  80247b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80247e:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802485:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802489:	a1 0c 50 80 00       	mov    0x80500c,%eax
  80248e:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  802493:	75 98                	jne    80242d <free+0x1aa>
  802495:	eb 04                	jmp    80249b <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802497:	90                   	nop
  802498:	eb 01                	jmp    80249b <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80249a:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  80249b:	c9                   	leave  
  80249c:	c3                   	ret    

0080249d <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  80249d:	55                   	push   %ebp
  80249e:	89 e5                	mov    %esp,%ebp
  8024a0:	83 ec 38             	sub    $0x38,%esp
  8024a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8024a6:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8024a9:	e8 6d f9 ff ff       	call   801e1b <uheap_init>
	if (size == 0) return NULL ;
  8024ae:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8024b2:	75 0a                	jne    8024be <smalloc+0x21>
  8024b4:	b8 00 00 00 00       	mov    $0x0,%eax
  8024b9:	e9 93 00 00 00       	jmp    802551 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8024be:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8024c5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8024cb:	01 d0                	add    %edx,%eax
  8024cd:	48                   	dec    %eax
  8024ce:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8024d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024d4:	ba 00 00 00 00       	mov    $0x0,%edx
  8024d9:	f7 75 f4             	divl   -0xc(%ebp)
  8024dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8024df:	29 d0                	sub    %edx,%eax
  8024e1:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8024e4:	83 ec 0c             	sub    $0xc,%esp
  8024e7:	ff 75 ec             	pushl  -0x14(%ebp)
  8024ea:	e8 4a fb ff ff       	call   802039 <malloc>
  8024ef:	83 c4 10             	add    $0x10,%esp
  8024f2:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8024f5:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8024f9:	75 07                	jne    802502 <smalloc+0x65>
  8024fb:	b8 00 00 00 00       	mov    $0x0,%eax
  802500:	eb 4f                	jmp    802551 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802502:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802506:	ff 75 e8             	pushl  -0x18(%ebp)
  802509:	50                   	push   %eax
  80250a:	ff 75 0c             	pushl  0xc(%ebp)
  80250d:	ff 75 08             	pushl  0x8(%ebp)
  802510:	e8 87 03 00 00       	call   80289c <sys_create_shared_object>
  802515:	83 c4 10             	add    $0x10,%esp
  802518:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  80251b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80251f:	7f 15                	jg     802536 <smalloc+0x99>
		free(va);
  802521:	83 ec 0c             	sub    $0xc,%esp
  802524:	ff 75 e8             	pushl  -0x18(%ebp)
  802527:	e8 57 fd ff ff       	call   802283 <free>
  80252c:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80252f:	b8 00 00 00 00       	mov    $0x0,%eax
  802534:	eb 1b                	jmp    802551 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  802536:	83 ec 0c             	sub    $0xc,%esp
  802539:	ff 75 e8             	pushl  -0x18(%ebp)
  80253c:	e8 19 f9 ff ff       	call   801e5a <ugetindex>
  802541:	83 c4 10             	add    $0x10,%esp
  802544:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802547:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  80254e:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802551:	c9                   	leave  
  802552:	c3                   	ret    

00802553 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802553:	55                   	push   %ebp
  802554:	89 e5                	mov    %esp,%ebp
  802556:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802559:	e8 bd f8 ff ff       	call   801e1b <uheap_init>
	//==============================================================
	int size = 0;
  80255e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802565:	8b 45 08             	mov    0x8(%ebp),%eax
  802568:	83 ec 04             	sub    $0x4,%esp
  80256b:	8d 55 e0             	lea    -0x20(%ebp),%edx
  80256e:	52                   	push   %edx
  80256f:	ff 75 0c             	pushl  0xc(%ebp)
  802572:	50                   	push   %eax
  802573:	e8 4e 03 00 00       	call   8028c6 <sys_get_share_info>
  802578:	83 c4 10             	add    $0x10,%esp
  80257b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  80257e:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  802582:	7f 0a                	jg     80258e <sget+0x3b>
  802584:	b8 00 00 00 00       	mov    $0x0,%eax
  802589:	e9 91 00 00 00       	jmp    80261f <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  80258e:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  802595:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802598:	89 c2                	mov    %eax,%edx
  80259a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80259d:	01 d0                	add    %edx,%eax
  80259f:	48                   	dec    %eax
  8025a0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8025a3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025a6:	ba 00 00 00 00       	mov    $0x0,%edx
  8025ab:	f7 75 f0             	divl   -0x10(%ebp)
  8025ae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8025b1:	29 d0                	sub    %edx,%eax
  8025b3:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8025b6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8025b9:	83 ec 0c             	sub    $0xc,%esp
  8025bc:	50                   	push   %eax
  8025bd:	e8 77 fa ff ff       	call   802039 <malloc>
  8025c2:	83 c4 10             	add    $0x10,%esp
  8025c5:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8025c8:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8025cc:	75 07                	jne    8025d5 <sget+0x82>
  8025ce:	b8 00 00 00 00       	mov    $0x0,%eax
  8025d3:	eb 4a                	jmp    80261f <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  8025d5:	83 ec 08             	sub    $0x8,%esp
  8025d8:	ff 75 e8             	pushl  -0x18(%ebp)
  8025db:	ff 75 f4             	pushl  -0xc(%ebp)
  8025de:	e8 01 03 00 00       	call   8028e4 <sys_get_shared_object>
  8025e3:	83 c4 10             	add    $0x10,%esp
  8025e6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  8025e9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8025ed:	74 15                	je     802604 <sget+0xb1>
		free(va);
  8025ef:	83 ec 0c             	sub    $0xc,%esp
  8025f2:	ff 75 e8             	pushl  -0x18(%ebp)
  8025f5:	e8 89 fc ff ff       	call   802283 <free>
  8025fa:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8025fd:	b8 00 00 00 00       	mov    $0x0,%eax
  802602:	eb 1b                	jmp    80261f <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  802604:	83 ec 0c             	sub    $0xc,%esp
  802607:	ff 75 e8             	pushl  -0x18(%ebp)
  80260a:	e8 4b f8 ff ff       	call   801e5a <ugetindex>
  80260f:	83 c4 10             	add    $0x10,%esp
  802612:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802615:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  80261c:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80261f:	c9                   	leave  
  802620:	c3                   	ret    

00802621 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802621:	55                   	push   %ebp
  802622:	89 e5                	mov    %esp,%ebp
  802624:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  802627:	8b 45 08             	mov    0x8(%ebp),%eax
  80262a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80262d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802630:	85 c0                	test   %eax,%eax
  802632:	79 6b                	jns    80269f <sfree+0x7e>
  802634:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802639:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  80263c:	73 61                	jae    80269f <sfree+0x7e>
  80263e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802641:	25 ff 0f 00 00       	and    $0xfff,%eax
  802646:	85 c0                	test   %eax,%eax
  802648:	75 55                	jne    80269f <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  80264a:	ff 75 08             	pushl  0x8(%ebp)
  80264d:	e8 08 f8 ff ff       	call   801e5a <ugetindex>
  802652:	83 c4 04             	add    $0x4,%esp
  802655:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  802658:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80265b:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802662:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  802665:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802669:	74 37                	je     8026a2 <sfree+0x81>
  80266b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80266e:	83 ec 08             	sub    $0x8,%esp
  802671:	ff 75 08             	pushl  0x8(%ebp)
  802674:	50                   	push   %eax
  802675:	e8 87 02 00 00       	call   802901 <sys_delete_shared_object>
  80267a:	83 c4 10             	add    $0x10,%esp
  80267d:	85 c0                	test   %eax,%eax
  80267f:	75 21                	jne    8026a2 <sfree+0x81>
	Shared_ID[i]=0;
  802681:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802684:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  80268b:	00 00 00 00 
	free(virtual_address);
  80268f:	83 ec 0c             	sub    $0xc,%esp
  802692:	ff 75 08             	pushl  0x8(%ebp)
  802695:	e8 e9 fb ff ff       	call   802283 <free>
  80269a:	83 c4 10             	add    $0x10,%esp
  80269d:	eb 04                	jmp    8026a3 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80269f:	90                   	nop
  8026a0:	eb 01                	jmp    8026a3 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8026a2:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  8026a3:	c9                   	leave  
  8026a4:	c3                   	ret    

008026a5 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8026a5:	55                   	push   %ebp
  8026a6:	89 e5                	mov    %esp,%ebp
  8026a8:	57                   	push   %edi
  8026a9:	56                   	push   %esi
  8026aa:	53                   	push   %ebx
  8026ab:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8026ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8026b1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026b4:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8026b7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8026ba:	8b 7d 18             	mov    0x18(%ebp),%edi
  8026bd:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8026c0:	cd 30                	int    $0x30
  8026c2:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8026c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8026c8:	83 c4 10             	add    $0x10,%esp
  8026cb:	5b                   	pop    %ebx
  8026cc:	5e                   	pop    %esi
  8026cd:	5f                   	pop    %edi
  8026ce:	5d                   	pop    %ebp
  8026cf:	c3                   	ret    

008026d0 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8026d0:	55                   	push   %ebp
  8026d1:	89 e5                	mov    %esp,%ebp
  8026d3:	83 ec 04             	sub    $0x4,%esp
  8026d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8026d9:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8026dc:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8026df:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8026e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e6:	6a 00                	push   $0x0
  8026e8:	51                   	push   %ecx
  8026e9:	52                   	push   %edx
  8026ea:	ff 75 0c             	pushl  0xc(%ebp)
  8026ed:	50                   	push   %eax
  8026ee:	6a 00                	push   $0x0
  8026f0:	e8 b0 ff ff ff       	call   8026a5 <syscall>
  8026f5:	83 c4 18             	add    $0x18,%esp
}
  8026f8:	90                   	nop
  8026f9:	c9                   	leave  
  8026fa:	c3                   	ret    

008026fb <sys_cgetc>:

int
sys_cgetc(void)
{
  8026fb:	55                   	push   %ebp
  8026fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8026fe:	6a 00                	push   $0x0
  802700:	6a 00                	push   $0x0
  802702:	6a 00                	push   $0x0
  802704:	6a 00                	push   $0x0
  802706:	6a 00                	push   $0x0
  802708:	6a 02                	push   $0x2
  80270a:	e8 96 ff ff ff       	call   8026a5 <syscall>
  80270f:	83 c4 18             	add    $0x18,%esp
}
  802712:	c9                   	leave  
  802713:	c3                   	ret    

00802714 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802714:	55                   	push   %ebp
  802715:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802717:	6a 00                	push   $0x0
  802719:	6a 00                	push   $0x0
  80271b:	6a 00                	push   $0x0
  80271d:	6a 00                	push   $0x0
  80271f:	6a 00                	push   $0x0
  802721:	6a 03                	push   $0x3
  802723:	e8 7d ff ff ff       	call   8026a5 <syscall>
  802728:	83 c4 18             	add    $0x18,%esp
}
  80272b:	90                   	nop
  80272c:	c9                   	leave  
  80272d:	c3                   	ret    

0080272e <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80272e:	55                   	push   %ebp
  80272f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802731:	6a 00                	push   $0x0
  802733:	6a 00                	push   $0x0
  802735:	6a 00                	push   $0x0
  802737:	6a 00                	push   $0x0
  802739:	6a 00                	push   $0x0
  80273b:	6a 04                	push   $0x4
  80273d:	e8 63 ff ff ff       	call   8026a5 <syscall>
  802742:	83 c4 18             	add    $0x18,%esp
}
  802745:	90                   	nop
  802746:	c9                   	leave  
  802747:	c3                   	ret    

00802748 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802748:	55                   	push   %ebp
  802749:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80274b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80274e:	8b 45 08             	mov    0x8(%ebp),%eax
  802751:	6a 00                	push   $0x0
  802753:	6a 00                	push   $0x0
  802755:	6a 00                	push   $0x0
  802757:	52                   	push   %edx
  802758:	50                   	push   %eax
  802759:	6a 08                	push   $0x8
  80275b:	e8 45 ff ff ff       	call   8026a5 <syscall>
  802760:	83 c4 18             	add    $0x18,%esp
}
  802763:	c9                   	leave  
  802764:	c3                   	ret    

00802765 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802765:	55                   	push   %ebp
  802766:	89 e5                	mov    %esp,%ebp
  802768:	56                   	push   %esi
  802769:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80276a:	8b 75 18             	mov    0x18(%ebp),%esi
  80276d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802770:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802773:	8b 55 0c             	mov    0xc(%ebp),%edx
  802776:	8b 45 08             	mov    0x8(%ebp),%eax
  802779:	56                   	push   %esi
  80277a:	53                   	push   %ebx
  80277b:	51                   	push   %ecx
  80277c:	52                   	push   %edx
  80277d:	50                   	push   %eax
  80277e:	6a 09                	push   $0x9
  802780:	e8 20 ff ff ff       	call   8026a5 <syscall>
  802785:	83 c4 18             	add    $0x18,%esp
}
  802788:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80278b:	5b                   	pop    %ebx
  80278c:	5e                   	pop    %esi
  80278d:	5d                   	pop    %ebp
  80278e:	c3                   	ret    

0080278f <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80278f:	55                   	push   %ebp
  802790:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802792:	6a 00                	push   $0x0
  802794:	6a 00                	push   $0x0
  802796:	6a 00                	push   $0x0
  802798:	6a 00                	push   $0x0
  80279a:	ff 75 08             	pushl  0x8(%ebp)
  80279d:	6a 0a                	push   $0xa
  80279f:	e8 01 ff ff ff       	call   8026a5 <syscall>
  8027a4:	83 c4 18             	add    $0x18,%esp
}
  8027a7:	c9                   	leave  
  8027a8:	c3                   	ret    

008027a9 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8027a9:	55                   	push   %ebp
  8027aa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8027ac:	6a 00                	push   $0x0
  8027ae:	6a 00                	push   $0x0
  8027b0:	6a 00                	push   $0x0
  8027b2:	ff 75 0c             	pushl  0xc(%ebp)
  8027b5:	ff 75 08             	pushl  0x8(%ebp)
  8027b8:	6a 0b                	push   $0xb
  8027ba:	e8 e6 fe ff ff       	call   8026a5 <syscall>
  8027bf:	83 c4 18             	add    $0x18,%esp
}
  8027c2:	c9                   	leave  
  8027c3:	c3                   	ret    

008027c4 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8027c4:	55                   	push   %ebp
  8027c5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8027c7:	6a 00                	push   $0x0
  8027c9:	6a 00                	push   $0x0
  8027cb:	6a 00                	push   $0x0
  8027cd:	6a 00                	push   $0x0
  8027cf:	6a 00                	push   $0x0
  8027d1:	6a 0c                	push   $0xc
  8027d3:	e8 cd fe ff ff       	call   8026a5 <syscall>
  8027d8:	83 c4 18             	add    $0x18,%esp
}
  8027db:	c9                   	leave  
  8027dc:	c3                   	ret    

008027dd <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8027dd:	55                   	push   %ebp
  8027de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8027e0:	6a 00                	push   $0x0
  8027e2:	6a 00                	push   $0x0
  8027e4:	6a 00                	push   $0x0
  8027e6:	6a 00                	push   $0x0
  8027e8:	6a 00                	push   $0x0
  8027ea:	6a 0d                	push   $0xd
  8027ec:	e8 b4 fe ff ff       	call   8026a5 <syscall>
  8027f1:	83 c4 18             	add    $0x18,%esp
}
  8027f4:	c9                   	leave  
  8027f5:	c3                   	ret    

008027f6 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8027f6:	55                   	push   %ebp
  8027f7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8027f9:	6a 00                	push   $0x0
  8027fb:	6a 00                	push   $0x0
  8027fd:	6a 00                	push   $0x0
  8027ff:	6a 00                	push   $0x0
  802801:	6a 00                	push   $0x0
  802803:	6a 0e                	push   $0xe
  802805:	e8 9b fe ff ff       	call   8026a5 <syscall>
  80280a:	83 c4 18             	add    $0x18,%esp
}
  80280d:	c9                   	leave  
  80280e:	c3                   	ret    

0080280f <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80280f:	55                   	push   %ebp
  802810:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802812:	6a 00                	push   $0x0
  802814:	6a 00                	push   $0x0
  802816:	6a 00                	push   $0x0
  802818:	6a 00                	push   $0x0
  80281a:	6a 00                	push   $0x0
  80281c:	6a 0f                	push   $0xf
  80281e:	e8 82 fe ff ff       	call   8026a5 <syscall>
  802823:	83 c4 18             	add    $0x18,%esp
}
  802826:	c9                   	leave  
  802827:	c3                   	ret    

00802828 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802828:	55                   	push   %ebp
  802829:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80282b:	6a 00                	push   $0x0
  80282d:	6a 00                	push   $0x0
  80282f:	6a 00                	push   $0x0
  802831:	6a 00                	push   $0x0
  802833:	ff 75 08             	pushl  0x8(%ebp)
  802836:	6a 10                	push   $0x10
  802838:	e8 68 fe ff ff       	call   8026a5 <syscall>
  80283d:	83 c4 18             	add    $0x18,%esp
}
  802840:	c9                   	leave  
  802841:	c3                   	ret    

00802842 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802842:	55                   	push   %ebp
  802843:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802845:	6a 00                	push   $0x0
  802847:	6a 00                	push   $0x0
  802849:	6a 00                	push   $0x0
  80284b:	6a 00                	push   $0x0
  80284d:	6a 00                	push   $0x0
  80284f:	6a 11                	push   $0x11
  802851:	e8 4f fe ff ff       	call   8026a5 <syscall>
  802856:	83 c4 18             	add    $0x18,%esp
}
  802859:	90                   	nop
  80285a:	c9                   	leave  
  80285b:	c3                   	ret    

0080285c <sys_cputc>:

void
sys_cputc(const char c)
{
  80285c:	55                   	push   %ebp
  80285d:	89 e5                	mov    %esp,%ebp
  80285f:	83 ec 04             	sub    $0x4,%esp
  802862:	8b 45 08             	mov    0x8(%ebp),%eax
  802865:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802868:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80286c:	6a 00                	push   $0x0
  80286e:	6a 00                	push   $0x0
  802870:	6a 00                	push   $0x0
  802872:	6a 00                	push   $0x0
  802874:	50                   	push   %eax
  802875:	6a 01                	push   $0x1
  802877:	e8 29 fe ff ff       	call   8026a5 <syscall>
  80287c:	83 c4 18             	add    $0x18,%esp
}
  80287f:	90                   	nop
  802880:	c9                   	leave  
  802881:	c3                   	ret    

00802882 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802882:	55                   	push   %ebp
  802883:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802885:	6a 00                	push   $0x0
  802887:	6a 00                	push   $0x0
  802889:	6a 00                	push   $0x0
  80288b:	6a 00                	push   $0x0
  80288d:	6a 00                	push   $0x0
  80288f:	6a 14                	push   $0x14
  802891:	e8 0f fe ff ff       	call   8026a5 <syscall>
  802896:	83 c4 18             	add    $0x18,%esp
}
  802899:	90                   	nop
  80289a:	c9                   	leave  
  80289b:	c3                   	ret    

0080289c <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80289c:	55                   	push   %ebp
  80289d:	89 e5                	mov    %esp,%ebp
  80289f:	83 ec 04             	sub    $0x4,%esp
  8028a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8028a5:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8028a8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8028ab:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8028af:	8b 45 08             	mov    0x8(%ebp),%eax
  8028b2:	6a 00                	push   $0x0
  8028b4:	51                   	push   %ecx
  8028b5:	52                   	push   %edx
  8028b6:	ff 75 0c             	pushl  0xc(%ebp)
  8028b9:	50                   	push   %eax
  8028ba:	6a 15                	push   $0x15
  8028bc:	e8 e4 fd ff ff       	call   8026a5 <syscall>
  8028c1:	83 c4 18             	add    $0x18,%esp
}
  8028c4:	c9                   	leave  
  8028c5:	c3                   	ret    

008028c6 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8028c6:	55                   	push   %ebp
  8028c7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8028c9:	8b 55 10             	mov    0x10(%ebp),%edx
  8028cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8028cf:	6a 00                	push   $0x0
  8028d1:	6a 00                	push   $0x0
  8028d3:	52                   	push   %edx
  8028d4:	50                   	push   %eax
  8028d5:	ff 75 08             	pushl  0x8(%ebp)
  8028d8:	6a 16                	push   $0x16
  8028da:	e8 c6 fd ff ff       	call   8026a5 <syscall>
  8028df:	83 c4 18             	add    $0x18,%esp
}
  8028e2:	c9                   	leave  
  8028e3:	c3                   	ret    

008028e4 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8028e4:	55                   	push   %ebp
  8028e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8028e7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ed:	6a 00                	push   $0x0
  8028ef:	6a 00                	push   $0x0
  8028f1:	6a 00                	push   $0x0
  8028f3:	52                   	push   %edx
  8028f4:	50                   	push   %eax
  8028f5:	6a 17                	push   $0x17
  8028f7:	e8 a9 fd ff ff       	call   8026a5 <syscall>
  8028fc:	83 c4 18             	add    $0x18,%esp
}
  8028ff:	c9                   	leave  
  802900:	c3                   	ret    

00802901 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802901:	55                   	push   %ebp
  802902:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802904:	8b 55 0c             	mov    0xc(%ebp),%edx
  802907:	8b 45 08             	mov    0x8(%ebp),%eax
  80290a:	6a 00                	push   $0x0
  80290c:	6a 00                	push   $0x0
  80290e:	6a 00                	push   $0x0
  802910:	52                   	push   %edx
  802911:	50                   	push   %eax
  802912:	6a 18                	push   $0x18
  802914:	e8 8c fd ff ff       	call   8026a5 <syscall>
  802919:	83 c4 18             	add    $0x18,%esp
}
  80291c:	c9                   	leave  
  80291d:	c3                   	ret    

0080291e <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80291e:	55                   	push   %ebp
  80291f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802921:	8b 45 08             	mov    0x8(%ebp),%eax
  802924:	6a 00                	push   $0x0
  802926:	ff 75 14             	pushl  0x14(%ebp)
  802929:	ff 75 10             	pushl  0x10(%ebp)
  80292c:	ff 75 0c             	pushl  0xc(%ebp)
  80292f:	50                   	push   %eax
  802930:	6a 19                	push   $0x19
  802932:	e8 6e fd ff ff       	call   8026a5 <syscall>
  802937:	83 c4 18             	add    $0x18,%esp
}
  80293a:	c9                   	leave  
  80293b:	c3                   	ret    

0080293c <sys_run_env>:

void sys_run_env(int32 envId)
{
  80293c:	55                   	push   %ebp
  80293d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80293f:	8b 45 08             	mov    0x8(%ebp),%eax
  802942:	6a 00                	push   $0x0
  802944:	6a 00                	push   $0x0
  802946:	6a 00                	push   $0x0
  802948:	6a 00                	push   $0x0
  80294a:	50                   	push   %eax
  80294b:	6a 1a                	push   $0x1a
  80294d:	e8 53 fd ff ff       	call   8026a5 <syscall>
  802952:	83 c4 18             	add    $0x18,%esp
}
  802955:	90                   	nop
  802956:	c9                   	leave  
  802957:	c3                   	ret    

00802958 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802958:	55                   	push   %ebp
  802959:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80295b:	8b 45 08             	mov    0x8(%ebp),%eax
  80295e:	6a 00                	push   $0x0
  802960:	6a 00                	push   $0x0
  802962:	6a 00                	push   $0x0
  802964:	6a 00                	push   $0x0
  802966:	50                   	push   %eax
  802967:	6a 1b                	push   $0x1b
  802969:	e8 37 fd ff ff       	call   8026a5 <syscall>
  80296e:	83 c4 18             	add    $0x18,%esp
}
  802971:	c9                   	leave  
  802972:	c3                   	ret    

00802973 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802973:	55                   	push   %ebp
  802974:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802976:	6a 00                	push   $0x0
  802978:	6a 00                	push   $0x0
  80297a:	6a 00                	push   $0x0
  80297c:	6a 00                	push   $0x0
  80297e:	6a 00                	push   $0x0
  802980:	6a 05                	push   $0x5
  802982:	e8 1e fd ff ff       	call   8026a5 <syscall>
  802987:	83 c4 18             	add    $0x18,%esp
}
  80298a:	c9                   	leave  
  80298b:	c3                   	ret    

0080298c <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80298c:	55                   	push   %ebp
  80298d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80298f:	6a 00                	push   $0x0
  802991:	6a 00                	push   $0x0
  802993:	6a 00                	push   $0x0
  802995:	6a 00                	push   $0x0
  802997:	6a 00                	push   $0x0
  802999:	6a 06                	push   $0x6
  80299b:	e8 05 fd ff ff       	call   8026a5 <syscall>
  8029a0:	83 c4 18             	add    $0x18,%esp
}
  8029a3:	c9                   	leave  
  8029a4:	c3                   	ret    

008029a5 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8029a5:	55                   	push   %ebp
  8029a6:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8029a8:	6a 00                	push   $0x0
  8029aa:	6a 00                	push   $0x0
  8029ac:	6a 00                	push   $0x0
  8029ae:	6a 00                	push   $0x0
  8029b0:	6a 00                	push   $0x0
  8029b2:	6a 07                	push   $0x7
  8029b4:	e8 ec fc ff ff       	call   8026a5 <syscall>
  8029b9:	83 c4 18             	add    $0x18,%esp
}
  8029bc:	c9                   	leave  
  8029bd:	c3                   	ret    

008029be <sys_exit_env>:


void sys_exit_env(void)
{
  8029be:	55                   	push   %ebp
  8029bf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8029c1:	6a 00                	push   $0x0
  8029c3:	6a 00                	push   $0x0
  8029c5:	6a 00                	push   $0x0
  8029c7:	6a 00                	push   $0x0
  8029c9:	6a 00                	push   $0x0
  8029cb:	6a 1c                	push   $0x1c
  8029cd:	e8 d3 fc ff ff       	call   8026a5 <syscall>
  8029d2:	83 c4 18             	add    $0x18,%esp
}
  8029d5:	90                   	nop
  8029d6:	c9                   	leave  
  8029d7:	c3                   	ret    

008029d8 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8029d8:	55                   	push   %ebp
  8029d9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8029db:	6a 00                	push   $0x0
  8029dd:	6a 00                	push   $0x0
  8029df:	ff 75 10             	pushl  0x10(%ebp)
  8029e2:	ff 75 0c             	pushl  0xc(%ebp)
  8029e5:	ff 75 08             	pushl  0x8(%ebp)
  8029e8:	6a 13                	push   $0x13
  8029ea:	e8 b6 fc ff ff       	call   8026a5 <syscall>
  8029ef:	83 c4 18             	add    $0x18,%esp
	return ;
  8029f2:	90                   	nop
}
  8029f3:	c9                   	leave  
  8029f4:	c3                   	ret    

008029f5 <sys_rcr2>:
uint32 sys_rcr2()
{
  8029f5:	55                   	push   %ebp
  8029f6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8029f8:	6a 00                	push   $0x0
  8029fa:	6a 00                	push   $0x0
  8029fc:	6a 00                	push   $0x0
  8029fe:	6a 00                	push   $0x0
  802a00:	6a 00                	push   $0x0
  802a02:	6a 1e                	push   $0x1e
  802a04:	e8 9c fc ff ff       	call   8026a5 <syscall>
  802a09:	83 c4 18             	add    $0x18,%esp
}
  802a0c:	c9                   	leave  
  802a0d:	c3                   	ret    

00802a0e <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802a0e:	55                   	push   %ebp
  802a0f:	89 e5                	mov    %esp,%ebp
  802a11:	83 ec 04             	sub    $0x4,%esp
  802a14:	8b 45 08             	mov    0x8(%ebp),%eax
  802a17:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802a1a:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802a1e:	6a 00                	push   $0x0
  802a20:	6a 00                	push   $0x0
  802a22:	6a 00                	push   $0x0
  802a24:	6a 00                	push   $0x0
  802a26:	50                   	push   %eax
  802a27:	6a 1f                	push   $0x1f
  802a29:	e8 77 fc ff ff       	call   8026a5 <syscall>
  802a2e:	83 c4 18             	add    $0x18,%esp
	return ;
  802a31:	90                   	nop
}
  802a32:	c9                   	leave  
  802a33:	c3                   	ret    

00802a34 <rsttst>:
void rsttst()
{
  802a34:	55                   	push   %ebp
  802a35:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802a37:	6a 00                	push   $0x0
  802a39:	6a 00                	push   $0x0
  802a3b:	6a 00                	push   $0x0
  802a3d:	6a 00                	push   $0x0
  802a3f:	6a 00                	push   $0x0
  802a41:	6a 21                	push   $0x21
  802a43:	e8 5d fc ff ff       	call   8026a5 <syscall>
  802a48:	83 c4 18             	add    $0x18,%esp
	return ;
  802a4b:	90                   	nop
}
  802a4c:	c9                   	leave  
  802a4d:	c3                   	ret    

00802a4e <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802a4e:	55                   	push   %ebp
  802a4f:	89 e5                	mov    %esp,%ebp
  802a51:	83 ec 04             	sub    $0x4,%esp
  802a54:	8b 45 14             	mov    0x14(%ebp),%eax
  802a57:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802a5a:	8b 55 18             	mov    0x18(%ebp),%edx
  802a5d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802a61:	52                   	push   %edx
  802a62:	50                   	push   %eax
  802a63:	ff 75 10             	pushl  0x10(%ebp)
  802a66:	ff 75 0c             	pushl  0xc(%ebp)
  802a69:	ff 75 08             	pushl  0x8(%ebp)
  802a6c:	6a 20                	push   $0x20
  802a6e:	e8 32 fc ff ff       	call   8026a5 <syscall>
  802a73:	83 c4 18             	add    $0x18,%esp
	return ;
  802a76:	90                   	nop
}
  802a77:	c9                   	leave  
  802a78:	c3                   	ret    

00802a79 <chktst>:
void chktst(uint32 n)
{
  802a79:	55                   	push   %ebp
  802a7a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802a7c:	6a 00                	push   $0x0
  802a7e:	6a 00                	push   $0x0
  802a80:	6a 00                	push   $0x0
  802a82:	6a 00                	push   $0x0
  802a84:	ff 75 08             	pushl  0x8(%ebp)
  802a87:	6a 22                	push   $0x22
  802a89:	e8 17 fc ff ff       	call   8026a5 <syscall>
  802a8e:	83 c4 18             	add    $0x18,%esp
	return ;
  802a91:	90                   	nop
}
  802a92:	c9                   	leave  
  802a93:	c3                   	ret    

00802a94 <inctst>:

void inctst()
{
  802a94:	55                   	push   %ebp
  802a95:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802a97:	6a 00                	push   $0x0
  802a99:	6a 00                	push   $0x0
  802a9b:	6a 00                	push   $0x0
  802a9d:	6a 00                	push   $0x0
  802a9f:	6a 00                	push   $0x0
  802aa1:	6a 23                	push   $0x23
  802aa3:	e8 fd fb ff ff       	call   8026a5 <syscall>
  802aa8:	83 c4 18             	add    $0x18,%esp
	return ;
  802aab:	90                   	nop
}
  802aac:	c9                   	leave  
  802aad:	c3                   	ret    

00802aae <gettst>:
uint32 gettst()
{
  802aae:	55                   	push   %ebp
  802aaf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802ab1:	6a 00                	push   $0x0
  802ab3:	6a 00                	push   $0x0
  802ab5:	6a 00                	push   $0x0
  802ab7:	6a 00                	push   $0x0
  802ab9:	6a 00                	push   $0x0
  802abb:	6a 24                	push   $0x24
  802abd:	e8 e3 fb ff ff       	call   8026a5 <syscall>
  802ac2:	83 c4 18             	add    $0x18,%esp
}
  802ac5:	c9                   	leave  
  802ac6:	c3                   	ret    

00802ac7 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802ac7:	55                   	push   %ebp
  802ac8:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802aca:	6a 00                	push   $0x0
  802acc:	6a 00                	push   $0x0
  802ace:	6a 00                	push   $0x0
  802ad0:	6a 00                	push   $0x0
  802ad2:	6a 00                	push   $0x0
  802ad4:	6a 25                	push   $0x25
  802ad6:	e8 ca fb ff ff       	call   8026a5 <syscall>
  802adb:	83 c4 18             	add    $0x18,%esp
  802ade:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802ae3:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802ae8:	c9                   	leave  
  802ae9:	c3                   	ret    

00802aea <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802aea:	55                   	push   %ebp
  802aeb:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802aed:	8b 45 08             	mov    0x8(%ebp),%eax
  802af0:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802af5:	6a 00                	push   $0x0
  802af7:	6a 00                	push   $0x0
  802af9:	6a 00                	push   $0x0
  802afb:	6a 00                	push   $0x0
  802afd:	ff 75 08             	pushl  0x8(%ebp)
  802b00:	6a 26                	push   $0x26
  802b02:	e8 9e fb ff ff       	call   8026a5 <syscall>
  802b07:	83 c4 18             	add    $0x18,%esp
	return ;
  802b0a:	90                   	nop
}
  802b0b:	c9                   	leave  
  802b0c:	c3                   	ret    

00802b0d <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802b0d:	55                   	push   %ebp
  802b0e:	89 e5                	mov    %esp,%ebp
  802b10:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802b11:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802b14:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802b17:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b1a:	8b 45 08             	mov    0x8(%ebp),%eax
  802b1d:	6a 00                	push   $0x0
  802b1f:	53                   	push   %ebx
  802b20:	51                   	push   %ecx
  802b21:	52                   	push   %edx
  802b22:	50                   	push   %eax
  802b23:	6a 27                	push   $0x27
  802b25:	e8 7b fb ff ff       	call   8026a5 <syscall>
  802b2a:	83 c4 18             	add    $0x18,%esp
}
  802b2d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802b30:	c9                   	leave  
  802b31:	c3                   	ret    

00802b32 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802b32:	55                   	push   %ebp
  802b33:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802b35:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b38:	8b 45 08             	mov    0x8(%ebp),%eax
  802b3b:	6a 00                	push   $0x0
  802b3d:	6a 00                	push   $0x0
  802b3f:	6a 00                	push   $0x0
  802b41:	52                   	push   %edx
  802b42:	50                   	push   %eax
  802b43:	6a 28                	push   $0x28
  802b45:	e8 5b fb ff ff       	call   8026a5 <syscall>
  802b4a:	83 c4 18             	add    $0x18,%esp
}
  802b4d:	c9                   	leave  
  802b4e:	c3                   	ret    

00802b4f <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802b4f:	55                   	push   %ebp
  802b50:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802b52:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802b55:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b58:	8b 45 08             	mov    0x8(%ebp),%eax
  802b5b:	6a 00                	push   $0x0
  802b5d:	51                   	push   %ecx
  802b5e:	ff 75 10             	pushl  0x10(%ebp)
  802b61:	52                   	push   %edx
  802b62:	50                   	push   %eax
  802b63:	6a 29                	push   $0x29
  802b65:	e8 3b fb ff ff       	call   8026a5 <syscall>
  802b6a:	83 c4 18             	add    $0x18,%esp
}
  802b6d:	c9                   	leave  
  802b6e:	c3                   	ret    

00802b6f <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802b6f:	55                   	push   %ebp
  802b70:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802b72:	6a 00                	push   $0x0
  802b74:	6a 00                	push   $0x0
  802b76:	ff 75 10             	pushl  0x10(%ebp)
  802b79:	ff 75 0c             	pushl  0xc(%ebp)
  802b7c:	ff 75 08             	pushl  0x8(%ebp)
  802b7f:	6a 12                	push   $0x12
  802b81:	e8 1f fb ff ff       	call   8026a5 <syscall>
  802b86:	83 c4 18             	add    $0x18,%esp
	return ;
  802b89:	90                   	nop
}
  802b8a:	c9                   	leave  
  802b8b:	c3                   	ret    

00802b8c <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802b8c:	55                   	push   %ebp
  802b8d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802b8f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802b92:	8b 45 08             	mov    0x8(%ebp),%eax
  802b95:	6a 00                	push   $0x0
  802b97:	6a 00                	push   $0x0
  802b99:	6a 00                	push   $0x0
  802b9b:	52                   	push   %edx
  802b9c:	50                   	push   %eax
  802b9d:	6a 2a                	push   $0x2a
  802b9f:	e8 01 fb ff ff       	call   8026a5 <syscall>
  802ba4:	83 c4 18             	add    $0x18,%esp
	return;
  802ba7:	90                   	nop
}
  802ba8:	c9                   	leave  
  802ba9:	c3                   	ret    

00802baa <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802baa:	55                   	push   %ebp
  802bab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802bad:	6a 00                	push   $0x0
  802baf:	6a 00                	push   $0x0
  802bb1:	6a 00                	push   $0x0
  802bb3:	6a 00                	push   $0x0
  802bb5:	6a 00                	push   $0x0
  802bb7:	6a 2b                	push   $0x2b
  802bb9:	e8 e7 fa ff ff       	call   8026a5 <syscall>
  802bbe:	83 c4 18             	add    $0x18,%esp
}
  802bc1:	c9                   	leave  
  802bc2:	c3                   	ret    

00802bc3 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802bc3:	55                   	push   %ebp
  802bc4:	89 e5                	mov    %esp,%ebp
  802bc6:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802bc9:	83 ec 04             	sub    $0x4,%esp
  802bcc:	68 1b 43 80 00       	push   $0x80431b
  802bd1:	68 0a 01 00 00       	push   $0x10a
  802bd6:	68 2b 43 80 00       	push   $0x80432b
  802bdb:	e8 80 de ff ff       	call   800a60 <_panic>

00802be0 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802be0:	55                   	push   %ebp
  802be1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802be3:	6a 00                	push   $0x0
  802be5:	6a 00                	push   $0x0
  802be7:	6a 00                	push   $0x0
  802be9:	ff 75 0c             	pushl  0xc(%ebp)
  802bec:	ff 75 08             	pushl  0x8(%ebp)
  802bef:	6a 33                	push   $0x33
  802bf1:	e8 af fa ff ff       	call   8026a5 <syscall>
  802bf6:	83 c4 18             	add    $0x18,%esp
	return;
  802bf9:	90                   	nop
}
  802bfa:	c9                   	leave  
  802bfb:	c3                   	ret    

00802bfc <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802bfc:	55                   	push   %ebp
  802bfd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802bff:	6a 00                	push   $0x0
  802c01:	6a 00                	push   $0x0
  802c03:	6a 00                	push   $0x0
  802c05:	ff 75 0c             	pushl  0xc(%ebp)
  802c08:	ff 75 08             	pushl  0x8(%ebp)
  802c0b:	6a 34                	push   $0x34
  802c0d:	e8 93 fa ff ff       	call   8026a5 <syscall>
  802c12:	83 c4 18             	add    $0x18,%esp
	return ;
  802c15:	90                   	nop
}
  802c16:	c9                   	leave  
  802c17:	c3                   	ret    

00802c18 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802c18:	55                   	push   %ebp
  802c19:	89 e5                	mov    %esp,%ebp
  802c1b:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802c1e:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802c25:	eb 36                	jmp    802c5d <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802c27:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c2a:	c1 e0 04             	shl    $0x4,%eax
  802c2d:	05 60 50 80 00       	add    $0x805060,%eax
  802c32:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802c38:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c3b:	c1 e0 04             	shl    $0x4,%eax
  802c3e:	05 64 50 80 00       	add    $0x805064,%eax
  802c43:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802c49:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802c4c:	c1 e0 04             	shl    $0x4,%eax
  802c4f:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c54:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802c5a:	ff 45 fc             	incl   -0x4(%ebp)
  802c5d:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802c61:	7e c4                	jle    802c27 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802c63:	90                   	nop
  802c64:	c9                   	leave  
  802c65:	c3                   	ret    

00802c66 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802c66:	55                   	push   %ebp
  802c67:	89 e5                	mov    %esp,%ebp
  802c69:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802c6c:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802c73:	eb 24                	jmp    802c99 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802c75:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c78:	c1 e0 04             	shl    $0x4,%eax
  802c7b:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c80:	8b 00                	mov    (%eax),%eax
  802c82:	83 ec 04             	sub    $0x4,%esp
  802c85:	50                   	push   %eax
  802c86:	ff 75 f4             	pushl  -0xc(%ebp)
  802c89:	68 3c 43 80 00       	push   $0x80433c
  802c8e:	e8 9b e0 ff ff       	call   800d2e <cprintf>
  802c93:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802c96:	ff 45 f4             	incl   -0xc(%ebp)
  802c99:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802c9d:	7e d6                	jle    802c75 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802c9f:	90                   	nop
  802ca0:	c9                   	leave  
  802ca1:	c3                   	ret    

00802ca2 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802ca2:	55                   	push   %ebp
  802ca3:	89 e5                	mov    %esp,%ebp
  802ca5:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802ca8:	8b 45 08             	mov    0x8(%ebp),%eax
  802cab:	83 e8 0a             	sub    $0xa,%eax
  802cae:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802cb1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802cb4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802cb7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802cba:	8a 00                	mov    (%eax),%al
  802cbc:	0f b6 c0             	movzbl %al,%eax
  802cbf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802cc2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cc5:	ba 01 00 00 00       	mov    $0x1,%edx
  802cca:	88 c1                	mov    %al,%cl
  802ccc:	d3 e2                	shl    %cl,%edx
  802cce:	89 d0                	mov    %edx,%eax

}
  802cd0:	c9                   	leave  
  802cd1:	c3                   	ret    

00802cd2 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802cd2:	55                   	push   %ebp
  802cd3:	89 e5                	mov    %esp,%ebp
  802cd5:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802cd8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802cdc:	75 0a                	jne    802ce8 <alloc_block+0x16>
  802cde:	b8 00 00 00 00       	mov    $0x0,%eax
  802ce3:	e9 9e 04 00 00       	jmp    803186 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802ce8:	8b 45 08             	mov    0x8(%ebp),%eax
  802ceb:	83 c0 0a             	add    $0xa,%eax
  802cee:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802cf1:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802cf8:	eb 1e                	jmp    802d18 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802cfa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802cfd:	ba 01 00 00 00       	mov    $0x1,%edx
  802d02:	88 c1                	mov    %al,%cl
  802d04:	d3 e2                	shl    %cl,%edx
  802d06:	89 d0                	mov    %edx,%eax
  802d08:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802d0b:	72 08                	jb     802d15 <alloc_block+0x43>
			level=i;
  802d0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d10:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802d13:	eb 09                	jmp    802d1e <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802d15:	ff 45 f0             	incl   -0x10(%ebp)
  802d18:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802d1c:	7e dc                	jle    802cfa <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802d1e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802d25:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d28:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802d2b:	eb 23                	jmp    802d50 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802d2d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d30:	c1 e0 04             	shl    $0x4,%eax
  802d33:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d38:	8b 00                	mov    (%eax),%eax
  802d3a:	85 c0                	test   %eax,%eax
  802d3c:	74 0f                	je     802d4d <alloc_block+0x7b>
			found = 1;
  802d3e:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802d45:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d48:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802d4b:	eb 09                	jmp    802d56 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802d4d:	ff 45 e4             	incl   -0x1c(%ebp)
  802d50:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802d54:	7e d7                	jle    802d2d <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802d56:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802d5a:	0f 85 4e 03 00 00    	jne    8030ae <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802d60:	e8 46 f2 ff ff       	call   801fab <create_buddy_space>
  802d65:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802d68:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802d6c:	75 0a                	jne    802d78 <alloc_block+0xa6>
  802d6e:	b8 00 00 00 00       	mov    $0x0,%eax
  802d73:	e9 0e 04 00 00       	jmp    803186 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802d78:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802d7b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802d7e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802d81:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802d84:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802d87:	05 00 08 00 00       	add    $0x800,%eax
  802d8c:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802d8f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802d92:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802d95:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d98:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802d9c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802d9f:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802da2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802da5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802da9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802dac:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802daf:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802db3:	75 14                	jne    802dc9 <alloc_block+0xf7>
  802db5:	83 ec 04             	sub    $0x4,%esp
  802db8:	68 4c 43 80 00       	push   $0x80434c
  802dbd:	6a 5a                	push   $0x5a
  802dbf:	68 6f 43 80 00       	push   $0x80436f
  802dc4:	e8 97 dc ff ff       	call   800a60 <_panic>
  802dc9:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802dcf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802dd2:	89 50 02             	mov    %edx,0x2(%eax)
  802dd5:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802dd8:	8b 40 02             	mov    0x2(%eax),%eax
  802ddb:	85 c0                	test   %eax,%eax
  802ddd:	74 0d                	je     802dec <alloc_block+0x11a>
  802ddf:	a1 10 51 80 00       	mov    0x805110,%eax
  802de4:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802de7:	89 50 06             	mov    %edx,0x6(%eax)
  802dea:	eb 08                	jmp    802df4 <alloc_block+0x122>
  802dec:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802def:	a3 14 51 80 00       	mov    %eax,0x805114
  802df4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802df7:	a3 10 51 80 00       	mov    %eax,0x805110
  802dfc:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802dff:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e06:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802e0b:	40                   	inc    %eax
  802e0c:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802e11:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802e15:	75 14                	jne    802e2b <alloc_block+0x159>
  802e17:	83 ec 04             	sub    $0x4,%esp
  802e1a:	68 4c 43 80 00       	push   $0x80434c
  802e1f:	6a 5b                	push   $0x5b
  802e21:	68 6f 43 80 00       	push   $0x80436f
  802e26:	e8 35 dc ff ff       	call   800a60 <_panic>
  802e2b:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802e31:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e34:	89 50 02             	mov    %edx,0x2(%eax)
  802e37:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e3a:	8b 40 02             	mov    0x2(%eax),%eax
  802e3d:	85 c0                	test   %eax,%eax
  802e3f:	74 0d                	je     802e4e <alloc_block+0x17c>
  802e41:	a1 10 51 80 00       	mov    0x805110,%eax
  802e46:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802e49:	89 50 06             	mov    %edx,0x6(%eax)
  802e4c:	eb 08                	jmp    802e56 <alloc_block+0x184>
  802e4e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e51:	a3 14 51 80 00       	mov    %eax,0x805114
  802e56:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e59:	a3 10 51 80 00       	mov    %eax,0x805110
  802e5e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802e61:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e68:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802e6d:	40                   	inc    %eax
  802e6e:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802e73:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802e7a:	e9 2f 02 00 00       	jmp    8030ae <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802e7f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e82:	c1 e0 04             	shl    $0x4,%eax
  802e85:	05 60 50 80 00       	add    $0x805060,%eax
  802e8a:	8b 00                	mov    (%eax),%eax
  802e8c:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802e8f:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802e93:	75 14                	jne    802ea9 <alloc_block+0x1d7>
  802e95:	83 ec 04             	sub    $0x4,%esp
  802e98:	68 87 43 80 00       	push   $0x804387
  802e9d:	6a 62                	push   $0x62
  802e9f:	68 6f 43 80 00       	push   $0x80436f
  802ea4:	e8 b7 db ff ff       	call   800a60 <_panic>
  802ea9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802eac:	8b 40 02             	mov    0x2(%eax),%eax
  802eaf:	85 c0                	test   %eax,%eax
  802eb1:	74 11                	je     802ec4 <alloc_block+0x1f2>
  802eb3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802eb6:	8b 40 02             	mov    0x2(%eax),%eax
  802eb9:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802ebc:	8b 52 06             	mov    0x6(%edx),%edx
  802ebf:	89 50 06             	mov    %edx,0x6(%eax)
  802ec2:	eb 14                	jmp    802ed8 <alloc_block+0x206>
  802ec4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ec7:	8b 40 06             	mov    0x6(%eax),%eax
  802eca:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802ecd:	c1 e2 04             	shl    $0x4,%edx
  802ed0:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802ed6:	89 02                	mov    %eax,(%edx)
  802ed8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802edb:	8b 40 06             	mov    0x6(%eax),%eax
  802ede:	85 c0                	test   %eax,%eax
  802ee0:	74 11                	je     802ef3 <alloc_block+0x221>
  802ee2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ee5:	8b 40 06             	mov    0x6(%eax),%eax
  802ee8:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802eeb:	8b 52 02             	mov    0x2(%edx),%edx
  802eee:	89 50 02             	mov    %edx,0x2(%eax)
  802ef1:	eb 14                	jmp    802f07 <alloc_block+0x235>
  802ef3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ef6:	8b 40 02             	mov    0x2(%eax),%eax
  802ef9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802efc:	c1 e2 04             	shl    $0x4,%edx
  802eff:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802f05:	89 02                	mov    %eax,(%edx)
  802f07:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f0a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f11:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f14:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f1b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f1e:	c1 e0 04             	shl    $0x4,%eax
  802f21:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f26:	8b 00                	mov    (%eax),%eax
  802f28:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f2b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f2e:	c1 e0 04             	shl    $0x4,%eax
  802f31:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f36:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802f38:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f3b:	48                   	dec    %eax
  802f3c:	ba 01 00 00 00       	mov    $0x1,%edx
  802f41:	88 c1                	mov    %al,%cl
  802f43:	d3 e2                	shl    %cl,%edx
  802f45:	89 d0                	mov    %edx,%eax
  802f47:	89 c2                	mov    %eax,%edx
  802f49:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f4c:	31 d0                	xor    %edx,%eax
  802f4e:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802f51:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802f54:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802f57:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f5a:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f5d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f60:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802f62:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802f65:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802f69:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f6c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802f70:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f73:	8d 50 ff             	lea    -0x1(%eax),%edx
  802f76:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802f79:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802f7b:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802f7f:	75 14                	jne    802f95 <alloc_block+0x2c3>
  802f81:	83 ec 04             	sub    $0x4,%esp
  802f84:	68 4c 43 80 00       	push   $0x80434c
  802f89:	6a 69                	push   $0x69
  802f8b:	68 6f 43 80 00       	push   $0x80436f
  802f90:	e8 cb da ff ff       	call   800a60 <_panic>
  802f95:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802f98:	48                   	dec    %eax
  802f99:	c1 e0 04             	shl    $0x4,%eax
  802f9c:	05 60 50 80 00       	add    $0x805060,%eax
  802fa1:	8b 10                	mov    (%eax),%edx
  802fa3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802fa6:	89 50 02             	mov    %edx,0x2(%eax)
  802fa9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802fac:	8b 40 02             	mov    0x2(%eax),%eax
  802faf:	85 c0                	test   %eax,%eax
  802fb1:	74 16                	je     802fc9 <alloc_block+0x2f7>
  802fb3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fb6:	48                   	dec    %eax
  802fb7:	c1 e0 04             	shl    $0x4,%eax
  802fba:	05 60 50 80 00       	add    $0x805060,%eax
  802fbf:	8b 00                	mov    (%eax),%eax
  802fc1:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802fc4:	89 50 06             	mov    %edx,0x6(%eax)
  802fc7:	eb 12                	jmp    802fdb <alloc_block+0x309>
  802fc9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fcc:	48                   	dec    %eax
  802fcd:	c1 e0 04             	shl    $0x4,%eax
  802fd0:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802fd6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802fd9:	89 02                	mov    %eax,(%edx)
  802fdb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802fde:	48                   	dec    %eax
  802fdf:	c1 e0 04             	shl    $0x4,%eax
  802fe2:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802fe8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802feb:	89 02                	mov    %eax,(%edx)
  802fed:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ff0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ff7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ffa:	48                   	dec    %eax
  802ffb:	89 c2                	mov    %eax,%edx
  802ffd:	c1 e2 04             	shl    $0x4,%edx
  803000:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803006:	8b 12                	mov    (%edx),%edx
  803008:	42                   	inc    %edx
  803009:	c1 e0 04             	shl    $0x4,%eax
  80300c:	05 6c 50 80 00       	add    $0x80506c,%eax
  803011:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  803013:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  803017:	75 14                	jne    80302d <alloc_block+0x35b>
  803019:	83 ec 04             	sub    $0x4,%esp
  80301c:	68 4c 43 80 00       	push   $0x80434c
  803021:	6a 6a                	push   $0x6a
  803023:	68 6f 43 80 00       	push   $0x80436f
  803028:	e8 33 da ff ff       	call   800a60 <_panic>
  80302d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803030:	48                   	dec    %eax
  803031:	c1 e0 04             	shl    $0x4,%eax
  803034:	05 60 50 80 00       	add    $0x805060,%eax
  803039:	8b 10                	mov    (%eax),%edx
  80303b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80303e:	89 50 02             	mov    %edx,0x2(%eax)
  803041:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803044:	8b 40 02             	mov    0x2(%eax),%eax
  803047:	85 c0                	test   %eax,%eax
  803049:	74 16                	je     803061 <alloc_block+0x38f>
  80304b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80304e:	48                   	dec    %eax
  80304f:	c1 e0 04             	shl    $0x4,%eax
  803052:	05 60 50 80 00       	add    $0x805060,%eax
  803057:	8b 00                	mov    (%eax),%eax
  803059:	8b 55 c8             	mov    -0x38(%ebp),%edx
  80305c:	89 50 06             	mov    %edx,0x6(%eax)
  80305f:	eb 12                	jmp    803073 <alloc_block+0x3a1>
  803061:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803064:	48                   	dec    %eax
  803065:	c1 e0 04             	shl    $0x4,%eax
  803068:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80306e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803071:	89 02                	mov    %eax,(%edx)
  803073:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803076:	48                   	dec    %eax
  803077:	c1 e0 04             	shl    $0x4,%eax
  80307a:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803080:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803083:	89 02                	mov    %eax,(%edx)
  803085:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803088:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80308f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803092:	48                   	dec    %eax
  803093:	89 c2                	mov    %eax,%edx
  803095:	c1 e2 04             	shl    $0x4,%edx
  803098:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80309e:	8b 12                	mov    (%edx),%edx
  8030a0:	42                   	inc    %edx
  8030a1:	c1 e0 04             	shl    $0x4,%eax
  8030a4:	05 6c 50 80 00       	add    $0x80506c,%eax
  8030a9:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  8030ab:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  8030ae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8030b1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8030b4:	0f 87 c5 fd ff ff    	ja     802e7f <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  8030ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8030bd:	c1 e0 04             	shl    $0x4,%eax
  8030c0:	05 60 50 80 00       	add    $0x805060,%eax
  8030c5:	8b 00                	mov    (%eax),%eax
  8030c7:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  8030ca:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  8030ce:	75 14                	jne    8030e4 <alloc_block+0x412>
  8030d0:	83 ec 04             	sub    $0x4,%esp
  8030d3:	68 87 43 80 00       	push   $0x804387
  8030d8:	6a 6e                	push   $0x6e
  8030da:	68 6f 43 80 00       	push   $0x80436f
  8030df:	e8 7c d9 ff ff       	call   800a60 <_panic>
  8030e4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030e7:	8b 40 02             	mov    0x2(%eax),%eax
  8030ea:	85 c0                	test   %eax,%eax
  8030ec:	74 11                	je     8030ff <alloc_block+0x42d>
  8030ee:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8030f1:	8b 40 02             	mov    0x2(%eax),%eax
  8030f4:	8b 55 bc             	mov    -0x44(%ebp),%edx
  8030f7:	8b 52 06             	mov    0x6(%edx),%edx
  8030fa:	89 50 06             	mov    %edx,0x6(%eax)
  8030fd:	eb 14                	jmp    803113 <alloc_block+0x441>
  8030ff:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803102:	8b 40 06             	mov    0x6(%eax),%eax
  803105:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803108:	c1 e2 04             	shl    $0x4,%edx
  80310b:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803111:	89 02                	mov    %eax,(%edx)
  803113:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803116:	8b 40 06             	mov    0x6(%eax),%eax
  803119:	85 c0                	test   %eax,%eax
  80311b:	74 11                	je     80312e <alloc_block+0x45c>
  80311d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803120:	8b 40 06             	mov    0x6(%eax),%eax
  803123:	8b 55 bc             	mov    -0x44(%ebp),%edx
  803126:	8b 52 02             	mov    0x2(%edx),%edx
  803129:	89 50 02             	mov    %edx,0x2(%eax)
  80312c:	eb 14                	jmp    803142 <alloc_block+0x470>
  80312e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803131:	8b 40 02             	mov    0x2(%eax),%eax
  803134:	8b 55 f4             	mov    -0xc(%ebp),%edx
  803137:	c1 e2 04             	shl    $0x4,%edx
  80313a:	81 c2 60 50 80 00    	add    $0x805060,%edx
  803140:	89 02                	mov    %eax,(%edx)
  803142:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803145:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  80314c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80314f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803156:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803159:	c1 e0 04             	shl    $0x4,%eax
  80315c:	05 6c 50 80 00       	add    $0x80506c,%eax
  803161:	8b 00                	mov    (%eax),%eax
  803163:	8d 50 ff             	lea    -0x1(%eax),%edx
  803166:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803169:	c1 e0 04             	shl    $0x4,%eax
  80316c:	05 6c 50 80 00       	add    $0x80506c,%eax
  803171:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  803173:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803176:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  80317a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80317d:	83 c0 0a             	add    $0xa,%eax
  803180:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  803183:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  803186:	c9                   	leave  
  803187:	c3                   	ret    

00803188 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  803188:	55                   	push   %ebp
  803189:	89 e5                	mov    %esp,%ebp
  80318b:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  80318e:	8b 45 08             	mov    0x8(%ebp),%eax
  803191:	83 e8 0a             	sub    $0xa,%eax
  803194:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  803197:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80319a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  80319d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031a0:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8031a4:	e9 1a 01 00 00       	jmp    8032c3 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8031a9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8031ac:	83 c0 0a             	add    $0xa,%eax
  8031af:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  8031b2:	ff 75 ec             	pushl  -0x14(%ebp)
  8031b5:	e8 e8 fa ff ff       	call   802ca2 <get_block_size>
  8031ba:	83 c4 04             	add    $0x4,%esp
  8031bd:	33 45 f4             	xor    -0xc(%ebp),%eax
  8031c0:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  8031c3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031c6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  8031c9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031cc:	8a 40 01             	mov    0x1(%eax),%al
  8031cf:	3c 01                	cmp    $0x1,%al
  8031d1:	0f 85 f9 00 00 00    	jne    8032d0 <free_block+0x148>
  8031d7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031da:	8a 10                	mov    (%eax),%dl
  8031dc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8031df:	8a 00                	mov    (%eax),%al
  8031e1:	38 c2                	cmp    %al,%dl
  8031e3:	0f 85 e7 00 00 00    	jne    8032d0 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  8031e9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031ec:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8031ef:	73 06                	jae    8031f7 <free_block+0x6f>
  8031f1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031f4:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8031f7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8031fb:	75 17                	jne    803214 <free_block+0x8c>
  8031fd:	83 ec 04             	sub    $0x4,%esp
  803200:	68 87 43 80 00       	push   $0x804387
  803205:	68 83 00 00 00       	push   $0x83
  80320a:	68 6f 43 80 00       	push   $0x80436f
  80320f:	e8 4c d8 ff ff       	call   800a60 <_panic>
  803214:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803217:	8b 40 02             	mov    0x2(%eax),%eax
  80321a:	85 c0                	test   %eax,%eax
  80321c:	74 11                	je     80322f <free_block+0xa7>
  80321e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803221:	8b 40 02             	mov    0x2(%eax),%eax
  803224:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  803227:	8b 52 06             	mov    0x6(%edx),%edx
  80322a:	89 50 06             	mov    %edx,0x6(%eax)
  80322d:	eb 19                	jmp    803248 <free_block+0xc0>
  80322f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803232:	8a 00                	mov    (%eax),%al
  803234:	0f b6 d0             	movzbl %al,%edx
  803237:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80323a:	8b 40 06             	mov    0x6(%eax),%eax
  80323d:	c1 e2 04             	shl    $0x4,%edx
  803240:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803246:	89 02                	mov    %eax,(%edx)
  803248:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80324b:	8b 40 06             	mov    0x6(%eax),%eax
  80324e:	85 c0                	test   %eax,%eax
  803250:	74 11                	je     803263 <free_block+0xdb>
  803252:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803255:	8b 40 06             	mov    0x6(%eax),%eax
  803258:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80325b:	8b 52 02             	mov    0x2(%edx),%edx
  80325e:	89 50 02             	mov    %edx,0x2(%eax)
  803261:	eb 19                	jmp    80327c <free_block+0xf4>
  803263:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803266:	8a 00                	mov    (%eax),%al
  803268:	0f b6 d0             	movzbl %al,%edx
  80326b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80326e:	8b 40 02             	mov    0x2(%eax),%eax
  803271:	c1 e2 04             	shl    $0x4,%edx
  803274:	81 c2 60 50 80 00    	add    $0x805060,%edx
  80327a:	89 02                	mov    %eax,(%edx)
  80327c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80327f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803286:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803289:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803290:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803293:	8a 00                	mov    (%eax),%al
  803295:	0f b6 c0             	movzbl %al,%eax
  803298:	89 c2                	mov    %eax,%edx
  80329a:	c1 e2 04             	shl    $0x4,%edx
  80329d:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8032a3:	8b 12                	mov    (%edx),%edx
  8032a5:	4a                   	dec    %edx
  8032a6:	c1 e0 04             	shl    $0x4,%eax
  8032a9:	05 6c 50 80 00       	add    $0x80506c,%eax
  8032ae:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  8032b0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032b3:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  8032b6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032b9:	8a 00                	mov    (%eax),%al
  8032bb:	8d 50 01             	lea    0x1(%eax),%edx
  8032be:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032c1:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  8032c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032c6:	8a 00                	mov    (%eax),%al
  8032c8:	3c 0b                	cmp    $0xb,%al
  8032ca:	0f 86 d9 fe ff ff    	jbe    8031a9 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  8032d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8032d3:	8a 00                	mov    (%eax),%al
  8032d5:	3c 0b                	cmp    $0xb,%al
  8032d7:	76 1c                	jbe    8032f5 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  8032d9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8032dc:	83 c0 0a             	add    $0xa,%eax
  8032df:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  8032e2:	83 ec 0c             	sub    $0xc,%esp
  8032e5:	ff 75 e0             	pushl  -0x20(%ebp)
  8032e8:	e8 08 ed ff ff       	call   801ff5 <delete_buddy_space>
  8032ed:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  8032f0:	e9 af 00 00 00       	jmp    8033a4 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  8032f5:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  8032f9:	75 17                	jne    803312 <free_block+0x18a>
  8032fb:	83 ec 04             	sub    $0x4,%esp
  8032fe:	68 4c 43 80 00       	push   $0x80434c
  803303:	68 8d 00 00 00       	push   $0x8d
  803308:	68 6f 43 80 00       	push   $0x80436f
  80330d:	e8 4e d7 ff ff       	call   800a60 <_panic>
  803312:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803315:	8a 00                	mov    (%eax),%al
  803317:	0f b6 c0             	movzbl %al,%eax
  80331a:	c1 e0 04             	shl    $0x4,%eax
  80331d:	05 60 50 80 00       	add    $0x805060,%eax
  803322:	8b 10                	mov    (%eax),%edx
  803324:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803327:	89 50 02             	mov    %edx,0x2(%eax)
  80332a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80332d:	8b 40 02             	mov    0x2(%eax),%eax
  803330:	85 c0                	test   %eax,%eax
  803332:	74 1a                	je     80334e <free_block+0x1c6>
  803334:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803337:	8a 00                	mov    (%eax),%al
  803339:	0f b6 c0             	movzbl %al,%eax
  80333c:	c1 e0 04             	shl    $0x4,%eax
  80333f:	05 60 50 80 00       	add    $0x805060,%eax
  803344:	8b 00                	mov    (%eax),%eax
  803346:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803349:	89 50 06             	mov    %edx,0x6(%eax)
  80334c:	eb 16                	jmp    803364 <free_block+0x1dc>
  80334e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803351:	8a 00                	mov    (%eax),%al
  803353:	0f b6 c0             	movzbl %al,%eax
  803356:	c1 e0 04             	shl    $0x4,%eax
  803359:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80335f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803362:	89 02                	mov    %eax,(%edx)
  803364:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803367:	8a 00                	mov    (%eax),%al
  803369:	0f b6 c0             	movzbl %al,%eax
  80336c:	c1 e0 04             	shl    $0x4,%eax
  80336f:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803375:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803378:	89 02                	mov    %eax,(%edx)
  80337a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80337d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803384:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803387:	8a 00                	mov    (%eax),%al
  803389:	0f b6 c0             	movzbl %al,%eax
  80338c:	89 c2                	mov    %eax,%edx
  80338e:	c1 e2 04             	shl    $0x4,%edx
  803391:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803397:	8b 12                	mov    (%edx),%edx
  803399:	42                   	inc    %edx
  80339a:	c1 e0 04             	shl    $0x4,%eax
  80339d:	05 6c 50 80 00       	add    $0x80506c,%eax
  8033a2:	89 10                	mov    %edx,(%eax)
}
  8033a4:	90                   	nop
  8033a5:	c9                   	leave  
  8033a6:	c3                   	ret    

008033a7 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8033a7:	55                   	push   %ebp
  8033a8:	89 e5                	mov    %esp,%ebp
  8033aa:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  8033ad:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8033b1:	75 13                	jne    8033c6 <realloc_block+0x1f>
  8033b3:	83 ec 0c             	sub    $0xc,%esp
  8033b6:	ff 75 0c             	pushl  0xc(%ebp)
  8033b9:	e8 14 f9 ff ff       	call   802cd2 <alloc_block>
  8033be:	83 c4 10             	add    $0x10,%esp
  8033c1:	e9 a7 03 00 00       	jmp    80376d <realloc_block+0x3c6>
	if(newSize==0){
  8033c6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8033ca:	75 18                	jne    8033e4 <realloc_block+0x3d>
		free_block(va);
  8033cc:	83 ec 0c             	sub    $0xc,%esp
  8033cf:	ff 75 08             	pushl  0x8(%ebp)
  8033d2:	e8 b1 fd ff ff       	call   803188 <free_block>
  8033d7:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8033da:	b8 00 00 00 00       	mov    $0x0,%eax
  8033df:	e9 89 03 00 00       	jmp    80376d <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  8033e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8033e7:	83 e8 0a             	sub    $0xa,%eax
  8033ea:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  8033ed:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8033f0:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  8033f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8033f6:	83 c0 0a             	add    $0xa,%eax
  8033f9:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  8033fc:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803403:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80340a:	eb 1e                	jmp    80342a <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  80340c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80340f:	ba 01 00 00 00       	mov    $0x1,%edx
  803414:	88 c1                	mov    %al,%cl
  803416:	d3 e2                	shl    %cl,%edx
  803418:	89 d0                	mov    %edx,%eax
  80341a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80341d:	72 08                	jb     803427 <realloc_block+0x80>
			needed_level=i;
  80341f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803422:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803425:	eb 09                	jmp    803430 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803427:	ff 45 f0             	incl   -0x10(%ebp)
  80342a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80342e:	7e dc                	jle    80340c <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  803430:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803434:	75 0a                	jne    803440 <realloc_block+0x99>
  803436:	b8 00 00 00 00       	mov    $0x0,%eax
  80343b:	e9 2d 03 00 00       	jmp    80376d <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  803440:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803443:	8a 00                	mov    (%eax),%al
  803445:	0f b6 c0             	movzbl %al,%eax
  803448:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80344b:	0f 8c 0b 01 00 00    	jl     80355c <realloc_block+0x1b5>
		while(cur->level>needed_level){
  803451:	e9 ed 00 00 00       	jmp    803543 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  803456:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803459:	8a 00                	mov    (%eax),%al
  80345b:	0f b6 c0             	movzbl %al,%eax
  80345e:	48                   	dec    %eax
  80345f:	ba 01 00 00 00       	mov    $0x1,%edx
  803464:	88 c1                	mov    %al,%cl
  803466:	d3 e2                	shl    %cl,%edx
  803468:	89 d0                	mov    %edx,%eax
  80346a:	33 45 e4             	xor    -0x1c(%ebp),%eax
  80346d:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  803470:	8b 45 d8             	mov    -0x28(%ebp),%eax
  803473:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  803476:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803479:	8a 00                	mov    (%eax),%al
  80347b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80347e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803481:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  803483:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803486:	8a 10                	mov    (%eax),%dl
  803488:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80348b:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  80348d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803490:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  803494:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803498:	75 17                	jne    8034b1 <realloc_block+0x10a>
  80349a:	83 ec 04             	sub    $0x4,%esp
  80349d:	68 4c 43 80 00       	push   $0x80434c
  8034a2:	68 b4 00 00 00       	push   $0xb4
  8034a7:	68 6f 43 80 00       	push   $0x80436f
  8034ac:	e8 af d5 ff ff       	call   800a60 <_panic>
  8034b1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034b4:	8a 00                	mov    (%eax),%al
  8034b6:	0f b6 c0             	movzbl %al,%eax
  8034b9:	c1 e0 04             	shl    $0x4,%eax
  8034bc:	05 60 50 80 00       	add    $0x805060,%eax
  8034c1:	8b 10                	mov    (%eax),%edx
  8034c3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034c6:	89 50 02             	mov    %edx,0x2(%eax)
  8034c9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034cc:	8b 40 02             	mov    0x2(%eax),%eax
  8034cf:	85 c0                	test   %eax,%eax
  8034d1:	74 1a                	je     8034ed <realloc_block+0x146>
  8034d3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034d6:	8a 00                	mov    (%eax),%al
  8034d8:	0f b6 c0             	movzbl %al,%eax
  8034db:	c1 e0 04             	shl    $0x4,%eax
  8034de:	05 60 50 80 00       	add    $0x805060,%eax
  8034e3:	8b 00                	mov    (%eax),%eax
  8034e5:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8034e8:	89 50 06             	mov    %edx,0x6(%eax)
  8034eb:	eb 16                	jmp    803503 <realloc_block+0x15c>
  8034ed:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8034f0:	8a 00                	mov    (%eax),%al
  8034f2:	0f b6 c0             	movzbl %al,%eax
  8034f5:	c1 e0 04             	shl    $0x4,%eax
  8034f8:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8034fe:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803501:	89 02                	mov    %eax,(%edx)
  803503:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803506:	8a 00                	mov    (%eax),%al
  803508:	0f b6 c0             	movzbl %al,%eax
  80350b:	c1 e0 04             	shl    $0x4,%eax
  80350e:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803514:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803517:	89 02                	mov    %eax,(%edx)
  803519:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80351c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803523:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803526:	8a 00                	mov    (%eax),%al
  803528:	0f b6 c0             	movzbl %al,%eax
  80352b:	89 c2                	mov    %eax,%edx
  80352d:	c1 e2 04             	shl    $0x4,%edx
  803530:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803536:	8b 12                	mov    (%edx),%edx
  803538:	42                   	inc    %edx
  803539:	c1 e0 04             	shl    $0x4,%eax
  80353c:	05 6c 50 80 00       	add    $0x80506c,%eax
  803541:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803543:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803546:	8a 00                	mov    (%eax),%al
  803548:	0f b6 c0             	movzbl %al,%eax
  80354b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80354e:	0f 8f 02 ff ff ff    	jg     803456 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  803554:	8b 45 08             	mov    0x8(%ebp),%eax
  803557:	e9 11 02 00 00       	jmp    80376d <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  80355c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80355f:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  803562:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803565:	8a 00                	mov    (%eax),%al
  803567:	0f b6 c0             	movzbl %al,%eax
  80356a:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  80356d:	eb 42                	jmp    8035b1 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80356f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803572:	ba 01 00 00 00       	mov    $0x1,%edx
  803577:	88 c1                	mov    %al,%cl
  803579:	d3 e2                	shl    %cl,%edx
  80357b:	89 d0                	mov    %edx,%eax
  80357d:	33 45 ec             	xor    -0x14(%ebp),%eax
  803580:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803583:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803586:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  803589:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80358c:	8a 40 01             	mov    0x1(%eax),%al
  80358f:	3c 01                	cmp    $0x1,%al
  803591:	75 26                	jne    8035b9 <realloc_block+0x212>
  803593:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803596:	8a 00                	mov    (%eax),%al
  803598:	0f b6 c0             	movzbl %al,%eax
  80359b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80359e:	75 19                	jne    8035b9 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  8035a0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8035a3:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8035a6:	73 06                	jae    8035ae <realloc_block+0x207>
  8035a8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8035ab:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8035ae:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  8035b1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035b4:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8035b7:	7c b6                	jl     80356f <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  8035b9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035bc:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8035bf:	0f 85 56 01 00 00    	jne    80371b <realloc_block+0x374>
		check_address=address;
  8035c5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8035c8:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  8035cb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8035ce:	8a 00                	mov    (%eax),%al
  8035d0:	0f b6 c0             	movzbl %al,%eax
  8035d3:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  8035d6:	e9 e4 00 00 00       	jmp    8036bf <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8035db:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8035de:	ba 01 00 00 00       	mov    $0x1,%edx
  8035e3:	88 c1                	mov    %al,%cl
  8035e5:	d3 e2                	shl    %cl,%edx
  8035e7:	89 d0                	mov    %edx,%eax
  8035e9:	33 45 ec             	xor    -0x14(%ebp),%eax
  8035ec:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8035ef:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8035f2:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8035f5:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8035f9:	75 17                	jne    803612 <realloc_block+0x26b>
  8035fb:	83 ec 04             	sub    $0x4,%esp
  8035fe:	68 87 43 80 00       	push   $0x804387
  803603:	68 ca 00 00 00       	push   $0xca
  803608:	68 6f 43 80 00       	push   $0x80436f
  80360d:	e8 4e d4 ff ff       	call   800a60 <_panic>
  803612:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803615:	8b 40 02             	mov    0x2(%eax),%eax
  803618:	85 c0                	test   %eax,%eax
  80361a:	74 11                	je     80362d <realloc_block+0x286>
  80361c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80361f:	8b 40 02             	mov    0x2(%eax),%eax
  803622:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803625:	8b 52 06             	mov    0x6(%edx),%edx
  803628:	89 50 06             	mov    %edx,0x6(%eax)
  80362b:	eb 19                	jmp    803646 <realloc_block+0x29f>
  80362d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803630:	8a 00                	mov    (%eax),%al
  803632:	0f b6 d0             	movzbl %al,%edx
  803635:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803638:	8b 40 06             	mov    0x6(%eax),%eax
  80363b:	c1 e2 04             	shl    $0x4,%edx
  80363e:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803644:	89 02                	mov    %eax,(%edx)
  803646:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803649:	8b 40 06             	mov    0x6(%eax),%eax
  80364c:	85 c0                	test   %eax,%eax
  80364e:	74 11                	je     803661 <realloc_block+0x2ba>
  803650:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803653:	8b 40 06             	mov    0x6(%eax),%eax
  803656:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803659:	8b 52 02             	mov    0x2(%edx),%edx
  80365c:	89 50 02             	mov    %edx,0x2(%eax)
  80365f:	eb 19                	jmp    80367a <realloc_block+0x2d3>
  803661:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803664:	8a 00                	mov    (%eax),%al
  803666:	0f b6 d0             	movzbl %al,%edx
  803669:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80366c:	8b 40 02             	mov    0x2(%eax),%eax
  80366f:	c1 e2 04             	shl    $0x4,%edx
  803672:	81 c2 60 50 80 00    	add    $0x805060,%edx
  803678:	89 02                	mov    %eax,(%edx)
  80367a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80367d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803684:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803687:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80368e:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803691:	8a 00                	mov    (%eax),%al
  803693:	0f b6 c0             	movzbl %al,%eax
  803696:	89 c2                	mov    %eax,%edx
  803698:	c1 e2 04             	shl    $0x4,%edx
  80369b:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8036a1:	8b 12                	mov    (%edx),%edx
  8036a3:	4a                   	dec    %edx
  8036a4:	c1 e0 04             	shl    $0x4,%eax
  8036a7:	05 6c 50 80 00       	add    $0x80506c,%eax
  8036ac:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8036ae:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8036b1:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8036b4:	73 06                	jae    8036bc <realloc_block+0x315>
  8036b6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8036b9:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8036bc:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  8036bf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8036c2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8036c5:	0f 8c 10 ff ff ff    	jl     8035db <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  8036cb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8036ce:	83 c0 0a             	add    $0xa,%eax
  8036d1:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8036d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8036d7:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  8036da:	74 23                	je     8036ff <realloc_block+0x358>
  8036dc:	83 ec 0c             	sub    $0xc,%esp
  8036df:	ff 75 08             	pushl  0x8(%ebp)
  8036e2:	e8 bb f5 ff ff       	call   802ca2 <get_block_size>
  8036e7:	83 c4 10             	add    $0x10,%esp
  8036ea:	83 e8 0a             	sub    $0xa,%eax
  8036ed:	83 ec 04             	sub    $0x4,%esp
  8036f0:	50                   	push   %eax
  8036f1:	ff 75 08             	pushl  0x8(%ebp)
  8036f4:	ff 75 c0             	pushl  -0x40(%ebp)
  8036f7:	e8 1c e2 ff ff       	call   801918 <memmove>
  8036fc:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  8036ff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803702:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  803705:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803708:	88 c2                	mov    %al,%dl
  80370a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80370d:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  80370f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803712:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803716:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803719:	eb 52                	jmp    80376d <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  80371b:	83 ec 0c             	sub    $0xc,%esp
  80371e:	ff 75 0c             	pushl  0xc(%ebp)
  803721:	e8 ac f5 ff ff       	call   802cd2 <alloc_block>
  803726:	83 c4 10             	add    $0x10,%esp
  803729:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  80372c:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  803730:	74 36                	je     803768 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803732:	83 ec 0c             	sub    $0xc,%esp
  803735:	ff 75 08             	pushl  0x8(%ebp)
  803738:	e8 65 f5 ff ff       	call   802ca2 <get_block_size>
  80373d:	83 c4 10             	add    $0x10,%esp
  803740:	83 e8 0a             	sub    $0xa,%eax
  803743:	83 ec 04             	sub    $0x4,%esp
  803746:	50                   	push   %eax
  803747:	ff 75 08             	pushl  0x8(%ebp)
  80374a:	ff 75 b8             	pushl  -0x48(%ebp)
  80374d:	e8 4e e1 ff ff       	call   8018a0 <memcpy>
  803752:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  803755:	83 ec 0c             	sub    $0xc,%esp
  803758:	ff 75 08             	pushl  0x8(%ebp)
  80375b:	e8 28 fa ff ff       	call   803188 <free_block>
  803760:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  803763:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803766:	eb 05                	jmp    80376d <realloc_block+0x3c6>
	}
	return NULL;
  803768:	b8 00 00 00 00       	mov    $0x0,%eax

}
  80376d:	c9                   	leave  
  80376e:	c3                   	ret    
  80376f:	90                   	nop

00803770 <__udivdi3>:
  803770:	55                   	push   %ebp
  803771:	57                   	push   %edi
  803772:	56                   	push   %esi
  803773:	53                   	push   %ebx
  803774:	83 ec 1c             	sub    $0x1c,%esp
  803777:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80377b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80377f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803783:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803787:	89 ca                	mov    %ecx,%edx
  803789:	89 f8                	mov    %edi,%eax
  80378b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80378f:	85 f6                	test   %esi,%esi
  803791:	75 2d                	jne    8037c0 <__udivdi3+0x50>
  803793:	39 cf                	cmp    %ecx,%edi
  803795:	77 65                	ja     8037fc <__udivdi3+0x8c>
  803797:	89 fd                	mov    %edi,%ebp
  803799:	85 ff                	test   %edi,%edi
  80379b:	75 0b                	jne    8037a8 <__udivdi3+0x38>
  80379d:	b8 01 00 00 00       	mov    $0x1,%eax
  8037a2:	31 d2                	xor    %edx,%edx
  8037a4:	f7 f7                	div    %edi
  8037a6:	89 c5                	mov    %eax,%ebp
  8037a8:	31 d2                	xor    %edx,%edx
  8037aa:	89 c8                	mov    %ecx,%eax
  8037ac:	f7 f5                	div    %ebp
  8037ae:	89 c1                	mov    %eax,%ecx
  8037b0:	89 d8                	mov    %ebx,%eax
  8037b2:	f7 f5                	div    %ebp
  8037b4:	89 cf                	mov    %ecx,%edi
  8037b6:	89 fa                	mov    %edi,%edx
  8037b8:	83 c4 1c             	add    $0x1c,%esp
  8037bb:	5b                   	pop    %ebx
  8037bc:	5e                   	pop    %esi
  8037bd:	5f                   	pop    %edi
  8037be:	5d                   	pop    %ebp
  8037bf:	c3                   	ret    
  8037c0:	39 ce                	cmp    %ecx,%esi
  8037c2:	77 28                	ja     8037ec <__udivdi3+0x7c>
  8037c4:	0f bd fe             	bsr    %esi,%edi
  8037c7:	83 f7 1f             	xor    $0x1f,%edi
  8037ca:	75 40                	jne    80380c <__udivdi3+0x9c>
  8037cc:	39 ce                	cmp    %ecx,%esi
  8037ce:	72 0a                	jb     8037da <__udivdi3+0x6a>
  8037d0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8037d4:	0f 87 9e 00 00 00    	ja     803878 <__udivdi3+0x108>
  8037da:	b8 01 00 00 00       	mov    $0x1,%eax
  8037df:	89 fa                	mov    %edi,%edx
  8037e1:	83 c4 1c             	add    $0x1c,%esp
  8037e4:	5b                   	pop    %ebx
  8037e5:	5e                   	pop    %esi
  8037e6:	5f                   	pop    %edi
  8037e7:	5d                   	pop    %ebp
  8037e8:	c3                   	ret    
  8037e9:	8d 76 00             	lea    0x0(%esi),%esi
  8037ec:	31 ff                	xor    %edi,%edi
  8037ee:	31 c0                	xor    %eax,%eax
  8037f0:	89 fa                	mov    %edi,%edx
  8037f2:	83 c4 1c             	add    $0x1c,%esp
  8037f5:	5b                   	pop    %ebx
  8037f6:	5e                   	pop    %esi
  8037f7:	5f                   	pop    %edi
  8037f8:	5d                   	pop    %ebp
  8037f9:	c3                   	ret    
  8037fa:	66 90                	xchg   %ax,%ax
  8037fc:	89 d8                	mov    %ebx,%eax
  8037fe:	f7 f7                	div    %edi
  803800:	31 ff                	xor    %edi,%edi
  803802:	89 fa                	mov    %edi,%edx
  803804:	83 c4 1c             	add    $0x1c,%esp
  803807:	5b                   	pop    %ebx
  803808:	5e                   	pop    %esi
  803809:	5f                   	pop    %edi
  80380a:	5d                   	pop    %ebp
  80380b:	c3                   	ret    
  80380c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803811:	89 eb                	mov    %ebp,%ebx
  803813:	29 fb                	sub    %edi,%ebx
  803815:	89 f9                	mov    %edi,%ecx
  803817:	d3 e6                	shl    %cl,%esi
  803819:	89 c5                	mov    %eax,%ebp
  80381b:	88 d9                	mov    %bl,%cl
  80381d:	d3 ed                	shr    %cl,%ebp
  80381f:	89 e9                	mov    %ebp,%ecx
  803821:	09 f1                	or     %esi,%ecx
  803823:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803827:	89 f9                	mov    %edi,%ecx
  803829:	d3 e0                	shl    %cl,%eax
  80382b:	89 c5                	mov    %eax,%ebp
  80382d:	89 d6                	mov    %edx,%esi
  80382f:	88 d9                	mov    %bl,%cl
  803831:	d3 ee                	shr    %cl,%esi
  803833:	89 f9                	mov    %edi,%ecx
  803835:	d3 e2                	shl    %cl,%edx
  803837:	8b 44 24 08          	mov    0x8(%esp),%eax
  80383b:	88 d9                	mov    %bl,%cl
  80383d:	d3 e8                	shr    %cl,%eax
  80383f:	09 c2                	or     %eax,%edx
  803841:	89 d0                	mov    %edx,%eax
  803843:	89 f2                	mov    %esi,%edx
  803845:	f7 74 24 0c          	divl   0xc(%esp)
  803849:	89 d6                	mov    %edx,%esi
  80384b:	89 c3                	mov    %eax,%ebx
  80384d:	f7 e5                	mul    %ebp
  80384f:	39 d6                	cmp    %edx,%esi
  803851:	72 19                	jb     80386c <__udivdi3+0xfc>
  803853:	74 0b                	je     803860 <__udivdi3+0xf0>
  803855:	89 d8                	mov    %ebx,%eax
  803857:	31 ff                	xor    %edi,%edi
  803859:	e9 58 ff ff ff       	jmp    8037b6 <__udivdi3+0x46>
  80385e:	66 90                	xchg   %ax,%ax
  803860:	8b 54 24 08          	mov    0x8(%esp),%edx
  803864:	89 f9                	mov    %edi,%ecx
  803866:	d3 e2                	shl    %cl,%edx
  803868:	39 c2                	cmp    %eax,%edx
  80386a:	73 e9                	jae    803855 <__udivdi3+0xe5>
  80386c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80386f:	31 ff                	xor    %edi,%edi
  803871:	e9 40 ff ff ff       	jmp    8037b6 <__udivdi3+0x46>
  803876:	66 90                	xchg   %ax,%ax
  803878:	31 c0                	xor    %eax,%eax
  80387a:	e9 37 ff ff ff       	jmp    8037b6 <__udivdi3+0x46>
  80387f:	90                   	nop

00803880 <__umoddi3>:
  803880:	55                   	push   %ebp
  803881:	57                   	push   %edi
  803882:	56                   	push   %esi
  803883:	53                   	push   %ebx
  803884:	83 ec 1c             	sub    $0x1c,%esp
  803887:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80388b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80388f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803893:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803897:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80389b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80389f:	89 f3                	mov    %esi,%ebx
  8038a1:	89 fa                	mov    %edi,%edx
  8038a3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8038a7:	89 34 24             	mov    %esi,(%esp)
  8038aa:	85 c0                	test   %eax,%eax
  8038ac:	75 1a                	jne    8038c8 <__umoddi3+0x48>
  8038ae:	39 f7                	cmp    %esi,%edi
  8038b0:	0f 86 a2 00 00 00    	jbe    803958 <__umoddi3+0xd8>
  8038b6:	89 c8                	mov    %ecx,%eax
  8038b8:	89 f2                	mov    %esi,%edx
  8038ba:	f7 f7                	div    %edi
  8038bc:	89 d0                	mov    %edx,%eax
  8038be:	31 d2                	xor    %edx,%edx
  8038c0:	83 c4 1c             	add    $0x1c,%esp
  8038c3:	5b                   	pop    %ebx
  8038c4:	5e                   	pop    %esi
  8038c5:	5f                   	pop    %edi
  8038c6:	5d                   	pop    %ebp
  8038c7:	c3                   	ret    
  8038c8:	39 f0                	cmp    %esi,%eax
  8038ca:	0f 87 ac 00 00 00    	ja     80397c <__umoddi3+0xfc>
  8038d0:	0f bd e8             	bsr    %eax,%ebp
  8038d3:	83 f5 1f             	xor    $0x1f,%ebp
  8038d6:	0f 84 ac 00 00 00    	je     803988 <__umoddi3+0x108>
  8038dc:	bf 20 00 00 00       	mov    $0x20,%edi
  8038e1:	29 ef                	sub    %ebp,%edi
  8038e3:	89 fe                	mov    %edi,%esi
  8038e5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8038e9:	89 e9                	mov    %ebp,%ecx
  8038eb:	d3 e0                	shl    %cl,%eax
  8038ed:	89 d7                	mov    %edx,%edi
  8038ef:	89 f1                	mov    %esi,%ecx
  8038f1:	d3 ef                	shr    %cl,%edi
  8038f3:	09 c7                	or     %eax,%edi
  8038f5:	89 e9                	mov    %ebp,%ecx
  8038f7:	d3 e2                	shl    %cl,%edx
  8038f9:	89 14 24             	mov    %edx,(%esp)
  8038fc:	89 d8                	mov    %ebx,%eax
  8038fe:	d3 e0                	shl    %cl,%eax
  803900:	89 c2                	mov    %eax,%edx
  803902:	8b 44 24 08          	mov    0x8(%esp),%eax
  803906:	d3 e0                	shl    %cl,%eax
  803908:	89 44 24 04          	mov    %eax,0x4(%esp)
  80390c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803910:	89 f1                	mov    %esi,%ecx
  803912:	d3 e8                	shr    %cl,%eax
  803914:	09 d0                	or     %edx,%eax
  803916:	d3 eb                	shr    %cl,%ebx
  803918:	89 da                	mov    %ebx,%edx
  80391a:	f7 f7                	div    %edi
  80391c:	89 d3                	mov    %edx,%ebx
  80391e:	f7 24 24             	mull   (%esp)
  803921:	89 c6                	mov    %eax,%esi
  803923:	89 d1                	mov    %edx,%ecx
  803925:	39 d3                	cmp    %edx,%ebx
  803927:	0f 82 87 00 00 00    	jb     8039b4 <__umoddi3+0x134>
  80392d:	0f 84 91 00 00 00    	je     8039c4 <__umoddi3+0x144>
  803933:	8b 54 24 04          	mov    0x4(%esp),%edx
  803937:	29 f2                	sub    %esi,%edx
  803939:	19 cb                	sbb    %ecx,%ebx
  80393b:	89 d8                	mov    %ebx,%eax
  80393d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803941:	d3 e0                	shl    %cl,%eax
  803943:	89 e9                	mov    %ebp,%ecx
  803945:	d3 ea                	shr    %cl,%edx
  803947:	09 d0                	or     %edx,%eax
  803949:	89 e9                	mov    %ebp,%ecx
  80394b:	d3 eb                	shr    %cl,%ebx
  80394d:	89 da                	mov    %ebx,%edx
  80394f:	83 c4 1c             	add    $0x1c,%esp
  803952:	5b                   	pop    %ebx
  803953:	5e                   	pop    %esi
  803954:	5f                   	pop    %edi
  803955:	5d                   	pop    %ebp
  803956:	c3                   	ret    
  803957:	90                   	nop
  803958:	89 fd                	mov    %edi,%ebp
  80395a:	85 ff                	test   %edi,%edi
  80395c:	75 0b                	jne    803969 <__umoddi3+0xe9>
  80395e:	b8 01 00 00 00       	mov    $0x1,%eax
  803963:	31 d2                	xor    %edx,%edx
  803965:	f7 f7                	div    %edi
  803967:	89 c5                	mov    %eax,%ebp
  803969:	89 f0                	mov    %esi,%eax
  80396b:	31 d2                	xor    %edx,%edx
  80396d:	f7 f5                	div    %ebp
  80396f:	89 c8                	mov    %ecx,%eax
  803971:	f7 f5                	div    %ebp
  803973:	89 d0                	mov    %edx,%eax
  803975:	e9 44 ff ff ff       	jmp    8038be <__umoddi3+0x3e>
  80397a:	66 90                	xchg   %ax,%ax
  80397c:	89 c8                	mov    %ecx,%eax
  80397e:	89 f2                	mov    %esi,%edx
  803980:	83 c4 1c             	add    $0x1c,%esp
  803983:	5b                   	pop    %ebx
  803984:	5e                   	pop    %esi
  803985:	5f                   	pop    %edi
  803986:	5d                   	pop    %ebp
  803987:	c3                   	ret    
  803988:	3b 04 24             	cmp    (%esp),%eax
  80398b:	72 06                	jb     803993 <__umoddi3+0x113>
  80398d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803991:	77 0f                	ja     8039a2 <__umoddi3+0x122>
  803993:	89 f2                	mov    %esi,%edx
  803995:	29 f9                	sub    %edi,%ecx
  803997:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80399b:	89 14 24             	mov    %edx,(%esp)
  80399e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8039a2:	8b 44 24 04          	mov    0x4(%esp),%eax
  8039a6:	8b 14 24             	mov    (%esp),%edx
  8039a9:	83 c4 1c             	add    $0x1c,%esp
  8039ac:	5b                   	pop    %ebx
  8039ad:	5e                   	pop    %esi
  8039ae:	5f                   	pop    %edi
  8039af:	5d                   	pop    %ebp
  8039b0:	c3                   	ret    
  8039b1:	8d 76 00             	lea    0x0(%esi),%esi
  8039b4:	2b 04 24             	sub    (%esp),%eax
  8039b7:	19 fa                	sbb    %edi,%edx
  8039b9:	89 d1                	mov    %edx,%ecx
  8039bb:	89 c6                	mov    %eax,%esi
  8039bd:	e9 71 ff ff ff       	jmp    803933 <__umoddi3+0xb3>
  8039c2:	66 90                	xchg   %ax,%ax
  8039c4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8039c8:	72 ea                	jb     8039b4 <__umoddi3+0x134>
  8039ca:	89 d9                	mov    %ebx,%ecx
  8039cc:	e9 62 ff ff ff       	jmp    803933 <__umoddi3+0xb3>
