
obj/user/ef_mergesort_leakage:     file format elf32-i386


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
  800031:	e8 4e 07 00 00       	call   800784 <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
void Merge(int* A, int p, int q, int r);

uint32 CheckSorted(int *Elements, int NumOfElements);

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 28 01 00 00    	sub    $0x128,%esp
	char Line[255] ;
	char Chose ;
	int numOfRep = 0;
  800041:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
	do
	{
		numOfRep++ ;
  800048:	ff 45 f0             	incl   -0x10(%ebp)
		//2012: lock the interrupt
		sys_lock_cons();
  80004b:	e8 b0 23 00 00       	call   802400 <sys_lock_cons>

		cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 c0 36 80 00       	push   $0x8036c0
  800058:	e8 72 0c 00 00       	call   800ccf <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 c2 36 80 00       	push   $0x8036c2
  800068:	e8 62 0c 00 00       	call   800ccf <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 d8 36 80 00       	push   $0x8036d8
  800078:	e8 52 0c 00 00       	call   800ccf <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 c2 36 80 00       	push   $0x8036c2
  800088:	e8 42 0c 00 00       	call   800ccf <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 c0 36 80 00       	push   $0x8036c0
  800098:	e8 32 0c 00 00       	call   800ccf <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
		cprintf("Enter the number of elements: ");
  8000a0:	83 ec 0c             	sub    $0xc,%esp
  8000a3:	68 f0 36 80 00       	push   $0x8036f0
  8000a8:	e8 22 0c 00 00       	call   800ccf <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp

		int NumOfElements ;

		if (numOfRep == 1)
  8000b0:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  8000b4:	75 09                	jne    8000bf <_main+0x87>
			NumOfElements = 32;
  8000b6:	c7 45 ec 20 00 00 00 	movl   $0x20,-0x14(%ebp)
  8000bd:	eb 0d                	jmp    8000cc <_main+0x94>
		else if (numOfRep == 2)
  8000bf:	83 7d f0 02          	cmpl   $0x2,-0x10(%ebp)
  8000c3:	75 07                	jne    8000cc <_main+0x94>
			NumOfElements = 32;
  8000c5:	c7 45 ec 20 00 00 00 	movl   $0x20,-0x14(%ebp)

		cprintf("%d\n", NumOfElements) ;
  8000cc:	83 ec 08             	sub    $0x8,%esp
  8000cf:	ff 75 ec             	pushl  -0x14(%ebp)
  8000d2:	68 0f 37 80 00       	push   $0x80370f
  8000d7:	e8 f3 0b 00 00       	call   800ccf <cprintf>
  8000dc:	83 c4 10             	add    $0x10,%esp

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  8000df:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000e2:	c1 e0 02             	shl    $0x2,%eax
  8000e5:	83 ec 0c             	sub    $0xc,%esp
  8000e8:	50                   	push   %eax
  8000e9:	e8 d3 1c 00 00       	call   801dc1 <malloc>
  8000ee:	83 c4 10             	add    $0x10,%esp
  8000f1:	89 45 e8             	mov    %eax,-0x18(%ebp)
		cprintf("Chose the initialization method:\n") ;
  8000f4:	83 ec 0c             	sub    $0xc,%esp
  8000f7:	68 14 37 80 00       	push   $0x803714
  8000fc:	e8 ce 0b 00 00       	call   800ccf <cprintf>
  800101:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  800104:	83 ec 0c             	sub    $0xc,%esp
  800107:	68 36 37 80 00       	push   $0x803736
  80010c:	e8 be 0b 00 00       	call   800ccf <cprintf>
  800111:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	68 44 37 80 00       	push   $0x803744
  80011c:	e8 ae 0b 00 00       	call   800ccf <cprintf>
  800121:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800124:	83 ec 0c             	sub    $0xc,%esp
  800127:	68 53 37 80 00       	push   $0x803753
  80012c:	e8 9e 0b 00 00       	call   800ccf <cprintf>
  800131:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800134:	83 ec 0c             	sub    $0xc,%esp
  800137:	68 63 37 80 00       	push   $0x803763
  80013c:	e8 8e 0b 00 00       	call   800ccf <cprintf>
  800141:	83 c4 10             	add    $0x10,%esp
			if (numOfRep == 1)
  800144:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  800148:	75 06                	jne    800150 <_main+0x118>
				Chose = 'a' ;
  80014a:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
  80014e:	eb 0a                	jmp    80015a <_main+0x122>
			else if (numOfRep == 2)
  800150:	83 7d f0 02          	cmpl   $0x2,-0x10(%ebp)
  800154:	75 04                	jne    80015a <_main+0x122>
				Chose = 'c' ;
  800156:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
			cputchar(Chose);
  80015a:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80015e:	83 ec 0c             	sub    $0xc,%esp
  800161:	50                   	push   %eax
  800162:	e8 db 05 00 00       	call   800742 <cputchar>
  800167:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  80016a:	83 ec 0c             	sub    $0xc,%esp
  80016d:	6a 0a                	push   $0xa
  80016f:	e8 ce 05 00 00       	call   800742 <cputchar>
  800174:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800177:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  80017b:	74 0c                	je     800189 <_main+0x151>
  80017d:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800181:	74 06                	je     800189 <_main+0x151>
  800183:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800187:	75 ab                	jne    800134 <_main+0xfc>

		//2012: lock the interrupt
		sys_unlock_cons();
  800189:	e8 8c 22 00 00       	call   80241a <sys_unlock_cons>

		int  i ;
		switch (Chose)
  80018e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800192:	83 f8 62             	cmp    $0x62,%eax
  800195:	74 1d                	je     8001b4 <_main+0x17c>
  800197:	83 f8 63             	cmp    $0x63,%eax
  80019a:	74 2b                	je     8001c7 <_main+0x18f>
  80019c:	83 f8 61             	cmp    $0x61,%eax
  80019f:	75 39                	jne    8001da <_main+0x1a2>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  8001a1:	83 ec 08             	sub    $0x8,%esp
  8001a4:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a7:	ff 75 e8             	pushl  -0x18(%ebp)
  8001aa:	e8 f9 01 00 00       	call   8003a8 <InitializeAscending>
  8001af:	83 c4 10             	add    $0x10,%esp
			break ;
  8001b2:	eb 37                	jmp    8001eb <_main+0x1b3>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  8001b4:	83 ec 08             	sub    $0x8,%esp
  8001b7:	ff 75 ec             	pushl  -0x14(%ebp)
  8001ba:	ff 75 e8             	pushl  -0x18(%ebp)
  8001bd:	e8 17 02 00 00       	call   8003d9 <InitializeIdentical>
  8001c2:	83 c4 10             	add    $0x10,%esp
			break ;
  8001c5:	eb 24                	jmp    8001eb <_main+0x1b3>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  8001c7:	83 ec 08             	sub    $0x8,%esp
  8001ca:	ff 75 ec             	pushl  -0x14(%ebp)
  8001cd:	ff 75 e8             	pushl  -0x18(%ebp)
  8001d0:	e8 39 02 00 00       	call   80040e <InitializeSemiRandom>
  8001d5:	83 c4 10             	add    $0x10,%esp
			break ;
  8001d8:	eb 11                	jmp    8001eb <_main+0x1b3>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001da:	83 ec 08             	sub    $0x8,%esp
  8001dd:	ff 75 ec             	pushl  -0x14(%ebp)
  8001e0:	ff 75 e8             	pushl  -0x18(%ebp)
  8001e3:	e8 26 02 00 00       	call   80040e <InitializeSemiRandom>
  8001e8:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001eb:	83 ec 04             	sub    $0x4,%esp
  8001ee:	ff 75 ec             	pushl  -0x14(%ebp)
  8001f1:	6a 01                	push   $0x1
  8001f3:	ff 75 e8             	pushl  -0x18(%ebp)
  8001f6:	e8 f2 02 00 00       	call   8004ed <MSort>
  8001fb:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001fe:	e8 fd 21 00 00       	call   802400 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  800203:	83 ec 0c             	sub    $0xc,%esp
  800206:	68 6c 37 80 00       	push   $0x80376c
  80020b:	e8 bf 0a 00 00       	call   800ccf <cprintf>
  800210:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  800213:	e8 02 22 00 00       	call   80241a <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  800218:	83 ec 08             	sub    $0x8,%esp
  80021b:	ff 75 ec             	pushl  -0x14(%ebp)
  80021e:	ff 75 e8             	pushl  -0x18(%ebp)
  800221:	e8 d8 00 00 00       	call   8002fe <CheckSorted>
  800226:	83 c4 10             	add    $0x10,%esp
  800229:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  80022c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800230:	75 14                	jne    800246 <_main+0x20e>
  800232:	83 ec 04             	sub    $0x4,%esp
  800235:	68 a0 37 80 00       	push   $0x8037a0
  80023a:	6a 58                	push   $0x58
  80023c:	68 c2 37 80 00       	push   $0x8037c2
  800241:	e8 bb 07 00 00       	call   800a01 <_panic>
		else
		{
			sys_lock_cons();
  800246:	e8 b5 21 00 00       	call   802400 <sys_lock_cons>
			cprintf("===============================================\n") ;
  80024b:	83 ec 0c             	sub    $0xc,%esp
  80024e:	68 e0 37 80 00       	push   $0x8037e0
  800253:	e8 77 0a 00 00       	call   800ccf <cprintf>
  800258:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  80025b:	83 ec 0c             	sub    $0xc,%esp
  80025e:	68 14 38 80 00       	push   $0x803814
  800263:	e8 67 0a 00 00       	call   800ccf <cprintf>
  800268:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  80026b:	83 ec 0c             	sub    $0xc,%esp
  80026e:	68 48 38 80 00       	push   $0x803848
  800273:	e8 57 0a 00 00       	call   800ccf <cprintf>
  800278:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  80027b:	e8 9a 21 00 00       	call   80241a <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800280:	e8 7b 21 00 00       	call   802400 <sys_lock_cons>
		Chose = 0 ;
  800285:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
		while (Chose != 'y' && Chose != 'n')
  800289:	eb 50                	jmp    8002db <_main+0x2a3>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  80028b:	83 ec 0c             	sub    $0xc,%esp
  80028e:	68 7a 38 80 00       	push   $0x80387a
  800293:	e8 37 0a 00 00       	call   800ccf <cprintf>
  800298:	83 c4 10             	add    $0x10,%esp
			if (numOfRep == 1)
  80029b:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  80029f:	75 06                	jne    8002a7 <_main+0x26f>
				Chose = 'y' ;
  8002a1:	c6 45 f7 79          	movb   $0x79,-0x9(%ebp)
  8002a5:	eb 0a                	jmp    8002b1 <_main+0x279>
			else if (numOfRep == 2)
  8002a7:	83 7d f0 02          	cmpl   $0x2,-0x10(%ebp)
  8002ab:	75 04                	jne    8002b1 <_main+0x279>
				Chose = 'n' ;
  8002ad:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
			cputchar(Chose);
  8002b1:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8002b5:	83 ec 0c             	sub    $0xc,%esp
  8002b8:	50                   	push   %eax
  8002b9:	e8 84 04 00 00       	call   800742 <cputchar>
  8002be:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  8002c1:	83 ec 0c             	sub    $0xc,%esp
  8002c4:	6a 0a                	push   $0xa
  8002c6:	e8 77 04 00 00       	call   800742 <cputchar>
  8002cb:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  8002ce:	83 ec 0c             	sub    $0xc,%esp
  8002d1:	6a 0a                	push   $0xa
  8002d3:	e8 6a 04 00 00       	call   800742 <cputchar>
  8002d8:	83 c4 10             	add    $0x10,%esp

		//free(Elements) ;

		sys_lock_cons();
		Chose = 0 ;
		while (Chose != 'y' && Chose != 'n')
  8002db:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002df:	74 06                	je     8002e7 <_main+0x2af>
  8002e1:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  8002e5:	75 a4                	jne    80028b <_main+0x253>
				Chose = 'n' ;
			cputchar(Chose);
			cputchar('\n');
			cputchar('\n');
		}
		sys_unlock_cons();
  8002e7:	e8 2e 21 00 00       	call   80241a <sys_unlock_cons>

	} while (Chose == 'y');
  8002ec:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002f0:	0f 84 52 fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002f6:	e8 85 24 00 00       	call   802780 <inctst>

}
  8002fb:	90                   	nop
  8002fc:	c9                   	leave  
  8002fd:	c3                   	ret    

008002fe <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002fe:	55                   	push   %ebp
  8002ff:	89 e5                	mov    %esp,%ebp
  800301:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  800304:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  80030b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  800312:	eb 33                	jmp    800347 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  800314:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800317:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80031e:	8b 45 08             	mov    0x8(%ebp),%eax
  800321:	01 d0                	add    %edx,%eax
  800323:	8b 10                	mov    (%eax),%edx
  800325:	8b 45 f8             	mov    -0x8(%ebp),%eax
  800328:	40                   	inc    %eax
  800329:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800330:	8b 45 08             	mov    0x8(%ebp),%eax
  800333:	01 c8                	add    %ecx,%eax
  800335:	8b 00                	mov    (%eax),%eax
  800337:	39 c2                	cmp    %eax,%edx
  800339:	7e 09                	jle    800344 <CheckSorted+0x46>
		{
			Sorted = 0 ;
  80033b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  800342:	eb 0c                	jmp    800350 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  800344:	ff 45 f8             	incl   -0x8(%ebp)
  800347:	8b 45 0c             	mov    0xc(%ebp),%eax
  80034a:	48                   	dec    %eax
  80034b:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80034e:	7f c4                	jg     800314 <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800350:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800353:	c9                   	leave  
  800354:	c3                   	ret    

00800355 <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  800355:	55                   	push   %ebp
  800356:	89 e5                	mov    %esp,%ebp
  800358:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  80035b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80035e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800365:	8b 45 08             	mov    0x8(%ebp),%eax
  800368:	01 d0                	add    %edx,%eax
  80036a:	8b 00                	mov    (%eax),%eax
  80036c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  80036f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800372:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800379:	8b 45 08             	mov    0x8(%ebp),%eax
  80037c:	01 c2                	add    %eax,%edx
  80037e:	8b 45 10             	mov    0x10(%ebp),%eax
  800381:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800388:	8b 45 08             	mov    0x8(%ebp),%eax
  80038b:	01 c8                	add    %ecx,%eax
  80038d:	8b 00                	mov    (%eax),%eax
  80038f:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800391:	8b 45 10             	mov    0x10(%ebp),%eax
  800394:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80039b:	8b 45 08             	mov    0x8(%ebp),%eax
  80039e:	01 c2                	add    %eax,%edx
  8003a0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003a3:	89 02                	mov    %eax,(%edx)
}
  8003a5:	90                   	nop
  8003a6:	c9                   	leave  
  8003a7:	c3                   	ret    

008003a8 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  8003a8:	55                   	push   %ebp
  8003a9:	89 e5                	mov    %esp,%ebp
  8003ab:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003ae:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003b5:	eb 17                	jmp    8003ce <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  8003b7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003ba:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8003c4:	01 c2                	add    %eax,%edx
  8003c6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003c9:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003cb:	ff 45 fc             	incl   -0x4(%ebp)
  8003ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003d1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003d4:	7c e1                	jl     8003b7 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  8003d6:	90                   	nop
  8003d7:	c9                   	leave  
  8003d8:	c3                   	ret    

008003d9 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  8003d9:	55                   	push   %ebp
  8003da:	89 e5                	mov    %esp,%ebp
  8003dc:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003df:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003e6:	eb 1b                	jmp    800403 <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8003e8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003eb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8003f5:	01 c2                	add    %eax,%edx
  8003f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003fa:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003fd:	48                   	dec    %eax
  8003fe:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800400:	ff 45 fc             	incl   -0x4(%ebp)
  800403:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800406:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800409:	7c dd                	jl     8003e8 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  80040b:	90                   	nop
  80040c:	c9                   	leave  
  80040d:	c3                   	ret    

0080040e <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  80040e:	55                   	push   %ebp
  80040f:	89 e5                	mov    %esp,%ebp
  800411:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  800414:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800417:	b8 56 55 55 55       	mov    $0x55555556,%eax
  80041c:	f7 e9                	imul   %ecx
  80041e:	c1 f9 1f             	sar    $0x1f,%ecx
  800421:	89 d0                	mov    %edx,%eax
  800423:	29 c8                	sub    %ecx,%eax
  800425:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  800428:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  80042c:	75 07                	jne    800435 <InitializeSemiRandom+0x27>
			Repetition = 3;
  80042e:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  800435:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80043c:	eb 1e                	jmp    80045c <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  80043e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800441:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800448:	8b 45 08             	mov    0x8(%ebp),%eax
  80044b:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80044e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800451:	99                   	cltd   
  800452:	f7 7d f8             	idivl  -0x8(%ebp)
  800455:	89 d0                	mov    %edx,%eax
  800457:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800459:	ff 45 fc             	incl   -0x4(%ebp)
  80045c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80045f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800462:	7c da                	jl     80043e <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  800464:	90                   	nop
  800465:	c9                   	leave  
  800466:	c3                   	ret    

00800467 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800467:	55                   	push   %ebp
  800468:	89 e5                	mov    %esp,%ebp
  80046a:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  80046d:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800474:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  80047b:	eb 42                	jmp    8004bf <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  80047d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800480:	99                   	cltd   
  800481:	f7 7d f0             	idivl  -0x10(%ebp)
  800484:	89 d0                	mov    %edx,%eax
  800486:	85 c0                	test   %eax,%eax
  800488:	75 10                	jne    80049a <PrintElements+0x33>
			cprintf("\n");
  80048a:	83 ec 0c             	sub    $0xc,%esp
  80048d:	68 c0 36 80 00       	push   $0x8036c0
  800492:	e8 38 08 00 00       	call   800ccf <cprintf>
  800497:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  80049a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80049d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a7:	01 d0                	add    %edx,%eax
  8004a9:	8b 00                	mov    (%eax),%eax
  8004ab:	83 ec 08             	sub    $0x8,%esp
  8004ae:	50                   	push   %eax
  8004af:	68 98 38 80 00       	push   $0x803898
  8004b4:	e8 16 08 00 00       	call   800ccf <cprintf>
  8004b9:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  8004bc:	ff 45 f4             	incl   -0xc(%ebp)
  8004bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004c2:	48                   	dec    %eax
  8004c3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8004c6:	7f b5                	jg     80047d <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  8004c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004cb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8004d5:	01 d0                	add    %edx,%eax
  8004d7:	8b 00                	mov    (%eax),%eax
  8004d9:	83 ec 08             	sub    $0x8,%esp
  8004dc:	50                   	push   %eax
  8004dd:	68 0f 37 80 00       	push   $0x80370f
  8004e2:	e8 e8 07 00 00       	call   800ccf <cprintf>
  8004e7:	83 c4 10             	add    $0x10,%esp

}
  8004ea:	90                   	nop
  8004eb:	c9                   	leave  
  8004ec:	c3                   	ret    

008004ed <MSort>:


void MSort(int* A, int p, int r)
{
  8004ed:	55                   	push   %ebp
  8004ee:	89 e5                	mov    %esp,%ebp
  8004f0:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  8004f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004f6:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004f9:	7d 54                	jge    80054f <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004fb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004fe:	8b 45 10             	mov    0x10(%ebp),%eax
  800501:	01 d0                	add    %edx,%eax
  800503:	89 c2                	mov    %eax,%edx
  800505:	c1 ea 1f             	shr    $0x1f,%edx
  800508:	01 d0                	add    %edx,%eax
  80050a:	d1 f8                	sar    %eax
  80050c:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  80050f:	83 ec 04             	sub    $0x4,%esp
  800512:	ff 75 f4             	pushl  -0xc(%ebp)
  800515:	ff 75 0c             	pushl  0xc(%ebp)
  800518:	ff 75 08             	pushl  0x8(%ebp)
  80051b:	e8 cd ff ff ff       	call   8004ed <MSort>
  800520:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  800523:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800526:	40                   	inc    %eax
  800527:	83 ec 04             	sub    $0x4,%esp
  80052a:	ff 75 10             	pushl  0x10(%ebp)
  80052d:	50                   	push   %eax
  80052e:	ff 75 08             	pushl  0x8(%ebp)
  800531:	e8 b7 ff ff ff       	call   8004ed <MSort>
  800536:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  800539:	ff 75 10             	pushl  0x10(%ebp)
  80053c:	ff 75 f4             	pushl  -0xc(%ebp)
  80053f:	ff 75 0c             	pushl  0xc(%ebp)
  800542:	ff 75 08             	pushl  0x8(%ebp)
  800545:	e8 08 00 00 00       	call   800552 <Merge>
  80054a:	83 c4 10             	add    $0x10,%esp
  80054d:	eb 01                	jmp    800550 <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  80054f:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  800550:	c9                   	leave  
  800551:	c3                   	ret    

00800552 <Merge>:

void Merge(int* A, int p, int q, int r)
{
  800552:	55                   	push   %ebp
  800553:	89 e5                	mov    %esp,%ebp
  800555:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  800558:	8b 45 10             	mov    0x10(%ebp),%eax
  80055b:	2b 45 0c             	sub    0xc(%ebp),%eax
  80055e:	40                   	inc    %eax
  80055f:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  800562:	8b 45 14             	mov    0x14(%ebp),%eax
  800565:	2b 45 10             	sub    0x10(%ebp),%eax
  800568:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  80056b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  800572:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  800579:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80057c:	c1 e0 02             	shl    $0x2,%eax
  80057f:	83 ec 0c             	sub    $0xc,%esp
  800582:	50                   	push   %eax
  800583:	e8 39 18 00 00       	call   801dc1 <malloc>
  800588:	83 c4 10             	add    $0x10,%esp
  80058b:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  80058e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800591:	c1 e0 02             	shl    $0x2,%eax
  800594:	83 ec 0c             	sub    $0xc,%esp
  800597:	50                   	push   %eax
  800598:	e8 24 18 00 00       	call   801dc1 <malloc>
  80059d:	83 c4 10             	add    $0x10,%esp
  8005a0:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  8005a3:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  8005aa:	eb 2f                	jmp    8005db <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  8005ac:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8005af:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005b6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005b9:	01 c2                	add    %eax,%edx
  8005bb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8005be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8005c1:	01 c8                	add    %ecx,%eax
  8005c3:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8005c8:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8005d2:	01 c8                	add    %ecx,%eax
  8005d4:	8b 00                	mov    (%eax),%eax
  8005d6:	89 02                	mov    %eax,(%edx)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  8005d8:	ff 45 ec             	incl   -0x14(%ebp)
  8005db:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8005de:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005e1:	7c c9                	jl     8005ac <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005e3:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005ea:	eb 2a                	jmp    800616 <Merge+0xc4>
	{
		Right[j] = A[q + j];
  8005ec:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005ef:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005f6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005f9:	01 c2                	add    %eax,%edx
  8005fb:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8005fe:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800601:	01 c8                	add    %ecx,%eax
  800603:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80060a:	8b 45 08             	mov    0x8(%ebp),%eax
  80060d:	01 c8                	add    %ecx,%eax
  80060f:	8b 00                	mov    (%eax),%eax
  800611:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  800613:	ff 45 e8             	incl   -0x18(%ebp)
  800616:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800619:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80061c:	7c ce                	jl     8005ec <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  80061e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800621:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800624:	e9 0a 01 00 00       	jmp    800733 <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  800629:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80062c:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80062f:	0f 8d 95 00 00 00    	jge    8006ca <Merge+0x178>
  800635:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800638:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80063b:	0f 8d 89 00 00 00    	jge    8006ca <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800641:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800644:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80064b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80064e:	01 d0                	add    %edx,%eax
  800650:	8b 10                	mov    (%eax),%edx
  800652:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800655:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80065c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80065f:	01 c8                	add    %ecx,%eax
  800661:	8b 00                	mov    (%eax),%eax
  800663:	39 c2                	cmp    %eax,%edx
  800665:	7d 33                	jge    80069a <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  800667:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80066a:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80066f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800676:	8b 45 08             	mov    0x8(%ebp),%eax
  800679:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80067c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80067f:	8d 50 01             	lea    0x1(%eax),%edx
  800682:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800685:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80068c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80068f:	01 d0                	add    %edx,%eax
  800691:	8b 00                	mov    (%eax),%eax
  800693:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800695:	e9 96 00 00 00       	jmp    800730 <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  80069a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80069d:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006a2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8006ac:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006b2:	8d 50 01             	lea    0x1(%eax),%edx
  8006b5:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006b8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006bf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006c2:	01 d0                	add    %edx,%eax
  8006c4:	8b 00                	mov    (%eax),%eax
  8006c6:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8006c8:	eb 66                	jmp    800730 <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  8006ca:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006cd:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8006d0:	7d 30                	jge    800702 <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  8006d2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006d5:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006da:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8006e4:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006ea:	8d 50 01             	lea    0x1(%eax),%edx
  8006ed:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8006f0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006f7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006fa:	01 d0                	add    %edx,%eax
  8006fc:	8b 00                	mov    (%eax),%eax
  8006fe:	89 01                	mov    %eax,(%ecx)
  800700:	eb 2e                	jmp    800730 <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  800702:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800705:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80070a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800711:	8b 45 08             	mov    0x8(%ebp),%eax
  800714:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800717:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80071a:	8d 50 01             	lea    0x1(%eax),%edx
  80071d:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800720:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800727:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80072a:	01 d0                	add    %edx,%eax
  80072c:	8b 00                	mov    (%eax),%eax
  80072e:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  800730:	ff 45 e4             	incl   -0x1c(%ebp)
  800733:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800736:	3b 45 14             	cmp    0x14(%ebp),%eax
  800739:	0f 8e ea fe ff ff    	jle    800629 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

}
  80073f:	90                   	nop
  800740:	c9                   	leave  
  800741:	c3                   	ret    

00800742 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  800742:	55                   	push   %ebp
  800743:	89 e5                	mov    %esp,%ebp
  800745:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  800748:	8b 45 08             	mov    0x8(%ebp),%eax
  80074b:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  80074e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800752:	83 ec 0c             	sub    $0xc,%esp
  800755:	50                   	push   %eax
  800756:	e8 ed 1d 00 00       	call   802548 <sys_cputc>
  80075b:	83 c4 10             	add    $0x10,%esp
}
  80075e:	90                   	nop
  80075f:	c9                   	leave  
  800760:	c3                   	ret    

00800761 <getchar>:


int
getchar(void)
{
  800761:	55                   	push   %ebp
  800762:	89 e5                	mov    %esp,%ebp
  800764:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  800767:	e8 7b 1c 00 00       	call   8023e7 <sys_cgetc>
  80076c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80076f:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800773:	74 f2                	je     800767 <getchar+0x6>
	return c;
  800775:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800778:	c9                   	leave  
  800779:	c3                   	ret    

0080077a <iscons>:

int iscons(int fdnum)
{
  80077a:	55                   	push   %ebp
  80077b:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  80077d:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800782:	5d                   	pop    %ebp
  800783:	c3                   	ret    

00800784 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800784:	55                   	push   %ebp
  800785:	89 e5                	mov    %esp,%ebp
  800787:	57                   	push   %edi
  800788:	56                   	push   %esi
  800789:	53                   	push   %ebx
  80078a:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800790:	e8 e3 1e 00 00       	call   802678 <sys_getenvindex>
  800795:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800798:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80079b:	89 d0                	mov    %edx,%eax
  80079d:	c1 e0 03             	shl    $0x3,%eax
  8007a0:	01 d0                	add    %edx,%eax
  8007a2:	c1 e0 07             	shl    $0x7,%eax
  8007a5:	01 d0                	add    %edx,%eax
  8007a7:	c1 e0 02             	shl    $0x2,%eax
  8007aa:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8007af:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8007b4:	a1 24 50 80 00       	mov    0x805024,%eax
  8007b9:	8a 40 18             	mov    0x18(%eax),%al
  8007bc:	84 c0                	test   %al,%al
  8007be:	74 0d                	je     8007cd <libmain+0x49>
		binaryname = myEnv->prog_name;
  8007c0:	a1 24 50 80 00       	mov    0x805024,%eax
  8007c5:	83 c0 18             	add    $0x18,%eax
  8007c8:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8007cd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8007d1:	7e 0a                	jle    8007dd <libmain+0x59>
		binaryname = argv[0];
  8007d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007d6:	8b 00                	mov    (%eax),%eax
  8007d8:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  8007dd:	83 ec 08             	sub    $0x8,%esp
  8007e0:	ff 75 0c             	pushl  0xc(%ebp)
  8007e3:	ff 75 08             	pushl  0x8(%ebp)
  8007e6:	e8 4d f8 ff ff       	call   800038 <_main>
  8007eb:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007ee:	a1 00 50 80 00       	mov    0x805000,%eax
  8007f3:	85 c0                	test   %eax,%eax
  8007f5:	0f 84 d4 01 00 00    	je     8009cf <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007fb:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800801:	bb 1b 3a 80 00       	mov    $0x803a1b,%ebx
  800806:	ba 0e 00 00 00       	mov    $0xe,%edx
  80080b:	89 c7                	mov    %eax,%edi
  80080d:	89 de                	mov    %ebx,%esi
  80080f:	89 d1                	mov    %edx,%ecx
  800811:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800813:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800819:	b9 56 00 00 00       	mov    $0x56,%ecx
  80081e:	b0 00                	mov    $0x0,%al
  800820:	89 d7                	mov    %edx,%edi
  800822:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  800824:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  80082b:	8d 45 d8             	lea    -0x28(%ebp),%eax
  80082e:	83 ec 08             	sub    $0x8,%esp
  800831:	50                   	push   %eax
  800832:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800838:	50                   	push   %eax
  800839:	e8 3a 20 00 00       	call   802878 <sys_utilities>
  80083e:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800841:	e8 ba 1b 00 00       	call   802400 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800846:	83 ec 0c             	sub    $0xc,%esp
  800849:	68 b8 38 80 00       	push   $0x8038b8
  80084e:	e8 7c 04 00 00       	call   800ccf <cprintf>
  800853:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800856:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800859:	85 c0                	test   %eax,%eax
  80085b:	74 58                	je     8008b5 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80085d:	e8 34 20 00 00       	call   802896 <sys_get_optimal_num_faults>
  800862:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800865:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80086b:	bb 7f 3a 80 00       	mov    $0x803a7f,%ebx
  800870:	ba 11 00 00 00       	mov    $0x11,%edx
  800875:	89 c7                	mov    %eax,%edi
  800877:	89 de                	mov    %ebx,%esi
  800879:	89 d1                	mov    %edx,%ecx
  80087b:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80087d:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800880:	b9 53 00 00 00       	mov    $0x53,%ecx
  800885:	b0 00                	mov    $0x0,%al
  800887:	89 d7                	mov    %edx,%edi
  800889:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  80088b:	83 ec 08             	sub    $0x8,%esp
  80088e:	ff 75 dc             	pushl  -0x24(%ebp)
  800891:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800897:	50                   	push   %eax
  800898:	e8 db 1f 00 00       	call   802878 <sys_utilities>
  80089d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8008a0:	83 ec 08             	sub    $0x8,%esp
  8008a3:	ff 75 dc             	pushl  -0x24(%ebp)
  8008a6:	68 e0 38 80 00       	push   $0x8038e0
  8008ab:	e8 1f 04 00 00       	call   800ccf <cprintf>
  8008b0:	83 c4 10             	add    $0x10,%esp
  8008b3:	eb 59                	jmp    80090e <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8008b5:	a1 24 50 80 00       	mov    0x805024,%eax
  8008ba:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8008c0:	a1 24 50 80 00       	mov    0x805024,%eax
  8008c5:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8008cb:	83 ec 04             	sub    $0x4,%esp
  8008ce:	52                   	push   %edx
  8008cf:	50                   	push   %eax
  8008d0:	68 04 39 80 00       	push   $0x803904
  8008d5:	e8 f5 03 00 00       	call   800ccf <cprintf>
  8008da:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8008dd:	a1 24 50 80 00       	mov    0x805024,%eax
  8008e2:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8008e8:	a1 24 50 80 00       	mov    0x805024,%eax
  8008ed:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8008f3:	a1 24 50 80 00       	mov    0x805024,%eax
  8008f8:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008fe:	51                   	push   %ecx
  8008ff:	52                   	push   %edx
  800900:	50                   	push   %eax
  800901:	68 30 39 80 00       	push   $0x803930
  800906:	e8 c4 03 00 00       	call   800ccf <cprintf>
  80090b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80090e:	a1 24 50 80 00       	mov    0x805024,%eax
  800913:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800919:	83 ec 08             	sub    $0x8,%esp
  80091c:	50                   	push   %eax
  80091d:	68 8d 39 80 00       	push   $0x80398d
  800922:	e8 a8 03 00 00       	call   800ccf <cprintf>
  800927:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  80092a:	83 ec 0c             	sub    $0xc,%esp
  80092d:	68 a6 39 80 00       	push   $0x8039a6
  800932:	e8 98 03 00 00       	call   800ccf <cprintf>
  800937:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80093a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800941:	eb 29                	jmp    80096c <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800943:	a1 24 50 80 00       	mov    0x805024,%eax
  800948:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80094b:	81 c2 74 04 00 00    	add    $0x474,%edx
  800951:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800955:	83 ec 04             	sub    $0x4,%esp
  800958:	50                   	push   %eax
  800959:	ff 75 e4             	pushl  -0x1c(%ebp)
  80095c:	68 c2 39 80 00       	push   $0x8039c2
  800961:	e8 69 03 00 00       	call   800ccf <cprintf>
  800966:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800969:	ff 45 e4             	incl   -0x1c(%ebp)
  80096c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800970:	7e d1                	jle    800943 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800972:	83 ec 0c             	sub    $0xc,%esp
  800975:	68 d1 39 80 00       	push   $0x8039d1
  80097a:	e8 50 03 00 00       	call   800ccf <cprintf>
  80097f:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800982:	a1 24 50 80 00       	mov    0x805024,%eax
  800987:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80098d:	83 ec 08             	sub    $0x8,%esp
  800990:	50                   	push   %eax
  800991:	68 d8 39 80 00       	push   $0x8039d8
  800996:	e8 34 03 00 00       	call   800ccf <cprintf>
  80099b:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80099e:	a1 24 50 80 00       	mov    0x805024,%eax
  8009a3:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8009a9:	83 ec 08             	sub    $0x8,%esp
  8009ac:	50                   	push   %eax
  8009ad:	68 f8 39 80 00       	push   $0x8039f8
  8009b2:	e8 18 03 00 00       	call   800ccf <cprintf>
  8009b7:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8009ba:	83 ec 0c             	sub    $0xc,%esp
  8009bd:	68 b8 38 80 00       	push   $0x8038b8
  8009c2:	e8 08 03 00 00       	call   800ccf <cprintf>
  8009c7:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8009ca:	e8 4b 1a 00 00       	call   80241a <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8009cf:	e8 1f 00 00 00       	call   8009f3 <exit>
}
  8009d4:	90                   	nop
  8009d5:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8009d8:	5b                   	pop    %ebx
  8009d9:	5e                   	pop    %esi
  8009da:	5f                   	pop    %edi
  8009db:	5d                   	pop    %ebp
  8009dc:	c3                   	ret    

008009dd <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8009dd:	55                   	push   %ebp
  8009de:	89 e5                	mov    %esp,%ebp
  8009e0:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8009e3:	83 ec 0c             	sub    $0xc,%esp
  8009e6:	6a 00                	push   $0x0
  8009e8:	e8 57 1c 00 00       	call   802644 <sys_destroy_env>
  8009ed:	83 c4 10             	add    $0x10,%esp
}
  8009f0:	90                   	nop
  8009f1:	c9                   	leave  
  8009f2:	c3                   	ret    

008009f3 <exit>:

void
exit(void)
{
  8009f3:	55                   	push   %ebp
  8009f4:	89 e5                	mov    %esp,%ebp
  8009f6:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009f9:	e8 ac 1c 00 00       	call   8026aa <sys_exit_env>
}
  8009fe:	90                   	nop
  8009ff:	c9                   	leave  
  800a00:	c3                   	ret    

00800a01 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800a01:	55                   	push   %ebp
  800a02:	89 e5                	mov    %esp,%ebp
  800a04:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800a07:	8d 45 10             	lea    0x10(%ebp),%eax
  800a0a:	83 c0 04             	add    $0x4,%eax
  800a0d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800a10:	a1 28 51 80 00       	mov    0x805128,%eax
  800a15:	85 c0                	test   %eax,%eax
  800a17:	74 16                	je     800a2f <_panic+0x2e>
		cprintf("%s: ", argv0);
  800a19:	a1 28 51 80 00       	mov    0x805128,%eax
  800a1e:	83 ec 08             	sub    $0x8,%esp
  800a21:	50                   	push   %eax
  800a22:	68 e4 3a 80 00       	push   $0x803ae4
  800a27:	e8 a3 02 00 00       	call   800ccf <cprintf>
  800a2c:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a2f:	a1 04 50 80 00       	mov    0x805004,%eax
  800a34:	83 ec 0c             	sub    $0xc,%esp
  800a37:	ff 75 0c             	pushl  0xc(%ebp)
  800a3a:	ff 75 08             	pushl  0x8(%ebp)
  800a3d:	50                   	push   %eax
  800a3e:	68 ec 3a 80 00       	push   $0x803aec
  800a43:	6a 74                	push   $0x74
  800a45:	e8 b2 02 00 00       	call   800cfc <cprintf_colored>
  800a4a:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a4d:	8b 45 10             	mov    0x10(%ebp),%eax
  800a50:	83 ec 08             	sub    $0x8,%esp
  800a53:	ff 75 f4             	pushl  -0xc(%ebp)
  800a56:	50                   	push   %eax
  800a57:	e8 04 02 00 00       	call   800c60 <vcprintf>
  800a5c:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a5f:	83 ec 08             	sub    $0x8,%esp
  800a62:	6a 00                	push   $0x0
  800a64:	68 14 3b 80 00       	push   $0x803b14
  800a69:	e8 f2 01 00 00       	call   800c60 <vcprintf>
  800a6e:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a71:	e8 7d ff ff ff       	call   8009f3 <exit>

	// should not return here
	while (1) ;
  800a76:	eb fe                	jmp    800a76 <_panic+0x75>

00800a78 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a78:	55                   	push   %ebp
  800a79:	89 e5                	mov    %esp,%ebp
  800a7b:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a7e:	a1 24 50 80 00       	mov    0x805024,%eax
  800a83:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a89:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8c:	39 c2                	cmp    %eax,%edx
  800a8e:	74 14                	je     800aa4 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a90:	83 ec 04             	sub    $0x4,%esp
  800a93:	68 18 3b 80 00       	push   $0x803b18
  800a98:	6a 26                	push   $0x26
  800a9a:	68 64 3b 80 00       	push   $0x803b64
  800a9f:	e8 5d ff ff ff       	call   800a01 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800aa4:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800aab:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800ab2:	e9 c5 00 00 00       	jmp    800b7c <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800ab7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800aba:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800ac1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac4:	01 d0                	add    %edx,%eax
  800ac6:	8b 00                	mov    (%eax),%eax
  800ac8:	85 c0                	test   %eax,%eax
  800aca:	75 08                	jne    800ad4 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800acc:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800acf:	e9 a5 00 00 00       	jmp    800b79 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800ad4:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800adb:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800ae2:	eb 69                	jmp    800b4d <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800ae4:	a1 24 50 80 00       	mov    0x805024,%eax
  800ae9:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800aef:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800af2:	89 d0                	mov    %edx,%eax
  800af4:	01 c0                	add    %eax,%eax
  800af6:	01 d0                	add    %edx,%eax
  800af8:	c1 e0 03             	shl    $0x3,%eax
  800afb:	01 c8                	add    %ecx,%eax
  800afd:	8a 40 04             	mov    0x4(%eax),%al
  800b00:	84 c0                	test   %al,%al
  800b02:	75 46                	jne    800b4a <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b04:	a1 24 50 80 00       	mov    0x805024,%eax
  800b09:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b0f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800b12:	89 d0                	mov    %edx,%eax
  800b14:	01 c0                	add    %eax,%eax
  800b16:	01 d0                	add    %edx,%eax
  800b18:	c1 e0 03             	shl    $0x3,%eax
  800b1b:	01 c8                	add    %ecx,%eax
  800b1d:	8b 00                	mov    (%eax),%eax
  800b1f:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800b22:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800b25:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800b2a:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800b2c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b2f:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800b36:	8b 45 08             	mov    0x8(%ebp),%eax
  800b39:	01 c8                	add    %ecx,%eax
  800b3b:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b3d:	39 c2                	cmp    %eax,%edx
  800b3f:	75 09                	jne    800b4a <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800b41:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b48:	eb 15                	jmp    800b5f <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b4a:	ff 45 e8             	incl   -0x18(%ebp)
  800b4d:	a1 24 50 80 00       	mov    0x805024,%eax
  800b52:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b58:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b5b:	39 c2                	cmp    %eax,%edx
  800b5d:	77 85                	ja     800ae4 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b5f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b63:	75 14                	jne    800b79 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b65:	83 ec 04             	sub    $0x4,%esp
  800b68:	68 70 3b 80 00       	push   $0x803b70
  800b6d:	6a 3a                	push   $0x3a
  800b6f:	68 64 3b 80 00       	push   $0x803b64
  800b74:	e8 88 fe ff ff       	call   800a01 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b79:	ff 45 f0             	incl   -0x10(%ebp)
  800b7c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b7f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b82:	0f 8c 2f ff ff ff    	jl     800ab7 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b88:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b8f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b96:	eb 26                	jmp    800bbe <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b98:	a1 24 50 80 00       	mov    0x805024,%eax
  800b9d:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800ba3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800ba6:	89 d0                	mov    %edx,%eax
  800ba8:	01 c0                	add    %eax,%eax
  800baa:	01 d0                	add    %edx,%eax
  800bac:	c1 e0 03             	shl    $0x3,%eax
  800baf:	01 c8                	add    %ecx,%eax
  800bb1:	8a 40 04             	mov    0x4(%eax),%al
  800bb4:	3c 01                	cmp    $0x1,%al
  800bb6:	75 03                	jne    800bbb <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800bb8:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800bbb:	ff 45 e0             	incl   -0x20(%ebp)
  800bbe:	a1 24 50 80 00       	mov    0x805024,%eax
  800bc3:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800bc9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bcc:	39 c2                	cmp    %eax,%edx
  800bce:	77 c8                	ja     800b98 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800bd0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800bd3:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800bd6:	74 14                	je     800bec <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800bd8:	83 ec 04             	sub    $0x4,%esp
  800bdb:	68 c4 3b 80 00       	push   $0x803bc4
  800be0:	6a 44                	push   $0x44
  800be2:	68 64 3b 80 00       	push   $0x803b64
  800be7:	e8 15 fe ff ff       	call   800a01 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800bec:	90                   	nop
  800bed:	c9                   	leave  
  800bee:	c3                   	ret    

00800bef <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800bef:	55                   	push   %ebp
  800bf0:	89 e5                	mov    %esp,%ebp
  800bf2:	53                   	push   %ebx
  800bf3:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bf6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf9:	8b 00                	mov    (%eax),%eax
  800bfb:	8d 48 01             	lea    0x1(%eax),%ecx
  800bfe:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c01:	89 0a                	mov    %ecx,(%edx)
  800c03:	8b 55 08             	mov    0x8(%ebp),%edx
  800c06:	88 d1                	mov    %dl,%cl
  800c08:	8b 55 0c             	mov    0xc(%ebp),%edx
  800c0b:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800c0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c12:	8b 00                	mov    (%eax),%eax
  800c14:	3d ff 00 00 00       	cmp    $0xff,%eax
  800c19:	75 30                	jne    800c4b <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800c1b:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800c21:	a0 40 50 80 00       	mov    0x805040,%al
  800c26:	0f b6 c0             	movzbl %al,%eax
  800c29:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c2c:	8b 09                	mov    (%ecx),%ecx
  800c2e:	89 cb                	mov    %ecx,%ebx
  800c30:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c33:	83 c1 08             	add    $0x8,%ecx
  800c36:	52                   	push   %edx
  800c37:	50                   	push   %eax
  800c38:	53                   	push   %ebx
  800c39:	51                   	push   %ecx
  800c3a:	e8 7d 17 00 00       	call   8023bc <sys_cputs>
  800c3f:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800c42:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c45:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c4b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c4e:	8b 40 04             	mov    0x4(%eax),%eax
  800c51:	8d 50 01             	lea    0x1(%eax),%edx
  800c54:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c57:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c5a:	90                   	nop
  800c5b:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c5e:	c9                   	leave  
  800c5f:	c3                   	ret    

00800c60 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c60:	55                   	push   %ebp
  800c61:	89 e5                	mov    %esp,%ebp
  800c63:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c69:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c70:	00 00 00 
	b.cnt = 0;
  800c73:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c7a:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c7d:	ff 75 0c             	pushl  0xc(%ebp)
  800c80:	ff 75 08             	pushl  0x8(%ebp)
  800c83:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c89:	50                   	push   %eax
  800c8a:	68 ef 0b 80 00       	push   $0x800bef
  800c8f:	e8 5a 02 00 00       	call   800eee <vprintfmt>
  800c94:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c97:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800c9d:	a0 40 50 80 00       	mov    0x805040,%al
  800ca2:	0f b6 c0             	movzbl %al,%eax
  800ca5:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800cab:	52                   	push   %edx
  800cac:	50                   	push   %eax
  800cad:	51                   	push   %ecx
  800cae:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800cb4:	83 c0 08             	add    $0x8,%eax
  800cb7:	50                   	push   %eax
  800cb8:	e8 ff 16 00 00       	call   8023bc <sys_cputs>
  800cbd:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800cc0:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
	return b.cnt;
  800cc7:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800ccd:	c9                   	leave  
  800cce:	c3                   	ret    

00800ccf <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800ccf:	55                   	push   %ebp
  800cd0:	89 e5                	mov    %esp,%ebp
  800cd2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cd5:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	va_start(ap, fmt);
  800cdc:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cdf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800ce2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce5:	83 ec 08             	sub    $0x8,%esp
  800ce8:	ff 75 f4             	pushl  -0xc(%ebp)
  800ceb:	50                   	push   %eax
  800cec:	e8 6f ff ff ff       	call   800c60 <vcprintf>
  800cf1:	83 c4 10             	add    $0x10,%esp
  800cf4:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800cf7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cfa:	c9                   	leave  
  800cfb:	c3                   	ret    

00800cfc <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800cfc:	55                   	push   %ebp
  800cfd:	89 e5                	mov    %esp,%ebp
  800cff:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800d02:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800d09:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0c:	c1 e0 08             	shl    $0x8,%eax
  800d0f:	a3 2c 51 80 00       	mov    %eax,0x80512c
	va_start(ap, fmt);
  800d14:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d17:	83 c0 04             	add    $0x4,%eax
  800d1a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d1d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d20:	83 ec 08             	sub    $0x8,%esp
  800d23:	ff 75 f4             	pushl  -0xc(%ebp)
  800d26:	50                   	push   %eax
  800d27:	e8 34 ff ff ff       	call   800c60 <vcprintf>
  800d2c:	83 c4 10             	add    $0x10,%esp
  800d2f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800d32:	c7 05 2c 51 80 00 00 	movl   $0x700,0x80512c
  800d39:	07 00 00 

	return cnt;
  800d3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d3f:	c9                   	leave  
  800d40:	c3                   	ret    

00800d41 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800d41:	55                   	push   %ebp
  800d42:	89 e5                	mov    %esp,%ebp
  800d44:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800d47:	e8 b4 16 00 00       	call   802400 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d4c:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d4f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d52:	8b 45 08             	mov    0x8(%ebp),%eax
  800d55:	83 ec 08             	sub    $0x8,%esp
  800d58:	ff 75 f4             	pushl  -0xc(%ebp)
  800d5b:	50                   	push   %eax
  800d5c:	e8 ff fe ff ff       	call   800c60 <vcprintf>
  800d61:	83 c4 10             	add    $0x10,%esp
  800d64:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d67:	e8 ae 16 00 00       	call   80241a <sys_unlock_cons>
	return cnt;
  800d6c:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d6f:	c9                   	leave  
  800d70:	c3                   	ret    

00800d71 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d71:	55                   	push   %ebp
  800d72:	89 e5                	mov    %esp,%ebp
  800d74:	53                   	push   %ebx
  800d75:	83 ec 14             	sub    $0x14,%esp
  800d78:	8b 45 10             	mov    0x10(%ebp),%eax
  800d7b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d7e:	8b 45 14             	mov    0x14(%ebp),%eax
  800d81:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d84:	8b 45 18             	mov    0x18(%ebp),%eax
  800d87:	ba 00 00 00 00       	mov    $0x0,%edx
  800d8c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d8f:	77 55                	ja     800de6 <printnum+0x75>
  800d91:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d94:	72 05                	jb     800d9b <printnum+0x2a>
  800d96:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d99:	77 4b                	ja     800de6 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d9b:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d9e:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800da1:	8b 45 18             	mov    0x18(%ebp),%eax
  800da4:	ba 00 00 00 00       	mov    $0x0,%edx
  800da9:	52                   	push   %edx
  800daa:	50                   	push   %eax
  800dab:	ff 75 f4             	pushl  -0xc(%ebp)
  800dae:	ff 75 f0             	pushl  -0x10(%ebp)
  800db1:	e8 a6 26 00 00       	call   80345c <__udivdi3>
  800db6:	83 c4 10             	add    $0x10,%esp
  800db9:	83 ec 04             	sub    $0x4,%esp
  800dbc:	ff 75 20             	pushl  0x20(%ebp)
  800dbf:	53                   	push   %ebx
  800dc0:	ff 75 18             	pushl  0x18(%ebp)
  800dc3:	52                   	push   %edx
  800dc4:	50                   	push   %eax
  800dc5:	ff 75 0c             	pushl  0xc(%ebp)
  800dc8:	ff 75 08             	pushl  0x8(%ebp)
  800dcb:	e8 a1 ff ff ff       	call   800d71 <printnum>
  800dd0:	83 c4 20             	add    $0x20,%esp
  800dd3:	eb 1a                	jmp    800def <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800dd5:	83 ec 08             	sub    $0x8,%esp
  800dd8:	ff 75 0c             	pushl  0xc(%ebp)
  800ddb:	ff 75 20             	pushl  0x20(%ebp)
  800dde:	8b 45 08             	mov    0x8(%ebp),%eax
  800de1:	ff d0                	call   *%eax
  800de3:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800de6:	ff 4d 1c             	decl   0x1c(%ebp)
  800de9:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800ded:	7f e6                	jg     800dd5 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800def:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800df2:	bb 00 00 00 00       	mov    $0x0,%ebx
  800df7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dfa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800dfd:	53                   	push   %ebx
  800dfe:	51                   	push   %ecx
  800dff:	52                   	push   %edx
  800e00:	50                   	push   %eax
  800e01:	e8 66 27 00 00       	call   80356c <__umoddi3>
  800e06:	83 c4 10             	add    $0x10,%esp
  800e09:	05 34 3e 80 00       	add    $0x803e34,%eax
  800e0e:	8a 00                	mov    (%eax),%al
  800e10:	0f be c0             	movsbl %al,%eax
  800e13:	83 ec 08             	sub    $0x8,%esp
  800e16:	ff 75 0c             	pushl  0xc(%ebp)
  800e19:	50                   	push   %eax
  800e1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1d:	ff d0                	call   *%eax
  800e1f:	83 c4 10             	add    $0x10,%esp
}
  800e22:	90                   	nop
  800e23:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800e26:	c9                   	leave  
  800e27:	c3                   	ret    

00800e28 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800e28:	55                   	push   %ebp
  800e29:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e2b:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e2f:	7e 1c                	jle    800e4d <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800e31:	8b 45 08             	mov    0x8(%ebp),%eax
  800e34:	8b 00                	mov    (%eax),%eax
  800e36:	8d 50 08             	lea    0x8(%eax),%edx
  800e39:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3c:	89 10                	mov    %edx,(%eax)
  800e3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e41:	8b 00                	mov    (%eax),%eax
  800e43:	83 e8 08             	sub    $0x8,%eax
  800e46:	8b 50 04             	mov    0x4(%eax),%edx
  800e49:	8b 00                	mov    (%eax),%eax
  800e4b:	eb 40                	jmp    800e8d <getuint+0x65>
	else if (lflag)
  800e4d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e51:	74 1e                	je     800e71 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e53:	8b 45 08             	mov    0x8(%ebp),%eax
  800e56:	8b 00                	mov    (%eax),%eax
  800e58:	8d 50 04             	lea    0x4(%eax),%edx
  800e5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5e:	89 10                	mov    %edx,(%eax)
  800e60:	8b 45 08             	mov    0x8(%ebp),%eax
  800e63:	8b 00                	mov    (%eax),%eax
  800e65:	83 e8 04             	sub    $0x4,%eax
  800e68:	8b 00                	mov    (%eax),%eax
  800e6a:	ba 00 00 00 00       	mov    $0x0,%edx
  800e6f:	eb 1c                	jmp    800e8d <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e71:	8b 45 08             	mov    0x8(%ebp),%eax
  800e74:	8b 00                	mov    (%eax),%eax
  800e76:	8d 50 04             	lea    0x4(%eax),%edx
  800e79:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7c:	89 10                	mov    %edx,(%eax)
  800e7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e81:	8b 00                	mov    (%eax),%eax
  800e83:	83 e8 04             	sub    $0x4,%eax
  800e86:	8b 00                	mov    (%eax),%eax
  800e88:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e8d:	5d                   	pop    %ebp
  800e8e:	c3                   	ret    

00800e8f <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e8f:	55                   	push   %ebp
  800e90:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e92:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e96:	7e 1c                	jle    800eb4 <getint+0x25>
		return va_arg(*ap, long long);
  800e98:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9b:	8b 00                	mov    (%eax),%eax
  800e9d:	8d 50 08             	lea    0x8(%eax),%edx
  800ea0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea3:	89 10                	mov    %edx,(%eax)
  800ea5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea8:	8b 00                	mov    (%eax),%eax
  800eaa:	83 e8 08             	sub    $0x8,%eax
  800ead:	8b 50 04             	mov    0x4(%eax),%edx
  800eb0:	8b 00                	mov    (%eax),%eax
  800eb2:	eb 38                	jmp    800eec <getint+0x5d>
	else if (lflag)
  800eb4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800eb8:	74 1a                	je     800ed4 <getint+0x45>
		return va_arg(*ap, long);
  800eba:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebd:	8b 00                	mov    (%eax),%eax
  800ebf:	8d 50 04             	lea    0x4(%eax),%edx
  800ec2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec5:	89 10                	mov    %edx,(%eax)
  800ec7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eca:	8b 00                	mov    (%eax),%eax
  800ecc:	83 e8 04             	sub    $0x4,%eax
  800ecf:	8b 00                	mov    (%eax),%eax
  800ed1:	99                   	cltd   
  800ed2:	eb 18                	jmp    800eec <getint+0x5d>
	else
		return va_arg(*ap, int);
  800ed4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ed7:	8b 00                	mov    (%eax),%eax
  800ed9:	8d 50 04             	lea    0x4(%eax),%edx
  800edc:	8b 45 08             	mov    0x8(%ebp),%eax
  800edf:	89 10                	mov    %edx,(%eax)
  800ee1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ee4:	8b 00                	mov    (%eax),%eax
  800ee6:	83 e8 04             	sub    $0x4,%eax
  800ee9:	8b 00                	mov    (%eax),%eax
  800eeb:	99                   	cltd   
}
  800eec:	5d                   	pop    %ebp
  800eed:	c3                   	ret    

00800eee <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800eee:	55                   	push   %ebp
  800eef:	89 e5                	mov    %esp,%ebp
  800ef1:	56                   	push   %esi
  800ef2:	53                   	push   %ebx
  800ef3:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ef6:	eb 17                	jmp    800f0f <vprintfmt+0x21>
			if (ch == '\0')
  800ef8:	85 db                	test   %ebx,%ebx
  800efa:	0f 84 c1 03 00 00    	je     8012c1 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800f00:	83 ec 08             	sub    $0x8,%esp
  800f03:	ff 75 0c             	pushl  0xc(%ebp)
  800f06:	53                   	push   %ebx
  800f07:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0a:	ff d0                	call   *%eax
  800f0c:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800f0f:	8b 45 10             	mov    0x10(%ebp),%eax
  800f12:	8d 50 01             	lea    0x1(%eax),%edx
  800f15:	89 55 10             	mov    %edx,0x10(%ebp)
  800f18:	8a 00                	mov    (%eax),%al
  800f1a:	0f b6 d8             	movzbl %al,%ebx
  800f1d:	83 fb 25             	cmp    $0x25,%ebx
  800f20:	75 d6                	jne    800ef8 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800f22:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800f26:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800f2d:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800f34:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800f3b:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800f42:	8b 45 10             	mov    0x10(%ebp),%eax
  800f45:	8d 50 01             	lea    0x1(%eax),%edx
  800f48:	89 55 10             	mov    %edx,0x10(%ebp)
  800f4b:	8a 00                	mov    (%eax),%al
  800f4d:	0f b6 d8             	movzbl %al,%ebx
  800f50:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f53:	83 f8 5b             	cmp    $0x5b,%eax
  800f56:	0f 87 3d 03 00 00    	ja     801299 <vprintfmt+0x3ab>
  800f5c:	8b 04 85 58 3e 80 00 	mov    0x803e58(,%eax,4),%eax
  800f63:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f65:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f69:	eb d7                	jmp    800f42 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f6b:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f6f:	eb d1                	jmp    800f42 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f71:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f78:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f7b:	89 d0                	mov    %edx,%eax
  800f7d:	c1 e0 02             	shl    $0x2,%eax
  800f80:	01 d0                	add    %edx,%eax
  800f82:	01 c0                	add    %eax,%eax
  800f84:	01 d8                	add    %ebx,%eax
  800f86:	83 e8 30             	sub    $0x30,%eax
  800f89:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f8c:	8b 45 10             	mov    0x10(%ebp),%eax
  800f8f:	8a 00                	mov    (%eax),%al
  800f91:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f94:	83 fb 2f             	cmp    $0x2f,%ebx
  800f97:	7e 3e                	jle    800fd7 <vprintfmt+0xe9>
  800f99:	83 fb 39             	cmp    $0x39,%ebx
  800f9c:	7f 39                	jg     800fd7 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f9e:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800fa1:	eb d5                	jmp    800f78 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800fa3:	8b 45 14             	mov    0x14(%ebp),%eax
  800fa6:	83 c0 04             	add    $0x4,%eax
  800fa9:	89 45 14             	mov    %eax,0x14(%ebp)
  800fac:	8b 45 14             	mov    0x14(%ebp),%eax
  800faf:	83 e8 04             	sub    $0x4,%eax
  800fb2:	8b 00                	mov    (%eax),%eax
  800fb4:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800fb7:	eb 1f                	jmp    800fd8 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800fb9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fbd:	79 83                	jns    800f42 <vprintfmt+0x54>
				width = 0;
  800fbf:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800fc6:	e9 77 ff ff ff       	jmp    800f42 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800fcb:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800fd2:	e9 6b ff ff ff       	jmp    800f42 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800fd7:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800fd8:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fdc:	0f 89 60 ff ff ff    	jns    800f42 <vprintfmt+0x54>
				width = precision, precision = -1;
  800fe2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800fe5:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800fe8:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fef:	e9 4e ff ff ff       	jmp    800f42 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800ff4:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800ff7:	e9 46 ff ff ff       	jmp    800f42 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800ffc:	8b 45 14             	mov    0x14(%ebp),%eax
  800fff:	83 c0 04             	add    $0x4,%eax
  801002:	89 45 14             	mov    %eax,0x14(%ebp)
  801005:	8b 45 14             	mov    0x14(%ebp),%eax
  801008:	83 e8 04             	sub    $0x4,%eax
  80100b:	8b 00                	mov    (%eax),%eax
  80100d:	83 ec 08             	sub    $0x8,%esp
  801010:	ff 75 0c             	pushl  0xc(%ebp)
  801013:	50                   	push   %eax
  801014:	8b 45 08             	mov    0x8(%ebp),%eax
  801017:	ff d0                	call   *%eax
  801019:	83 c4 10             	add    $0x10,%esp
			break;
  80101c:	e9 9b 02 00 00       	jmp    8012bc <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  801021:	8b 45 14             	mov    0x14(%ebp),%eax
  801024:	83 c0 04             	add    $0x4,%eax
  801027:	89 45 14             	mov    %eax,0x14(%ebp)
  80102a:	8b 45 14             	mov    0x14(%ebp),%eax
  80102d:	83 e8 04             	sub    $0x4,%eax
  801030:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  801032:	85 db                	test   %ebx,%ebx
  801034:	79 02                	jns    801038 <vprintfmt+0x14a>
				err = -err;
  801036:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  801038:	83 fb 64             	cmp    $0x64,%ebx
  80103b:	7f 0b                	jg     801048 <vprintfmt+0x15a>
  80103d:	8b 34 9d a0 3c 80 00 	mov    0x803ca0(,%ebx,4),%esi
  801044:	85 f6                	test   %esi,%esi
  801046:	75 19                	jne    801061 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  801048:	53                   	push   %ebx
  801049:	68 45 3e 80 00       	push   $0x803e45
  80104e:	ff 75 0c             	pushl  0xc(%ebp)
  801051:	ff 75 08             	pushl  0x8(%ebp)
  801054:	e8 70 02 00 00       	call   8012c9 <printfmt>
  801059:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80105c:	e9 5b 02 00 00       	jmp    8012bc <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801061:	56                   	push   %esi
  801062:	68 4e 3e 80 00       	push   $0x803e4e
  801067:	ff 75 0c             	pushl  0xc(%ebp)
  80106a:	ff 75 08             	pushl  0x8(%ebp)
  80106d:	e8 57 02 00 00       	call   8012c9 <printfmt>
  801072:	83 c4 10             	add    $0x10,%esp
			break;
  801075:	e9 42 02 00 00       	jmp    8012bc <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80107a:	8b 45 14             	mov    0x14(%ebp),%eax
  80107d:	83 c0 04             	add    $0x4,%eax
  801080:	89 45 14             	mov    %eax,0x14(%ebp)
  801083:	8b 45 14             	mov    0x14(%ebp),%eax
  801086:	83 e8 04             	sub    $0x4,%eax
  801089:	8b 30                	mov    (%eax),%esi
  80108b:	85 f6                	test   %esi,%esi
  80108d:	75 05                	jne    801094 <vprintfmt+0x1a6>
				p = "(null)";
  80108f:	be 51 3e 80 00       	mov    $0x803e51,%esi
			if (width > 0 && padc != '-')
  801094:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801098:	7e 6d                	jle    801107 <vprintfmt+0x219>
  80109a:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80109e:	74 67                	je     801107 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  8010a0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8010a3:	83 ec 08             	sub    $0x8,%esp
  8010a6:	50                   	push   %eax
  8010a7:	56                   	push   %esi
  8010a8:	e8 1e 03 00 00       	call   8013cb <strnlen>
  8010ad:	83 c4 10             	add    $0x10,%esp
  8010b0:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  8010b3:	eb 16                	jmp    8010cb <vprintfmt+0x1dd>
					putch(padc, putdat);
  8010b5:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  8010b9:	83 ec 08             	sub    $0x8,%esp
  8010bc:	ff 75 0c             	pushl  0xc(%ebp)
  8010bf:	50                   	push   %eax
  8010c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c3:	ff d0                	call   *%eax
  8010c5:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8010c8:	ff 4d e4             	decl   -0x1c(%ebp)
  8010cb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010cf:	7f e4                	jg     8010b5 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010d1:	eb 34                	jmp    801107 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8010d3:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8010d7:	74 1c                	je     8010f5 <vprintfmt+0x207>
  8010d9:	83 fb 1f             	cmp    $0x1f,%ebx
  8010dc:	7e 05                	jle    8010e3 <vprintfmt+0x1f5>
  8010de:	83 fb 7e             	cmp    $0x7e,%ebx
  8010e1:	7e 12                	jle    8010f5 <vprintfmt+0x207>
					putch('?', putdat);
  8010e3:	83 ec 08             	sub    $0x8,%esp
  8010e6:	ff 75 0c             	pushl  0xc(%ebp)
  8010e9:	6a 3f                	push   $0x3f
  8010eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ee:	ff d0                	call   *%eax
  8010f0:	83 c4 10             	add    $0x10,%esp
  8010f3:	eb 0f                	jmp    801104 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010f5:	83 ec 08             	sub    $0x8,%esp
  8010f8:	ff 75 0c             	pushl  0xc(%ebp)
  8010fb:	53                   	push   %ebx
  8010fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ff:	ff d0                	call   *%eax
  801101:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801104:	ff 4d e4             	decl   -0x1c(%ebp)
  801107:	89 f0                	mov    %esi,%eax
  801109:	8d 70 01             	lea    0x1(%eax),%esi
  80110c:	8a 00                	mov    (%eax),%al
  80110e:	0f be d8             	movsbl %al,%ebx
  801111:	85 db                	test   %ebx,%ebx
  801113:	74 24                	je     801139 <vprintfmt+0x24b>
  801115:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801119:	78 b8                	js     8010d3 <vprintfmt+0x1e5>
  80111b:	ff 4d e0             	decl   -0x20(%ebp)
  80111e:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801122:	79 af                	jns    8010d3 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801124:	eb 13                	jmp    801139 <vprintfmt+0x24b>
				putch(' ', putdat);
  801126:	83 ec 08             	sub    $0x8,%esp
  801129:	ff 75 0c             	pushl  0xc(%ebp)
  80112c:	6a 20                	push   $0x20
  80112e:	8b 45 08             	mov    0x8(%ebp),%eax
  801131:	ff d0                	call   *%eax
  801133:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801136:	ff 4d e4             	decl   -0x1c(%ebp)
  801139:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80113d:	7f e7                	jg     801126 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  80113f:	e9 78 01 00 00       	jmp    8012bc <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  801144:	83 ec 08             	sub    $0x8,%esp
  801147:	ff 75 e8             	pushl  -0x18(%ebp)
  80114a:	8d 45 14             	lea    0x14(%ebp),%eax
  80114d:	50                   	push   %eax
  80114e:	e8 3c fd ff ff       	call   800e8f <getint>
  801153:	83 c4 10             	add    $0x10,%esp
  801156:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801159:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80115c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80115f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801162:	85 d2                	test   %edx,%edx
  801164:	79 23                	jns    801189 <vprintfmt+0x29b>
				putch('-', putdat);
  801166:	83 ec 08             	sub    $0x8,%esp
  801169:	ff 75 0c             	pushl  0xc(%ebp)
  80116c:	6a 2d                	push   $0x2d
  80116e:	8b 45 08             	mov    0x8(%ebp),%eax
  801171:	ff d0                	call   *%eax
  801173:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801176:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801179:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80117c:	f7 d8                	neg    %eax
  80117e:	83 d2 00             	adc    $0x0,%edx
  801181:	f7 da                	neg    %edx
  801183:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801186:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801189:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801190:	e9 bc 00 00 00       	jmp    801251 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801195:	83 ec 08             	sub    $0x8,%esp
  801198:	ff 75 e8             	pushl  -0x18(%ebp)
  80119b:	8d 45 14             	lea    0x14(%ebp),%eax
  80119e:	50                   	push   %eax
  80119f:	e8 84 fc ff ff       	call   800e28 <getuint>
  8011a4:	83 c4 10             	add    $0x10,%esp
  8011a7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011aa:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  8011ad:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  8011b4:	e9 98 00 00 00       	jmp    801251 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  8011b9:	83 ec 08             	sub    $0x8,%esp
  8011bc:	ff 75 0c             	pushl  0xc(%ebp)
  8011bf:	6a 58                	push   $0x58
  8011c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c4:	ff d0                	call   *%eax
  8011c6:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8011c9:	83 ec 08             	sub    $0x8,%esp
  8011cc:	ff 75 0c             	pushl  0xc(%ebp)
  8011cf:	6a 58                	push   $0x58
  8011d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011d4:	ff d0                	call   *%eax
  8011d6:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8011d9:	83 ec 08             	sub    $0x8,%esp
  8011dc:	ff 75 0c             	pushl  0xc(%ebp)
  8011df:	6a 58                	push   $0x58
  8011e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011e4:	ff d0                	call   *%eax
  8011e6:	83 c4 10             	add    $0x10,%esp
			break;
  8011e9:	e9 ce 00 00 00       	jmp    8012bc <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011ee:	83 ec 08             	sub    $0x8,%esp
  8011f1:	ff 75 0c             	pushl  0xc(%ebp)
  8011f4:	6a 30                	push   $0x30
  8011f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f9:	ff d0                	call   *%eax
  8011fb:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011fe:	83 ec 08             	sub    $0x8,%esp
  801201:	ff 75 0c             	pushl  0xc(%ebp)
  801204:	6a 78                	push   $0x78
  801206:	8b 45 08             	mov    0x8(%ebp),%eax
  801209:	ff d0                	call   *%eax
  80120b:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80120e:	8b 45 14             	mov    0x14(%ebp),%eax
  801211:	83 c0 04             	add    $0x4,%eax
  801214:	89 45 14             	mov    %eax,0x14(%ebp)
  801217:	8b 45 14             	mov    0x14(%ebp),%eax
  80121a:	83 e8 04             	sub    $0x4,%eax
  80121d:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80121f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801222:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  801229:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801230:	eb 1f                	jmp    801251 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801232:	83 ec 08             	sub    $0x8,%esp
  801235:	ff 75 e8             	pushl  -0x18(%ebp)
  801238:	8d 45 14             	lea    0x14(%ebp),%eax
  80123b:	50                   	push   %eax
  80123c:	e8 e7 fb ff ff       	call   800e28 <getuint>
  801241:	83 c4 10             	add    $0x10,%esp
  801244:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801247:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80124a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801251:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801255:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801258:	83 ec 04             	sub    $0x4,%esp
  80125b:	52                   	push   %edx
  80125c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80125f:	50                   	push   %eax
  801260:	ff 75 f4             	pushl  -0xc(%ebp)
  801263:	ff 75 f0             	pushl  -0x10(%ebp)
  801266:	ff 75 0c             	pushl  0xc(%ebp)
  801269:	ff 75 08             	pushl  0x8(%ebp)
  80126c:	e8 00 fb ff ff       	call   800d71 <printnum>
  801271:	83 c4 20             	add    $0x20,%esp
			break;
  801274:	eb 46                	jmp    8012bc <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801276:	83 ec 08             	sub    $0x8,%esp
  801279:	ff 75 0c             	pushl  0xc(%ebp)
  80127c:	53                   	push   %ebx
  80127d:	8b 45 08             	mov    0x8(%ebp),%eax
  801280:	ff d0                	call   *%eax
  801282:	83 c4 10             	add    $0x10,%esp
			break;
  801285:	eb 35                	jmp    8012bc <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801287:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  80128e:	eb 2c                	jmp    8012bc <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801290:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
			break;
  801297:	eb 23                	jmp    8012bc <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801299:	83 ec 08             	sub    $0x8,%esp
  80129c:	ff 75 0c             	pushl  0xc(%ebp)
  80129f:	6a 25                	push   $0x25
  8012a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a4:	ff d0                	call   *%eax
  8012a6:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8012a9:	ff 4d 10             	decl   0x10(%ebp)
  8012ac:	eb 03                	jmp    8012b1 <vprintfmt+0x3c3>
  8012ae:	ff 4d 10             	decl   0x10(%ebp)
  8012b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8012b4:	48                   	dec    %eax
  8012b5:	8a 00                	mov    (%eax),%al
  8012b7:	3c 25                	cmp    $0x25,%al
  8012b9:	75 f3                	jne    8012ae <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8012bb:	90                   	nop
		}
	}
  8012bc:	e9 35 fc ff ff       	jmp    800ef6 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8012c1:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8012c2:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8012c5:	5b                   	pop    %ebx
  8012c6:	5e                   	pop    %esi
  8012c7:	5d                   	pop    %ebp
  8012c8:	c3                   	ret    

008012c9 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8012c9:	55                   	push   %ebp
  8012ca:	89 e5                	mov    %esp,%ebp
  8012cc:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8012cf:	8d 45 10             	lea    0x10(%ebp),%eax
  8012d2:	83 c0 04             	add    $0x4,%eax
  8012d5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8012d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8012db:	ff 75 f4             	pushl  -0xc(%ebp)
  8012de:	50                   	push   %eax
  8012df:	ff 75 0c             	pushl  0xc(%ebp)
  8012e2:	ff 75 08             	pushl  0x8(%ebp)
  8012e5:	e8 04 fc ff ff       	call   800eee <vprintfmt>
  8012ea:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012ed:	90                   	nop
  8012ee:	c9                   	leave  
  8012ef:	c3                   	ret    

008012f0 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012f0:	55                   	push   %ebp
  8012f1:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012f3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f6:	8b 40 08             	mov    0x8(%eax),%eax
  8012f9:	8d 50 01             	lea    0x1(%eax),%edx
  8012fc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ff:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801302:	8b 45 0c             	mov    0xc(%ebp),%eax
  801305:	8b 10                	mov    (%eax),%edx
  801307:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130a:	8b 40 04             	mov    0x4(%eax),%eax
  80130d:	39 c2                	cmp    %eax,%edx
  80130f:	73 12                	jae    801323 <sprintputch+0x33>
		*b->buf++ = ch;
  801311:	8b 45 0c             	mov    0xc(%ebp),%eax
  801314:	8b 00                	mov    (%eax),%eax
  801316:	8d 48 01             	lea    0x1(%eax),%ecx
  801319:	8b 55 0c             	mov    0xc(%ebp),%edx
  80131c:	89 0a                	mov    %ecx,(%edx)
  80131e:	8b 55 08             	mov    0x8(%ebp),%edx
  801321:	88 10                	mov    %dl,(%eax)
}
  801323:	90                   	nop
  801324:	5d                   	pop    %ebp
  801325:	c3                   	ret    

00801326 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801326:	55                   	push   %ebp
  801327:	89 e5                	mov    %esp,%ebp
  801329:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80132c:	8b 45 08             	mov    0x8(%ebp),%eax
  80132f:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801332:	8b 45 0c             	mov    0xc(%ebp),%eax
  801335:	8d 50 ff             	lea    -0x1(%eax),%edx
  801338:	8b 45 08             	mov    0x8(%ebp),%eax
  80133b:	01 d0                	add    %edx,%eax
  80133d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801340:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  801347:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80134b:	74 06                	je     801353 <vsnprintf+0x2d>
  80134d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801351:	7f 07                	jg     80135a <vsnprintf+0x34>
		return -E_INVAL;
  801353:	b8 03 00 00 00       	mov    $0x3,%eax
  801358:	eb 20                	jmp    80137a <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80135a:	ff 75 14             	pushl  0x14(%ebp)
  80135d:	ff 75 10             	pushl  0x10(%ebp)
  801360:	8d 45 ec             	lea    -0x14(%ebp),%eax
  801363:	50                   	push   %eax
  801364:	68 f0 12 80 00       	push   $0x8012f0
  801369:	e8 80 fb ff ff       	call   800eee <vprintfmt>
  80136e:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801371:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801374:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801377:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80137a:	c9                   	leave  
  80137b:	c3                   	ret    

0080137c <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80137c:	55                   	push   %ebp
  80137d:	89 e5                	mov    %esp,%ebp
  80137f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801382:	8d 45 10             	lea    0x10(%ebp),%eax
  801385:	83 c0 04             	add    $0x4,%eax
  801388:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80138b:	8b 45 10             	mov    0x10(%ebp),%eax
  80138e:	ff 75 f4             	pushl  -0xc(%ebp)
  801391:	50                   	push   %eax
  801392:	ff 75 0c             	pushl  0xc(%ebp)
  801395:	ff 75 08             	pushl  0x8(%ebp)
  801398:	e8 89 ff ff ff       	call   801326 <vsnprintf>
  80139d:	83 c4 10             	add    $0x10,%esp
  8013a0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8013a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8013a6:	c9                   	leave  
  8013a7:	c3                   	ret    

008013a8 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8013a8:	55                   	push   %ebp
  8013a9:	89 e5                	mov    %esp,%ebp
  8013ab:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8013ae:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013b5:	eb 06                	jmp    8013bd <strlen+0x15>
		n++;
  8013b7:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8013ba:	ff 45 08             	incl   0x8(%ebp)
  8013bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c0:	8a 00                	mov    (%eax),%al
  8013c2:	84 c0                	test   %al,%al
  8013c4:	75 f1                	jne    8013b7 <strlen+0xf>
		n++;
	return n;
  8013c6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013c9:	c9                   	leave  
  8013ca:	c3                   	ret    

008013cb <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8013cb:	55                   	push   %ebp
  8013cc:	89 e5                	mov    %esp,%ebp
  8013ce:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013d1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013d8:	eb 09                	jmp    8013e3 <strnlen+0x18>
		n++;
  8013da:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013dd:	ff 45 08             	incl   0x8(%ebp)
  8013e0:	ff 4d 0c             	decl   0xc(%ebp)
  8013e3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013e7:	74 09                	je     8013f2 <strnlen+0x27>
  8013e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ec:	8a 00                	mov    (%eax),%al
  8013ee:	84 c0                	test   %al,%al
  8013f0:	75 e8                	jne    8013da <strnlen+0xf>
		n++;
	return n;
  8013f2:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013f5:	c9                   	leave  
  8013f6:	c3                   	ret    

008013f7 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013f7:	55                   	push   %ebp
  8013f8:	89 e5                	mov    %esp,%ebp
  8013fa:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801400:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801403:	90                   	nop
  801404:	8b 45 08             	mov    0x8(%ebp),%eax
  801407:	8d 50 01             	lea    0x1(%eax),%edx
  80140a:	89 55 08             	mov    %edx,0x8(%ebp)
  80140d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801410:	8d 4a 01             	lea    0x1(%edx),%ecx
  801413:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801416:	8a 12                	mov    (%edx),%dl
  801418:	88 10                	mov    %dl,(%eax)
  80141a:	8a 00                	mov    (%eax),%al
  80141c:	84 c0                	test   %al,%al
  80141e:	75 e4                	jne    801404 <strcpy+0xd>
		/* do nothing */;
	return ret;
  801420:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801423:	c9                   	leave  
  801424:	c3                   	ret    

00801425 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801425:	55                   	push   %ebp
  801426:	89 e5                	mov    %esp,%ebp
  801428:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80142b:	8b 45 08             	mov    0x8(%ebp),%eax
  80142e:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801431:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801438:	eb 1f                	jmp    801459 <strncpy+0x34>
		*dst++ = *src;
  80143a:	8b 45 08             	mov    0x8(%ebp),%eax
  80143d:	8d 50 01             	lea    0x1(%eax),%edx
  801440:	89 55 08             	mov    %edx,0x8(%ebp)
  801443:	8b 55 0c             	mov    0xc(%ebp),%edx
  801446:	8a 12                	mov    (%edx),%dl
  801448:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80144a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80144d:	8a 00                	mov    (%eax),%al
  80144f:	84 c0                	test   %al,%al
  801451:	74 03                	je     801456 <strncpy+0x31>
			src++;
  801453:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801456:	ff 45 fc             	incl   -0x4(%ebp)
  801459:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80145c:	3b 45 10             	cmp    0x10(%ebp),%eax
  80145f:	72 d9                	jb     80143a <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801461:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801464:	c9                   	leave  
  801465:	c3                   	ret    

00801466 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801466:	55                   	push   %ebp
  801467:	89 e5                	mov    %esp,%ebp
  801469:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80146c:	8b 45 08             	mov    0x8(%ebp),%eax
  80146f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801472:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801476:	74 30                	je     8014a8 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801478:	eb 16                	jmp    801490 <strlcpy+0x2a>
			*dst++ = *src++;
  80147a:	8b 45 08             	mov    0x8(%ebp),%eax
  80147d:	8d 50 01             	lea    0x1(%eax),%edx
  801480:	89 55 08             	mov    %edx,0x8(%ebp)
  801483:	8b 55 0c             	mov    0xc(%ebp),%edx
  801486:	8d 4a 01             	lea    0x1(%edx),%ecx
  801489:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80148c:	8a 12                	mov    (%edx),%dl
  80148e:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801490:	ff 4d 10             	decl   0x10(%ebp)
  801493:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801497:	74 09                	je     8014a2 <strlcpy+0x3c>
  801499:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149c:	8a 00                	mov    (%eax),%al
  80149e:	84 c0                	test   %al,%al
  8014a0:	75 d8                	jne    80147a <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8014a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a5:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8014a8:	8b 55 08             	mov    0x8(%ebp),%edx
  8014ab:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014ae:	29 c2                	sub    %eax,%edx
  8014b0:	89 d0                	mov    %edx,%eax
}
  8014b2:	c9                   	leave  
  8014b3:	c3                   	ret    

008014b4 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8014b4:	55                   	push   %ebp
  8014b5:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8014b7:	eb 06                	jmp    8014bf <strcmp+0xb>
		p++, q++;
  8014b9:	ff 45 08             	incl   0x8(%ebp)
  8014bc:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8014bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c2:	8a 00                	mov    (%eax),%al
  8014c4:	84 c0                	test   %al,%al
  8014c6:	74 0e                	je     8014d6 <strcmp+0x22>
  8014c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014cb:	8a 10                	mov    (%eax),%dl
  8014cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d0:	8a 00                	mov    (%eax),%al
  8014d2:	38 c2                	cmp    %al,%dl
  8014d4:	74 e3                	je     8014b9 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8014d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d9:	8a 00                	mov    (%eax),%al
  8014db:	0f b6 d0             	movzbl %al,%edx
  8014de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e1:	8a 00                	mov    (%eax),%al
  8014e3:	0f b6 c0             	movzbl %al,%eax
  8014e6:	29 c2                	sub    %eax,%edx
  8014e8:	89 d0                	mov    %edx,%eax
}
  8014ea:	5d                   	pop    %ebp
  8014eb:	c3                   	ret    

008014ec <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8014ec:	55                   	push   %ebp
  8014ed:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8014ef:	eb 09                	jmp    8014fa <strncmp+0xe>
		n--, p++, q++;
  8014f1:	ff 4d 10             	decl   0x10(%ebp)
  8014f4:	ff 45 08             	incl   0x8(%ebp)
  8014f7:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014fa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014fe:	74 17                	je     801517 <strncmp+0x2b>
  801500:	8b 45 08             	mov    0x8(%ebp),%eax
  801503:	8a 00                	mov    (%eax),%al
  801505:	84 c0                	test   %al,%al
  801507:	74 0e                	je     801517 <strncmp+0x2b>
  801509:	8b 45 08             	mov    0x8(%ebp),%eax
  80150c:	8a 10                	mov    (%eax),%dl
  80150e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801511:	8a 00                	mov    (%eax),%al
  801513:	38 c2                	cmp    %al,%dl
  801515:	74 da                	je     8014f1 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801517:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80151b:	75 07                	jne    801524 <strncmp+0x38>
		return 0;
  80151d:	b8 00 00 00 00       	mov    $0x0,%eax
  801522:	eb 14                	jmp    801538 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801524:	8b 45 08             	mov    0x8(%ebp),%eax
  801527:	8a 00                	mov    (%eax),%al
  801529:	0f b6 d0             	movzbl %al,%edx
  80152c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80152f:	8a 00                	mov    (%eax),%al
  801531:	0f b6 c0             	movzbl %al,%eax
  801534:	29 c2                	sub    %eax,%edx
  801536:	89 d0                	mov    %edx,%eax
}
  801538:	5d                   	pop    %ebp
  801539:	c3                   	ret    

0080153a <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80153a:	55                   	push   %ebp
  80153b:	89 e5                	mov    %esp,%ebp
  80153d:	83 ec 04             	sub    $0x4,%esp
  801540:	8b 45 0c             	mov    0xc(%ebp),%eax
  801543:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801546:	eb 12                	jmp    80155a <strchr+0x20>
		if (*s == c)
  801548:	8b 45 08             	mov    0x8(%ebp),%eax
  80154b:	8a 00                	mov    (%eax),%al
  80154d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801550:	75 05                	jne    801557 <strchr+0x1d>
			return (char *) s;
  801552:	8b 45 08             	mov    0x8(%ebp),%eax
  801555:	eb 11                	jmp    801568 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801557:	ff 45 08             	incl   0x8(%ebp)
  80155a:	8b 45 08             	mov    0x8(%ebp),%eax
  80155d:	8a 00                	mov    (%eax),%al
  80155f:	84 c0                	test   %al,%al
  801561:	75 e5                	jne    801548 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801563:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801568:	c9                   	leave  
  801569:	c3                   	ret    

0080156a <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80156a:	55                   	push   %ebp
  80156b:	89 e5                	mov    %esp,%ebp
  80156d:	83 ec 04             	sub    $0x4,%esp
  801570:	8b 45 0c             	mov    0xc(%ebp),%eax
  801573:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801576:	eb 0d                	jmp    801585 <strfind+0x1b>
		if (*s == c)
  801578:	8b 45 08             	mov    0x8(%ebp),%eax
  80157b:	8a 00                	mov    (%eax),%al
  80157d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801580:	74 0e                	je     801590 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801582:	ff 45 08             	incl   0x8(%ebp)
  801585:	8b 45 08             	mov    0x8(%ebp),%eax
  801588:	8a 00                	mov    (%eax),%al
  80158a:	84 c0                	test   %al,%al
  80158c:	75 ea                	jne    801578 <strfind+0xe>
  80158e:	eb 01                	jmp    801591 <strfind+0x27>
		if (*s == c)
			break;
  801590:	90                   	nop
	return (char *) s;
  801591:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801594:	c9                   	leave  
  801595:	c3                   	ret    

00801596 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801596:	55                   	push   %ebp
  801597:	89 e5                	mov    %esp,%ebp
  801599:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80159c:	8b 45 08             	mov    0x8(%ebp),%eax
  80159f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8015a2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015a6:	76 63                	jbe    80160b <memset+0x75>
		uint64 data_block = c;
  8015a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ab:	99                   	cltd   
  8015ac:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8015af:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8015b2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015b5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015b8:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8015bc:	c1 e0 08             	shl    $0x8,%eax
  8015bf:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015c2:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8015c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015c8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015cb:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8015cf:	c1 e0 10             	shl    $0x10,%eax
  8015d2:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015d5:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8015d8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015db:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015de:	89 c2                	mov    %eax,%edx
  8015e0:	b8 00 00 00 00       	mov    $0x0,%eax
  8015e5:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015e8:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8015eb:	eb 18                	jmp    801605 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8015ed:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015f0:	8d 41 08             	lea    0x8(%ecx),%eax
  8015f3:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015f9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015fc:	89 01                	mov    %eax,(%ecx)
  8015fe:	89 51 04             	mov    %edx,0x4(%ecx)
  801601:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801605:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801609:	77 e2                	ja     8015ed <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80160b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80160f:	74 23                	je     801634 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801611:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801614:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801617:	eb 0e                	jmp    801627 <memset+0x91>
			*p8++ = (uint8)c;
  801619:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80161c:	8d 50 01             	lea    0x1(%eax),%edx
  80161f:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801622:	8b 55 0c             	mov    0xc(%ebp),%edx
  801625:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801627:	8b 45 10             	mov    0x10(%ebp),%eax
  80162a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80162d:	89 55 10             	mov    %edx,0x10(%ebp)
  801630:	85 c0                	test   %eax,%eax
  801632:	75 e5                	jne    801619 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801634:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801637:	c9                   	leave  
  801638:	c3                   	ret    

00801639 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801639:	55                   	push   %ebp
  80163a:	89 e5                	mov    %esp,%ebp
  80163c:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80163f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801642:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801645:	8b 45 08             	mov    0x8(%ebp),%eax
  801648:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80164b:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80164f:	76 24                	jbe    801675 <memcpy+0x3c>
		while(n >= 8){
  801651:	eb 1c                	jmp    80166f <memcpy+0x36>
			*d64 = *s64;
  801653:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801656:	8b 50 04             	mov    0x4(%eax),%edx
  801659:	8b 00                	mov    (%eax),%eax
  80165b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80165e:	89 01                	mov    %eax,(%ecx)
  801660:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801663:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801667:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80166b:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80166f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801673:	77 de                	ja     801653 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801675:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801679:	74 31                	je     8016ac <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80167b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80167e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801681:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801684:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801687:	eb 16                	jmp    80169f <memcpy+0x66>
			*d8++ = *s8++;
  801689:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80168c:	8d 50 01             	lea    0x1(%eax),%edx
  80168f:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801692:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801695:	8d 4a 01             	lea    0x1(%edx),%ecx
  801698:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80169b:	8a 12                	mov    (%edx),%dl
  80169d:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80169f:	8b 45 10             	mov    0x10(%ebp),%eax
  8016a2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016a5:	89 55 10             	mov    %edx,0x10(%ebp)
  8016a8:	85 c0                	test   %eax,%eax
  8016aa:	75 dd                	jne    801689 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8016ac:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016af:	c9                   	leave  
  8016b0:	c3                   	ret    

008016b1 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8016b1:	55                   	push   %ebp
  8016b2:	89 e5                	mov    %esp,%ebp
  8016b4:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8016b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ba:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8016bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8016c3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016c6:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016c9:	73 50                	jae    80171b <memmove+0x6a>
  8016cb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016ce:	8b 45 10             	mov    0x10(%ebp),%eax
  8016d1:	01 d0                	add    %edx,%eax
  8016d3:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016d6:	76 43                	jbe    80171b <memmove+0x6a>
		s += n;
  8016d8:	8b 45 10             	mov    0x10(%ebp),%eax
  8016db:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8016de:	8b 45 10             	mov    0x10(%ebp),%eax
  8016e1:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016e4:	eb 10                	jmp    8016f6 <memmove+0x45>
			*--d = *--s;
  8016e6:	ff 4d f8             	decl   -0x8(%ebp)
  8016e9:	ff 4d fc             	decl   -0x4(%ebp)
  8016ec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016ef:	8a 10                	mov    (%eax),%dl
  8016f1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016f4:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016f6:	8b 45 10             	mov    0x10(%ebp),%eax
  8016f9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016fc:	89 55 10             	mov    %edx,0x10(%ebp)
  8016ff:	85 c0                	test   %eax,%eax
  801701:	75 e3                	jne    8016e6 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801703:	eb 23                	jmp    801728 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801705:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801708:	8d 50 01             	lea    0x1(%eax),%edx
  80170b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80170e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801711:	8d 4a 01             	lea    0x1(%edx),%ecx
  801714:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801717:	8a 12                	mov    (%edx),%dl
  801719:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80171b:	8b 45 10             	mov    0x10(%ebp),%eax
  80171e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801721:	89 55 10             	mov    %edx,0x10(%ebp)
  801724:	85 c0                	test   %eax,%eax
  801726:	75 dd                	jne    801705 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801728:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80172b:	c9                   	leave  
  80172c:	c3                   	ret    

0080172d <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80172d:	55                   	push   %ebp
  80172e:	89 e5                	mov    %esp,%ebp
  801730:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801733:	8b 45 08             	mov    0x8(%ebp),%eax
  801736:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801739:	8b 45 0c             	mov    0xc(%ebp),%eax
  80173c:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80173f:	eb 2a                	jmp    80176b <memcmp+0x3e>
		if (*s1 != *s2)
  801741:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801744:	8a 10                	mov    (%eax),%dl
  801746:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801749:	8a 00                	mov    (%eax),%al
  80174b:	38 c2                	cmp    %al,%dl
  80174d:	74 16                	je     801765 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80174f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801752:	8a 00                	mov    (%eax),%al
  801754:	0f b6 d0             	movzbl %al,%edx
  801757:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80175a:	8a 00                	mov    (%eax),%al
  80175c:	0f b6 c0             	movzbl %al,%eax
  80175f:	29 c2                	sub    %eax,%edx
  801761:	89 d0                	mov    %edx,%eax
  801763:	eb 18                	jmp    80177d <memcmp+0x50>
		s1++, s2++;
  801765:	ff 45 fc             	incl   -0x4(%ebp)
  801768:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80176b:	8b 45 10             	mov    0x10(%ebp),%eax
  80176e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801771:	89 55 10             	mov    %edx,0x10(%ebp)
  801774:	85 c0                	test   %eax,%eax
  801776:	75 c9                	jne    801741 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801778:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80177d:	c9                   	leave  
  80177e:	c3                   	ret    

0080177f <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80177f:	55                   	push   %ebp
  801780:	89 e5                	mov    %esp,%ebp
  801782:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801785:	8b 55 08             	mov    0x8(%ebp),%edx
  801788:	8b 45 10             	mov    0x10(%ebp),%eax
  80178b:	01 d0                	add    %edx,%eax
  80178d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801790:	eb 15                	jmp    8017a7 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801792:	8b 45 08             	mov    0x8(%ebp),%eax
  801795:	8a 00                	mov    (%eax),%al
  801797:	0f b6 d0             	movzbl %al,%edx
  80179a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80179d:	0f b6 c0             	movzbl %al,%eax
  8017a0:	39 c2                	cmp    %eax,%edx
  8017a2:	74 0d                	je     8017b1 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8017a4:	ff 45 08             	incl   0x8(%ebp)
  8017a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017aa:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8017ad:	72 e3                	jb     801792 <memfind+0x13>
  8017af:	eb 01                	jmp    8017b2 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8017b1:	90                   	nop
	return (void *) s;
  8017b2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8017b5:	c9                   	leave  
  8017b6:	c3                   	ret    

008017b7 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8017b7:	55                   	push   %ebp
  8017b8:	89 e5                	mov    %esp,%ebp
  8017ba:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8017bd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8017c4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017cb:	eb 03                	jmp    8017d0 <strtol+0x19>
		s++;
  8017cd:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d3:	8a 00                	mov    (%eax),%al
  8017d5:	3c 20                	cmp    $0x20,%al
  8017d7:	74 f4                	je     8017cd <strtol+0x16>
  8017d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017dc:	8a 00                	mov    (%eax),%al
  8017de:	3c 09                	cmp    $0x9,%al
  8017e0:	74 eb                	je     8017cd <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8017e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e5:	8a 00                	mov    (%eax),%al
  8017e7:	3c 2b                	cmp    $0x2b,%al
  8017e9:	75 05                	jne    8017f0 <strtol+0x39>
		s++;
  8017eb:	ff 45 08             	incl   0x8(%ebp)
  8017ee:	eb 13                	jmp    801803 <strtol+0x4c>
	else if (*s == '-')
  8017f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f3:	8a 00                	mov    (%eax),%al
  8017f5:	3c 2d                	cmp    $0x2d,%al
  8017f7:	75 0a                	jne    801803 <strtol+0x4c>
		s++, neg = 1;
  8017f9:	ff 45 08             	incl   0x8(%ebp)
  8017fc:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801803:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801807:	74 06                	je     80180f <strtol+0x58>
  801809:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80180d:	75 20                	jne    80182f <strtol+0x78>
  80180f:	8b 45 08             	mov    0x8(%ebp),%eax
  801812:	8a 00                	mov    (%eax),%al
  801814:	3c 30                	cmp    $0x30,%al
  801816:	75 17                	jne    80182f <strtol+0x78>
  801818:	8b 45 08             	mov    0x8(%ebp),%eax
  80181b:	40                   	inc    %eax
  80181c:	8a 00                	mov    (%eax),%al
  80181e:	3c 78                	cmp    $0x78,%al
  801820:	75 0d                	jne    80182f <strtol+0x78>
		s += 2, base = 16;
  801822:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801826:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80182d:	eb 28                	jmp    801857 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80182f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801833:	75 15                	jne    80184a <strtol+0x93>
  801835:	8b 45 08             	mov    0x8(%ebp),%eax
  801838:	8a 00                	mov    (%eax),%al
  80183a:	3c 30                	cmp    $0x30,%al
  80183c:	75 0c                	jne    80184a <strtol+0x93>
		s++, base = 8;
  80183e:	ff 45 08             	incl   0x8(%ebp)
  801841:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801848:	eb 0d                	jmp    801857 <strtol+0xa0>
	else if (base == 0)
  80184a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80184e:	75 07                	jne    801857 <strtol+0xa0>
		base = 10;
  801850:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801857:	8b 45 08             	mov    0x8(%ebp),%eax
  80185a:	8a 00                	mov    (%eax),%al
  80185c:	3c 2f                	cmp    $0x2f,%al
  80185e:	7e 19                	jle    801879 <strtol+0xc2>
  801860:	8b 45 08             	mov    0x8(%ebp),%eax
  801863:	8a 00                	mov    (%eax),%al
  801865:	3c 39                	cmp    $0x39,%al
  801867:	7f 10                	jg     801879 <strtol+0xc2>
			dig = *s - '0';
  801869:	8b 45 08             	mov    0x8(%ebp),%eax
  80186c:	8a 00                	mov    (%eax),%al
  80186e:	0f be c0             	movsbl %al,%eax
  801871:	83 e8 30             	sub    $0x30,%eax
  801874:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801877:	eb 42                	jmp    8018bb <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801879:	8b 45 08             	mov    0x8(%ebp),%eax
  80187c:	8a 00                	mov    (%eax),%al
  80187e:	3c 60                	cmp    $0x60,%al
  801880:	7e 19                	jle    80189b <strtol+0xe4>
  801882:	8b 45 08             	mov    0x8(%ebp),%eax
  801885:	8a 00                	mov    (%eax),%al
  801887:	3c 7a                	cmp    $0x7a,%al
  801889:	7f 10                	jg     80189b <strtol+0xe4>
			dig = *s - 'a' + 10;
  80188b:	8b 45 08             	mov    0x8(%ebp),%eax
  80188e:	8a 00                	mov    (%eax),%al
  801890:	0f be c0             	movsbl %al,%eax
  801893:	83 e8 57             	sub    $0x57,%eax
  801896:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801899:	eb 20                	jmp    8018bb <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80189b:	8b 45 08             	mov    0x8(%ebp),%eax
  80189e:	8a 00                	mov    (%eax),%al
  8018a0:	3c 40                	cmp    $0x40,%al
  8018a2:	7e 39                	jle    8018dd <strtol+0x126>
  8018a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018a7:	8a 00                	mov    (%eax),%al
  8018a9:	3c 5a                	cmp    $0x5a,%al
  8018ab:	7f 30                	jg     8018dd <strtol+0x126>
			dig = *s - 'A' + 10;
  8018ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8018b0:	8a 00                	mov    (%eax),%al
  8018b2:	0f be c0             	movsbl %al,%eax
  8018b5:	83 e8 37             	sub    $0x37,%eax
  8018b8:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8018bb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018be:	3b 45 10             	cmp    0x10(%ebp),%eax
  8018c1:	7d 19                	jge    8018dc <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8018c3:	ff 45 08             	incl   0x8(%ebp)
  8018c6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018c9:	0f af 45 10          	imul   0x10(%ebp),%eax
  8018cd:	89 c2                	mov    %eax,%edx
  8018cf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018d2:	01 d0                	add    %edx,%eax
  8018d4:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8018d7:	e9 7b ff ff ff       	jmp    801857 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8018dc:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8018dd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8018e1:	74 08                	je     8018eb <strtol+0x134>
		*endptr = (char *) s;
  8018e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018e6:	8b 55 08             	mov    0x8(%ebp),%edx
  8018e9:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8018eb:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8018ef:	74 07                	je     8018f8 <strtol+0x141>
  8018f1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018f4:	f7 d8                	neg    %eax
  8018f6:	eb 03                	jmp    8018fb <strtol+0x144>
  8018f8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018fb:	c9                   	leave  
  8018fc:	c3                   	ret    

008018fd <ltostr>:

void
ltostr(long value, char *str)
{
  8018fd:	55                   	push   %ebp
  8018fe:	89 e5                	mov    %esp,%ebp
  801900:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801903:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80190a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801911:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801915:	79 13                	jns    80192a <ltostr+0x2d>
	{
		neg = 1;
  801917:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80191e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801921:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801924:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801927:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80192a:	8b 45 08             	mov    0x8(%ebp),%eax
  80192d:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801932:	99                   	cltd   
  801933:	f7 f9                	idiv   %ecx
  801935:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801938:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80193b:	8d 50 01             	lea    0x1(%eax),%edx
  80193e:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801941:	89 c2                	mov    %eax,%edx
  801943:	8b 45 0c             	mov    0xc(%ebp),%eax
  801946:	01 d0                	add    %edx,%eax
  801948:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80194b:	83 c2 30             	add    $0x30,%edx
  80194e:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801950:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801953:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801958:	f7 e9                	imul   %ecx
  80195a:	c1 fa 02             	sar    $0x2,%edx
  80195d:	89 c8                	mov    %ecx,%eax
  80195f:	c1 f8 1f             	sar    $0x1f,%eax
  801962:	29 c2                	sub    %eax,%edx
  801964:	89 d0                	mov    %edx,%eax
  801966:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801969:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80196d:	75 bb                	jne    80192a <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80196f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801976:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801979:	48                   	dec    %eax
  80197a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80197d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801981:	74 3d                	je     8019c0 <ltostr+0xc3>
		start = 1 ;
  801983:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80198a:	eb 34                	jmp    8019c0 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80198c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80198f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801992:	01 d0                	add    %edx,%eax
  801994:	8a 00                	mov    (%eax),%al
  801996:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801999:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80199c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80199f:	01 c2                	add    %eax,%edx
  8019a1:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8019a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019a7:	01 c8                	add    %ecx,%eax
  8019a9:	8a 00                	mov    (%eax),%al
  8019ab:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8019ad:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8019b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b3:	01 c2                	add    %eax,%edx
  8019b5:	8a 45 eb             	mov    -0x15(%ebp),%al
  8019b8:	88 02                	mov    %al,(%edx)
		start++ ;
  8019ba:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8019bd:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8019c0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019c3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8019c6:	7c c4                	jl     80198c <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8019c8:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8019cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019ce:	01 d0                	add    %edx,%eax
  8019d0:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8019d3:	90                   	nop
  8019d4:	c9                   	leave  
  8019d5:	c3                   	ret    

008019d6 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8019d6:	55                   	push   %ebp
  8019d7:	89 e5                	mov    %esp,%ebp
  8019d9:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8019dc:	ff 75 08             	pushl  0x8(%ebp)
  8019df:	e8 c4 f9 ff ff       	call   8013a8 <strlen>
  8019e4:	83 c4 04             	add    $0x4,%esp
  8019e7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8019ea:	ff 75 0c             	pushl  0xc(%ebp)
  8019ed:	e8 b6 f9 ff ff       	call   8013a8 <strlen>
  8019f2:	83 c4 04             	add    $0x4,%esp
  8019f5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019f8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019ff:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801a06:	eb 17                	jmp    801a1f <strcconcat+0x49>
		final[s] = str1[s] ;
  801a08:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a0b:	8b 45 10             	mov    0x10(%ebp),%eax
  801a0e:	01 c2                	add    %eax,%edx
  801a10:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801a13:	8b 45 08             	mov    0x8(%ebp),%eax
  801a16:	01 c8                	add    %ecx,%eax
  801a18:	8a 00                	mov    (%eax),%al
  801a1a:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801a1c:	ff 45 fc             	incl   -0x4(%ebp)
  801a1f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a22:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801a25:	7c e1                	jl     801a08 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801a27:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801a2e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801a35:	eb 1f                	jmp    801a56 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801a37:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a3a:	8d 50 01             	lea    0x1(%eax),%edx
  801a3d:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801a40:	89 c2                	mov    %eax,%edx
  801a42:	8b 45 10             	mov    0x10(%ebp),%eax
  801a45:	01 c2                	add    %eax,%edx
  801a47:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a4a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a4d:	01 c8                	add    %ecx,%eax
  801a4f:	8a 00                	mov    (%eax),%al
  801a51:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a53:	ff 45 f8             	incl   -0x8(%ebp)
  801a56:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a59:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a5c:	7c d9                	jl     801a37 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a5e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a61:	8b 45 10             	mov    0x10(%ebp),%eax
  801a64:	01 d0                	add    %edx,%eax
  801a66:	c6 00 00             	movb   $0x0,(%eax)
}
  801a69:	90                   	nop
  801a6a:	c9                   	leave  
  801a6b:	c3                   	ret    

00801a6c <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a6c:	55                   	push   %ebp
  801a6d:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a6f:	8b 45 14             	mov    0x14(%ebp),%eax
  801a72:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a78:	8b 45 14             	mov    0x14(%ebp),%eax
  801a7b:	8b 00                	mov    (%eax),%eax
  801a7d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a84:	8b 45 10             	mov    0x10(%ebp),%eax
  801a87:	01 d0                	add    %edx,%eax
  801a89:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a8f:	eb 0c                	jmp    801a9d <strsplit+0x31>
			*string++ = 0;
  801a91:	8b 45 08             	mov    0x8(%ebp),%eax
  801a94:	8d 50 01             	lea    0x1(%eax),%edx
  801a97:	89 55 08             	mov    %edx,0x8(%ebp)
  801a9a:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a9d:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa0:	8a 00                	mov    (%eax),%al
  801aa2:	84 c0                	test   %al,%al
  801aa4:	74 18                	je     801abe <strsplit+0x52>
  801aa6:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa9:	8a 00                	mov    (%eax),%al
  801aab:	0f be c0             	movsbl %al,%eax
  801aae:	50                   	push   %eax
  801aaf:	ff 75 0c             	pushl  0xc(%ebp)
  801ab2:	e8 83 fa ff ff       	call   80153a <strchr>
  801ab7:	83 c4 08             	add    $0x8,%esp
  801aba:	85 c0                	test   %eax,%eax
  801abc:	75 d3                	jne    801a91 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801abe:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac1:	8a 00                	mov    (%eax),%al
  801ac3:	84 c0                	test   %al,%al
  801ac5:	74 5a                	je     801b21 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801ac7:	8b 45 14             	mov    0x14(%ebp),%eax
  801aca:	8b 00                	mov    (%eax),%eax
  801acc:	83 f8 0f             	cmp    $0xf,%eax
  801acf:	75 07                	jne    801ad8 <strsplit+0x6c>
		{
			return 0;
  801ad1:	b8 00 00 00 00       	mov    $0x0,%eax
  801ad6:	eb 66                	jmp    801b3e <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801ad8:	8b 45 14             	mov    0x14(%ebp),%eax
  801adb:	8b 00                	mov    (%eax),%eax
  801add:	8d 48 01             	lea    0x1(%eax),%ecx
  801ae0:	8b 55 14             	mov    0x14(%ebp),%edx
  801ae3:	89 0a                	mov    %ecx,(%edx)
  801ae5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801aec:	8b 45 10             	mov    0x10(%ebp),%eax
  801aef:	01 c2                	add    %eax,%edx
  801af1:	8b 45 08             	mov    0x8(%ebp),%eax
  801af4:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801af6:	eb 03                	jmp    801afb <strsplit+0x8f>
			string++;
  801af8:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801afb:	8b 45 08             	mov    0x8(%ebp),%eax
  801afe:	8a 00                	mov    (%eax),%al
  801b00:	84 c0                	test   %al,%al
  801b02:	74 8b                	je     801a8f <strsplit+0x23>
  801b04:	8b 45 08             	mov    0x8(%ebp),%eax
  801b07:	8a 00                	mov    (%eax),%al
  801b09:	0f be c0             	movsbl %al,%eax
  801b0c:	50                   	push   %eax
  801b0d:	ff 75 0c             	pushl  0xc(%ebp)
  801b10:	e8 25 fa ff ff       	call   80153a <strchr>
  801b15:	83 c4 08             	add    $0x8,%esp
  801b18:	85 c0                	test   %eax,%eax
  801b1a:	74 dc                	je     801af8 <strsplit+0x8c>
			string++;
	}
  801b1c:	e9 6e ff ff ff       	jmp    801a8f <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801b21:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801b22:	8b 45 14             	mov    0x14(%ebp),%eax
  801b25:	8b 00                	mov    (%eax),%eax
  801b27:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b2e:	8b 45 10             	mov    0x10(%ebp),%eax
  801b31:	01 d0                	add    %edx,%eax
  801b33:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801b39:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801b3e:	c9                   	leave  
  801b3f:	c3                   	ret    

00801b40 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801b40:	55                   	push   %ebp
  801b41:	89 e5                	mov    %esp,%ebp
  801b43:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801b46:	8b 45 08             	mov    0x8(%ebp),%eax
  801b49:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801b4c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b53:	eb 4a                	jmp    801b9f <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b55:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b58:	8b 45 08             	mov    0x8(%ebp),%eax
  801b5b:	01 c2                	add    %eax,%edx
  801b5d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b60:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b63:	01 c8                	add    %ecx,%eax
  801b65:	8a 00                	mov    (%eax),%al
  801b67:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b69:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b6f:	01 d0                	add    %edx,%eax
  801b71:	8a 00                	mov    (%eax),%al
  801b73:	3c 40                	cmp    $0x40,%al
  801b75:	7e 25                	jle    801b9c <str2lower+0x5c>
  801b77:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b7a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b7d:	01 d0                	add    %edx,%eax
  801b7f:	8a 00                	mov    (%eax),%al
  801b81:	3c 5a                	cmp    $0x5a,%al
  801b83:	7f 17                	jg     801b9c <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b85:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b88:	8b 45 08             	mov    0x8(%ebp),%eax
  801b8b:	01 d0                	add    %edx,%eax
  801b8d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b90:	8b 55 08             	mov    0x8(%ebp),%edx
  801b93:	01 ca                	add    %ecx,%edx
  801b95:	8a 12                	mov    (%edx),%dl
  801b97:	83 c2 20             	add    $0x20,%edx
  801b9a:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b9c:	ff 45 fc             	incl   -0x4(%ebp)
  801b9f:	ff 75 0c             	pushl  0xc(%ebp)
  801ba2:	e8 01 f8 ff ff       	call   8013a8 <strlen>
  801ba7:	83 c4 04             	add    $0x4,%esp
  801baa:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801bad:	7f a6                	jg     801b55 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801baf:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801bb2:	c9                   	leave  
  801bb3:	c3                   	ret    

00801bb4 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801bb4:	55                   	push   %ebp
  801bb5:	89 e5                	mov    %esp,%ebp
  801bb7:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801bba:	a1 10 50 80 00       	mov    0x805010,%eax
  801bbf:	85 c0                	test   %eax,%eax
  801bc1:	74 2d                	je     801bf0 <uheap_init+0x3c>
	{
		buddy_init();
  801bc3:	e8 3c 0d 00 00       	call   802904 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801bc8:	e8 e6 0b 00 00       	call   8027b3 <sys_get_uheap_strategy>
  801bcd:	a3 48 50 80 00       	mov    %eax,0x805048
		uheapPageAllocStart = USER_HEAP_START;
  801bd2:	c7 05 20 51 80 00 00 	movl   $0x80000000,0x805120
  801bd9:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801bdc:	c7 05 4c 50 80 00 00 	movl   $0x80000000,0x80504c
  801be3:	00 00 80 
		__firstTimeFlag = 0;
  801be6:	c7 05 10 50 80 00 00 	movl   $0x0,0x805010
  801bed:	00 00 00 
	}
}
  801bf0:	90                   	nop
  801bf1:	c9                   	leave  
  801bf2:	c3                   	ret    

00801bf3 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801bf3:	55                   	push   %ebp
  801bf4:	89 e5                	mov    %esp,%ebp
  801bf6:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801bf9:	8b 45 08             	mov    0x8(%ebp),%eax
  801bfc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801bff:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801c02:	05 00 00 00 80       	add    $0x80000000,%eax
  801c07:	c1 e8 0c             	shr    $0xc,%eax
  801c0a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801c0d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801c10:	c9                   	leave  
  801c11:	c3                   	ret    

00801c12 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801c12:	55                   	push   %ebp
  801c13:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801c15:	8b 45 08             	mov    0x8(%ebp),%eax
  801c18:	05 00 00 08 00       	add    $0x80000,%eax
  801c1d:	c1 e0 0c             	shl    $0xc,%eax
}
  801c20:	5d                   	pop    %ebp
  801c21:	c3                   	ret    

00801c22 <uremgap>:

void uremgap(uint32 curgap)
{
  801c22:	55                   	push   %ebp
  801c23:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801c25:	8b 45 08             	mov    0x8(%ebp),%eax
  801c28:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801c2f:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c34:	74 1d                	je     801c53 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801c36:	8b 45 08             	mov    0x8(%ebp),%eax
  801c39:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801c40:	8b 55 08             	mov    0x8(%ebp),%edx
  801c43:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801c4a:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801c51:	eb 0f                	jmp    801c62 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801c53:	8b 45 08             	mov    0x8(%ebp),%eax
  801c56:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c5d:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801c62:	8b 45 08             	mov    0x8(%ebp),%eax
  801c65:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c6c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c71:	74 1d                	je     801c90 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801c73:	8b 45 08             	mov    0x8(%ebp),%eax
  801c76:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c7d:	8b 55 08             	mov    0x8(%ebp),%edx
  801c80:	8b 14 95 60 51 88 00 	mov    0x885160(,%edx,4),%edx
  801c87:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
  801c8e:	eb 0f                	jmp    801c9f <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801c90:	8b 45 08             	mov    0x8(%ebp),%eax
  801c93:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801c9a:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801c9f:	8b 45 08             	mov    0x8(%ebp),%eax
  801ca2:	c7 04 85 60 51 88 00 	movl   $0xa0000000,0x885160(,%eax,4)
  801ca9:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801cad:	8b 45 08             	mov    0x8(%ebp),%eax
  801cb0:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801cb7:	00 00 00 a0 
}
  801cbb:	90                   	nop
  801cbc:	5d                   	pop    %ebp
  801cbd:	c3                   	ret    

00801cbe <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801cbe:	55                   	push   %ebp
  801cbf:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801cc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cc4:	8b 55 08             	mov    0x8(%ebp),%edx
  801cc7:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)

    if (idxafter == UMAXXING)
  801cce:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801cd5:	75 1a                	jne    801cf1 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801cd7:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801cdd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ce0:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        UFirstGap = curgap;
  801ce7:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cea:	a3 08 50 80 00       	mov    %eax,0x805008
  801cef:	eb 21                	jmp    801d12 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801cf1:	8b 45 08             	mov    0x8(%ebp),%eax
  801cf4:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801cfb:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cfe:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
        unext[idxafter] = curgap;
  801d05:	8b 45 08             	mov    0x8(%ebp),%eax
  801d08:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d0b:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801d12:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d15:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801d1c:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d21:	74 16                	je     801d39 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801d23:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d26:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801d2d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d30:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    else
        ULastGap = curgap;
}
  801d37:	eb 08                	jmp    801d41 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801d39:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d3c:	a3 0c 50 80 00       	mov    %eax,0x80500c
}
  801d41:	90                   	nop
  801d42:	5d                   	pop    %ebp
  801d43:	c3                   	ret    

00801d44 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801d44:	55                   	push   %ebp
  801d45:	89 e5                	mov    %esp,%ebp
  801d47:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801d4a:	83 ec 0c             	sub    $0xc,%esp
  801d4d:	68 00 10 00 00       	push   $0x1000
  801d52:	e8 6a 00 00 00       	call   801dc1 <malloc>
  801d57:	83 c4 10             	add    $0x10,%esp
  801d5a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801d5d:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d61:	75 07                	jne    801d6a <create_buddy_space+0x26>
  801d63:	b8 00 00 00 00       	mov    $0x0,%eax
  801d68:	eb 22                	jmp    801d8c <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801d6a:	83 ec 0c             	sub    $0xc,%esp
  801d6d:	ff 75 f4             	pushl  -0xc(%ebp)
  801d70:	e8 7e fe ff ff       	call   801bf3 <ugetindex>
  801d75:	83 c4 10             	add    $0x10,%esp
  801d78:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801d7b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d7e:	c7 04 85 a0 51 98 00 	movl   $0x1,0x9851a0(,%eax,4)
  801d85:	01 00 00 00 
	return va;
  801d89:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d8c:	c9                   	leave  
  801d8d:	c3                   	ret    

00801d8e <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801d8e:	55                   	push   %ebp
  801d8f:	89 e5                	mov    %esp,%ebp
  801d91:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801d94:	ff 75 08             	pushl  0x8(%ebp)
  801d97:	e8 57 fe ff ff       	call   801bf3 <ugetindex>
  801d9c:	83 c4 04             	add    $0x4,%esp
  801d9f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801da2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801da5:	c7 04 85 a0 51 98 00 	movl   $0x0,0x9851a0(,%eax,4)
  801dac:	00 00 00 00 
	free(va);
  801db0:	83 ec 0c             	sub    $0xc,%esp
  801db3:	ff 75 08             	pushl  0x8(%ebp)
  801db6:	e8 50 02 00 00       	call   80200b <free>
  801dbb:	83 c4 10             	add    $0x10,%esp
}
  801dbe:	90                   	nop
  801dbf:	c9                   	leave  
  801dc0:	c3                   	ret    

00801dc1 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801dc1:	55                   	push   %ebp
  801dc2:	89 e5                	mov    %esp,%ebp
  801dc4:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801dc7:	e8 e8 fd ff ff       	call   801bb4 <uheap_init>
	if (size == 0) return NULL ;
  801dcc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801dd0:	75 0a                	jne    801ddc <malloc+0x1b>
  801dd2:	b8 00 00 00 00       	mov    $0x0,%eax
  801dd7:	e9 2d 02 00 00       	jmp    802009 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801ddc:	8b 45 08             	mov    0x8(%ebp),%eax
  801ddf:	83 c0 0a             	add    $0xa,%eax
  801de2:	3d 00 08 00 00       	cmp    $0x800,%eax
  801de7:	77 13                	ja     801dfc <malloc+0x3b>
  801de9:	83 ec 0c             	sub    $0xc,%esp
  801dec:	ff 75 08             	pushl  0x8(%ebp)
  801def:	e8 ca 0b 00 00       	call   8029be <alloc_block>
  801df4:	83 c4 10             	add    $0x10,%esp
  801df7:	e9 0d 02 00 00       	jmp    802009 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801dfc:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801e03:	8b 55 08             	mov    0x8(%ebp),%edx
  801e06:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801e09:	01 d0                	add    %edx,%eax
  801e0b:	48                   	dec    %eax
  801e0c:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801e0f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e12:	ba 00 00 00 00       	mov    $0x0,%edx
  801e17:	f7 75 ec             	divl   -0x14(%ebp)
  801e1a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e1d:	29 d0                	sub    %edx,%eax
  801e1f:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801e22:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801e29:	76 0a                	jbe    801e35 <malloc+0x74>
  801e2b:	b8 00 00 00 00       	mov    $0x0,%eax
  801e30:	e9 d4 01 00 00       	jmp    802009 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801e35:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e3c:	a1 08 50 80 00       	mov    0x805008,%eax
  801e41:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e44:	eb 4b                	jmp    801e91 <malloc+0xd0>
	{
		if(usz[cur] == size){
  801e46:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e49:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801e50:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e53:	75 08                	jne    801e5d <malloc+0x9c>
			mx = cur;
  801e55:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e58:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801e5b:	eb 3d                	jmp    801e9a <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801e5d:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e64:	74 18                	je     801e7e <malloc+0xbd>
  801e66:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e69:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  801e70:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e73:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801e7a:	39 c2                	cmp    %eax,%edx
  801e7c:	73 06                	jae    801e84 <malloc+0xc3>
  801e7e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e81:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e84:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e87:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e8e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e91:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801e98:	75 ac                	jne    801e46 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801e9a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801ea1:	0f 84 a3 00 00 00    	je     801f4a <malloc+0x189>
  801ea7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eaa:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801eb1:	3b 45 08             	cmp    0x8(%ebp),%eax
  801eb4:	0f 86 90 00 00 00    	jbe    801f4a <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801eba:	83 ec 0c             	sub    $0xc,%esp
  801ebd:	ff 75 f0             	pushl  -0x10(%ebp)
  801ec0:	e8 4d fd ff ff       	call   801c12 <ugetaddr>
  801ec5:	83 c4 10             	add    $0x10,%esp
  801ec8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801ecb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ece:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801ed5:	2b 45 08             	sub    0x8(%ebp),%eax
  801ed8:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801edb:	8b 45 08             	mov    0x8(%ebp),%eax
  801ede:	c1 e8 0c             	shr    $0xc,%eax
  801ee1:	89 c2                	mov    %eax,%edx
  801ee3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee6:	01 d0                	add    %edx,%eax
  801ee8:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801eeb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eee:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801ef5:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801ef8:	83 ec 0c             	sub    $0xc,%esp
  801efb:	ff 75 f0             	pushl  -0x10(%ebp)
  801efe:	e8 1f fd ff ff       	call   801c22 <uremgap>
  801f03:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f06:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f09:	8b 55 08             	mov    0x8(%ebp),%edx
  801f0c:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		usz[newadd] = newsz;
  801f13:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801f16:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801f19:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uaddgap(prv, newadd);
  801f20:	83 ec 08             	sub    $0x8,%esp
  801f23:	ff 75 dc             	pushl  -0x24(%ebp)
  801f26:	ff 75 d8             	pushl  -0x28(%ebp)
  801f29:	e8 90 fd ff ff       	call   801cbe <uaddgap>
  801f2e:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801f31:	83 ec 08             	sub    $0x8,%esp
  801f34:	ff 75 08             	pushl  0x8(%ebp)
  801f37:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f3a:	e8 a9 09 00 00       	call   8028e8 <sys_allocate_user_mem>
  801f3f:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f42:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f45:	e9 bf 00 00 00       	jmp    802009 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801f4a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f51:	74 51                	je     801fa4 <malloc+0x1e3>
  801f53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f56:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  801f5d:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f60:	75 42                	jne    801fa4 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801f62:	83 ec 0c             	sub    $0xc,%esp
  801f65:	ff 75 f0             	pushl  -0x10(%ebp)
  801f68:	e8 a5 fc ff ff       	call   801c12 <ugetaddr>
  801f6d:	83 c4 10             	add    $0x10,%esp
  801f70:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801f73:	83 ec 0c             	sub    $0xc,%esp
  801f76:	ff 75 f0             	pushl  -0x10(%ebp)
  801f79:	e8 a4 fc ff ff       	call   801c22 <uremgap>
  801f7e:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f81:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f84:	8b 55 08             	mov    0x8(%ebp),%edx
  801f87:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801f8e:	83 ec 08             	sub    $0x8,%esp
  801f91:	ff 75 08             	pushl  0x8(%ebp)
  801f94:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f97:	e8 4c 09 00 00       	call   8028e8 <sys_allocate_user_mem>
  801f9c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f9f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801fa2:	eb 65                	jmp    802009 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801fa4:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801fa9:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801fae:	29 c2                	sub    %eax,%edx
  801fb0:	89 d0                	mov    %edx,%eax
  801fb2:	3b 45 08             	cmp    0x8(%ebp),%eax
  801fb5:	73 07                	jae    801fbe <malloc+0x1fd>
  801fb7:	b8 00 00 00 00       	mov    $0x0,%eax
  801fbc:	eb 4b                	jmp    802009 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801fbe:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801fc3:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801fc6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801fc9:	83 ec 0c             	sub    $0xc,%esp
  801fcc:	50                   	push   %eax
  801fcd:	e8 21 fc ff ff       	call   801bf3 <ugetindex>
  801fd2:	83 c4 10             	add    $0x10,%esp
  801fd5:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801fd8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801fdb:	8b 55 08             	mov    0x8(%ebp),%edx
  801fde:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
		uheapPageAllocBreak += size;
  801fe5:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  801feb:	8b 45 08             	mov    0x8(%ebp),%eax
  801fee:	01 d0                	add    %edx,%eax
  801ff0:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  801ff5:	83 ec 08             	sub    $0x8,%esp
  801ff8:	ff 75 08             	pushl  0x8(%ebp)
  801ffb:	ff 75 d0             	pushl  -0x30(%ebp)
  801ffe:	e8 e5 08 00 00       	call   8028e8 <sys_allocate_user_mem>
  802003:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  802006:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  802009:	c9                   	leave  
  80200a:	c3                   	ret    

0080200b <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  80200b:	55                   	push   %ebp
  80200c:	89 e5                	mov    %esp,%ebp
  80200e:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  802011:	8b 45 08             	mov    0x8(%ebp),%eax
  802014:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  802017:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80201a:	85 c0                	test   %eax,%eax
  80201c:	0f 89 fd 01 00 00    	jns    80221f <free+0x214>
  802022:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802027:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  80202a:	0f 83 ef 01 00 00    	jae    80221f <free+0x214>
  802030:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802034:	0f 84 e5 01 00 00    	je     80221f <free+0x214>
	uint32 index = ugetindex((void*)va);
  80203a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80203d:	50                   	push   %eax
  80203e:	e8 b0 fb ff ff       	call   801bf3 <ugetindex>
  802043:	83 c4 04             	add    $0x4,%esp
  802046:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802049:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80204c:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  802053:	85 c0                	test   %eax,%eax
  802055:	74 13                	je     80206a <free+0x5f>
		free_block(virtual_address);
  802057:	83 ec 0c             	sub    $0xc,%esp
  80205a:	ff 75 08             	pushl  0x8(%ebp)
  80205d:	e8 12 0e 00 00       	call   802e74 <free_block>
  802062:	83 c4 10             	add    $0x10,%esp
		return;
  802065:	e9 b9 01 00 00       	jmp    802223 <free+0x218>
	}
	uint32 size = usz[index];
  80206a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80206d:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802074:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802077:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80207a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80207d:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802084:	a1 08 50 80 00       	mov    0x805008,%eax
  802089:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80208c:	eb 1b                	jmp    8020a9 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80208e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802091:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802094:	73 1e                	jae    8020b4 <free+0xa9>
  802096:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802099:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80209c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80209f:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020a6:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8020a9:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  8020b0:	75 dc                	jne    80208e <free+0x83>
  8020b2:	eb 01                	jmp    8020b5 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  8020b4:	90                   	nop
	}
	uaddgap(insertidx, cur);
  8020b5:	83 ec 08             	sub    $0x8,%esp
  8020b8:	ff 75 e0             	pushl  -0x20(%ebp)
  8020bb:	ff 75 f0             	pushl  -0x10(%ebp)
  8020be:	e8 fb fb ff ff       	call   801cbe <uaddgap>
  8020c3:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8020c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020c9:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020d0:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8020d3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020d6:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  8020dd:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8020e0:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8020e7:	74 55                	je     80213e <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8020e9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020ec:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8020f3:	c1 e8 0c             	shr    $0xc,%eax
  8020f6:	89 c2                	mov    %eax,%edx
  8020f8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020fb:	01 d0                	add    %edx,%eax
  8020fd:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802100:	75 3c                	jne    80213e <free+0x133>
			usz[cur] += usz[nxt];
  802102:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802105:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  80210c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80210f:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802116:	01 c2                	add    %eax,%edx
  802118:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80211b:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[nxt] = 0;
  802122:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802125:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  80212c:	00 00 00 00 
			uremgap(nxt);
  802130:	83 ec 0c             	sub    $0xc,%esp
  802133:	ff 75 dc             	pushl  -0x24(%ebp)
  802136:	e8 e7 fa ff ff       	call   801c22 <uremgap>
  80213b:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  80213e:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  802145:	74 5b                	je     8021a2 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  802147:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80214a:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802151:	c1 e8 0c             	shr    $0xc,%eax
  802154:	89 c2                	mov    %eax,%edx
  802156:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802159:	01 d0                	add    %edx,%eax
  80215b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80215e:	75 42                	jne    8021a2 <free+0x197>
			usz[prv] += usz[cur];
  802160:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802163:	8b 14 85 40 51 80 00 	mov    0x805140(,%eax,4),%edx
  80216a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80216d:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  802174:	01 c2                	add    %eax,%edx
  802176:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802179:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
			usz[cur] = 0;
  802180:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802183:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  80218a:	00 00 00 00 
			uremgap(cur);
  80218e:	83 ec 0c             	sub    $0xc,%esp
  802191:	ff 75 e0             	pushl  -0x20(%ebp)
  802194:	e8 89 fa ff ff       	call   801c22 <uremgap>
  802199:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80219c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80219f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  8021a2:	83 ec 08             	sub    $0x8,%esp
  8021a5:	ff 75 e4             	pushl  -0x1c(%ebp)
  8021a8:	ff 75 ec             	pushl  -0x14(%ebp)
  8021ab:	e8 1c 07 00 00       	call   8028cc <sys_free_user_mem>
  8021b0:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  8021b3:	eb 5c                	jmp    802211 <free+0x206>
		uint32 tmp = ULastGap;
  8021b5:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8021ba:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8021bd:	83 ec 0c             	sub    $0xc,%esp
  8021c0:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021c3:	e8 4a fa ff ff       	call   801c12 <ugetaddr>
  8021c8:	83 c4 10             	add    $0x10,%esp
  8021cb:	89 c2                	mov    %eax,%edx
  8021cd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021d0:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8021d7:	01 c2                	add    %eax,%edx
  8021d9:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8021de:	39 c2                	cmp    %eax,%edx
  8021e0:	75 40                	jne    802222 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8021e2:	83 ec 0c             	sub    $0xc,%esp
  8021e5:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021e8:	e8 25 fa ff ff       	call   801c12 <ugetaddr>
  8021ed:	83 c4 10             	add    $0x10,%esp
  8021f0:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8021f5:	83 ec 0c             	sub    $0xc,%esp
  8021f8:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021fb:	e8 22 fa ff ff       	call   801c22 <uremgap>
  802200:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802203:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802206:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  80220d:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  802211:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802216:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  80221b:	75 98                	jne    8021b5 <free+0x1aa>
  80221d:	eb 04                	jmp    802223 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  80221f:	90                   	nop
  802220:	eb 01                	jmp    802223 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802222:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  802223:	c9                   	leave  
  802224:	c3                   	ret    

00802225 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  802225:	55                   	push   %ebp
  802226:	89 e5                	mov    %esp,%ebp
  802228:	83 ec 38             	sub    $0x38,%esp
  80222b:	8b 45 10             	mov    0x10(%ebp),%eax
  80222e:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802231:	e8 7e f9 ff ff       	call   801bb4 <uheap_init>
	if (size == 0) return NULL ;
  802236:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80223a:	75 0a                	jne    802246 <smalloc+0x21>
  80223c:	b8 00 00 00 00       	mov    $0x0,%eax
  802241:	e9 87 00 00 00       	jmp    8022cd <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  802246:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80224d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802250:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802253:	01 d0                	add    %edx,%eax
  802255:	48                   	dec    %eax
  802256:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802259:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80225c:	ba 00 00 00 00       	mov    $0x0,%edx
  802261:	f7 75 f4             	divl   -0xc(%ebp)
  802264:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802267:	29 d0                	sub    %edx,%eax
  802269:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80226c:	83 ec 0c             	sub    $0xc,%esp
  80226f:	ff 75 ec             	pushl  -0x14(%ebp)
  802272:	e8 4a fb ff ff       	call   801dc1 <malloc>
  802277:	83 c4 10             	add    $0x10,%esp
  80227a:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80227d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802281:	75 07                	jne    80228a <smalloc+0x65>
  802283:	b8 00 00 00 00       	mov    $0x0,%eax
  802288:	eb 43                	jmp    8022cd <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  80228a:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80228e:	ff 75 e8             	pushl  -0x18(%ebp)
  802291:	50                   	push   %eax
  802292:	ff 75 0c             	pushl  0xc(%ebp)
  802295:	ff 75 08             	pushl  0x8(%ebp)
  802298:	e8 eb 02 00 00       	call   802588 <sys_create_shared_object>
  80229d:	83 c4 10             	add    $0x10,%esp
  8022a0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  8022a3:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  8022a7:	74 0c                	je     8022b5 <smalloc+0x90>
  8022a9:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  8022ad:	74 06                	je     8022b5 <smalloc+0x90>
  8022af:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  8022b3:	75 15                	jne    8022ca <smalloc+0xa5>
		free(va);
  8022b5:	83 ec 0c             	sub    $0xc,%esp
  8022b8:	ff 75 e8             	pushl  -0x18(%ebp)
  8022bb:	e8 4b fd ff ff       	call   80200b <free>
  8022c0:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8022c3:	b8 00 00 00 00       	mov    $0x0,%eax
  8022c8:	eb 03                	jmp    8022cd <smalloc+0xa8>
	}
	return va;
  8022ca:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8022cd:	c9                   	leave  
  8022ce:	c3                   	ret    

008022cf <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8022cf:	55                   	push   %ebp
  8022d0:	89 e5                	mov    %esp,%ebp
  8022d2:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022d5:	e8 da f8 ff ff       	call   801bb4 <uheap_init>
	//==============================================================
	int size = 0;
  8022da:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8022e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8022e4:	83 ec 04             	sub    $0x4,%esp
  8022e7:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8022ea:	52                   	push   %edx
  8022eb:	ff 75 0c             	pushl  0xc(%ebp)
  8022ee:	50                   	push   %eax
  8022ef:	e8 be 02 00 00       	call   8025b2 <sys_get_share_info>
  8022f4:	83 c4 10             	add    $0x10,%esp
  8022f7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8022fa:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8022fe:	75 07                	jne    802307 <sget+0x38>
  802300:	b8 00 00 00 00       	mov    $0x0,%eax
  802305:	eb 6b                	jmp    802372 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  802307:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  80230e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802311:	89 c2                	mov    %eax,%edx
  802313:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802316:	01 d0                	add    %edx,%eax
  802318:	48                   	dec    %eax
  802319:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80231c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80231f:	ba 00 00 00 00       	mov    $0x0,%edx
  802324:	f7 75 f0             	divl   -0x10(%ebp)
  802327:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80232a:	29 d0                	sub    %edx,%eax
  80232c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  80232f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802332:	83 ec 0c             	sub    $0xc,%esp
  802335:	50                   	push   %eax
  802336:	e8 86 fa ff ff       	call   801dc1 <malloc>
  80233b:	83 c4 10             	add    $0x10,%esp
  80233e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802341:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802345:	75 07                	jne    80234e <sget+0x7f>
  802347:	b8 00 00 00 00       	mov    $0x0,%eax
  80234c:	eb 24                	jmp    802372 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  80234e:	83 ec 08             	sub    $0x8,%esp
  802351:	ff 75 e8             	pushl  -0x18(%ebp)
  802354:	ff 75 f4             	pushl  -0xc(%ebp)
  802357:	e8 74 02 00 00       	call   8025d0 <sys_get_shared_object>
  80235c:	83 c4 10             	add    $0x10,%esp
  80235f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  802362:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802366:	75 05                	jne    80236d <sget+0x9e>
  802368:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80236b:	eb 05                	jmp    802372 <sget+0xa3>
	else return NULL;
  80236d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802372:	c9                   	leave  
  802373:	c3                   	ret    

00802374 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802374:	55                   	push   %ebp
  802375:	89 e5                	mov    %esp,%ebp
  802377:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80237a:	83 ec 04             	sub    $0x4,%esp
  80237d:	68 c8 3f 80 00       	push   $0x803fc8
  802382:	68 0f 01 00 00       	push   $0x10f
  802387:	68 ec 3f 80 00       	push   $0x803fec
  80238c:	e8 70 e6 ff ff       	call   800a01 <_panic>

00802391 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802391:	55                   	push   %ebp
  802392:	89 e5                	mov    %esp,%ebp
  802394:	57                   	push   %edi
  802395:	56                   	push   %esi
  802396:	53                   	push   %ebx
  802397:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80239a:	8b 45 08             	mov    0x8(%ebp),%eax
  80239d:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023a0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8023a3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8023a6:	8b 7d 18             	mov    0x18(%ebp),%edi
  8023a9:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8023ac:	cd 30                	int    $0x30
  8023ae:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8023b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8023b4:	83 c4 10             	add    $0x10,%esp
  8023b7:	5b                   	pop    %ebx
  8023b8:	5e                   	pop    %esi
  8023b9:	5f                   	pop    %edi
  8023ba:	5d                   	pop    %ebp
  8023bb:	c3                   	ret    

008023bc <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8023bc:	55                   	push   %ebp
  8023bd:	89 e5                	mov    %esp,%ebp
  8023bf:	83 ec 04             	sub    $0x4,%esp
  8023c2:	8b 45 10             	mov    0x10(%ebp),%eax
  8023c5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8023c8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8023cb:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8023cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8023d2:	6a 00                	push   $0x0
  8023d4:	51                   	push   %ecx
  8023d5:	52                   	push   %edx
  8023d6:	ff 75 0c             	pushl  0xc(%ebp)
  8023d9:	50                   	push   %eax
  8023da:	6a 00                	push   $0x0
  8023dc:	e8 b0 ff ff ff       	call   802391 <syscall>
  8023e1:	83 c4 18             	add    $0x18,%esp
}
  8023e4:	90                   	nop
  8023e5:	c9                   	leave  
  8023e6:	c3                   	ret    

008023e7 <sys_cgetc>:

int
sys_cgetc(void)
{
  8023e7:	55                   	push   %ebp
  8023e8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8023ea:	6a 00                	push   $0x0
  8023ec:	6a 00                	push   $0x0
  8023ee:	6a 00                	push   $0x0
  8023f0:	6a 00                	push   $0x0
  8023f2:	6a 00                	push   $0x0
  8023f4:	6a 02                	push   $0x2
  8023f6:	e8 96 ff ff ff       	call   802391 <syscall>
  8023fb:	83 c4 18             	add    $0x18,%esp
}
  8023fe:	c9                   	leave  
  8023ff:	c3                   	ret    

00802400 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802400:	55                   	push   %ebp
  802401:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802403:	6a 00                	push   $0x0
  802405:	6a 00                	push   $0x0
  802407:	6a 00                	push   $0x0
  802409:	6a 00                	push   $0x0
  80240b:	6a 00                	push   $0x0
  80240d:	6a 03                	push   $0x3
  80240f:	e8 7d ff ff ff       	call   802391 <syscall>
  802414:	83 c4 18             	add    $0x18,%esp
}
  802417:	90                   	nop
  802418:	c9                   	leave  
  802419:	c3                   	ret    

0080241a <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80241a:	55                   	push   %ebp
  80241b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  80241d:	6a 00                	push   $0x0
  80241f:	6a 00                	push   $0x0
  802421:	6a 00                	push   $0x0
  802423:	6a 00                	push   $0x0
  802425:	6a 00                	push   $0x0
  802427:	6a 04                	push   $0x4
  802429:	e8 63 ff ff ff       	call   802391 <syscall>
  80242e:	83 c4 18             	add    $0x18,%esp
}
  802431:	90                   	nop
  802432:	c9                   	leave  
  802433:	c3                   	ret    

00802434 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802434:	55                   	push   %ebp
  802435:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802437:	8b 55 0c             	mov    0xc(%ebp),%edx
  80243a:	8b 45 08             	mov    0x8(%ebp),%eax
  80243d:	6a 00                	push   $0x0
  80243f:	6a 00                	push   $0x0
  802441:	6a 00                	push   $0x0
  802443:	52                   	push   %edx
  802444:	50                   	push   %eax
  802445:	6a 08                	push   $0x8
  802447:	e8 45 ff ff ff       	call   802391 <syscall>
  80244c:	83 c4 18             	add    $0x18,%esp
}
  80244f:	c9                   	leave  
  802450:	c3                   	ret    

00802451 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802451:	55                   	push   %ebp
  802452:	89 e5                	mov    %esp,%ebp
  802454:	56                   	push   %esi
  802455:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802456:	8b 75 18             	mov    0x18(%ebp),%esi
  802459:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80245c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80245f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802462:	8b 45 08             	mov    0x8(%ebp),%eax
  802465:	56                   	push   %esi
  802466:	53                   	push   %ebx
  802467:	51                   	push   %ecx
  802468:	52                   	push   %edx
  802469:	50                   	push   %eax
  80246a:	6a 09                	push   $0x9
  80246c:	e8 20 ff ff ff       	call   802391 <syscall>
  802471:	83 c4 18             	add    $0x18,%esp
}
  802474:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802477:	5b                   	pop    %ebx
  802478:	5e                   	pop    %esi
  802479:	5d                   	pop    %ebp
  80247a:	c3                   	ret    

0080247b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80247b:	55                   	push   %ebp
  80247c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80247e:	6a 00                	push   $0x0
  802480:	6a 00                	push   $0x0
  802482:	6a 00                	push   $0x0
  802484:	6a 00                	push   $0x0
  802486:	ff 75 08             	pushl  0x8(%ebp)
  802489:	6a 0a                	push   $0xa
  80248b:	e8 01 ff ff ff       	call   802391 <syscall>
  802490:	83 c4 18             	add    $0x18,%esp
}
  802493:	c9                   	leave  
  802494:	c3                   	ret    

00802495 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802495:	55                   	push   %ebp
  802496:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802498:	6a 00                	push   $0x0
  80249a:	6a 00                	push   $0x0
  80249c:	6a 00                	push   $0x0
  80249e:	ff 75 0c             	pushl  0xc(%ebp)
  8024a1:	ff 75 08             	pushl  0x8(%ebp)
  8024a4:	6a 0b                	push   $0xb
  8024a6:	e8 e6 fe ff ff       	call   802391 <syscall>
  8024ab:	83 c4 18             	add    $0x18,%esp
}
  8024ae:	c9                   	leave  
  8024af:	c3                   	ret    

008024b0 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  8024b0:	55                   	push   %ebp
  8024b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  8024b3:	6a 00                	push   $0x0
  8024b5:	6a 00                	push   $0x0
  8024b7:	6a 00                	push   $0x0
  8024b9:	6a 00                	push   $0x0
  8024bb:	6a 00                	push   $0x0
  8024bd:	6a 0c                	push   $0xc
  8024bf:	e8 cd fe ff ff       	call   802391 <syscall>
  8024c4:	83 c4 18             	add    $0x18,%esp
}
  8024c7:	c9                   	leave  
  8024c8:	c3                   	ret    

008024c9 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8024c9:	55                   	push   %ebp
  8024ca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8024cc:	6a 00                	push   $0x0
  8024ce:	6a 00                	push   $0x0
  8024d0:	6a 00                	push   $0x0
  8024d2:	6a 00                	push   $0x0
  8024d4:	6a 00                	push   $0x0
  8024d6:	6a 0d                	push   $0xd
  8024d8:	e8 b4 fe ff ff       	call   802391 <syscall>
  8024dd:	83 c4 18             	add    $0x18,%esp
}
  8024e0:	c9                   	leave  
  8024e1:	c3                   	ret    

008024e2 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8024e2:	55                   	push   %ebp
  8024e3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8024e5:	6a 00                	push   $0x0
  8024e7:	6a 00                	push   $0x0
  8024e9:	6a 00                	push   $0x0
  8024eb:	6a 00                	push   $0x0
  8024ed:	6a 00                	push   $0x0
  8024ef:	6a 0e                	push   $0xe
  8024f1:	e8 9b fe ff ff       	call   802391 <syscall>
  8024f6:	83 c4 18             	add    $0x18,%esp
}
  8024f9:	c9                   	leave  
  8024fa:	c3                   	ret    

008024fb <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8024fb:	55                   	push   %ebp
  8024fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8024fe:	6a 00                	push   $0x0
  802500:	6a 00                	push   $0x0
  802502:	6a 00                	push   $0x0
  802504:	6a 00                	push   $0x0
  802506:	6a 00                	push   $0x0
  802508:	6a 0f                	push   $0xf
  80250a:	e8 82 fe ff ff       	call   802391 <syscall>
  80250f:	83 c4 18             	add    $0x18,%esp
}
  802512:	c9                   	leave  
  802513:	c3                   	ret    

00802514 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802514:	55                   	push   %ebp
  802515:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802517:	6a 00                	push   $0x0
  802519:	6a 00                	push   $0x0
  80251b:	6a 00                	push   $0x0
  80251d:	6a 00                	push   $0x0
  80251f:	ff 75 08             	pushl  0x8(%ebp)
  802522:	6a 10                	push   $0x10
  802524:	e8 68 fe ff ff       	call   802391 <syscall>
  802529:	83 c4 18             	add    $0x18,%esp
}
  80252c:	c9                   	leave  
  80252d:	c3                   	ret    

0080252e <sys_scarce_memory>:

void sys_scarce_memory()
{
  80252e:	55                   	push   %ebp
  80252f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802531:	6a 00                	push   $0x0
  802533:	6a 00                	push   $0x0
  802535:	6a 00                	push   $0x0
  802537:	6a 00                	push   $0x0
  802539:	6a 00                	push   $0x0
  80253b:	6a 11                	push   $0x11
  80253d:	e8 4f fe ff ff       	call   802391 <syscall>
  802542:	83 c4 18             	add    $0x18,%esp
}
  802545:	90                   	nop
  802546:	c9                   	leave  
  802547:	c3                   	ret    

00802548 <sys_cputc>:

void
sys_cputc(const char c)
{
  802548:	55                   	push   %ebp
  802549:	89 e5                	mov    %esp,%ebp
  80254b:	83 ec 04             	sub    $0x4,%esp
  80254e:	8b 45 08             	mov    0x8(%ebp),%eax
  802551:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802554:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802558:	6a 00                	push   $0x0
  80255a:	6a 00                	push   $0x0
  80255c:	6a 00                	push   $0x0
  80255e:	6a 00                	push   $0x0
  802560:	50                   	push   %eax
  802561:	6a 01                	push   $0x1
  802563:	e8 29 fe ff ff       	call   802391 <syscall>
  802568:	83 c4 18             	add    $0x18,%esp
}
  80256b:	90                   	nop
  80256c:	c9                   	leave  
  80256d:	c3                   	ret    

0080256e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80256e:	55                   	push   %ebp
  80256f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802571:	6a 00                	push   $0x0
  802573:	6a 00                	push   $0x0
  802575:	6a 00                	push   $0x0
  802577:	6a 00                	push   $0x0
  802579:	6a 00                	push   $0x0
  80257b:	6a 14                	push   $0x14
  80257d:	e8 0f fe ff ff       	call   802391 <syscall>
  802582:	83 c4 18             	add    $0x18,%esp
}
  802585:	90                   	nop
  802586:	c9                   	leave  
  802587:	c3                   	ret    

00802588 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802588:	55                   	push   %ebp
  802589:	89 e5                	mov    %esp,%ebp
  80258b:	83 ec 04             	sub    $0x4,%esp
  80258e:	8b 45 10             	mov    0x10(%ebp),%eax
  802591:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802594:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802597:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80259b:	8b 45 08             	mov    0x8(%ebp),%eax
  80259e:	6a 00                	push   $0x0
  8025a0:	51                   	push   %ecx
  8025a1:	52                   	push   %edx
  8025a2:	ff 75 0c             	pushl  0xc(%ebp)
  8025a5:	50                   	push   %eax
  8025a6:	6a 15                	push   $0x15
  8025a8:	e8 e4 fd ff ff       	call   802391 <syscall>
  8025ad:	83 c4 18             	add    $0x18,%esp
}
  8025b0:	c9                   	leave  
  8025b1:	c3                   	ret    

008025b2 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  8025b2:	55                   	push   %ebp
  8025b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  8025b5:	8b 55 10             	mov    0x10(%ebp),%edx
  8025b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8025bb:	6a 00                	push   $0x0
  8025bd:	6a 00                	push   $0x0
  8025bf:	52                   	push   %edx
  8025c0:	50                   	push   %eax
  8025c1:	ff 75 08             	pushl  0x8(%ebp)
  8025c4:	6a 16                	push   $0x16
  8025c6:	e8 c6 fd ff ff       	call   802391 <syscall>
  8025cb:	83 c4 18             	add    $0x18,%esp
}
  8025ce:	c9                   	leave  
  8025cf:	c3                   	ret    

008025d0 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8025d0:	55                   	push   %ebp
  8025d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8025d3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d9:	6a 00                	push   $0x0
  8025db:	6a 00                	push   $0x0
  8025dd:	6a 00                	push   $0x0
  8025df:	52                   	push   %edx
  8025e0:	50                   	push   %eax
  8025e1:	6a 17                	push   $0x17
  8025e3:	e8 a9 fd ff ff       	call   802391 <syscall>
  8025e8:	83 c4 18             	add    $0x18,%esp
}
  8025eb:	c9                   	leave  
  8025ec:	c3                   	ret    

008025ed <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8025ed:	55                   	push   %ebp
  8025ee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8025f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8025f6:	6a 00                	push   $0x0
  8025f8:	6a 00                	push   $0x0
  8025fa:	6a 00                	push   $0x0
  8025fc:	52                   	push   %edx
  8025fd:	50                   	push   %eax
  8025fe:	6a 18                	push   $0x18
  802600:	e8 8c fd ff ff       	call   802391 <syscall>
  802605:	83 c4 18             	add    $0x18,%esp
}
  802608:	c9                   	leave  
  802609:	c3                   	ret    

0080260a <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80260a:	55                   	push   %ebp
  80260b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80260d:	8b 45 08             	mov    0x8(%ebp),%eax
  802610:	6a 00                	push   $0x0
  802612:	ff 75 14             	pushl  0x14(%ebp)
  802615:	ff 75 10             	pushl  0x10(%ebp)
  802618:	ff 75 0c             	pushl  0xc(%ebp)
  80261b:	50                   	push   %eax
  80261c:	6a 19                	push   $0x19
  80261e:	e8 6e fd ff ff       	call   802391 <syscall>
  802623:	83 c4 18             	add    $0x18,%esp
}
  802626:	c9                   	leave  
  802627:	c3                   	ret    

00802628 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802628:	55                   	push   %ebp
  802629:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80262b:	8b 45 08             	mov    0x8(%ebp),%eax
  80262e:	6a 00                	push   $0x0
  802630:	6a 00                	push   $0x0
  802632:	6a 00                	push   $0x0
  802634:	6a 00                	push   $0x0
  802636:	50                   	push   %eax
  802637:	6a 1a                	push   $0x1a
  802639:	e8 53 fd ff ff       	call   802391 <syscall>
  80263e:	83 c4 18             	add    $0x18,%esp
}
  802641:	90                   	nop
  802642:	c9                   	leave  
  802643:	c3                   	ret    

00802644 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802644:	55                   	push   %ebp
  802645:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802647:	8b 45 08             	mov    0x8(%ebp),%eax
  80264a:	6a 00                	push   $0x0
  80264c:	6a 00                	push   $0x0
  80264e:	6a 00                	push   $0x0
  802650:	6a 00                	push   $0x0
  802652:	50                   	push   %eax
  802653:	6a 1b                	push   $0x1b
  802655:	e8 37 fd ff ff       	call   802391 <syscall>
  80265a:	83 c4 18             	add    $0x18,%esp
}
  80265d:	c9                   	leave  
  80265e:	c3                   	ret    

0080265f <sys_getenvid>:

int32 sys_getenvid(void)
{
  80265f:	55                   	push   %ebp
  802660:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802662:	6a 00                	push   $0x0
  802664:	6a 00                	push   $0x0
  802666:	6a 00                	push   $0x0
  802668:	6a 00                	push   $0x0
  80266a:	6a 00                	push   $0x0
  80266c:	6a 05                	push   $0x5
  80266e:	e8 1e fd ff ff       	call   802391 <syscall>
  802673:	83 c4 18             	add    $0x18,%esp
}
  802676:	c9                   	leave  
  802677:	c3                   	ret    

00802678 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802678:	55                   	push   %ebp
  802679:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80267b:	6a 00                	push   $0x0
  80267d:	6a 00                	push   $0x0
  80267f:	6a 00                	push   $0x0
  802681:	6a 00                	push   $0x0
  802683:	6a 00                	push   $0x0
  802685:	6a 06                	push   $0x6
  802687:	e8 05 fd ff ff       	call   802391 <syscall>
  80268c:	83 c4 18             	add    $0x18,%esp
}
  80268f:	c9                   	leave  
  802690:	c3                   	ret    

00802691 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802691:	55                   	push   %ebp
  802692:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802694:	6a 00                	push   $0x0
  802696:	6a 00                	push   $0x0
  802698:	6a 00                	push   $0x0
  80269a:	6a 00                	push   $0x0
  80269c:	6a 00                	push   $0x0
  80269e:	6a 07                	push   $0x7
  8026a0:	e8 ec fc ff ff       	call   802391 <syscall>
  8026a5:	83 c4 18             	add    $0x18,%esp
}
  8026a8:	c9                   	leave  
  8026a9:	c3                   	ret    

008026aa <sys_exit_env>:


void sys_exit_env(void)
{
  8026aa:	55                   	push   %ebp
  8026ab:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  8026ad:	6a 00                	push   $0x0
  8026af:	6a 00                	push   $0x0
  8026b1:	6a 00                	push   $0x0
  8026b3:	6a 00                	push   $0x0
  8026b5:	6a 00                	push   $0x0
  8026b7:	6a 1c                	push   $0x1c
  8026b9:	e8 d3 fc ff ff       	call   802391 <syscall>
  8026be:	83 c4 18             	add    $0x18,%esp
}
  8026c1:	90                   	nop
  8026c2:	c9                   	leave  
  8026c3:	c3                   	ret    

008026c4 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8026c4:	55                   	push   %ebp
  8026c5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8026c7:	6a 00                	push   $0x0
  8026c9:	6a 00                	push   $0x0
  8026cb:	ff 75 10             	pushl  0x10(%ebp)
  8026ce:	ff 75 0c             	pushl  0xc(%ebp)
  8026d1:	ff 75 08             	pushl  0x8(%ebp)
  8026d4:	6a 13                	push   $0x13
  8026d6:	e8 b6 fc ff ff       	call   802391 <syscall>
  8026db:	83 c4 18             	add    $0x18,%esp
	return ;
  8026de:	90                   	nop
}
  8026df:	c9                   	leave  
  8026e0:	c3                   	ret    

008026e1 <sys_rcr2>:
uint32 sys_rcr2()
{
  8026e1:	55                   	push   %ebp
  8026e2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8026e4:	6a 00                	push   $0x0
  8026e6:	6a 00                	push   $0x0
  8026e8:	6a 00                	push   $0x0
  8026ea:	6a 00                	push   $0x0
  8026ec:	6a 00                	push   $0x0
  8026ee:	6a 1e                	push   $0x1e
  8026f0:	e8 9c fc ff ff       	call   802391 <syscall>
  8026f5:	83 c4 18             	add    $0x18,%esp
}
  8026f8:	c9                   	leave  
  8026f9:	c3                   	ret    

008026fa <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8026fa:	55                   	push   %ebp
  8026fb:	89 e5                	mov    %esp,%ebp
  8026fd:	83 ec 04             	sub    $0x4,%esp
  802700:	8b 45 08             	mov    0x8(%ebp),%eax
  802703:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802706:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80270a:	6a 00                	push   $0x0
  80270c:	6a 00                	push   $0x0
  80270e:	6a 00                	push   $0x0
  802710:	6a 00                	push   $0x0
  802712:	50                   	push   %eax
  802713:	6a 1f                	push   $0x1f
  802715:	e8 77 fc ff ff       	call   802391 <syscall>
  80271a:	83 c4 18             	add    $0x18,%esp
	return ;
  80271d:	90                   	nop
}
  80271e:	c9                   	leave  
  80271f:	c3                   	ret    

00802720 <rsttst>:
void rsttst()
{
  802720:	55                   	push   %ebp
  802721:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802723:	6a 00                	push   $0x0
  802725:	6a 00                	push   $0x0
  802727:	6a 00                	push   $0x0
  802729:	6a 00                	push   $0x0
  80272b:	6a 00                	push   $0x0
  80272d:	6a 21                	push   $0x21
  80272f:	e8 5d fc ff ff       	call   802391 <syscall>
  802734:	83 c4 18             	add    $0x18,%esp
	return ;
  802737:	90                   	nop
}
  802738:	c9                   	leave  
  802739:	c3                   	ret    

0080273a <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80273a:	55                   	push   %ebp
  80273b:	89 e5                	mov    %esp,%ebp
  80273d:	83 ec 04             	sub    $0x4,%esp
  802740:	8b 45 14             	mov    0x14(%ebp),%eax
  802743:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802746:	8b 55 18             	mov    0x18(%ebp),%edx
  802749:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80274d:	52                   	push   %edx
  80274e:	50                   	push   %eax
  80274f:	ff 75 10             	pushl  0x10(%ebp)
  802752:	ff 75 0c             	pushl  0xc(%ebp)
  802755:	ff 75 08             	pushl  0x8(%ebp)
  802758:	6a 20                	push   $0x20
  80275a:	e8 32 fc ff ff       	call   802391 <syscall>
  80275f:	83 c4 18             	add    $0x18,%esp
	return ;
  802762:	90                   	nop
}
  802763:	c9                   	leave  
  802764:	c3                   	ret    

00802765 <chktst>:
void chktst(uint32 n)
{
  802765:	55                   	push   %ebp
  802766:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802768:	6a 00                	push   $0x0
  80276a:	6a 00                	push   $0x0
  80276c:	6a 00                	push   $0x0
  80276e:	6a 00                	push   $0x0
  802770:	ff 75 08             	pushl  0x8(%ebp)
  802773:	6a 22                	push   $0x22
  802775:	e8 17 fc ff ff       	call   802391 <syscall>
  80277a:	83 c4 18             	add    $0x18,%esp
	return ;
  80277d:	90                   	nop
}
  80277e:	c9                   	leave  
  80277f:	c3                   	ret    

00802780 <inctst>:

void inctst()
{
  802780:	55                   	push   %ebp
  802781:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802783:	6a 00                	push   $0x0
  802785:	6a 00                	push   $0x0
  802787:	6a 00                	push   $0x0
  802789:	6a 00                	push   $0x0
  80278b:	6a 00                	push   $0x0
  80278d:	6a 23                	push   $0x23
  80278f:	e8 fd fb ff ff       	call   802391 <syscall>
  802794:	83 c4 18             	add    $0x18,%esp
	return ;
  802797:	90                   	nop
}
  802798:	c9                   	leave  
  802799:	c3                   	ret    

0080279a <gettst>:
uint32 gettst()
{
  80279a:	55                   	push   %ebp
  80279b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80279d:	6a 00                	push   $0x0
  80279f:	6a 00                	push   $0x0
  8027a1:	6a 00                	push   $0x0
  8027a3:	6a 00                	push   $0x0
  8027a5:	6a 00                	push   $0x0
  8027a7:	6a 24                	push   $0x24
  8027a9:	e8 e3 fb ff ff       	call   802391 <syscall>
  8027ae:	83 c4 18             	add    $0x18,%esp
}
  8027b1:	c9                   	leave  
  8027b2:	c3                   	ret    

008027b3 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  8027b3:	55                   	push   %ebp
  8027b4:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  8027b6:	6a 00                	push   $0x0
  8027b8:	6a 00                	push   $0x0
  8027ba:	6a 00                	push   $0x0
  8027bc:	6a 00                	push   $0x0
  8027be:	6a 00                	push   $0x0
  8027c0:	6a 25                	push   $0x25
  8027c2:	e8 ca fb ff ff       	call   802391 <syscall>
  8027c7:	83 c4 18             	add    $0x18,%esp
  8027ca:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  8027cf:	a1 48 50 80 00       	mov    0x805048,%eax
}
  8027d4:	c9                   	leave  
  8027d5:	c3                   	ret    

008027d6 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8027d6:	55                   	push   %ebp
  8027d7:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8027d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8027dc:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8027e1:	6a 00                	push   $0x0
  8027e3:	6a 00                	push   $0x0
  8027e5:	6a 00                	push   $0x0
  8027e7:	6a 00                	push   $0x0
  8027e9:	ff 75 08             	pushl  0x8(%ebp)
  8027ec:	6a 26                	push   $0x26
  8027ee:	e8 9e fb ff ff       	call   802391 <syscall>
  8027f3:	83 c4 18             	add    $0x18,%esp
	return ;
  8027f6:	90                   	nop
}
  8027f7:	c9                   	leave  
  8027f8:	c3                   	ret    

008027f9 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8027f9:	55                   	push   %ebp
  8027fa:	89 e5                	mov    %esp,%ebp
  8027fc:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8027fd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802800:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802803:	8b 55 0c             	mov    0xc(%ebp),%edx
  802806:	8b 45 08             	mov    0x8(%ebp),%eax
  802809:	6a 00                	push   $0x0
  80280b:	53                   	push   %ebx
  80280c:	51                   	push   %ecx
  80280d:	52                   	push   %edx
  80280e:	50                   	push   %eax
  80280f:	6a 27                	push   $0x27
  802811:	e8 7b fb ff ff       	call   802391 <syscall>
  802816:	83 c4 18             	add    $0x18,%esp
}
  802819:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80281c:	c9                   	leave  
  80281d:	c3                   	ret    

0080281e <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  80281e:	55                   	push   %ebp
  80281f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802821:	8b 55 0c             	mov    0xc(%ebp),%edx
  802824:	8b 45 08             	mov    0x8(%ebp),%eax
  802827:	6a 00                	push   $0x0
  802829:	6a 00                	push   $0x0
  80282b:	6a 00                	push   $0x0
  80282d:	52                   	push   %edx
  80282e:	50                   	push   %eax
  80282f:	6a 28                	push   $0x28
  802831:	e8 5b fb ff ff       	call   802391 <syscall>
  802836:	83 c4 18             	add    $0x18,%esp
}
  802839:	c9                   	leave  
  80283a:	c3                   	ret    

0080283b <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80283b:	55                   	push   %ebp
  80283c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80283e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802841:	8b 55 0c             	mov    0xc(%ebp),%edx
  802844:	8b 45 08             	mov    0x8(%ebp),%eax
  802847:	6a 00                	push   $0x0
  802849:	51                   	push   %ecx
  80284a:	ff 75 10             	pushl  0x10(%ebp)
  80284d:	52                   	push   %edx
  80284e:	50                   	push   %eax
  80284f:	6a 29                	push   $0x29
  802851:	e8 3b fb ff ff       	call   802391 <syscall>
  802856:	83 c4 18             	add    $0x18,%esp
}
  802859:	c9                   	leave  
  80285a:	c3                   	ret    

0080285b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80285b:	55                   	push   %ebp
  80285c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80285e:	6a 00                	push   $0x0
  802860:	6a 00                	push   $0x0
  802862:	ff 75 10             	pushl  0x10(%ebp)
  802865:	ff 75 0c             	pushl  0xc(%ebp)
  802868:	ff 75 08             	pushl  0x8(%ebp)
  80286b:	6a 12                	push   $0x12
  80286d:	e8 1f fb ff ff       	call   802391 <syscall>
  802872:	83 c4 18             	add    $0x18,%esp
	return ;
  802875:	90                   	nop
}
  802876:	c9                   	leave  
  802877:	c3                   	ret    

00802878 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802878:	55                   	push   %ebp
  802879:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80287b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80287e:	8b 45 08             	mov    0x8(%ebp),%eax
  802881:	6a 00                	push   $0x0
  802883:	6a 00                	push   $0x0
  802885:	6a 00                	push   $0x0
  802887:	52                   	push   %edx
  802888:	50                   	push   %eax
  802889:	6a 2a                	push   $0x2a
  80288b:	e8 01 fb ff ff       	call   802391 <syscall>
  802890:	83 c4 18             	add    $0x18,%esp
	return;
  802893:	90                   	nop
}
  802894:	c9                   	leave  
  802895:	c3                   	ret    

00802896 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802896:	55                   	push   %ebp
  802897:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802899:	6a 00                	push   $0x0
  80289b:	6a 00                	push   $0x0
  80289d:	6a 00                	push   $0x0
  80289f:	6a 00                	push   $0x0
  8028a1:	6a 00                	push   $0x0
  8028a3:	6a 2b                	push   $0x2b
  8028a5:	e8 e7 fa ff ff       	call   802391 <syscall>
  8028aa:	83 c4 18             	add    $0x18,%esp
}
  8028ad:	c9                   	leave  
  8028ae:	c3                   	ret    

008028af <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  8028af:	55                   	push   %ebp
  8028b0:	89 e5                	mov    %esp,%ebp
  8028b2:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  8028b5:	83 ec 04             	sub    $0x4,%esp
  8028b8:	68 f8 3f 80 00       	push   $0x803ff8
  8028bd:	68 0a 01 00 00       	push   $0x10a
  8028c2:	68 08 40 80 00       	push   $0x804008
  8028c7:	e8 35 e1 ff ff       	call   800a01 <_panic>

008028cc <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8028cc:	55                   	push   %ebp
  8028cd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8028cf:	6a 00                	push   $0x0
  8028d1:	6a 00                	push   $0x0
  8028d3:	6a 00                	push   $0x0
  8028d5:	ff 75 0c             	pushl  0xc(%ebp)
  8028d8:	ff 75 08             	pushl  0x8(%ebp)
  8028db:	6a 33                	push   $0x33
  8028dd:	e8 af fa ff ff       	call   802391 <syscall>
  8028e2:	83 c4 18             	add    $0x18,%esp
	return;
  8028e5:	90                   	nop
}
  8028e6:	c9                   	leave  
  8028e7:	c3                   	ret    

008028e8 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8028e8:	55                   	push   %ebp
  8028e9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8028eb:	6a 00                	push   $0x0
  8028ed:	6a 00                	push   $0x0
  8028ef:	6a 00                	push   $0x0
  8028f1:	ff 75 0c             	pushl  0xc(%ebp)
  8028f4:	ff 75 08             	pushl  0x8(%ebp)
  8028f7:	6a 34                	push   $0x34
  8028f9:	e8 93 fa ff ff       	call   802391 <syscall>
  8028fe:	83 c4 18             	add    $0x18,%esp
	return ;
  802901:	90                   	nop
}
  802902:	c9                   	leave  
  802903:	c3                   	ret    

00802904 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802904:	55                   	push   %ebp
  802905:	89 e5                	mov    %esp,%ebp
  802907:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80290a:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802911:	eb 36                	jmp    802949 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802913:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802916:	c1 e0 04             	shl    $0x4,%eax
  802919:	05 60 50 80 00       	add    $0x805060,%eax
  80291e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802924:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802927:	c1 e0 04             	shl    $0x4,%eax
  80292a:	05 64 50 80 00       	add    $0x805064,%eax
  80292f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802935:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802938:	c1 e0 04             	shl    $0x4,%eax
  80293b:	05 6c 50 80 00       	add    $0x80506c,%eax
  802940:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802946:	ff 45 fc             	incl   -0x4(%ebp)
  802949:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80294d:	7e c4                	jle    802913 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80294f:	90                   	nop
  802950:	c9                   	leave  
  802951:	c3                   	ret    

00802952 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802952:	55                   	push   %ebp
  802953:	89 e5                	mov    %esp,%ebp
  802955:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802958:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80295f:	eb 24                	jmp    802985 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802961:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802964:	c1 e0 04             	shl    $0x4,%eax
  802967:	05 6c 50 80 00       	add    $0x80506c,%eax
  80296c:	8b 00                	mov    (%eax),%eax
  80296e:	83 ec 04             	sub    $0x4,%esp
  802971:	50                   	push   %eax
  802972:	ff 75 f4             	pushl  -0xc(%ebp)
  802975:	68 18 40 80 00       	push   $0x804018
  80297a:	e8 50 e3 ff ff       	call   800ccf <cprintf>
  80297f:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802982:	ff 45 f4             	incl   -0xc(%ebp)
  802985:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802989:	7e d6                	jle    802961 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80298b:	90                   	nop
  80298c:	c9                   	leave  
  80298d:	c3                   	ret    

0080298e <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80298e:	55                   	push   %ebp
  80298f:	89 e5                	mov    %esp,%ebp
  802991:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802994:	8b 45 08             	mov    0x8(%ebp),%eax
  802997:	83 e8 0a             	sub    $0xa,%eax
  80299a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  80299d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029a0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8029a3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029a6:	8a 00                	mov    (%eax),%al
  8029a8:	0f b6 c0             	movzbl %al,%eax
  8029ab:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  8029ae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b1:	ba 01 00 00 00       	mov    $0x1,%edx
  8029b6:	88 c1                	mov    %al,%cl
  8029b8:	d3 e2                	shl    %cl,%edx
  8029ba:	89 d0                	mov    %edx,%eax

}
  8029bc:	c9                   	leave  
  8029bd:	c3                   	ret    

008029be <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8029be:	55                   	push   %ebp
  8029bf:	89 e5                	mov    %esp,%ebp
  8029c1:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8029c4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8029c8:	75 0a                	jne    8029d4 <alloc_block+0x16>
  8029ca:	b8 00 00 00 00       	mov    $0x0,%eax
  8029cf:	e9 9e 04 00 00       	jmp    802e72 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8029d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8029d7:	83 c0 0a             	add    $0xa,%eax
  8029da:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8029dd:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8029e4:	eb 1e                	jmp    802a04 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8029e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029e9:	ba 01 00 00 00       	mov    $0x1,%edx
  8029ee:	88 c1                	mov    %al,%cl
  8029f0:	d3 e2                	shl    %cl,%edx
  8029f2:	89 d0                	mov    %edx,%eax
  8029f4:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8029f7:	72 08                	jb     802a01 <alloc_block+0x43>
			level=i;
  8029f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8029ff:	eb 09                	jmp    802a0a <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a01:	ff 45 f0             	incl   -0x10(%ebp)
  802a04:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a08:	7e dc                	jle    8029e6 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802a0a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a11:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a14:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802a17:	eb 23                	jmp    802a3c <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802a19:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a1c:	c1 e0 04             	shl    $0x4,%eax
  802a1f:	05 6c 50 80 00       	add    $0x80506c,%eax
  802a24:	8b 00                	mov    (%eax),%eax
  802a26:	85 c0                	test   %eax,%eax
  802a28:	74 0f                	je     802a39 <alloc_block+0x7b>
			found = 1;
  802a2a:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802a31:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a34:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802a37:	eb 09                	jmp    802a42 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a39:	ff 45 e4             	incl   -0x1c(%ebp)
  802a3c:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802a40:	7e d7                	jle    802a19 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802a42:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802a46:	0f 85 4e 03 00 00    	jne    802d9a <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802a4c:	e8 f3 f2 ff ff       	call   801d44 <create_buddy_space>
  802a51:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802a54:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802a58:	75 0a                	jne    802a64 <alloc_block+0xa6>
  802a5a:	b8 00 00 00 00       	mov    $0x0,%eax
  802a5f:	e9 0e 04 00 00       	jmp    802e72 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802a64:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a67:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802a6a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a6d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802a70:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a73:	05 00 08 00 00       	add    $0x800,%eax
  802a78:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802a7b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802a7e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802a81:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a84:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802a88:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a8b:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802a8e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a91:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802a95:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a98:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802a9b:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802a9f:	75 14                	jne    802ab5 <alloc_block+0xf7>
  802aa1:	83 ec 04             	sub    $0x4,%esp
  802aa4:	68 28 40 80 00       	push   $0x804028
  802aa9:	6a 5a                	push   $0x5a
  802aab:	68 4b 40 80 00       	push   $0x80404b
  802ab0:	e8 4c df ff ff       	call   800a01 <_panic>
  802ab5:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802abb:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802abe:	89 50 02             	mov    %edx,0x2(%eax)
  802ac1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802ac4:	8b 40 02             	mov    0x2(%eax),%eax
  802ac7:	85 c0                	test   %eax,%eax
  802ac9:	74 0d                	je     802ad8 <alloc_block+0x11a>
  802acb:	a1 10 51 80 00       	mov    0x805110,%eax
  802ad0:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802ad3:	89 50 06             	mov    %edx,0x6(%eax)
  802ad6:	eb 08                	jmp    802ae0 <alloc_block+0x122>
  802ad8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802adb:	a3 14 51 80 00       	mov    %eax,0x805114
  802ae0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802ae3:	a3 10 51 80 00       	mov    %eax,0x805110
  802ae8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802aeb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802af2:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802af7:	40                   	inc    %eax
  802af8:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802afd:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b01:	75 14                	jne    802b17 <alloc_block+0x159>
  802b03:	83 ec 04             	sub    $0x4,%esp
  802b06:	68 28 40 80 00       	push   $0x804028
  802b0b:	6a 5b                	push   $0x5b
  802b0d:	68 4b 40 80 00       	push   $0x80404b
  802b12:	e8 ea de ff ff       	call   800a01 <_panic>
  802b17:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802b1d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b20:	89 50 02             	mov    %edx,0x2(%eax)
  802b23:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b26:	8b 40 02             	mov    0x2(%eax),%eax
  802b29:	85 c0                	test   %eax,%eax
  802b2b:	74 0d                	je     802b3a <alloc_block+0x17c>
  802b2d:	a1 10 51 80 00       	mov    0x805110,%eax
  802b32:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802b35:	89 50 06             	mov    %edx,0x6(%eax)
  802b38:	eb 08                	jmp    802b42 <alloc_block+0x184>
  802b3a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b3d:	a3 14 51 80 00       	mov    %eax,0x805114
  802b42:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b45:	a3 10 51 80 00       	mov    %eax,0x805110
  802b4a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b4d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b54:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802b59:	40                   	inc    %eax
  802b5a:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802b5f:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802b66:	e9 2f 02 00 00       	jmp    802d9a <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802b6b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b6e:	c1 e0 04             	shl    $0x4,%eax
  802b71:	05 60 50 80 00       	add    $0x805060,%eax
  802b76:	8b 00                	mov    (%eax),%eax
  802b78:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802b7b:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802b7f:	75 14                	jne    802b95 <alloc_block+0x1d7>
  802b81:	83 ec 04             	sub    $0x4,%esp
  802b84:	68 63 40 80 00       	push   $0x804063
  802b89:	6a 62                	push   $0x62
  802b8b:	68 4b 40 80 00       	push   $0x80404b
  802b90:	e8 6c de ff ff       	call   800a01 <_panic>
  802b95:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b98:	8b 40 02             	mov    0x2(%eax),%eax
  802b9b:	85 c0                	test   %eax,%eax
  802b9d:	74 11                	je     802bb0 <alloc_block+0x1f2>
  802b9f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ba2:	8b 40 02             	mov    0x2(%eax),%eax
  802ba5:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802ba8:	8b 52 06             	mov    0x6(%edx),%edx
  802bab:	89 50 06             	mov    %edx,0x6(%eax)
  802bae:	eb 14                	jmp    802bc4 <alloc_block+0x206>
  802bb0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bb3:	8b 40 06             	mov    0x6(%eax),%eax
  802bb6:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802bb9:	c1 e2 04             	shl    $0x4,%edx
  802bbc:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802bc2:	89 02                	mov    %eax,(%edx)
  802bc4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bc7:	8b 40 06             	mov    0x6(%eax),%eax
  802bca:	85 c0                	test   %eax,%eax
  802bcc:	74 11                	je     802bdf <alloc_block+0x221>
  802bce:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bd1:	8b 40 06             	mov    0x6(%eax),%eax
  802bd4:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802bd7:	8b 52 02             	mov    0x2(%edx),%edx
  802bda:	89 50 02             	mov    %edx,0x2(%eax)
  802bdd:	eb 14                	jmp    802bf3 <alloc_block+0x235>
  802bdf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802be2:	8b 40 02             	mov    0x2(%eax),%eax
  802be5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802be8:	c1 e2 04             	shl    $0x4,%edx
  802beb:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802bf1:	89 02                	mov    %eax,(%edx)
  802bf3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bf6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802bfd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c00:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c07:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c0a:	c1 e0 04             	shl    $0x4,%eax
  802c0d:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c12:	8b 00                	mov    (%eax),%eax
  802c14:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c17:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c1a:	c1 e0 04             	shl    $0x4,%eax
  802c1d:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c22:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802c24:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c27:	48                   	dec    %eax
  802c28:	ba 01 00 00 00       	mov    $0x1,%edx
  802c2d:	88 c1                	mov    %al,%cl
  802c2f:	d3 e2                	shl    %cl,%edx
  802c31:	89 d0                	mov    %edx,%eax
  802c33:	89 c2                	mov    %eax,%edx
  802c35:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c38:	31 d0                	xor    %edx,%eax
  802c3a:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802c3d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c40:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802c43:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c46:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c49:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c4c:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802c4e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c51:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802c55:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c58:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802c5c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c5f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c62:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c65:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802c67:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802c6b:	75 14                	jne    802c81 <alloc_block+0x2c3>
  802c6d:	83 ec 04             	sub    $0x4,%esp
  802c70:	68 28 40 80 00       	push   $0x804028
  802c75:	6a 69                	push   $0x69
  802c77:	68 4b 40 80 00       	push   $0x80404b
  802c7c:	e8 80 dd ff ff       	call   800a01 <_panic>
  802c81:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c84:	48                   	dec    %eax
  802c85:	c1 e0 04             	shl    $0x4,%eax
  802c88:	05 60 50 80 00       	add    $0x805060,%eax
  802c8d:	8b 10                	mov    (%eax),%edx
  802c8f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c92:	89 50 02             	mov    %edx,0x2(%eax)
  802c95:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c98:	8b 40 02             	mov    0x2(%eax),%eax
  802c9b:	85 c0                	test   %eax,%eax
  802c9d:	74 16                	je     802cb5 <alloc_block+0x2f7>
  802c9f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ca2:	48                   	dec    %eax
  802ca3:	c1 e0 04             	shl    $0x4,%eax
  802ca6:	05 60 50 80 00       	add    $0x805060,%eax
  802cab:	8b 00                	mov    (%eax),%eax
  802cad:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802cb0:	89 50 06             	mov    %edx,0x6(%eax)
  802cb3:	eb 12                	jmp    802cc7 <alloc_block+0x309>
  802cb5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cb8:	48                   	dec    %eax
  802cb9:	c1 e0 04             	shl    $0x4,%eax
  802cbc:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802cc2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cc5:	89 02                	mov    %eax,(%edx)
  802cc7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cca:	48                   	dec    %eax
  802ccb:	c1 e0 04             	shl    $0x4,%eax
  802cce:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802cd4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cd7:	89 02                	mov    %eax,(%edx)
  802cd9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cdc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ce3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ce6:	48                   	dec    %eax
  802ce7:	89 c2                	mov    %eax,%edx
  802ce9:	c1 e2 04             	shl    $0x4,%edx
  802cec:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802cf2:	8b 12                	mov    (%edx),%edx
  802cf4:	42                   	inc    %edx
  802cf5:	c1 e0 04             	shl    $0x4,%eax
  802cf8:	05 6c 50 80 00       	add    $0x80506c,%eax
  802cfd:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802cff:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d03:	75 14                	jne    802d19 <alloc_block+0x35b>
  802d05:	83 ec 04             	sub    $0x4,%esp
  802d08:	68 28 40 80 00       	push   $0x804028
  802d0d:	6a 6a                	push   $0x6a
  802d0f:	68 4b 40 80 00       	push   $0x80404b
  802d14:	e8 e8 dc ff ff       	call   800a01 <_panic>
  802d19:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d1c:	48                   	dec    %eax
  802d1d:	c1 e0 04             	shl    $0x4,%eax
  802d20:	05 60 50 80 00       	add    $0x805060,%eax
  802d25:	8b 10                	mov    (%eax),%edx
  802d27:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d2a:	89 50 02             	mov    %edx,0x2(%eax)
  802d2d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d30:	8b 40 02             	mov    0x2(%eax),%eax
  802d33:	85 c0                	test   %eax,%eax
  802d35:	74 16                	je     802d4d <alloc_block+0x38f>
  802d37:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d3a:	48                   	dec    %eax
  802d3b:	c1 e0 04             	shl    $0x4,%eax
  802d3e:	05 60 50 80 00       	add    $0x805060,%eax
  802d43:	8b 00                	mov    (%eax),%eax
  802d45:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d48:	89 50 06             	mov    %edx,0x6(%eax)
  802d4b:	eb 12                	jmp    802d5f <alloc_block+0x3a1>
  802d4d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d50:	48                   	dec    %eax
  802d51:	c1 e0 04             	shl    $0x4,%eax
  802d54:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802d5a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d5d:	89 02                	mov    %eax,(%edx)
  802d5f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d62:	48                   	dec    %eax
  802d63:	c1 e0 04             	shl    $0x4,%eax
  802d66:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802d6c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d6f:	89 02                	mov    %eax,(%edx)
  802d71:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d74:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d7b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d7e:	48                   	dec    %eax
  802d7f:	89 c2                	mov    %eax,%edx
  802d81:	c1 e2 04             	shl    $0x4,%edx
  802d84:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802d8a:	8b 12                	mov    (%edx),%edx
  802d8c:	42                   	inc    %edx
  802d8d:	c1 e0 04             	shl    $0x4,%eax
  802d90:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d95:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802d97:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802d9a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d9d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802da0:	0f 87 c5 fd ff ff    	ja     802b6b <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802da6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802da9:	c1 e0 04             	shl    $0x4,%eax
  802dac:	05 60 50 80 00       	add    $0x805060,%eax
  802db1:	8b 00                	mov    (%eax),%eax
  802db3:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802db6:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802dba:	75 14                	jne    802dd0 <alloc_block+0x412>
  802dbc:	83 ec 04             	sub    $0x4,%esp
  802dbf:	68 63 40 80 00       	push   $0x804063
  802dc4:	6a 6e                	push   $0x6e
  802dc6:	68 4b 40 80 00       	push   $0x80404b
  802dcb:	e8 31 dc ff ff       	call   800a01 <_panic>
  802dd0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dd3:	8b 40 02             	mov    0x2(%eax),%eax
  802dd6:	85 c0                	test   %eax,%eax
  802dd8:	74 11                	je     802deb <alloc_block+0x42d>
  802dda:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ddd:	8b 40 02             	mov    0x2(%eax),%eax
  802de0:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802de3:	8b 52 06             	mov    0x6(%edx),%edx
  802de6:	89 50 06             	mov    %edx,0x6(%eax)
  802de9:	eb 14                	jmp    802dff <alloc_block+0x441>
  802deb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dee:	8b 40 06             	mov    0x6(%eax),%eax
  802df1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802df4:	c1 e2 04             	shl    $0x4,%edx
  802df7:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802dfd:	89 02                	mov    %eax,(%edx)
  802dff:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e02:	8b 40 06             	mov    0x6(%eax),%eax
  802e05:	85 c0                	test   %eax,%eax
  802e07:	74 11                	je     802e1a <alloc_block+0x45c>
  802e09:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e0c:	8b 40 06             	mov    0x6(%eax),%eax
  802e0f:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e12:	8b 52 02             	mov    0x2(%edx),%edx
  802e15:	89 50 02             	mov    %edx,0x2(%eax)
  802e18:	eb 14                	jmp    802e2e <alloc_block+0x470>
  802e1a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e1d:	8b 40 02             	mov    0x2(%eax),%eax
  802e20:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e23:	c1 e2 04             	shl    $0x4,%edx
  802e26:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802e2c:	89 02                	mov    %eax,(%edx)
  802e2e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e31:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e38:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e3b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e42:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e45:	c1 e0 04             	shl    $0x4,%eax
  802e48:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e4d:	8b 00                	mov    (%eax),%eax
  802e4f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802e52:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e55:	c1 e0 04             	shl    $0x4,%eax
  802e58:	05 6c 50 80 00       	add    $0x80506c,%eax
  802e5d:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802e5f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e62:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802e66:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e69:	83 c0 0a             	add    $0xa,%eax
  802e6c:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802e6f:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802e72:	c9                   	leave  
  802e73:	c3                   	ret    

00802e74 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802e74:	55                   	push   %ebp
  802e75:	89 e5                	mov    %esp,%ebp
  802e77:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802e7a:	8b 45 08             	mov    0x8(%ebp),%eax
  802e7d:	83 e8 0a             	sub    $0xa,%eax
  802e80:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802e83:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e86:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802e89:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e8c:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802e90:	e9 1a 01 00 00       	jmp    802faf <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802e95:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e98:	83 c0 0a             	add    $0xa,%eax
  802e9b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802e9e:	ff 75 ec             	pushl  -0x14(%ebp)
  802ea1:	e8 e8 fa ff ff       	call   80298e <get_block_size>
  802ea6:	83 c4 04             	add    $0x4,%esp
  802ea9:	33 45 f4             	xor    -0xc(%ebp),%eax
  802eac:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802eaf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802eb2:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802eb5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eb8:	8a 40 01             	mov    0x1(%eax),%al
  802ebb:	3c 01                	cmp    $0x1,%al
  802ebd:	0f 85 f9 00 00 00    	jne    802fbc <free_block+0x148>
  802ec3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ec6:	8a 10                	mov    (%eax),%dl
  802ec8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ecb:	8a 00                	mov    (%eax),%al
  802ecd:	38 c2                	cmp    %al,%dl
  802ecf:	0f 85 e7 00 00 00    	jne    802fbc <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802ed5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ed8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802edb:	73 06                	jae    802ee3 <free_block+0x6f>
  802edd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ee0:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802ee3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802ee7:	75 17                	jne    802f00 <free_block+0x8c>
  802ee9:	83 ec 04             	sub    $0x4,%esp
  802eec:	68 63 40 80 00       	push   $0x804063
  802ef1:	68 83 00 00 00       	push   $0x83
  802ef6:	68 4b 40 80 00       	push   $0x80404b
  802efb:	e8 01 db ff ff       	call   800a01 <_panic>
  802f00:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f03:	8b 40 02             	mov    0x2(%eax),%eax
  802f06:	85 c0                	test   %eax,%eax
  802f08:	74 11                	je     802f1b <free_block+0xa7>
  802f0a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f0d:	8b 40 02             	mov    0x2(%eax),%eax
  802f10:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f13:	8b 52 06             	mov    0x6(%edx),%edx
  802f16:	89 50 06             	mov    %edx,0x6(%eax)
  802f19:	eb 19                	jmp    802f34 <free_block+0xc0>
  802f1b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f1e:	8a 00                	mov    (%eax),%al
  802f20:	0f b6 d0             	movzbl %al,%edx
  802f23:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f26:	8b 40 06             	mov    0x6(%eax),%eax
  802f29:	c1 e2 04             	shl    $0x4,%edx
  802f2c:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802f32:	89 02                	mov    %eax,(%edx)
  802f34:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f37:	8b 40 06             	mov    0x6(%eax),%eax
  802f3a:	85 c0                	test   %eax,%eax
  802f3c:	74 11                	je     802f4f <free_block+0xdb>
  802f3e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f41:	8b 40 06             	mov    0x6(%eax),%eax
  802f44:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f47:	8b 52 02             	mov    0x2(%edx),%edx
  802f4a:	89 50 02             	mov    %edx,0x2(%eax)
  802f4d:	eb 19                	jmp    802f68 <free_block+0xf4>
  802f4f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f52:	8a 00                	mov    (%eax),%al
  802f54:	0f b6 d0             	movzbl %al,%edx
  802f57:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f5a:	8b 40 02             	mov    0x2(%eax),%eax
  802f5d:	c1 e2 04             	shl    $0x4,%edx
  802f60:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802f66:	89 02                	mov    %eax,(%edx)
  802f68:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f6b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f72:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f75:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f7c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f7f:	8a 00                	mov    (%eax),%al
  802f81:	0f b6 c0             	movzbl %al,%eax
  802f84:	89 c2                	mov    %eax,%edx
  802f86:	c1 e2 04             	shl    $0x4,%edx
  802f89:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802f8f:	8b 12                	mov    (%edx),%edx
  802f91:	4a                   	dec    %edx
  802f92:	c1 e0 04             	shl    $0x4,%eax
  802f95:	05 6c 50 80 00       	add    $0x80506c,%eax
  802f9a:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802f9c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f9f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802fa2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fa5:	8a 00                	mov    (%eax),%al
  802fa7:	8d 50 01             	lea    0x1(%eax),%edx
  802faa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fad:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802faf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fb2:	8a 00                	mov    (%eax),%al
  802fb4:	3c 0b                	cmp    $0xb,%al
  802fb6:	0f 86 d9 fe ff ff    	jbe    802e95 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802fbc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fbf:	8a 00                	mov    (%eax),%al
  802fc1:	3c 0b                	cmp    $0xb,%al
  802fc3:	76 1c                	jbe    802fe1 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802fc5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fc8:	83 c0 0a             	add    $0xa,%eax
  802fcb:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802fce:	83 ec 0c             	sub    $0xc,%esp
  802fd1:	ff 75 e0             	pushl  -0x20(%ebp)
  802fd4:	e8 b5 ed ff ff       	call   801d8e <delete_buddy_space>
  802fd9:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802fdc:	e9 af 00 00 00       	jmp    803090 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802fe1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802fe5:	75 17                	jne    802ffe <free_block+0x18a>
  802fe7:	83 ec 04             	sub    $0x4,%esp
  802fea:	68 28 40 80 00       	push   $0x804028
  802fef:	68 8d 00 00 00       	push   $0x8d
  802ff4:	68 4b 40 80 00       	push   $0x80404b
  802ff9:	e8 03 da ff ff       	call   800a01 <_panic>
  802ffe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803001:	8a 00                	mov    (%eax),%al
  803003:	0f b6 c0             	movzbl %al,%eax
  803006:	c1 e0 04             	shl    $0x4,%eax
  803009:	05 60 50 80 00       	add    $0x805060,%eax
  80300e:	8b 10                	mov    (%eax),%edx
  803010:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803013:	89 50 02             	mov    %edx,0x2(%eax)
  803016:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803019:	8b 40 02             	mov    0x2(%eax),%eax
  80301c:	85 c0                	test   %eax,%eax
  80301e:	74 1a                	je     80303a <free_block+0x1c6>
  803020:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803023:	8a 00                	mov    (%eax),%al
  803025:	0f b6 c0             	movzbl %al,%eax
  803028:	c1 e0 04             	shl    $0x4,%eax
  80302b:	05 60 50 80 00       	add    $0x805060,%eax
  803030:	8b 00                	mov    (%eax),%eax
  803032:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803035:	89 50 06             	mov    %edx,0x6(%eax)
  803038:	eb 16                	jmp    803050 <free_block+0x1dc>
  80303a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80303d:	8a 00                	mov    (%eax),%al
  80303f:	0f b6 c0             	movzbl %al,%eax
  803042:	c1 e0 04             	shl    $0x4,%eax
  803045:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80304b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80304e:	89 02                	mov    %eax,(%edx)
  803050:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803053:	8a 00                	mov    (%eax),%al
  803055:	0f b6 c0             	movzbl %al,%eax
  803058:	c1 e0 04             	shl    $0x4,%eax
  80305b:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803061:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803064:	89 02                	mov    %eax,(%edx)
  803066:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803069:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803070:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803073:	8a 00                	mov    (%eax),%al
  803075:	0f b6 c0             	movzbl %al,%eax
  803078:	89 c2                	mov    %eax,%edx
  80307a:	c1 e2 04             	shl    $0x4,%edx
  80307d:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803083:	8b 12                	mov    (%edx),%edx
  803085:	42                   	inc    %edx
  803086:	c1 e0 04             	shl    $0x4,%eax
  803089:	05 6c 50 80 00       	add    $0x80506c,%eax
  80308e:	89 10                	mov    %edx,(%eax)
}
  803090:	90                   	nop
  803091:	c9                   	leave  
  803092:	c3                   	ret    

00803093 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803093:	55                   	push   %ebp
  803094:	89 e5                	mov    %esp,%ebp
  803096:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  803099:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80309d:	75 13                	jne    8030b2 <realloc_block+0x1f>
  80309f:	83 ec 0c             	sub    $0xc,%esp
  8030a2:	ff 75 0c             	pushl  0xc(%ebp)
  8030a5:	e8 14 f9 ff ff       	call   8029be <alloc_block>
  8030aa:	83 c4 10             	add    $0x10,%esp
  8030ad:	e9 a7 03 00 00       	jmp    803459 <realloc_block+0x3c6>
	if(newSize==0){
  8030b2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8030b6:	75 18                	jne    8030d0 <realloc_block+0x3d>
		free_block(va);
  8030b8:	83 ec 0c             	sub    $0xc,%esp
  8030bb:	ff 75 08             	pushl  0x8(%ebp)
  8030be:	e8 b1 fd ff ff       	call   802e74 <free_block>
  8030c3:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8030c6:	b8 00 00 00 00       	mov    $0x0,%eax
  8030cb:	e9 89 03 00 00       	jmp    803459 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  8030d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8030d3:	83 e8 0a             	sub    $0xa,%eax
  8030d6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  8030d9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8030dc:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  8030df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8030e2:	83 c0 0a             	add    $0xa,%eax
  8030e5:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  8030e8:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  8030ef:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8030f6:	eb 1e                	jmp    803116 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  8030f8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030fb:	ba 01 00 00 00       	mov    $0x1,%edx
  803100:	88 c1                	mov    %al,%cl
  803102:	d3 e2                	shl    %cl,%edx
  803104:	89 d0                	mov    %edx,%eax
  803106:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803109:	72 08                	jb     803113 <realloc_block+0x80>
			needed_level=i;
  80310b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80310e:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803111:	eb 09                	jmp    80311c <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803113:	ff 45 f0             	incl   -0x10(%ebp)
  803116:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80311a:	7e dc                	jle    8030f8 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  80311c:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803120:	75 0a                	jne    80312c <realloc_block+0x99>
  803122:	b8 00 00 00 00       	mov    $0x0,%eax
  803127:	e9 2d 03 00 00       	jmp    803459 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  80312c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80312f:	8a 00                	mov    (%eax),%al
  803131:	0f b6 c0             	movzbl %al,%eax
  803134:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803137:	0f 8c 0b 01 00 00    	jl     803248 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  80313d:	e9 ed 00 00 00       	jmp    80322f <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  803142:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803145:	8a 00                	mov    (%eax),%al
  803147:	0f b6 c0             	movzbl %al,%eax
  80314a:	48                   	dec    %eax
  80314b:	ba 01 00 00 00       	mov    $0x1,%edx
  803150:	88 c1                	mov    %al,%cl
  803152:	d3 e2                	shl    %cl,%edx
  803154:	89 d0                	mov    %edx,%eax
  803156:	33 45 e4             	xor    -0x1c(%ebp),%eax
  803159:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  80315c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80315f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  803162:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803165:	8a 00                	mov    (%eax),%al
  803167:	8d 50 ff             	lea    -0x1(%eax),%edx
  80316a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80316d:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  80316f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803172:	8a 10                	mov    (%eax),%dl
  803174:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803177:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  803179:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80317c:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  803180:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  803184:	75 17                	jne    80319d <realloc_block+0x10a>
  803186:	83 ec 04             	sub    $0x4,%esp
  803189:	68 28 40 80 00       	push   $0x804028
  80318e:	68 b4 00 00 00       	push   $0xb4
  803193:	68 4b 40 80 00       	push   $0x80404b
  803198:	e8 64 d8 ff ff       	call   800a01 <_panic>
  80319d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031a0:	8a 00                	mov    (%eax),%al
  8031a2:	0f b6 c0             	movzbl %al,%eax
  8031a5:	c1 e0 04             	shl    $0x4,%eax
  8031a8:	05 60 50 80 00       	add    $0x805060,%eax
  8031ad:	8b 10                	mov    (%eax),%edx
  8031af:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031b2:	89 50 02             	mov    %edx,0x2(%eax)
  8031b5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031b8:	8b 40 02             	mov    0x2(%eax),%eax
  8031bb:	85 c0                	test   %eax,%eax
  8031bd:	74 1a                	je     8031d9 <realloc_block+0x146>
  8031bf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031c2:	8a 00                	mov    (%eax),%al
  8031c4:	0f b6 c0             	movzbl %al,%eax
  8031c7:	c1 e0 04             	shl    $0x4,%eax
  8031ca:	05 60 50 80 00       	add    $0x805060,%eax
  8031cf:	8b 00                	mov    (%eax),%eax
  8031d1:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8031d4:	89 50 06             	mov    %edx,0x6(%eax)
  8031d7:	eb 16                	jmp    8031ef <realloc_block+0x15c>
  8031d9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031dc:	8a 00                	mov    (%eax),%al
  8031de:	0f b6 c0             	movzbl %al,%eax
  8031e1:	c1 e0 04             	shl    $0x4,%eax
  8031e4:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8031ea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031ed:	89 02                	mov    %eax,(%edx)
  8031ef:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031f2:	8a 00                	mov    (%eax),%al
  8031f4:	0f b6 c0             	movzbl %al,%eax
  8031f7:	c1 e0 04             	shl    $0x4,%eax
  8031fa:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803200:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803203:	89 02                	mov    %eax,(%edx)
  803205:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803208:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80320f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803212:	8a 00                	mov    (%eax),%al
  803214:	0f b6 c0             	movzbl %al,%eax
  803217:	89 c2                	mov    %eax,%edx
  803219:	c1 e2 04             	shl    $0x4,%edx
  80321c:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803222:	8b 12                	mov    (%edx),%edx
  803224:	42                   	inc    %edx
  803225:	c1 e0 04             	shl    $0x4,%eax
  803228:	05 6c 50 80 00       	add    $0x80506c,%eax
  80322d:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  80322f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803232:	8a 00                	mov    (%eax),%al
  803234:	0f b6 c0             	movzbl %al,%eax
  803237:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80323a:	0f 8f 02 ff ff ff    	jg     803142 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  803240:	8b 45 08             	mov    0x8(%ebp),%eax
  803243:	e9 11 02 00 00       	jmp    803459 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  803248:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80324b:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  80324e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803251:	8a 00                	mov    (%eax),%al
  803253:	0f b6 c0             	movzbl %al,%eax
  803256:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  803259:	eb 42                	jmp    80329d <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80325b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80325e:	ba 01 00 00 00       	mov    $0x1,%edx
  803263:	88 c1                	mov    %al,%cl
  803265:	d3 e2                	shl    %cl,%edx
  803267:	89 d0                	mov    %edx,%eax
  803269:	33 45 ec             	xor    -0x14(%ebp),%eax
  80326c:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80326f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803272:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  803275:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803278:	8a 40 01             	mov    0x1(%eax),%al
  80327b:	3c 01                	cmp    $0x1,%al
  80327d:	75 26                	jne    8032a5 <realloc_block+0x212>
  80327f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  803282:	8a 00                	mov    (%eax),%al
  803284:	0f b6 c0             	movzbl %al,%eax
  803287:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80328a:	75 19                	jne    8032a5 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  80328c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80328f:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803292:	73 06                	jae    80329a <realloc_block+0x207>
  803294:	8b 45 d0             	mov    -0x30(%ebp),%eax
  803297:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80329a:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  80329d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032a0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032a3:	7c b6                	jl     80325b <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  8032a5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032a8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032ab:	0f 85 56 01 00 00    	jne    803407 <realloc_block+0x374>
		check_address=address;
  8032b1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032b4:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  8032b7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032ba:	8a 00                	mov    (%eax),%al
  8032bc:	0f b6 c0             	movzbl %al,%eax
  8032bf:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  8032c2:	e9 e4 00 00 00       	jmp    8033ab <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8032c7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032ca:	ba 01 00 00 00       	mov    $0x1,%edx
  8032cf:	88 c1                	mov    %al,%cl
  8032d1:	d3 e2                	shl    %cl,%edx
  8032d3:	89 d0                	mov    %edx,%eax
  8032d5:	33 45 ec             	xor    -0x14(%ebp),%eax
  8032d8:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8032db:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8032de:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  8032e1:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  8032e5:	75 17                	jne    8032fe <realloc_block+0x26b>
  8032e7:	83 ec 04             	sub    $0x4,%esp
  8032ea:	68 63 40 80 00       	push   $0x804063
  8032ef:	68 ca 00 00 00       	push   $0xca
  8032f4:	68 4b 40 80 00       	push   $0x80404b
  8032f9:	e8 03 d7 ff ff       	call   800a01 <_panic>
  8032fe:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803301:	8b 40 02             	mov    0x2(%eax),%eax
  803304:	85 c0                	test   %eax,%eax
  803306:	74 11                	je     803319 <realloc_block+0x286>
  803308:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80330b:	8b 40 02             	mov    0x2(%eax),%eax
  80330e:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803311:	8b 52 06             	mov    0x6(%edx),%edx
  803314:	89 50 06             	mov    %edx,0x6(%eax)
  803317:	eb 19                	jmp    803332 <realloc_block+0x29f>
  803319:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80331c:	8a 00                	mov    (%eax),%al
  80331e:	0f b6 d0             	movzbl %al,%edx
  803321:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803324:	8b 40 06             	mov    0x6(%eax),%eax
  803327:	c1 e2 04             	shl    $0x4,%edx
  80332a:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803330:	89 02                	mov    %eax,(%edx)
  803332:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803335:	8b 40 06             	mov    0x6(%eax),%eax
  803338:	85 c0                	test   %eax,%eax
  80333a:	74 11                	je     80334d <realloc_block+0x2ba>
  80333c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80333f:	8b 40 06             	mov    0x6(%eax),%eax
  803342:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803345:	8b 52 02             	mov    0x2(%edx),%edx
  803348:	89 50 02             	mov    %edx,0x2(%eax)
  80334b:	eb 19                	jmp    803366 <realloc_block+0x2d3>
  80334d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803350:	8a 00                	mov    (%eax),%al
  803352:	0f b6 d0             	movzbl %al,%edx
  803355:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803358:	8b 40 02             	mov    0x2(%eax),%eax
  80335b:	c1 e2 04             	shl    $0x4,%edx
  80335e:	81 c2 60 50 80 00    	add    $0x805060,%edx
  803364:	89 02                	mov    %eax,(%edx)
  803366:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803369:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  803370:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803373:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80337a:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80337d:	8a 00                	mov    (%eax),%al
  80337f:	0f b6 c0             	movzbl %al,%eax
  803382:	89 c2                	mov    %eax,%edx
  803384:	c1 e2 04             	shl    $0x4,%edx
  803387:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80338d:	8b 12                	mov    (%edx),%edx
  80338f:	4a                   	dec    %edx
  803390:	c1 e0 04             	shl    $0x4,%eax
  803393:	05 6c 50 80 00       	add    $0x80506c,%eax
  803398:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  80339a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  80339d:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8033a0:	73 06                	jae    8033a8 <realloc_block+0x315>
  8033a2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8033a5:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8033a8:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  8033ab:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8033ae:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8033b1:	0f 8c 10 ff ff ff    	jl     8032c7 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  8033b7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033ba:	83 c0 0a             	add    $0xa,%eax
  8033bd:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  8033c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8033c3:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  8033c6:	74 23                	je     8033eb <realloc_block+0x358>
  8033c8:	83 ec 0c             	sub    $0xc,%esp
  8033cb:	ff 75 08             	pushl  0x8(%ebp)
  8033ce:	e8 bb f5 ff ff       	call   80298e <get_block_size>
  8033d3:	83 c4 10             	add    $0x10,%esp
  8033d6:	83 e8 0a             	sub    $0xa,%eax
  8033d9:	83 ec 04             	sub    $0x4,%esp
  8033dc:	50                   	push   %eax
  8033dd:	ff 75 08             	pushl  0x8(%ebp)
  8033e0:	ff 75 c0             	pushl  -0x40(%ebp)
  8033e3:	e8 c9 e2 ff ff       	call   8016b1 <memmove>
  8033e8:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  8033eb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8033ee:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  8033f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8033f4:	88 c2                	mov    %al,%dl
  8033f6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8033f9:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  8033fb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  8033fe:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803402:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803405:	eb 52                	jmp    803459 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  803407:	83 ec 0c             	sub    $0xc,%esp
  80340a:	ff 75 0c             	pushl  0xc(%ebp)
  80340d:	e8 ac f5 ff ff       	call   8029be <alloc_block>
  803412:	83 c4 10             	add    $0x10,%esp
  803415:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  803418:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  80341c:	74 36                	je     803454 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  80341e:	83 ec 0c             	sub    $0xc,%esp
  803421:	ff 75 08             	pushl  0x8(%ebp)
  803424:	e8 65 f5 ff ff       	call   80298e <get_block_size>
  803429:	83 c4 10             	add    $0x10,%esp
  80342c:	83 e8 0a             	sub    $0xa,%eax
  80342f:	83 ec 04             	sub    $0x4,%esp
  803432:	50                   	push   %eax
  803433:	ff 75 08             	pushl  0x8(%ebp)
  803436:	ff 75 b8             	pushl  -0x48(%ebp)
  803439:	e8 fb e1 ff ff       	call   801639 <memcpy>
  80343e:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  803441:	83 ec 0c             	sub    $0xc,%esp
  803444:	ff 75 08             	pushl  0x8(%ebp)
  803447:	e8 28 fa ff ff       	call   802e74 <free_block>
  80344c:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  80344f:	8b 45 b8             	mov    -0x48(%ebp),%eax
  803452:	eb 05                	jmp    803459 <realloc_block+0x3c6>
	}
	return NULL;
  803454:	b8 00 00 00 00       	mov    $0x0,%eax

}
  803459:	c9                   	leave  
  80345a:	c3                   	ret    
  80345b:	90                   	nop

0080345c <__udivdi3>:
  80345c:	55                   	push   %ebp
  80345d:	57                   	push   %edi
  80345e:	56                   	push   %esi
  80345f:	53                   	push   %ebx
  803460:	83 ec 1c             	sub    $0x1c,%esp
  803463:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803467:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80346b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80346f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803473:	89 ca                	mov    %ecx,%edx
  803475:	89 f8                	mov    %edi,%eax
  803477:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80347b:	85 f6                	test   %esi,%esi
  80347d:	75 2d                	jne    8034ac <__udivdi3+0x50>
  80347f:	39 cf                	cmp    %ecx,%edi
  803481:	77 65                	ja     8034e8 <__udivdi3+0x8c>
  803483:	89 fd                	mov    %edi,%ebp
  803485:	85 ff                	test   %edi,%edi
  803487:	75 0b                	jne    803494 <__udivdi3+0x38>
  803489:	b8 01 00 00 00       	mov    $0x1,%eax
  80348e:	31 d2                	xor    %edx,%edx
  803490:	f7 f7                	div    %edi
  803492:	89 c5                	mov    %eax,%ebp
  803494:	31 d2                	xor    %edx,%edx
  803496:	89 c8                	mov    %ecx,%eax
  803498:	f7 f5                	div    %ebp
  80349a:	89 c1                	mov    %eax,%ecx
  80349c:	89 d8                	mov    %ebx,%eax
  80349e:	f7 f5                	div    %ebp
  8034a0:	89 cf                	mov    %ecx,%edi
  8034a2:	89 fa                	mov    %edi,%edx
  8034a4:	83 c4 1c             	add    $0x1c,%esp
  8034a7:	5b                   	pop    %ebx
  8034a8:	5e                   	pop    %esi
  8034a9:	5f                   	pop    %edi
  8034aa:	5d                   	pop    %ebp
  8034ab:	c3                   	ret    
  8034ac:	39 ce                	cmp    %ecx,%esi
  8034ae:	77 28                	ja     8034d8 <__udivdi3+0x7c>
  8034b0:	0f bd fe             	bsr    %esi,%edi
  8034b3:	83 f7 1f             	xor    $0x1f,%edi
  8034b6:	75 40                	jne    8034f8 <__udivdi3+0x9c>
  8034b8:	39 ce                	cmp    %ecx,%esi
  8034ba:	72 0a                	jb     8034c6 <__udivdi3+0x6a>
  8034bc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8034c0:	0f 87 9e 00 00 00    	ja     803564 <__udivdi3+0x108>
  8034c6:	b8 01 00 00 00       	mov    $0x1,%eax
  8034cb:	89 fa                	mov    %edi,%edx
  8034cd:	83 c4 1c             	add    $0x1c,%esp
  8034d0:	5b                   	pop    %ebx
  8034d1:	5e                   	pop    %esi
  8034d2:	5f                   	pop    %edi
  8034d3:	5d                   	pop    %ebp
  8034d4:	c3                   	ret    
  8034d5:	8d 76 00             	lea    0x0(%esi),%esi
  8034d8:	31 ff                	xor    %edi,%edi
  8034da:	31 c0                	xor    %eax,%eax
  8034dc:	89 fa                	mov    %edi,%edx
  8034de:	83 c4 1c             	add    $0x1c,%esp
  8034e1:	5b                   	pop    %ebx
  8034e2:	5e                   	pop    %esi
  8034e3:	5f                   	pop    %edi
  8034e4:	5d                   	pop    %ebp
  8034e5:	c3                   	ret    
  8034e6:	66 90                	xchg   %ax,%ax
  8034e8:	89 d8                	mov    %ebx,%eax
  8034ea:	f7 f7                	div    %edi
  8034ec:	31 ff                	xor    %edi,%edi
  8034ee:	89 fa                	mov    %edi,%edx
  8034f0:	83 c4 1c             	add    $0x1c,%esp
  8034f3:	5b                   	pop    %ebx
  8034f4:	5e                   	pop    %esi
  8034f5:	5f                   	pop    %edi
  8034f6:	5d                   	pop    %ebp
  8034f7:	c3                   	ret    
  8034f8:	bd 20 00 00 00       	mov    $0x20,%ebp
  8034fd:	89 eb                	mov    %ebp,%ebx
  8034ff:	29 fb                	sub    %edi,%ebx
  803501:	89 f9                	mov    %edi,%ecx
  803503:	d3 e6                	shl    %cl,%esi
  803505:	89 c5                	mov    %eax,%ebp
  803507:	88 d9                	mov    %bl,%cl
  803509:	d3 ed                	shr    %cl,%ebp
  80350b:	89 e9                	mov    %ebp,%ecx
  80350d:	09 f1                	or     %esi,%ecx
  80350f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803513:	89 f9                	mov    %edi,%ecx
  803515:	d3 e0                	shl    %cl,%eax
  803517:	89 c5                	mov    %eax,%ebp
  803519:	89 d6                	mov    %edx,%esi
  80351b:	88 d9                	mov    %bl,%cl
  80351d:	d3 ee                	shr    %cl,%esi
  80351f:	89 f9                	mov    %edi,%ecx
  803521:	d3 e2                	shl    %cl,%edx
  803523:	8b 44 24 08          	mov    0x8(%esp),%eax
  803527:	88 d9                	mov    %bl,%cl
  803529:	d3 e8                	shr    %cl,%eax
  80352b:	09 c2                	or     %eax,%edx
  80352d:	89 d0                	mov    %edx,%eax
  80352f:	89 f2                	mov    %esi,%edx
  803531:	f7 74 24 0c          	divl   0xc(%esp)
  803535:	89 d6                	mov    %edx,%esi
  803537:	89 c3                	mov    %eax,%ebx
  803539:	f7 e5                	mul    %ebp
  80353b:	39 d6                	cmp    %edx,%esi
  80353d:	72 19                	jb     803558 <__udivdi3+0xfc>
  80353f:	74 0b                	je     80354c <__udivdi3+0xf0>
  803541:	89 d8                	mov    %ebx,%eax
  803543:	31 ff                	xor    %edi,%edi
  803545:	e9 58 ff ff ff       	jmp    8034a2 <__udivdi3+0x46>
  80354a:	66 90                	xchg   %ax,%ax
  80354c:	8b 54 24 08          	mov    0x8(%esp),%edx
  803550:	89 f9                	mov    %edi,%ecx
  803552:	d3 e2                	shl    %cl,%edx
  803554:	39 c2                	cmp    %eax,%edx
  803556:	73 e9                	jae    803541 <__udivdi3+0xe5>
  803558:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80355b:	31 ff                	xor    %edi,%edi
  80355d:	e9 40 ff ff ff       	jmp    8034a2 <__udivdi3+0x46>
  803562:	66 90                	xchg   %ax,%ax
  803564:	31 c0                	xor    %eax,%eax
  803566:	e9 37 ff ff ff       	jmp    8034a2 <__udivdi3+0x46>
  80356b:	90                   	nop

0080356c <__umoddi3>:
  80356c:	55                   	push   %ebp
  80356d:	57                   	push   %edi
  80356e:	56                   	push   %esi
  80356f:	53                   	push   %ebx
  803570:	83 ec 1c             	sub    $0x1c,%esp
  803573:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803577:	8b 74 24 34          	mov    0x34(%esp),%esi
  80357b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80357f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803583:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803587:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80358b:	89 f3                	mov    %esi,%ebx
  80358d:	89 fa                	mov    %edi,%edx
  80358f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803593:	89 34 24             	mov    %esi,(%esp)
  803596:	85 c0                	test   %eax,%eax
  803598:	75 1a                	jne    8035b4 <__umoddi3+0x48>
  80359a:	39 f7                	cmp    %esi,%edi
  80359c:	0f 86 a2 00 00 00    	jbe    803644 <__umoddi3+0xd8>
  8035a2:	89 c8                	mov    %ecx,%eax
  8035a4:	89 f2                	mov    %esi,%edx
  8035a6:	f7 f7                	div    %edi
  8035a8:	89 d0                	mov    %edx,%eax
  8035aa:	31 d2                	xor    %edx,%edx
  8035ac:	83 c4 1c             	add    $0x1c,%esp
  8035af:	5b                   	pop    %ebx
  8035b0:	5e                   	pop    %esi
  8035b1:	5f                   	pop    %edi
  8035b2:	5d                   	pop    %ebp
  8035b3:	c3                   	ret    
  8035b4:	39 f0                	cmp    %esi,%eax
  8035b6:	0f 87 ac 00 00 00    	ja     803668 <__umoddi3+0xfc>
  8035bc:	0f bd e8             	bsr    %eax,%ebp
  8035bf:	83 f5 1f             	xor    $0x1f,%ebp
  8035c2:	0f 84 ac 00 00 00    	je     803674 <__umoddi3+0x108>
  8035c8:	bf 20 00 00 00       	mov    $0x20,%edi
  8035cd:	29 ef                	sub    %ebp,%edi
  8035cf:	89 fe                	mov    %edi,%esi
  8035d1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8035d5:	89 e9                	mov    %ebp,%ecx
  8035d7:	d3 e0                	shl    %cl,%eax
  8035d9:	89 d7                	mov    %edx,%edi
  8035db:	89 f1                	mov    %esi,%ecx
  8035dd:	d3 ef                	shr    %cl,%edi
  8035df:	09 c7                	or     %eax,%edi
  8035e1:	89 e9                	mov    %ebp,%ecx
  8035e3:	d3 e2                	shl    %cl,%edx
  8035e5:	89 14 24             	mov    %edx,(%esp)
  8035e8:	89 d8                	mov    %ebx,%eax
  8035ea:	d3 e0                	shl    %cl,%eax
  8035ec:	89 c2                	mov    %eax,%edx
  8035ee:	8b 44 24 08          	mov    0x8(%esp),%eax
  8035f2:	d3 e0                	shl    %cl,%eax
  8035f4:	89 44 24 04          	mov    %eax,0x4(%esp)
  8035f8:	8b 44 24 08          	mov    0x8(%esp),%eax
  8035fc:	89 f1                	mov    %esi,%ecx
  8035fe:	d3 e8                	shr    %cl,%eax
  803600:	09 d0                	or     %edx,%eax
  803602:	d3 eb                	shr    %cl,%ebx
  803604:	89 da                	mov    %ebx,%edx
  803606:	f7 f7                	div    %edi
  803608:	89 d3                	mov    %edx,%ebx
  80360a:	f7 24 24             	mull   (%esp)
  80360d:	89 c6                	mov    %eax,%esi
  80360f:	89 d1                	mov    %edx,%ecx
  803611:	39 d3                	cmp    %edx,%ebx
  803613:	0f 82 87 00 00 00    	jb     8036a0 <__umoddi3+0x134>
  803619:	0f 84 91 00 00 00    	je     8036b0 <__umoddi3+0x144>
  80361f:	8b 54 24 04          	mov    0x4(%esp),%edx
  803623:	29 f2                	sub    %esi,%edx
  803625:	19 cb                	sbb    %ecx,%ebx
  803627:	89 d8                	mov    %ebx,%eax
  803629:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80362d:	d3 e0                	shl    %cl,%eax
  80362f:	89 e9                	mov    %ebp,%ecx
  803631:	d3 ea                	shr    %cl,%edx
  803633:	09 d0                	or     %edx,%eax
  803635:	89 e9                	mov    %ebp,%ecx
  803637:	d3 eb                	shr    %cl,%ebx
  803639:	89 da                	mov    %ebx,%edx
  80363b:	83 c4 1c             	add    $0x1c,%esp
  80363e:	5b                   	pop    %ebx
  80363f:	5e                   	pop    %esi
  803640:	5f                   	pop    %edi
  803641:	5d                   	pop    %ebp
  803642:	c3                   	ret    
  803643:	90                   	nop
  803644:	89 fd                	mov    %edi,%ebp
  803646:	85 ff                	test   %edi,%edi
  803648:	75 0b                	jne    803655 <__umoddi3+0xe9>
  80364a:	b8 01 00 00 00       	mov    $0x1,%eax
  80364f:	31 d2                	xor    %edx,%edx
  803651:	f7 f7                	div    %edi
  803653:	89 c5                	mov    %eax,%ebp
  803655:	89 f0                	mov    %esi,%eax
  803657:	31 d2                	xor    %edx,%edx
  803659:	f7 f5                	div    %ebp
  80365b:	89 c8                	mov    %ecx,%eax
  80365d:	f7 f5                	div    %ebp
  80365f:	89 d0                	mov    %edx,%eax
  803661:	e9 44 ff ff ff       	jmp    8035aa <__umoddi3+0x3e>
  803666:	66 90                	xchg   %ax,%ax
  803668:	89 c8                	mov    %ecx,%eax
  80366a:	89 f2                	mov    %esi,%edx
  80366c:	83 c4 1c             	add    $0x1c,%esp
  80366f:	5b                   	pop    %ebx
  803670:	5e                   	pop    %esi
  803671:	5f                   	pop    %edi
  803672:	5d                   	pop    %ebp
  803673:	c3                   	ret    
  803674:	3b 04 24             	cmp    (%esp),%eax
  803677:	72 06                	jb     80367f <__umoddi3+0x113>
  803679:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  80367d:	77 0f                	ja     80368e <__umoddi3+0x122>
  80367f:	89 f2                	mov    %esi,%edx
  803681:	29 f9                	sub    %edi,%ecx
  803683:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803687:	89 14 24             	mov    %edx,(%esp)
  80368a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80368e:	8b 44 24 04          	mov    0x4(%esp),%eax
  803692:	8b 14 24             	mov    (%esp),%edx
  803695:	83 c4 1c             	add    $0x1c,%esp
  803698:	5b                   	pop    %ebx
  803699:	5e                   	pop    %esi
  80369a:	5f                   	pop    %edi
  80369b:	5d                   	pop    %ebp
  80369c:	c3                   	ret    
  80369d:	8d 76 00             	lea    0x0(%esi),%esi
  8036a0:	2b 04 24             	sub    (%esp),%eax
  8036a3:	19 fa                	sbb    %edi,%edx
  8036a5:	89 d1                	mov    %edx,%ecx
  8036a7:	89 c6                	mov    %eax,%esi
  8036a9:	e9 71 ff ff ff       	jmp    80361f <__umoddi3+0xb3>
  8036ae:	66 90                	xchg   %ax,%ax
  8036b0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8036b4:	72 ea                	jb     8036a0 <__umoddi3+0x134>
  8036b6:	89 d9                	mov    %ebx,%ecx
  8036b8:	e9 62 ff ff ff       	jmp    80361f <__umoddi3+0xb3>
