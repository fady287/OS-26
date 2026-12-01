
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
  80004b:	e8 90 23 00 00       	call   8023e0 <sys_lock_cons>

		cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 00 33 80 00       	push   $0x803300
  800058:	e8 56 0c 00 00       	call   800cb3 <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 02 33 80 00       	push   $0x803302
  800068:	e8 46 0c 00 00       	call   800cb3 <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 18 33 80 00       	push   $0x803318
  800078:	e8 36 0c 00 00       	call   800cb3 <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 02 33 80 00       	push   $0x803302
  800088:	e8 26 0c 00 00       	call   800cb3 <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 00 33 80 00       	push   $0x803300
  800098:	e8 16 0c 00 00       	call   800cb3 <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
		cprintf("Enter the number of elements: ");
  8000a0:	83 ec 0c             	sub    $0xc,%esp
  8000a3:	68 30 33 80 00       	push   $0x803330
  8000a8:	e8 06 0c 00 00       	call   800cb3 <cprintf>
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
  8000d2:	68 4f 33 80 00       	push   $0x80334f
  8000d7:	e8 d7 0b 00 00       	call   800cb3 <cprintf>
  8000dc:	83 c4 10             	add    $0x10,%esp

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  8000df:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000e2:	c1 e0 02             	shl    $0x2,%eax
  8000e5:	83 ec 0c             	sub    $0xc,%esp
  8000e8:	50                   	push   %eax
  8000e9:	e8 b7 1c 00 00       	call   801da5 <malloc>
  8000ee:	83 c4 10             	add    $0x10,%esp
  8000f1:	89 45 e8             	mov    %eax,-0x18(%ebp)
		cprintf("Chose the initialization method:\n") ;
  8000f4:	83 ec 0c             	sub    $0xc,%esp
  8000f7:	68 54 33 80 00       	push   $0x803354
  8000fc:	e8 b2 0b 00 00       	call   800cb3 <cprintf>
  800101:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  800104:	83 ec 0c             	sub    $0xc,%esp
  800107:	68 76 33 80 00       	push   $0x803376
  80010c:	e8 a2 0b 00 00       	call   800cb3 <cprintf>
  800111:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	68 84 33 80 00       	push   $0x803384
  80011c:	e8 92 0b 00 00       	call   800cb3 <cprintf>
  800121:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800124:	83 ec 0c             	sub    $0xc,%esp
  800127:	68 93 33 80 00       	push   $0x803393
  80012c:	e8 82 0b 00 00       	call   800cb3 <cprintf>
  800131:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800134:	83 ec 0c             	sub    $0xc,%esp
  800137:	68 a3 33 80 00       	push   $0x8033a3
  80013c:	e8 72 0b 00 00       	call   800cb3 <cprintf>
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
  800189:	e8 6c 22 00 00       	call   8023fa <sys_unlock_cons>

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
  8001fe:	e8 dd 21 00 00       	call   8023e0 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  800203:	83 ec 0c             	sub    $0xc,%esp
  800206:	68 ac 33 80 00       	push   $0x8033ac
  80020b:	e8 a3 0a 00 00       	call   800cb3 <cprintf>
  800210:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  800213:	e8 e2 21 00 00       	call   8023fa <sys_unlock_cons>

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
  800235:	68 e0 33 80 00       	push   $0x8033e0
  80023a:	6a 58                	push   $0x58
  80023c:	68 02 34 80 00       	push   $0x803402
  800241:	e8 9f 07 00 00       	call   8009e5 <_panic>
		else
		{
			sys_lock_cons();
  800246:	e8 95 21 00 00       	call   8023e0 <sys_lock_cons>
			cprintf("===============================================\n") ;
  80024b:	83 ec 0c             	sub    $0xc,%esp
  80024e:	68 20 34 80 00       	push   $0x803420
  800253:	e8 5b 0a 00 00       	call   800cb3 <cprintf>
  800258:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  80025b:	83 ec 0c             	sub    $0xc,%esp
  80025e:	68 54 34 80 00       	push   $0x803454
  800263:	e8 4b 0a 00 00       	call   800cb3 <cprintf>
  800268:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  80026b:	83 ec 0c             	sub    $0xc,%esp
  80026e:	68 88 34 80 00       	push   $0x803488
  800273:	e8 3b 0a 00 00       	call   800cb3 <cprintf>
  800278:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  80027b:	e8 7a 21 00 00       	call   8023fa <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800280:	e8 5b 21 00 00       	call   8023e0 <sys_lock_cons>
		Chose = 0 ;
  800285:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
		while (Chose != 'y' && Chose != 'n')
  800289:	eb 50                	jmp    8002db <_main+0x2a3>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  80028b:	83 ec 0c             	sub    $0xc,%esp
  80028e:	68 ba 34 80 00       	push   $0x8034ba
  800293:	e8 1b 0a 00 00       	call   800cb3 <cprintf>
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
  8002e7:	e8 0e 21 00 00       	call   8023fa <sys_unlock_cons>

	} while (Chose == 'y');
  8002ec:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002f0:	0f 84 52 fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002f6:	e8 65 24 00 00       	call   802760 <inctst>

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
  80048d:	68 00 33 80 00       	push   $0x803300
  800492:	e8 1c 08 00 00       	call   800cb3 <cprintf>
  800497:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  80049a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80049d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a7:	01 d0                	add    %edx,%eax
  8004a9:	8b 00                	mov    (%eax),%eax
  8004ab:	83 ec 08             	sub    $0x8,%esp
  8004ae:	50                   	push   %eax
  8004af:	68 d8 34 80 00       	push   $0x8034d8
  8004b4:	e8 fa 07 00 00       	call   800cb3 <cprintf>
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
  8004dd:	68 4f 33 80 00       	push   $0x80334f
  8004e2:	e8 cc 07 00 00       	call   800cb3 <cprintf>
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
  800583:	e8 1d 18 00 00       	call   801da5 <malloc>
  800588:	83 c4 10             	add    $0x10,%esp
  80058b:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  80058e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800591:	c1 e0 02             	shl    $0x2,%eax
  800594:	83 ec 0c             	sub    $0xc,%esp
  800597:	50                   	push   %eax
  800598:	e8 08 18 00 00       	call   801da5 <malloc>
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
  800756:	e8 cd 1d 00 00       	call   802528 <sys_cputc>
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
  800767:	e8 5b 1c 00 00       	call   8023c7 <sys_cgetc>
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
  800790:	e8 c3 1e 00 00       	call   802658 <sys_getenvindex>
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
  8007af:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8007b4:	a1 24 40 80 00       	mov    0x804024,%eax
  8007b9:	8a 40 18             	mov    0x18(%eax),%al
  8007bc:	84 c0                	test   %al,%al
  8007be:	74 0d                	je     8007cd <libmain+0x49>
		binaryname = myEnv->prog_name;
  8007c0:	a1 24 40 80 00       	mov    0x804024,%eax
  8007c5:	83 c0 18             	add    $0x18,%eax
  8007c8:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8007cd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8007d1:	7e 0a                	jle    8007dd <libmain+0x59>
		binaryname = argv[0];
  8007d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007d6:	8b 00                	mov    (%eax),%eax
  8007d8:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8007dd:	83 ec 08             	sub    $0x8,%esp
  8007e0:	ff 75 0c             	pushl  0xc(%ebp)
  8007e3:	ff 75 08             	pushl  0x8(%ebp)
  8007e6:	e8 4d f8 ff ff       	call   800038 <_main>
  8007eb:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007ee:	a1 00 40 80 00       	mov    0x804000,%eax
  8007f3:	85 c0                	test   %eax,%eax
  8007f5:	0f 84 b8 01 00 00    	je     8009b3 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007fb:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800801:	bb 1c 36 80 00       	mov    $0x80361c,%ebx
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
  800839:	e8 1a 20 00 00       	call   802858 <sys_utilities>
  80083e:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800841:	e8 9a 1b 00 00       	call   8023e0 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800846:	83 ec 0c             	sub    $0xc,%esp
  800849:	68 f8 34 80 00       	push   $0x8034f8
  80084e:	e8 60 04 00 00       	call   800cb3 <cprintf>
  800853:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800856:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800859:	85 c0                	test   %eax,%eax
  80085b:	74 58                	je     8008b5 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80085d:	e8 14 20 00 00       	call   802876 <sys_get_optimal_num_faults>
  800862:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800865:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80086b:	bb 80 36 80 00       	mov    $0x803680,%ebx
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
  800898:	e8 bb 1f 00 00       	call   802858 <sys_utilities>
  80089d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8008a0:	83 ec 08             	sub    $0x8,%esp
  8008a3:	ff 75 dc             	pushl  -0x24(%ebp)
  8008a6:	68 20 35 80 00       	push   $0x803520
  8008ab:	e8 03 04 00 00       	call   800cb3 <cprintf>
  8008b0:	83 c4 10             	add    $0x10,%esp
  8008b3:	eb 59                	jmp    80090e <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8008b5:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ba:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  8008c0:	a1 24 40 80 00       	mov    0x804024,%eax
  8008c5:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8008cb:	83 ec 04             	sub    $0x4,%esp
  8008ce:	52                   	push   %edx
  8008cf:	50                   	push   %eax
  8008d0:	68 44 35 80 00       	push   $0x803544
  8008d5:	e8 d9 03 00 00       	call   800cb3 <cprintf>
  8008da:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8008dd:	a1 24 40 80 00       	mov    0x804024,%eax
  8008e2:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8008e8:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ed:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8008f3:	a1 24 40 80 00       	mov    0x804024,%eax
  8008f8:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008fe:	51                   	push   %ecx
  8008ff:	52                   	push   %edx
  800900:	50                   	push   %eax
  800901:	68 6c 35 80 00       	push   $0x80356c
  800906:	e8 a8 03 00 00       	call   800cb3 <cprintf>
  80090b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80090e:	a1 24 40 80 00       	mov    0x804024,%eax
  800913:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800919:	83 ec 08             	sub    $0x8,%esp
  80091c:	50                   	push   %eax
  80091d:	68 c4 35 80 00       	push   $0x8035c4
  800922:	e8 8c 03 00 00       	call   800cb3 <cprintf>
  800927:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  80092a:	83 ec 0c             	sub    $0xc,%esp
  80092d:	68 d8 35 80 00       	push   $0x8035d8
  800932:	e8 7c 03 00 00       	call   800cb3 <cprintf>
  800937:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80093a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800941:	eb 29                	jmp    80096c <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800943:	a1 24 40 80 00       	mov    0x804024,%eax
  800948:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80094b:	81 c2 74 04 00 00    	add    $0x474,%edx
  800951:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800955:	83 ec 04             	sub    $0x4,%esp
  800958:	50                   	push   %eax
  800959:	ff 75 e4             	pushl  -0x1c(%ebp)
  80095c:	68 ef 35 80 00       	push   $0x8035ef
  800961:	e8 4d 03 00 00       	call   800cb3 <cprintf>
  800966:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800969:	ff 45 e4             	incl   -0x1c(%ebp)
  80096c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800970:	7e d1                	jle    800943 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800972:	83 ec 0c             	sub    $0xc,%esp
  800975:	68 fe 35 80 00       	push   $0x8035fe
  80097a:	e8 34 03 00 00       	call   800cb3 <cprintf>
  80097f:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800982:	a1 24 40 80 00       	mov    0x804024,%eax
  800987:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80098d:	83 ec 08             	sub    $0x8,%esp
  800990:	50                   	push   %eax
  800991:	68 02 36 80 00       	push   $0x803602
  800996:	e8 18 03 00 00       	call   800cb3 <cprintf>
  80099b:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80099e:	83 ec 0c             	sub    $0xc,%esp
  8009a1:	68 f8 34 80 00       	push   $0x8034f8
  8009a6:	e8 08 03 00 00       	call   800cb3 <cprintf>
  8009ab:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8009ae:	e8 47 1a 00 00       	call   8023fa <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8009b3:	e8 1f 00 00 00       	call   8009d7 <exit>
}
  8009b8:	90                   	nop
  8009b9:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8009bc:	5b                   	pop    %ebx
  8009bd:	5e                   	pop    %esi
  8009be:	5f                   	pop    %edi
  8009bf:	5d                   	pop    %ebp
  8009c0:	c3                   	ret    

008009c1 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8009c1:	55                   	push   %ebp
  8009c2:	89 e5                	mov    %esp,%ebp
  8009c4:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8009c7:	83 ec 0c             	sub    $0xc,%esp
  8009ca:	6a 00                	push   $0x0
  8009cc:	e8 53 1c 00 00       	call   802624 <sys_destroy_env>
  8009d1:	83 c4 10             	add    $0x10,%esp
}
  8009d4:	90                   	nop
  8009d5:	c9                   	leave  
  8009d6:	c3                   	ret    

008009d7 <exit>:

void
exit(void)
{
  8009d7:	55                   	push   %ebp
  8009d8:	89 e5                	mov    %esp,%ebp
  8009da:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009dd:	e8 a8 1c 00 00       	call   80268a <sys_exit_env>
}
  8009e2:	90                   	nop
  8009e3:	c9                   	leave  
  8009e4:	c3                   	ret    

008009e5 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009e5:	55                   	push   %ebp
  8009e6:	89 e5                	mov    %esp,%ebp
  8009e8:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009eb:	8d 45 10             	lea    0x10(%ebp),%eax
  8009ee:	83 c0 04             	add    $0x4,%eax
  8009f1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009f4:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8009f9:	85 c0                	test   %eax,%eax
  8009fb:	74 16                	je     800a13 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009fd:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800a02:	83 ec 08             	sub    $0x8,%esp
  800a05:	50                   	push   %eax
  800a06:	68 e4 36 80 00       	push   $0x8036e4
  800a0b:	e8 a3 02 00 00       	call   800cb3 <cprintf>
  800a10:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a13:	a1 04 40 80 00       	mov    0x804004,%eax
  800a18:	83 ec 0c             	sub    $0xc,%esp
  800a1b:	ff 75 0c             	pushl  0xc(%ebp)
  800a1e:	ff 75 08             	pushl  0x8(%ebp)
  800a21:	50                   	push   %eax
  800a22:	68 ec 36 80 00       	push   $0x8036ec
  800a27:	6a 74                	push   $0x74
  800a29:	e8 b2 02 00 00       	call   800ce0 <cprintf_colored>
  800a2e:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a31:	8b 45 10             	mov    0x10(%ebp),%eax
  800a34:	83 ec 08             	sub    $0x8,%esp
  800a37:	ff 75 f4             	pushl  -0xc(%ebp)
  800a3a:	50                   	push   %eax
  800a3b:	e8 04 02 00 00       	call   800c44 <vcprintf>
  800a40:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a43:	83 ec 08             	sub    $0x8,%esp
  800a46:	6a 00                	push   $0x0
  800a48:	68 14 37 80 00       	push   $0x803714
  800a4d:	e8 f2 01 00 00       	call   800c44 <vcprintf>
  800a52:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a55:	e8 7d ff ff ff       	call   8009d7 <exit>

	// should not return here
	while (1) ;
  800a5a:	eb fe                	jmp    800a5a <_panic+0x75>

00800a5c <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a5c:	55                   	push   %ebp
  800a5d:	89 e5                	mov    %esp,%ebp
  800a5f:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a62:	a1 24 40 80 00       	mov    0x804024,%eax
  800a67:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a6d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a70:	39 c2                	cmp    %eax,%edx
  800a72:	74 14                	je     800a88 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a74:	83 ec 04             	sub    $0x4,%esp
  800a77:	68 18 37 80 00       	push   $0x803718
  800a7c:	6a 26                	push   $0x26
  800a7e:	68 64 37 80 00       	push   $0x803764
  800a83:	e8 5d ff ff ff       	call   8009e5 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a88:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a8f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a96:	e9 c5 00 00 00       	jmp    800b60 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a9b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a9e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800aa5:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa8:	01 d0                	add    %edx,%eax
  800aaa:	8b 00                	mov    (%eax),%eax
  800aac:	85 c0                	test   %eax,%eax
  800aae:	75 08                	jne    800ab8 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800ab0:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800ab3:	e9 a5 00 00 00       	jmp    800b5d <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800ab8:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800abf:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800ac6:	eb 69                	jmp    800b31 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800ac8:	a1 24 40 80 00       	mov    0x804024,%eax
  800acd:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800ad3:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800ad6:	89 d0                	mov    %edx,%eax
  800ad8:	01 c0                	add    %eax,%eax
  800ada:	01 d0                	add    %edx,%eax
  800adc:	c1 e0 03             	shl    $0x3,%eax
  800adf:	01 c8                	add    %ecx,%eax
  800ae1:	8a 40 04             	mov    0x4(%eax),%al
  800ae4:	84 c0                	test   %al,%al
  800ae6:	75 46                	jne    800b2e <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800ae8:	a1 24 40 80 00       	mov    0x804024,%eax
  800aed:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800af3:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800af6:	89 d0                	mov    %edx,%eax
  800af8:	01 c0                	add    %eax,%eax
  800afa:	01 d0                	add    %edx,%eax
  800afc:	c1 e0 03             	shl    $0x3,%eax
  800aff:	01 c8                	add    %ecx,%eax
  800b01:	8b 00                	mov    (%eax),%eax
  800b03:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800b06:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800b09:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800b0e:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800b10:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b13:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800b1a:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1d:	01 c8                	add    %ecx,%eax
  800b1f:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b21:	39 c2                	cmp    %eax,%edx
  800b23:	75 09                	jne    800b2e <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800b25:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b2c:	eb 15                	jmp    800b43 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b2e:	ff 45 e8             	incl   -0x18(%ebp)
  800b31:	a1 24 40 80 00       	mov    0x804024,%eax
  800b36:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b3c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b3f:	39 c2                	cmp    %eax,%edx
  800b41:	77 85                	ja     800ac8 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b43:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b47:	75 14                	jne    800b5d <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b49:	83 ec 04             	sub    $0x4,%esp
  800b4c:	68 70 37 80 00       	push   $0x803770
  800b51:	6a 3a                	push   $0x3a
  800b53:	68 64 37 80 00       	push   $0x803764
  800b58:	e8 88 fe ff ff       	call   8009e5 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b5d:	ff 45 f0             	incl   -0x10(%ebp)
  800b60:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b63:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b66:	0f 8c 2f ff ff ff    	jl     800a9b <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b6c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b73:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b7a:	eb 26                	jmp    800ba2 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b7c:	a1 24 40 80 00       	mov    0x804024,%eax
  800b81:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b87:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b8a:	89 d0                	mov    %edx,%eax
  800b8c:	01 c0                	add    %eax,%eax
  800b8e:	01 d0                	add    %edx,%eax
  800b90:	c1 e0 03             	shl    $0x3,%eax
  800b93:	01 c8                	add    %ecx,%eax
  800b95:	8a 40 04             	mov    0x4(%eax),%al
  800b98:	3c 01                	cmp    $0x1,%al
  800b9a:	75 03                	jne    800b9f <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b9c:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b9f:	ff 45 e0             	incl   -0x20(%ebp)
  800ba2:	a1 24 40 80 00       	mov    0x804024,%eax
  800ba7:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800bad:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800bb0:	39 c2                	cmp    %eax,%edx
  800bb2:	77 c8                	ja     800b7c <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800bb4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800bb7:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800bba:	74 14                	je     800bd0 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800bbc:	83 ec 04             	sub    $0x4,%esp
  800bbf:	68 c4 37 80 00       	push   $0x8037c4
  800bc4:	6a 44                	push   $0x44
  800bc6:	68 64 37 80 00       	push   $0x803764
  800bcb:	e8 15 fe ff ff       	call   8009e5 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800bd0:	90                   	nop
  800bd1:	c9                   	leave  
  800bd2:	c3                   	ret    

00800bd3 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800bd3:	55                   	push   %ebp
  800bd4:	89 e5                	mov    %esp,%ebp
  800bd6:	53                   	push   %ebx
  800bd7:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bda:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bdd:	8b 00                	mov    (%eax),%eax
  800bdf:	8d 48 01             	lea    0x1(%eax),%ecx
  800be2:	8b 55 0c             	mov    0xc(%ebp),%edx
  800be5:	89 0a                	mov    %ecx,(%edx)
  800be7:	8b 55 08             	mov    0x8(%ebp),%edx
  800bea:	88 d1                	mov    %dl,%cl
  800bec:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bef:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800bf3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf6:	8b 00                	mov    (%eax),%eax
  800bf8:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bfd:	75 30                	jne    800c2f <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bff:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800c05:	a0 40 40 80 00       	mov    0x804040,%al
  800c0a:	0f b6 c0             	movzbl %al,%eax
  800c0d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c10:	8b 09                	mov    (%ecx),%ecx
  800c12:	89 cb                	mov    %ecx,%ebx
  800c14:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c17:	83 c1 08             	add    $0x8,%ecx
  800c1a:	52                   	push   %edx
  800c1b:	50                   	push   %eax
  800c1c:	53                   	push   %ebx
  800c1d:	51                   	push   %ecx
  800c1e:	e8 79 17 00 00       	call   80239c <sys_cputs>
  800c23:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800c26:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c29:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c2f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c32:	8b 40 04             	mov    0x4(%eax),%eax
  800c35:	8d 50 01             	lea    0x1(%eax),%edx
  800c38:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3b:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c3e:	90                   	nop
  800c3f:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c42:	c9                   	leave  
  800c43:	c3                   	ret    

00800c44 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c44:	55                   	push   %ebp
  800c45:	89 e5                	mov    %esp,%ebp
  800c47:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c4d:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c54:	00 00 00 
	b.cnt = 0;
  800c57:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c5e:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c61:	ff 75 0c             	pushl  0xc(%ebp)
  800c64:	ff 75 08             	pushl  0x8(%ebp)
  800c67:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c6d:	50                   	push   %eax
  800c6e:	68 d3 0b 80 00       	push   $0x800bd3
  800c73:	e8 5a 02 00 00       	call   800ed2 <vprintfmt>
  800c78:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c7b:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800c81:	a0 40 40 80 00       	mov    0x804040,%al
  800c86:	0f b6 c0             	movzbl %al,%eax
  800c89:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c8f:	52                   	push   %edx
  800c90:	50                   	push   %eax
  800c91:	51                   	push   %ecx
  800c92:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c98:	83 c0 08             	add    $0x8,%eax
  800c9b:	50                   	push   %eax
  800c9c:	e8 fb 16 00 00       	call   80239c <sys_cputs>
  800ca1:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800ca4:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800cab:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800cb1:	c9                   	leave  
  800cb2:	c3                   	ret    

00800cb3 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800cb3:	55                   	push   %ebp
  800cb4:	89 e5                	mov    %esp,%ebp
  800cb6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cb9:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800cc0:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cc3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cc6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc9:	83 ec 08             	sub    $0x8,%esp
  800ccc:	ff 75 f4             	pushl  -0xc(%ebp)
  800ccf:	50                   	push   %eax
  800cd0:	e8 6f ff ff ff       	call   800c44 <vcprintf>
  800cd5:	83 c4 10             	add    $0x10,%esp
  800cd8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800cdb:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cde:	c9                   	leave  
  800cdf:	c3                   	ret    

00800ce0 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800ce0:	55                   	push   %ebp
  800ce1:	89 e5                	mov    %esp,%ebp
  800ce3:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800ce6:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800ced:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf0:	c1 e0 08             	shl    $0x8,%eax
  800cf3:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800cf8:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cfb:	83 c0 04             	add    $0x4,%eax
  800cfe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d01:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d04:	83 ec 08             	sub    $0x8,%esp
  800d07:	ff 75 f4             	pushl  -0xc(%ebp)
  800d0a:	50                   	push   %eax
  800d0b:	e8 34 ff ff ff       	call   800c44 <vcprintf>
  800d10:	83 c4 10             	add    $0x10,%esp
  800d13:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800d16:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800d1d:	07 00 00 

	return cnt;
  800d20:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d23:	c9                   	leave  
  800d24:	c3                   	ret    

00800d25 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800d25:	55                   	push   %ebp
  800d26:	89 e5                	mov    %esp,%ebp
  800d28:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800d2b:	e8 b0 16 00 00       	call   8023e0 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d30:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d33:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d36:	8b 45 08             	mov    0x8(%ebp),%eax
  800d39:	83 ec 08             	sub    $0x8,%esp
  800d3c:	ff 75 f4             	pushl  -0xc(%ebp)
  800d3f:	50                   	push   %eax
  800d40:	e8 ff fe ff ff       	call   800c44 <vcprintf>
  800d45:	83 c4 10             	add    $0x10,%esp
  800d48:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d4b:	e8 aa 16 00 00       	call   8023fa <sys_unlock_cons>
	return cnt;
  800d50:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d53:	c9                   	leave  
  800d54:	c3                   	ret    

00800d55 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d55:	55                   	push   %ebp
  800d56:	89 e5                	mov    %esp,%ebp
  800d58:	53                   	push   %ebx
  800d59:	83 ec 14             	sub    $0x14,%esp
  800d5c:	8b 45 10             	mov    0x10(%ebp),%eax
  800d5f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d62:	8b 45 14             	mov    0x14(%ebp),%eax
  800d65:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d68:	8b 45 18             	mov    0x18(%ebp),%eax
  800d6b:	ba 00 00 00 00       	mov    $0x0,%edx
  800d70:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d73:	77 55                	ja     800dca <printnum+0x75>
  800d75:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d78:	72 05                	jb     800d7f <printnum+0x2a>
  800d7a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d7d:	77 4b                	ja     800dca <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d7f:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d82:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d85:	8b 45 18             	mov    0x18(%ebp),%eax
  800d88:	ba 00 00 00 00       	mov    $0x0,%edx
  800d8d:	52                   	push   %edx
  800d8e:	50                   	push   %eax
  800d8f:	ff 75 f4             	pushl  -0xc(%ebp)
  800d92:	ff 75 f0             	pushl  -0x10(%ebp)
  800d95:	e8 f6 22 00 00       	call   803090 <__udivdi3>
  800d9a:	83 c4 10             	add    $0x10,%esp
  800d9d:	83 ec 04             	sub    $0x4,%esp
  800da0:	ff 75 20             	pushl  0x20(%ebp)
  800da3:	53                   	push   %ebx
  800da4:	ff 75 18             	pushl  0x18(%ebp)
  800da7:	52                   	push   %edx
  800da8:	50                   	push   %eax
  800da9:	ff 75 0c             	pushl  0xc(%ebp)
  800dac:	ff 75 08             	pushl  0x8(%ebp)
  800daf:	e8 a1 ff ff ff       	call   800d55 <printnum>
  800db4:	83 c4 20             	add    $0x20,%esp
  800db7:	eb 1a                	jmp    800dd3 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800db9:	83 ec 08             	sub    $0x8,%esp
  800dbc:	ff 75 0c             	pushl  0xc(%ebp)
  800dbf:	ff 75 20             	pushl  0x20(%ebp)
  800dc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc5:	ff d0                	call   *%eax
  800dc7:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800dca:	ff 4d 1c             	decl   0x1c(%ebp)
  800dcd:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800dd1:	7f e6                	jg     800db9 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800dd3:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800dd6:	bb 00 00 00 00       	mov    $0x0,%ebx
  800ddb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800dde:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800de1:	53                   	push   %ebx
  800de2:	51                   	push   %ecx
  800de3:	52                   	push   %edx
  800de4:	50                   	push   %eax
  800de5:	e8 b6 23 00 00       	call   8031a0 <__umoddi3>
  800dea:	83 c4 10             	add    $0x10,%esp
  800ded:	05 34 3a 80 00       	add    $0x803a34,%eax
  800df2:	8a 00                	mov    (%eax),%al
  800df4:	0f be c0             	movsbl %al,%eax
  800df7:	83 ec 08             	sub    $0x8,%esp
  800dfa:	ff 75 0c             	pushl  0xc(%ebp)
  800dfd:	50                   	push   %eax
  800dfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800e01:	ff d0                	call   *%eax
  800e03:	83 c4 10             	add    $0x10,%esp
}
  800e06:	90                   	nop
  800e07:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800e0a:	c9                   	leave  
  800e0b:	c3                   	ret    

00800e0c <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800e0c:	55                   	push   %ebp
  800e0d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e0f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e13:	7e 1c                	jle    800e31 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800e15:	8b 45 08             	mov    0x8(%ebp),%eax
  800e18:	8b 00                	mov    (%eax),%eax
  800e1a:	8d 50 08             	lea    0x8(%eax),%edx
  800e1d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e20:	89 10                	mov    %edx,(%eax)
  800e22:	8b 45 08             	mov    0x8(%ebp),%eax
  800e25:	8b 00                	mov    (%eax),%eax
  800e27:	83 e8 08             	sub    $0x8,%eax
  800e2a:	8b 50 04             	mov    0x4(%eax),%edx
  800e2d:	8b 00                	mov    (%eax),%eax
  800e2f:	eb 40                	jmp    800e71 <getuint+0x65>
	else if (lflag)
  800e31:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e35:	74 1e                	je     800e55 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e37:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3a:	8b 00                	mov    (%eax),%eax
  800e3c:	8d 50 04             	lea    0x4(%eax),%edx
  800e3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e42:	89 10                	mov    %edx,(%eax)
  800e44:	8b 45 08             	mov    0x8(%ebp),%eax
  800e47:	8b 00                	mov    (%eax),%eax
  800e49:	83 e8 04             	sub    $0x4,%eax
  800e4c:	8b 00                	mov    (%eax),%eax
  800e4e:	ba 00 00 00 00       	mov    $0x0,%edx
  800e53:	eb 1c                	jmp    800e71 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e55:	8b 45 08             	mov    0x8(%ebp),%eax
  800e58:	8b 00                	mov    (%eax),%eax
  800e5a:	8d 50 04             	lea    0x4(%eax),%edx
  800e5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e60:	89 10                	mov    %edx,(%eax)
  800e62:	8b 45 08             	mov    0x8(%ebp),%eax
  800e65:	8b 00                	mov    (%eax),%eax
  800e67:	83 e8 04             	sub    $0x4,%eax
  800e6a:	8b 00                	mov    (%eax),%eax
  800e6c:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e71:	5d                   	pop    %ebp
  800e72:	c3                   	ret    

00800e73 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e73:	55                   	push   %ebp
  800e74:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e76:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e7a:	7e 1c                	jle    800e98 <getint+0x25>
		return va_arg(*ap, long long);
  800e7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7f:	8b 00                	mov    (%eax),%eax
  800e81:	8d 50 08             	lea    0x8(%eax),%edx
  800e84:	8b 45 08             	mov    0x8(%ebp),%eax
  800e87:	89 10                	mov    %edx,(%eax)
  800e89:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8c:	8b 00                	mov    (%eax),%eax
  800e8e:	83 e8 08             	sub    $0x8,%eax
  800e91:	8b 50 04             	mov    0x4(%eax),%edx
  800e94:	8b 00                	mov    (%eax),%eax
  800e96:	eb 38                	jmp    800ed0 <getint+0x5d>
	else if (lflag)
  800e98:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e9c:	74 1a                	je     800eb8 <getint+0x45>
		return va_arg(*ap, long);
  800e9e:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea1:	8b 00                	mov    (%eax),%eax
  800ea3:	8d 50 04             	lea    0x4(%eax),%edx
  800ea6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea9:	89 10                	mov    %edx,(%eax)
  800eab:	8b 45 08             	mov    0x8(%ebp),%eax
  800eae:	8b 00                	mov    (%eax),%eax
  800eb0:	83 e8 04             	sub    $0x4,%eax
  800eb3:	8b 00                	mov    (%eax),%eax
  800eb5:	99                   	cltd   
  800eb6:	eb 18                	jmp    800ed0 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800eb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ebb:	8b 00                	mov    (%eax),%eax
  800ebd:	8d 50 04             	lea    0x4(%eax),%edx
  800ec0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec3:	89 10                	mov    %edx,(%eax)
  800ec5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec8:	8b 00                	mov    (%eax),%eax
  800eca:	83 e8 04             	sub    $0x4,%eax
  800ecd:	8b 00                	mov    (%eax),%eax
  800ecf:	99                   	cltd   
}
  800ed0:	5d                   	pop    %ebp
  800ed1:	c3                   	ret    

00800ed2 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800ed2:	55                   	push   %ebp
  800ed3:	89 e5                	mov    %esp,%ebp
  800ed5:	56                   	push   %esi
  800ed6:	53                   	push   %ebx
  800ed7:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800eda:	eb 17                	jmp    800ef3 <vprintfmt+0x21>
			if (ch == '\0')
  800edc:	85 db                	test   %ebx,%ebx
  800ede:	0f 84 c1 03 00 00    	je     8012a5 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800ee4:	83 ec 08             	sub    $0x8,%esp
  800ee7:	ff 75 0c             	pushl  0xc(%ebp)
  800eea:	53                   	push   %ebx
  800eeb:	8b 45 08             	mov    0x8(%ebp),%eax
  800eee:	ff d0                	call   *%eax
  800ef0:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ef3:	8b 45 10             	mov    0x10(%ebp),%eax
  800ef6:	8d 50 01             	lea    0x1(%eax),%edx
  800ef9:	89 55 10             	mov    %edx,0x10(%ebp)
  800efc:	8a 00                	mov    (%eax),%al
  800efe:	0f b6 d8             	movzbl %al,%ebx
  800f01:	83 fb 25             	cmp    $0x25,%ebx
  800f04:	75 d6                	jne    800edc <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800f06:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800f0a:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800f11:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800f18:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800f1f:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800f26:	8b 45 10             	mov    0x10(%ebp),%eax
  800f29:	8d 50 01             	lea    0x1(%eax),%edx
  800f2c:	89 55 10             	mov    %edx,0x10(%ebp)
  800f2f:	8a 00                	mov    (%eax),%al
  800f31:	0f b6 d8             	movzbl %al,%ebx
  800f34:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f37:	83 f8 5b             	cmp    $0x5b,%eax
  800f3a:	0f 87 3d 03 00 00    	ja     80127d <vprintfmt+0x3ab>
  800f40:	8b 04 85 58 3a 80 00 	mov    0x803a58(,%eax,4),%eax
  800f47:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f49:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f4d:	eb d7                	jmp    800f26 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f4f:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f53:	eb d1                	jmp    800f26 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f55:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f5c:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f5f:	89 d0                	mov    %edx,%eax
  800f61:	c1 e0 02             	shl    $0x2,%eax
  800f64:	01 d0                	add    %edx,%eax
  800f66:	01 c0                	add    %eax,%eax
  800f68:	01 d8                	add    %ebx,%eax
  800f6a:	83 e8 30             	sub    $0x30,%eax
  800f6d:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f70:	8b 45 10             	mov    0x10(%ebp),%eax
  800f73:	8a 00                	mov    (%eax),%al
  800f75:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f78:	83 fb 2f             	cmp    $0x2f,%ebx
  800f7b:	7e 3e                	jle    800fbb <vprintfmt+0xe9>
  800f7d:	83 fb 39             	cmp    $0x39,%ebx
  800f80:	7f 39                	jg     800fbb <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f82:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f85:	eb d5                	jmp    800f5c <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f87:	8b 45 14             	mov    0x14(%ebp),%eax
  800f8a:	83 c0 04             	add    $0x4,%eax
  800f8d:	89 45 14             	mov    %eax,0x14(%ebp)
  800f90:	8b 45 14             	mov    0x14(%ebp),%eax
  800f93:	83 e8 04             	sub    $0x4,%eax
  800f96:	8b 00                	mov    (%eax),%eax
  800f98:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f9b:	eb 1f                	jmp    800fbc <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f9d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fa1:	79 83                	jns    800f26 <vprintfmt+0x54>
				width = 0;
  800fa3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800faa:	e9 77 ff ff ff       	jmp    800f26 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800faf:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800fb6:	e9 6b ff ff ff       	jmp    800f26 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800fbb:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800fbc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fc0:	0f 89 60 ff ff ff    	jns    800f26 <vprintfmt+0x54>
				width = precision, precision = -1;
  800fc6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800fc9:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800fcc:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fd3:	e9 4e ff ff ff       	jmp    800f26 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800fd8:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800fdb:	e9 46 ff ff ff       	jmp    800f26 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fe0:	8b 45 14             	mov    0x14(%ebp),%eax
  800fe3:	83 c0 04             	add    $0x4,%eax
  800fe6:	89 45 14             	mov    %eax,0x14(%ebp)
  800fe9:	8b 45 14             	mov    0x14(%ebp),%eax
  800fec:	83 e8 04             	sub    $0x4,%eax
  800fef:	8b 00                	mov    (%eax),%eax
  800ff1:	83 ec 08             	sub    $0x8,%esp
  800ff4:	ff 75 0c             	pushl  0xc(%ebp)
  800ff7:	50                   	push   %eax
  800ff8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffb:	ff d0                	call   *%eax
  800ffd:	83 c4 10             	add    $0x10,%esp
			break;
  801000:	e9 9b 02 00 00       	jmp    8012a0 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  801005:	8b 45 14             	mov    0x14(%ebp),%eax
  801008:	83 c0 04             	add    $0x4,%eax
  80100b:	89 45 14             	mov    %eax,0x14(%ebp)
  80100e:	8b 45 14             	mov    0x14(%ebp),%eax
  801011:	83 e8 04             	sub    $0x4,%eax
  801014:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  801016:	85 db                	test   %ebx,%ebx
  801018:	79 02                	jns    80101c <vprintfmt+0x14a>
				err = -err;
  80101a:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80101c:	83 fb 64             	cmp    $0x64,%ebx
  80101f:	7f 0b                	jg     80102c <vprintfmt+0x15a>
  801021:	8b 34 9d a0 38 80 00 	mov    0x8038a0(,%ebx,4),%esi
  801028:	85 f6                	test   %esi,%esi
  80102a:	75 19                	jne    801045 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80102c:	53                   	push   %ebx
  80102d:	68 45 3a 80 00       	push   $0x803a45
  801032:	ff 75 0c             	pushl  0xc(%ebp)
  801035:	ff 75 08             	pushl  0x8(%ebp)
  801038:	e8 70 02 00 00       	call   8012ad <printfmt>
  80103d:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801040:	e9 5b 02 00 00       	jmp    8012a0 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801045:	56                   	push   %esi
  801046:	68 4e 3a 80 00       	push   $0x803a4e
  80104b:	ff 75 0c             	pushl  0xc(%ebp)
  80104e:	ff 75 08             	pushl  0x8(%ebp)
  801051:	e8 57 02 00 00       	call   8012ad <printfmt>
  801056:	83 c4 10             	add    $0x10,%esp
			break;
  801059:	e9 42 02 00 00       	jmp    8012a0 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80105e:	8b 45 14             	mov    0x14(%ebp),%eax
  801061:	83 c0 04             	add    $0x4,%eax
  801064:	89 45 14             	mov    %eax,0x14(%ebp)
  801067:	8b 45 14             	mov    0x14(%ebp),%eax
  80106a:	83 e8 04             	sub    $0x4,%eax
  80106d:	8b 30                	mov    (%eax),%esi
  80106f:	85 f6                	test   %esi,%esi
  801071:	75 05                	jne    801078 <vprintfmt+0x1a6>
				p = "(null)";
  801073:	be 51 3a 80 00       	mov    $0x803a51,%esi
			if (width > 0 && padc != '-')
  801078:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80107c:	7e 6d                	jle    8010eb <vprintfmt+0x219>
  80107e:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801082:	74 67                	je     8010eb <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801084:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801087:	83 ec 08             	sub    $0x8,%esp
  80108a:	50                   	push   %eax
  80108b:	56                   	push   %esi
  80108c:	e8 1e 03 00 00       	call   8013af <strnlen>
  801091:	83 c4 10             	add    $0x10,%esp
  801094:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801097:	eb 16                	jmp    8010af <vprintfmt+0x1dd>
					putch(padc, putdat);
  801099:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80109d:	83 ec 08             	sub    $0x8,%esp
  8010a0:	ff 75 0c             	pushl  0xc(%ebp)
  8010a3:	50                   	push   %eax
  8010a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a7:	ff d0                	call   *%eax
  8010a9:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8010ac:	ff 4d e4             	decl   -0x1c(%ebp)
  8010af:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010b3:	7f e4                	jg     801099 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010b5:	eb 34                	jmp    8010eb <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8010b7:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8010bb:	74 1c                	je     8010d9 <vprintfmt+0x207>
  8010bd:	83 fb 1f             	cmp    $0x1f,%ebx
  8010c0:	7e 05                	jle    8010c7 <vprintfmt+0x1f5>
  8010c2:	83 fb 7e             	cmp    $0x7e,%ebx
  8010c5:	7e 12                	jle    8010d9 <vprintfmt+0x207>
					putch('?', putdat);
  8010c7:	83 ec 08             	sub    $0x8,%esp
  8010ca:	ff 75 0c             	pushl  0xc(%ebp)
  8010cd:	6a 3f                	push   $0x3f
  8010cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d2:	ff d0                	call   *%eax
  8010d4:	83 c4 10             	add    $0x10,%esp
  8010d7:	eb 0f                	jmp    8010e8 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010d9:	83 ec 08             	sub    $0x8,%esp
  8010dc:	ff 75 0c             	pushl  0xc(%ebp)
  8010df:	53                   	push   %ebx
  8010e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e3:	ff d0                	call   *%eax
  8010e5:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010e8:	ff 4d e4             	decl   -0x1c(%ebp)
  8010eb:	89 f0                	mov    %esi,%eax
  8010ed:	8d 70 01             	lea    0x1(%eax),%esi
  8010f0:	8a 00                	mov    (%eax),%al
  8010f2:	0f be d8             	movsbl %al,%ebx
  8010f5:	85 db                	test   %ebx,%ebx
  8010f7:	74 24                	je     80111d <vprintfmt+0x24b>
  8010f9:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010fd:	78 b8                	js     8010b7 <vprintfmt+0x1e5>
  8010ff:	ff 4d e0             	decl   -0x20(%ebp)
  801102:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801106:	79 af                	jns    8010b7 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801108:	eb 13                	jmp    80111d <vprintfmt+0x24b>
				putch(' ', putdat);
  80110a:	83 ec 08             	sub    $0x8,%esp
  80110d:	ff 75 0c             	pushl  0xc(%ebp)
  801110:	6a 20                	push   $0x20
  801112:	8b 45 08             	mov    0x8(%ebp),%eax
  801115:	ff d0                	call   *%eax
  801117:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  80111a:	ff 4d e4             	decl   -0x1c(%ebp)
  80111d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801121:	7f e7                	jg     80110a <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  801123:	e9 78 01 00 00       	jmp    8012a0 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  801128:	83 ec 08             	sub    $0x8,%esp
  80112b:	ff 75 e8             	pushl  -0x18(%ebp)
  80112e:	8d 45 14             	lea    0x14(%ebp),%eax
  801131:	50                   	push   %eax
  801132:	e8 3c fd ff ff       	call   800e73 <getint>
  801137:	83 c4 10             	add    $0x10,%esp
  80113a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80113d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801140:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801143:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801146:	85 d2                	test   %edx,%edx
  801148:	79 23                	jns    80116d <vprintfmt+0x29b>
				putch('-', putdat);
  80114a:	83 ec 08             	sub    $0x8,%esp
  80114d:	ff 75 0c             	pushl  0xc(%ebp)
  801150:	6a 2d                	push   $0x2d
  801152:	8b 45 08             	mov    0x8(%ebp),%eax
  801155:	ff d0                	call   *%eax
  801157:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80115a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80115d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801160:	f7 d8                	neg    %eax
  801162:	83 d2 00             	adc    $0x0,%edx
  801165:	f7 da                	neg    %edx
  801167:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80116a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80116d:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801174:	e9 bc 00 00 00       	jmp    801235 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801179:	83 ec 08             	sub    $0x8,%esp
  80117c:	ff 75 e8             	pushl  -0x18(%ebp)
  80117f:	8d 45 14             	lea    0x14(%ebp),%eax
  801182:	50                   	push   %eax
  801183:	e8 84 fc ff ff       	call   800e0c <getuint>
  801188:	83 c4 10             	add    $0x10,%esp
  80118b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80118e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801191:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801198:	e9 98 00 00 00       	jmp    801235 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80119d:	83 ec 08             	sub    $0x8,%esp
  8011a0:	ff 75 0c             	pushl  0xc(%ebp)
  8011a3:	6a 58                	push   $0x58
  8011a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a8:	ff d0                	call   *%eax
  8011aa:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8011ad:	83 ec 08             	sub    $0x8,%esp
  8011b0:	ff 75 0c             	pushl  0xc(%ebp)
  8011b3:	6a 58                	push   $0x58
  8011b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b8:	ff d0                	call   *%eax
  8011ba:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8011bd:	83 ec 08             	sub    $0x8,%esp
  8011c0:	ff 75 0c             	pushl  0xc(%ebp)
  8011c3:	6a 58                	push   $0x58
  8011c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c8:	ff d0                	call   *%eax
  8011ca:	83 c4 10             	add    $0x10,%esp
			break;
  8011cd:	e9 ce 00 00 00       	jmp    8012a0 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011d2:	83 ec 08             	sub    $0x8,%esp
  8011d5:	ff 75 0c             	pushl  0xc(%ebp)
  8011d8:	6a 30                	push   $0x30
  8011da:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dd:	ff d0                	call   *%eax
  8011df:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011e2:	83 ec 08             	sub    $0x8,%esp
  8011e5:	ff 75 0c             	pushl  0xc(%ebp)
  8011e8:	6a 78                	push   $0x78
  8011ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ed:	ff d0                	call   *%eax
  8011ef:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011f2:	8b 45 14             	mov    0x14(%ebp),%eax
  8011f5:	83 c0 04             	add    $0x4,%eax
  8011f8:	89 45 14             	mov    %eax,0x14(%ebp)
  8011fb:	8b 45 14             	mov    0x14(%ebp),%eax
  8011fe:	83 e8 04             	sub    $0x4,%eax
  801201:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801203:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801206:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80120d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801214:	eb 1f                	jmp    801235 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801216:	83 ec 08             	sub    $0x8,%esp
  801219:	ff 75 e8             	pushl  -0x18(%ebp)
  80121c:	8d 45 14             	lea    0x14(%ebp),%eax
  80121f:	50                   	push   %eax
  801220:	e8 e7 fb ff ff       	call   800e0c <getuint>
  801225:	83 c4 10             	add    $0x10,%esp
  801228:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80122b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80122e:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801235:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801239:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80123c:	83 ec 04             	sub    $0x4,%esp
  80123f:	52                   	push   %edx
  801240:	ff 75 e4             	pushl  -0x1c(%ebp)
  801243:	50                   	push   %eax
  801244:	ff 75 f4             	pushl  -0xc(%ebp)
  801247:	ff 75 f0             	pushl  -0x10(%ebp)
  80124a:	ff 75 0c             	pushl  0xc(%ebp)
  80124d:	ff 75 08             	pushl  0x8(%ebp)
  801250:	e8 00 fb ff ff       	call   800d55 <printnum>
  801255:	83 c4 20             	add    $0x20,%esp
			break;
  801258:	eb 46                	jmp    8012a0 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80125a:	83 ec 08             	sub    $0x8,%esp
  80125d:	ff 75 0c             	pushl  0xc(%ebp)
  801260:	53                   	push   %ebx
  801261:	8b 45 08             	mov    0x8(%ebp),%eax
  801264:	ff d0                	call   *%eax
  801266:	83 c4 10             	add    $0x10,%esp
			break;
  801269:	eb 35                	jmp    8012a0 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80126b:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801272:	eb 2c                	jmp    8012a0 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801274:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  80127b:	eb 23                	jmp    8012a0 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80127d:	83 ec 08             	sub    $0x8,%esp
  801280:	ff 75 0c             	pushl  0xc(%ebp)
  801283:	6a 25                	push   $0x25
  801285:	8b 45 08             	mov    0x8(%ebp),%eax
  801288:	ff d0                	call   *%eax
  80128a:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80128d:	ff 4d 10             	decl   0x10(%ebp)
  801290:	eb 03                	jmp    801295 <vprintfmt+0x3c3>
  801292:	ff 4d 10             	decl   0x10(%ebp)
  801295:	8b 45 10             	mov    0x10(%ebp),%eax
  801298:	48                   	dec    %eax
  801299:	8a 00                	mov    (%eax),%al
  80129b:	3c 25                	cmp    $0x25,%al
  80129d:	75 f3                	jne    801292 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80129f:	90                   	nop
		}
	}
  8012a0:	e9 35 fc ff ff       	jmp    800eda <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8012a5:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8012a6:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8012a9:	5b                   	pop    %ebx
  8012aa:	5e                   	pop    %esi
  8012ab:	5d                   	pop    %ebp
  8012ac:	c3                   	ret    

008012ad <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8012ad:	55                   	push   %ebp
  8012ae:	89 e5                	mov    %esp,%ebp
  8012b0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8012b3:	8d 45 10             	lea    0x10(%ebp),%eax
  8012b6:	83 c0 04             	add    $0x4,%eax
  8012b9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8012bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8012bf:	ff 75 f4             	pushl  -0xc(%ebp)
  8012c2:	50                   	push   %eax
  8012c3:	ff 75 0c             	pushl  0xc(%ebp)
  8012c6:	ff 75 08             	pushl  0x8(%ebp)
  8012c9:	e8 04 fc ff ff       	call   800ed2 <vprintfmt>
  8012ce:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012d1:	90                   	nop
  8012d2:	c9                   	leave  
  8012d3:	c3                   	ret    

008012d4 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012d4:	55                   	push   %ebp
  8012d5:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012da:	8b 40 08             	mov    0x8(%eax),%eax
  8012dd:	8d 50 01             	lea    0x1(%eax),%edx
  8012e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e3:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e9:	8b 10                	mov    (%eax),%edx
  8012eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ee:	8b 40 04             	mov    0x4(%eax),%eax
  8012f1:	39 c2                	cmp    %eax,%edx
  8012f3:	73 12                	jae    801307 <sprintputch+0x33>
		*b->buf++ = ch;
  8012f5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f8:	8b 00                	mov    (%eax),%eax
  8012fa:	8d 48 01             	lea    0x1(%eax),%ecx
  8012fd:	8b 55 0c             	mov    0xc(%ebp),%edx
  801300:	89 0a                	mov    %ecx,(%edx)
  801302:	8b 55 08             	mov    0x8(%ebp),%edx
  801305:	88 10                	mov    %dl,(%eax)
}
  801307:	90                   	nop
  801308:	5d                   	pop    %ebp
  801309:	c3                   	ret    

0080130a <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80130a:	55                   	push   %ebp
  80130b:	89 e5                	mov    %esp,%ebp
  80130d:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801310:	8b 45 08             	mov    0x8(%ebp),%eax
  801313:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801316:	8b 45 0c             	mov    0xc(%ebp),%eax
  801319:	8d 50 ff             	lea    -0x1(%eax),%edx
  80131c:	8b 45 08             	mov    0x8(%ebp),%eax
  80131f:	01 d0                	add    %edx,%eax
  801321:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801324:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80132b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80132f:	74 06                	je     801337 <vsnprintf+0x2d>
  801331:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801335:	7f 07                	jg     80133e <vsnprintf+0x34>
		return -E_INVAL;
  801337:	b8 03 00 00 00       	mov    $0x3,%eax
  80133c:	eb 20                	jmp    80135e <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80133e:	ff 75 14             	pushl  0x14(%ebp)
  801341:	ff 75 10             	pushl  0x10(%ebp)
  801344:	8d 45 ec             	lea    -0x14(%ebp),%eax
  801347:	50                   	push   %eax
  801348:	68 d4 12 80 00       	push   $0x8012d4
  80134d:	e8 80 fb ff ff       	call   800ed2 <vprintfmt>
  801352:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801355:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801358:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80135b:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80135e:	c9                   	leave  
  80135f:	c3                   	ret    

00801360 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801360:	55                   	push   %ebp
  801361:	89 e5                	mov    %esp,%ebp
  801363:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801366:	8d 45 10             	lea    0x10(%ebp),%eax
  801369:	83 c0 04             	add    $0x4,%eax
  80136c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80136f:	8b 45 10             	mov    0x10(%ebp),%eax
  801372:	ff 75 f4             	pushl  -0xc(%ebp)
  801375:	50                   	push   %eax
  801376:	ff 75 0c             	pushl  0xc(%ebp)
  801379:	ff 75 08             	pushl  0x8(%ebp)
  80137c:	e8 89 ff ff ff       	call   80130a <vsnprintf>
  801381:	83 c4 10             	add    $0x10,%esp
  801384:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801387:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80138a:	c9                   	leave  
  80138b:	c3                   	ret    

0080138c <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80138c:	55                   	push   %ebp
  80138d:	89 e5                	mov    %esp,%ebp
  80138f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801392:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801399:	eb 06                	jmp    8013a1 <strlen+0x15>
		n++;
  80139b:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80139e:	ff 45 08             	incl   0x8(%ebp)
  8013a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a4:	8a 00                	mov    (%eax),%al
  8013a6:	84 c0                	test   %al,%al
  8013a8:	75 f1                	jne    80139b <strlen+0xf>
		n++;
	return n;
  8013aa:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013ad:	c9                   	leave  
  8013ae:	c3                   	ret    

008013af <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8013af:	55                   	push   %ebp
  8013b0:	89 e5                	mov    %esp,%ebp
  8013b2:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013b5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013bc:	eb 09                	jmp    8013c7 <strnlen+0x18>
		n++;
  8013be:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013c1:	ff 45 08             	incl   0x8(%ebp)
  8013c4:	ff 4d 0c             	decl   0xc(%ebp)
  8013c7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013cb:	74 09                	je     8013d6 <strnlen+0x27>
  8013cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d0:	8a 00                	mov    (%eax),%al
  8013d2:	84 c0                	test   %al,%al
  8013d4:	75 e8                	jne    8013be <strnlen+0xf>
		n++;
	return n;
  8013d6:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013d9:	c9                   	leave  
  8013da:	c3                   	ret    

008013db <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013db:	55                   	push   %ebp
  8013dc:	89 e5                	mov    %esp,%ebp
  8013de:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8013e7:	90                   	nop
  8013e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013eb:	8d 50 01             	lea    0x1(%eax),%edx
  8013ee:	89 55 08             	mov    %edx,0x8(%ebp)
  8013f1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013f4:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013f7:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013fa:	8a 12                	mov    (%edx),%dl
  8013fc:	88 10                	mov    %dl,(%eax)
  8013fe:	8a 00                	mov    (%eax),%al
  801400:	84 c0                	test   %al,%al
  801402:	75 e4                	jne    8013e8 <strcpy+0xd>
		/* do nothing */;
	return ret;
  801404:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801407:	c9                   	leave  
  801408:	c3                   	ret    

00801409 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801409:	55                   	push   %ebp
  80140a:	89 e5                	mov    %esp,%ebp
  80140c:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80140f:	8b 45 08             	mov    0x8(%ebp),%eax
  801412:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801415:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80141c:	eb 1f                	jmp    80143d <strncpy+0x34>
		*dst++ = *src;
  80141e:	8b 45 08             	mov    0x8(%ebp),%eax
  801421:	8d 50 01             	lea    0x1(%eax),%edx
  801424:	89 55 08             	mov    %edx,0x8(%ebp)
  801427:	8b 55 0c             	mov    0xc(%ebp),%edx
  80142a:	8a 12                	mov    (%edx),%dl
  80142c:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80142e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801431:	8a 00                	mov    (%eax),%al
  801433:	84 c0                	test   %al,%al
  801435:	74 03                	je     80143a <strncpy+0x31>
			src++;
  801437:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80143a:	ff 45 fc             	incl   -0x4(%ebp)
  80143d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801440:	3b 45 10             	cmp    0x10(%ebp),%eax
  801443:	72 d9                	jb     80141e <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801445:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801448:	c9                   	leave  
  801449:	c3                   	ret    

0080144a <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80144a:	55                   	push   %ebp
  80144b:	89 e5                	mov    %esp,%ebp
  80144d:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801450:	8b 45 08             	mov    0x8(%ebp),%eax
  801453:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801456:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80145a:	74 30                	je     80148c <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80145c:	eb 16                	jmp    801474 <strlcpy+0x2a>
			*dst++ = *src++;
  80145e:	8b 45 08             	mov    0x8(%ebp),%eax
  801461:	8d 50 01             	lea    0x1(%eax),%edx
  801464:	89 55 08             	mov    %edx,0x8(%ebp)
  801467:	8b 55 0c             	mov    0xc(%ebp),%edx
  80146a:	8d 4a 01             	lea    0x1(%edx),%ecx
  80146d:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801470:	8a 12                	mov    (%edx),%dl
  801472:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801474:	ff 4d 10             	decl   0x10(%ebp)
  801477:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80147b:	74 09                	je     801486 <strlcpy+0x3c>
  80147d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801480:	8a 00                	mov    (%eax),%al
  801482:	84 c0                	test   %al,%al
  801484:	75 d8                	jne    80145e <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801486:	8b 45 08             	mov    0x8(%ebp),%eax
  801489:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80148c:	8b 55 08             	mov    0x8(%ebp),%edx
  80148f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801492:	29 c2                	sub    %eax,%edx
  801494:	89 d0                	mov    %edx,%eax
}
  801496:	c9                   	leave  
  801497:	c3                   	ret    

00801498 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801498:	55                   	push   %ebp
  801499:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80149b:	eb 06                	jmp    8014a3 <strcmp+0xb>
		p++, q++;
  80149d:	ff 45 08             	incl   0x8(%ebp)
  8014a0:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8014a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a6:	8a 00                	mov    (%eax),%al
  8014a8:	84 c0                	test   %al,%al
  8014aa:	74 0e                	je     8014ba <strcmp+0x22>
  8014ac:	8b 45 08             	mov    0x8(%ebp),%eax
  8014af:	8a 10                	mov    (%eax),%dl
  8014b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b4:	8a 00                	mov    (%eax),%al
  8014b6:	38 c2                	cmp    %al,%dl
  8014b8:	74 e3                	je     80149d <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8014ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bd:	8a 00                	mov    (%eax),%al
  8014bf:	0f b6 d0             	movzbl %al,%edx
  8014c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c5:	8a 00                	mov    (%eax),%al
  8014c7:	0f b6 c0             	movzbl %al,%eax
  8014ca:	29 c2                	sub    %eax,%edx
  8014cc:	89 d0                	mov    %edx,%eax
}
  8014ce:	5d                   	pop    %ebp
  8014cf:	c3                   	ret    

008014d0 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8014d0:	55                   	push   %ebp
  8014d1:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8014d3:	eb 09                	jmp    8014de <strncmp+0xe>
		n--, p++, q++;
  8014d5:	ff 4d 10             	decl   0x10(%ebp)
  8014d8:	ff 45 08             	incl   0x8(%ebp)
  8014db:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014de:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014e2:	74 17                	je     8014fb <strncmp+0x2b>
  8014e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e7:	8a 00                	mov    (%eax),%al
  8014e9:	84 c0                	test   %al,%al
  8014eb:	74 0e                	je     8014fb <strncmp+0x2b>
  8014ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f0:	8a 10                	mov    (%eax),%dl
  8014f2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f5:	8a 00                	mov    (%eax),%al
  8014f7:	38 c2                	cmp    %al,%dl
  8014f9:	74 da                	je     8014d5 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014fb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014ff:	75 07                	jne    801508 <strncmp+0x38>
		return 0;
  801501:	b8 00 00 00 00       	mov    $0x0,%eax
  801506:	eb 14                	jmp    80151c <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801508:	8b 45 08             	mov    0x8(%ebp),%eax
  80150b:	8a 00                	mov    (%eax),%al
  80150d:	0f b6 d0             	movzbl %al,%edx
  801510:	8b 45 0c             	mov    0xc(%ebp),%eax
  801513:	8a 00                	mov    (%eax),%al
  801515:	0f b6 c0             	movzbl %al,%eax
  801518:	29 c2                	sub    %eax,%edx
  80151a:	89 d0                	mov    %edx,%eax
}
  80151c:	5d                   	pop    %ebp
  80151d:	c3                   	ret    

0080151e <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80151e:	55                   	push   %ebp
  80151f:	89 e5                	mov    %esp,%ebp
  801521:	83 ec 04             	sub    $0x4,%esp
  801524:	8b 45 0c             	mov    0xc(%ebp),%eax
  801527:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80152a:	eb 12                	jmp    80153e <strchr+0x20>
		if (*s == c)
  80152c:	8b 45 08             	mov    0x8(%ebp),%eax
  80152f:	8a 00                	mov    (%eax),%al
  801531:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801534:	75 05                	jne    80153b <strchr+0x1d>
			return (char *) s;
  801536:	8b 45 08             	mov    0x8(%ebp),%eax
  801539:	eb 11                	jmp    80154c <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80153b:	ff 45 08             	incl   0x8(%ebp)
  80153e:	8b 45 08             	mov    0x8(%ebp),%eax
  801541:	8a 00                	mov    (%eax),%al
  801543:	84 c0                	test   %al,%al
  801545:	75 e5                	jne    80152c <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801547:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80154c:	c9                   	leave  
  80154d:	c3                   	ret    

0080154e <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80154e:	55                   	push   %ebp
  80154f:	89 e5                	mov    %esp,%ebp
  801551:	83 ec 04             	sub    $0x4,%esp
  801554:	8b 45 0c             	mov    0xc(%ebp),%eax
  801557:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80155a:	eb 0d                	jmp    801569 <strfind+0x1b>
		if (*s == c)
  80155c:	8b 45 08             	mov    0x8(%ebp),%eax
  80155f:	8a 00                	mov    (%eax),%al
  801561:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801564:	74 0e                	je     801574 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801566:	ff 45 08             	incl   0x8(%ebp)
  801569:	8b 45 08             	mov    0x8(%ebp),%eax
  80156c:	8a 00                	mov    (%eax),%al
  80156e:	84 c0                	test   %al,%al
  801570:	75 ea                	jne    80155c <strfind+0xe>
  801572:	eb 01                	jmp    801575 <strfind+0x27>
		if (*s == c)
			break;
  801574:	90                   	nop
	return (char *) s;
  801575:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801578:	c9                   	leave  
  801579:	c3                   	ret    

0080157a <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80157a:	55                   	push   %ebp
  80157b:	89 e5                	mov    %esp,%ebp
  80157d:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801580:	8b 45 08             	mov    0x8(%ebp),%eax
  801583:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801586:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80158a:	76 63                	jbe    8015ef <memset+0x75>
		uint64 data_block = c;
  80158c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80158f:	99                   	cltd   
  801590:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801593:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801596:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801599:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80159c:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8015a0:	c1 e0 08             	shl    $0x8,%eax
  8015a3:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015a6:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8015a9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015ac:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015af:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8015b3:	c1 e0 10             	shl    $0x10,%eax
  8015b6:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015b9:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8015bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015bf:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015c2:	89 c2                	mov    %eax,%edx
  8015c4:	b8 00 00 00 00       	mov    $0x0,%eax
  8015c9:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015cc:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8015cf:	eb 18                	jmp    8015e9 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8015d1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015d4:	8d 41 08             	lea    0x8(%ecx),%eax
  8015d7:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015da:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015dd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015e0:	89 01                	mov    %eax,(%ecx)
  8015e2:	89 51 04             	mov    %edx,0x4(%ecx)
  8015e5:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8015e9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015ed:	77 e2                	ja     8015d1 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015ef:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015f3:	74 23                	je     801618 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015f5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015f8:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015fb:	eb 0e                	jmp    80160b <memset+0x91>
			*p8++ = (uint8)c;
  8015fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801600:	8d 50 01             	lea    0x1(%eax),%edx
  801603:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801606:	8b 55 0c             	mov    0xc(%ebp),%edx
  801609:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80160b:	8b 45 10             	mov    0x10(%ebp),%eax
  80160e:	8d 50 ff             	lea    -0x1(%eax),%edx
  801611:	89 55 10             	mov    %edx,0x10(%ebp)
  801614:	85 c0                	test   %eax,%eax
  801616:	75 e5                	jne    8015fd <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801618:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80161b:	c9                   	leave  
  80161c:	c3                   	ret    

0080161d <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80161d:	55                   	push   %ebp
  80161e:	89 e5                	mov    %esp,%ebp
  801620:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801623:	8b 45 0c             	mov    0xc(%ebp),%eax
  801626:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801629:	8b 45 08             	mov    0x8(%ebp),%eax
  80162c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80162f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801633:	76 24                	jbe    801659 <memcpy+0x3c>
		while(n >= 8){
  801635:	eb 1c                	jmp    801653 <memcpy+0x36>
			*d64 = *s64;
  801637:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80163a:	8b 50 04             	mov    0x4(%eax),%edx
  80163d:	8b 00                	mov    (%eax),%eax
  80163f:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801642:	89 01                	mov    %eax,(%ecx)
  801644:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801647:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80164b:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80164f:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801653:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801657:	77 de                	ja     801637 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801659:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80165d:	74 31                	je     801690 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80165f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801662:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801665:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801668:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80166b:	eb 16                	jmp    801683 <memcpy+0x66>
			*d8++ = *s8++;
  80166d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801670:	8d 50 01             	lea    0x1(%eax),%edx
  801673:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801676:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801679:	8d 4a 01             	lea    0x1(%edx),%ecx
  80167c:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80167f:	8a 12                	mov    (%edx),%dl
  801681:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801683:	8b 45 10             	mov    0x10(%ebp),%eax
  801686:	8d 50 ff             	lea    -0x1(%eax),%edx
  801689:	89 55 10             	mov    %edx,0x10(%ebp)
  80168c:	85 c0                	test   %eax,%eax
  80168e:	75 dd                	jne    80166d <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801690:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801693:	c9                   	leave  
  801694:	c3                   	ret    

00801695 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801695:	55                   	push   %ebp
  801696:	89 e5                	mov    %esp,%ebp
  801698:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80169b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80169e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8016a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8016a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016aa:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016ad:	73 50                	jae    8016ff <memmove+0x6a>
  8016af:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b5:	01 d0                	add    %edx,%eax
  8016b7:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016ba:	76 43                	jbe    8016ff <memmove+0x6a>
		s += n;
  8016bc:	8b 45 10             	mov    0x10(%ebp),%eax
  8016bf:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8016c2:	8b 45 10             	mov    0x10(%ebp),%eax
  8016c5:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016c8:	eb 10                	jmp    8016da <memmove+0x45>
			*--d = *--s;
  8016ca:	ff 4d f8             	decl   -0x8(%ebp)
  8016cd:	ff 4d fc             	decl   -0x4(%ebp)
  8016d0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016d3:	8a 10                	mov    (%eax),%dl
  8016d5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016d8:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016da:	8b 45 10             	mov    0x10(%ebp),%eax
  8016dd:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016e0:	89 55 10             	mov    %edx,0x10(%ebp)
  8016e3:	85 c0                	test   %eax,%eax
  8016e5:	75 e3                	jne    8016ca <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8016e7:	eb 23                	jmp    80170c <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8016e9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016ec:	8d 50 01             	lea    0x1(%eax),%edx
  8016ef:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016f2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016f5:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016f8:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016fb:	8a 12                	mov    (%edx),%dl
  8016fd:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016ff:	8b 45 10             	mov    0x10(%ebp),%eax
  801702:	8d 50 ff             	lea    -0x1(%eax),%edx
  801705:	89 55 10             	mov    %edx,0x10(%ebp)
  801708:	85 c0                	test   %eax,%eax
  80170a:	75 dd                	jne    8016e9 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80170c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80170f:	c9                   	leave  
  801710:	c3                   	ret    

00801711 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801711:	55                   	push   %ebp
  801712:	89 e5                	mov    %esp,%ebp
  801714:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801717:	8b 45 08             	mov    0x8(%ebp),%eax
  80171a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80171d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801720:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801723:	eb 2a                	jmp    80174f <memcmp+0x3e>
		if (*s1 != *s2)
  801725:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801728:	8a 10                	mov    (%eax),%dl
  80172a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80172d:	8a 00                	mov    (%eax),%al
  80172f:	38 c2                	cmp    %al,%dl
  801731:	74 16                	je     801749 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801733:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801736:	8a 00                	mov    (%eax),%al
  801738:	0f b6 d0             	movzbl %al,%edx
  80173b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80173e:	8a 00                	mov    (%eax),%al
  801740:	0f b6 c0             	movzbl %al,%eax
  801743:	29 c2                	sub    %eax,%edx
  801745:	89 d0                	mov    %edx,%eax
  801747:	eb 18                	jmp    801761 <memcmp+0x50>
		s1++, s2++;
  801749:	ff 45 fc             	incl   -0x4(%ebp)
  80174c:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80174f:	8b 45 10             	mov    0x10(%ebp),%eax
  801752:	8d 50 ff             	lea    -0x1(%eax),%edx
  801755:	89 55 10             	mov    %edx,0x10(%ebp)
  801758:	85 c0                	test   %eax,%eax
  80175a:	75 c9                	jne    801725 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80175c:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801761:	c9                   	leave  
  801762:	c3                   	ret    

00801763 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801763:	55                   	push   %ebp
  801764:	89 e5                	mov    %esp,%ebp
  801766:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801769:	8b 55 08             	mov    0x8(%ebp),%edx
  80176c:	8b 45 10             	mov    0x10(%ebp),%eax
  80176f:	01 d0                	add    %edx,%eax
  801771:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801774:	eb 15                	jmp    80178b <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801776:	8b 45 08             	mov    0x8(%ebp),%eax
  801779:	8a 00                	mov    (%eax),%al
  80177b:	0f b6 d0             	movzbl %al,%edx
  80177e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801781:	0f b6 c0             	movzbl %al,%eax
  801784:	39 c2                	cmp    %eax,%edx
  801786:	74 0d                	je     801795 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801788:	ff 45 08             	incl   0x8(%ebp)
  80178b:	8b 45 08             	mov    0x8(%ebp),%eax
  80178e:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801791:	72 e3                	jb     801776 <memfind+0x13>
  801793:	eb 01                	jmp    801796 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801795:	90                   	nop
	return (void *) s;
  801796:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801799:	c9                   	leave  
  80179a:	c3                   	ret    

0080179b <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80179b:	55                   	push   %ebp
  80179c:	89 e5                	mov    %esp,%ebp
  80179e:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8017a1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8017a8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017af:	eb 03                	jmp    8017b4 <strtol+0x19>
		s++;
  8017b1:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b7:	8a 00                	mov    (%eax),%al
  8017b9:	3c 20                	cmp    $0x20,%al
  8017bb:	74 f4                	je     8017b1 <strtol+0x16>
  8017bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c0:	8a 00                	mov    (%eax),%al
  8017c2:	3c 09                	cmp    $0x9,%al
  8017c4:	74 eb                	je     8017b1 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8017c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c9:	8a 00                	mov    (%eax),%al
  8017cb:	3c 2b                	cmp    $0x2b,%al
  8017cd:	75 05                	jne    8017d4 <strtol+0x39>
		s++;
  8017cf:	ff 45 08             	incl   0x8(%ebp)
  8017d2:	eb 13                	jmp    8017e7 <strtol+0x4c>
	else if (*s == '-')
  8017d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d7:	8a 00                	mov    (%eax),%al
  8017d9:	3c 2d                	cmp    $0x2d,%al
  8017db:	75 0a                	jne    8017e7 <strtol+0x4c>
		s++, neg = 1;
  8017dd:	ff 45 08             	incl   0x8(%ebp)
  8017e0:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8017e7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017eb:	74 06                	je     8017f3 <strtol+0x58>
  8017ed:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017f1:	75 20                	jne    801813 <strtol+0x78>
  8017f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f6:	8a 00                	mov    (%eax),%al
  8017f8:	3c 30                	cmp    $0x30,%al
  8017fa:	75 17                	jne    801813 <strtol+0x78>
  8017fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ff:	40                   	inc    %eax
  801800:	8a 00                	mov    (%eax),%al
  801802:	3c 78                	cmp    $0x78,%al
  801804:	75 0d                	jne    801813 <strtol+0x78>
		s += 2, base = 16;
  801806:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80180a:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801811:	eb 28                	jmp    80183b <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801813:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801817:	75 15                	jne    80182e <strtol+0x93>
  801819:	8b 45 08             	mov    0x8(%ebp),%eax
  80181c:	8a 00                	mov    (%eax),%al
  80181e:	3c 30                	cmp    $0x30,%al
  801820:	75 0c                	jne    80182e <strtol+0x93>
		s++, base = 8;
  801822:	ff 45 08             	incl   0x8(%ebp)
  801825:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80182c:	eb 0d                	jmp    80183b <strtol+0xa0>
	else if (base == 0)
  80182e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801832:	75 07                	jne    80183b <strtol+0xa0>
		base = 10;
  801834:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80183b:	8b 45 08             	mov    0x8(%ebp),%eax
  80183e:	8a 00                	mov    (%eax),%al
  801840:	3c 2f                	cmp    $0x2f,%al
  801842:	7e 19                	jle    80185d <strtol+0xc2>
  801844:	8b 45 08             	mov    0x8(%ebp),%eax
  801847:	8a 00                	mov    (%eax),%al
  801849:	3c 39                	cmp    $0x39,%al
  80184b:	7f 10                	jg     80185d <strtol+0xc2>
			dig = *s - '0';
  80184d:	8b 45 08             	mov    0x8(%ebp),%eax
  801850:	8a 00                	mov    (%eax),%al
  801852:	0f be c0             	movsbl %al,%eax
  801855:	83 e8 30             	sub    $0x30,%eax
  801858:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80185b:	eb 42                	jmp    80189f <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80185d:	8b 45 08             	mov    0x8(%ebp),%eax
  801860:	8a 00                	mov    (%eax),%al
  801862:	3c 60                	cmp    $0x60,%al
  801864:	7e 19                	jle    80187f <strtol+0xe4>
  801866:	8b 45 08             	mov    0x8(%ebp),%eax
  801869:	8a 00                	mov    (%eax),%al
  80186b:	3c 7a                	cmp    $0x7a,%al
  80186d:	7f 10                	jg     80187f <strtol+0xe4>
			dig = *s - 'a' + 10;
  80186f:	8b 45 08             	mov    0x8(%ebp),%eax
  801872:	8a 00                	mov    (%eax),%al
  801874:	0f be c0             	movsbl %al,%eax
  801877:	83 e8 57             	sub    $0x57,%eax
  80187a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80187d:	eb 20                	jmp    80189f <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80187f:	8b 45 08             	mov    0x8(%ebp),%eax
  801882:	8a 00                	mov    (%eax),%al
  801884:	3c 40                	cmp    $0x40,%al
  801886:	7e 39                	jle    8018c1 <strtol+0x126>
  801888:	8b 45 08             	mov    0x8(%ebp),%eax
  80188b:	8a 00                	mov    (%eax),%al
  80188d:	3c 5a                	cmp    $0x5a,%al
  80188f:	7f 30                	jg     8018c1 <strtol+0x126>
			dig = *s - 'A' + 10;
  801891:	8b 45 08             	mov    0x8(%ebp),%eax
  801894:	8a 00                	mov    (%eax),%al
  801896:	0f be c0             	movsbl %al,%eax
  801899:	83 e8 37             	sub    $0x37,%eax
  80189c:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80189f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018a2:	3b 45 10             	cmp    0x10(%ebp),%eax
  8018a5:	7d 19                	jge    8018c0 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8018a7:	ff 45 08             	incl   0x8(%ebp)
  8018aa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ad:	0f af 45 10          	imul   0x10(%ebp),%eax
  8018b1:	89 c2                	mov    %eax,%edx
  8018b3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018b6:	01 d0                	add    %edx,%eax
  8018b8:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8018bb:	e9 7b ff ff ff       	jmp    80183b <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8018c0:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8018c1:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8018c5:	74 08                	je     8018cf <strtol+0x134>
		*endptr = (char *) s;
  8018c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018ca:	8b 55 08             	mov    0x8(%ebp),%edx
  8018cd:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8018cf:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8018d3:	74 07                	je     8018dc <strtol+0x141>
  8018d5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018d8:	f7 d8                	neg    %eax
  8018da:	eb 03                	jmp    8018df <strtol+0x144>
  8018dc:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018df:	c9                   	leave  
  8018e0:	c3                   	ret    

008018e1 <ltostr>:

void
ltostr(long value, char *str)
{
  8018e1:	55                   	push   %ebp
  8018e2:	89 e5                	mov    %esp,%ebp
  8018e4:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8018e7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018ee:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018f5:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018f9:	79 13                	jns    80190e <ltostr+0x2d>
	{
		neg = 1;
  8018fb:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801902:	8b 45 0c             	mov    0xc(%ebp),%eax
  801905:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801908:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80190b:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80190e:	8b 45 08             	mov    0x8(%ebp),%eax
  801911:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801916:	99                   	cltd   
  801917:	f7 f9                	idiv   %ecx
  801919:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80191c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80191f:	8d 50 01             	lea    0x1(%eax),%edx
  801922:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801925:	89 c2                	mov    %eax,%edx
  801927:	8b 45 0c             	mov    0xc(%ebp),%eax
  80192a:	01 d0                	add    %edx,%eax
  80192c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80192f:	83 c2 30             	add    $0x30,%edx
  801932:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801934:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801937:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80193c:	f7 e9                	imul   %ecx
  80193e:	c1 fa 02             	sar    $0x2,%edx
  801941:	89 c8                	mov    %ecx,%eax
  801943:	c1 f8 1f             	sar    $0x1f,%eax
  801946:	29 c2                	sub    %eax,%edx
  801948:	89 d0                	mov    %edx,%eax
  80194a:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80194d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801951:	75 bb                	jne    80190e <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801953:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80195a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80195d:	48                   	dec    %eax
  80195e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801961:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801965:	74 3d                	je     8019a4 <ltostr+0xc3>
		start = 1 ;
  801967:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80196e:	eb 34                	jmp    8019a4 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801970:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801973:	8b 45 0c             	mov    0xc(%ebp),%eax
  801976:	01 d0                	add    %edx,%eax
  801978:	8a 00                	mov    (%eax),%al
  80197a:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80197d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801980:	8b 45 0c             	mov    0xc(%ebp),%eax
  801983:	01 c2                	add    %eax,%edx
  801985:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801988:	8b 45 0c             	mov    0xc(%ebp),%eax
  80198b:	01 c8                	add    %ecx,%eax
  80198d:	8a 00                	mov    (%eax),%al
  80198f:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801991:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801994:	8b 45 0c             	mov    0xc(%ebp),%eax
  801997:	01 c2                	add    %eax,%edx
  801999:	8a 45 eb             	mov    -0x15(%ebp),%al
  80199c:	88 02                	mov    %al,(%edx)
		start++ ;
  80199e:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8019a1:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8019a4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019a7:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8019aa:	7c c4                	jl     801970 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8019ac:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8019af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b2:	01 d0                	add    %edx,%eax
  8019b4:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8019b7:	90                   	nop
  8019b8:	c9                   	leave  
  8019b9:	c3                   	ret    

008019ba <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8019ba:	55                   	push   %ebp
  8019bb:	89 e5                	mov    %esp,%ebp
  8019bd:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8019c0:	ff 75 08             	pushl  0x8(%ebp)
  8019c3:	e8 c4 f9 ff ff       	call   80138c <strlen>
  8019c8:	83 c4 04             	add    $0x4,%esp
  8019cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8019ce:	ff 75 0c             	pushl  0xc(%ebp)
  8019d1:	e8 b6 f9 ff ff       	call   80138c <strlen>
  8019d6:	83 c4 04             	add    $0x4,%esp
  8019d9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019dc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019e3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019ea:	eb 17                	jmp    801a03 <strcconcat+0x49>
		final[s] = str1[s] ;
  8019ec:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ef:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f2:	01 c2                	add    %eax,%edx
  8019f4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8019fa:	01 c8                	add    %ecx,%eax
  8019fc:	8a 00                	mov    (%eax),%al
  8019fe:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801a00:	ff 45 fc             	incl   -0x4(%ebp)
  801a03:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a06:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801a09:	7c e1                	jl     8019ec <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801a0b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801a12:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801a19:	eb 1f                	jmp    801a3a <strcconcat+0x80>
		final[s++] = str2[i] ;
  801a1b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a1e:	8d 50 01             	lea    0x1(%eax),%edx
  801a21:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801a24:	89 c2                	mov    %eax,%edx
  801a26:	8b 45 10             	mov    0x10(%ebp),%eax
  801a29:	01 c2                	add    %eax,%edx
  801a2b:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a2e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a31:	01 c8                	add    %ecx,%eax
  801a33:	8a 00                	mov    (%eax),%al
  801a35:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a37:	ff 45 f8             	incl   -0x8(%ebp)
  801a3a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a3d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a40:	7c d9                	jl     801a1b <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a42:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a45:	8b 45 10             	mov    0x10(%ebp),%eax
  801a48:	01 d0                	add    %edx,%eax
  801a4a:	c6 00 00             	movb   $0x0,(%eax)
}
  801a4d:	90                   	nop
  801a4e:	c9                   	leave  
  801a4f:	c3                   	ret    

00801a50 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a50:	55                   	push   %ebp
  801a51:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a53:	8b 45 14             	mov    0x14(%ebp),%eax
  801a56:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a5c:	8b 45 14             	mov    0x14(%ebp),%eax
  801a5f:	8b 00                	mov    (%eax),%eax
  801a61:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a68:	8b 45 10             	mov    0x10(%ebp),%eax
  801a6b:	01 d0                	add    %edx,%eax
  801a6d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a73:	eb 0c                	jmp    801a81 <strsplit+0x31>
			*string++ = 0;
  801a75:	8b 45 08             	mov    0x8(%ebp),%eax
  801a78:	8d 50 01             	lea    0x1(%eax),%edx
  801a7b:	89 55 08             	mov    %edx,0x8(%ebp)
  801a7e:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a81:	8b 45 08             	mov    0x8(%ebp),%eax
  801a84:	8a 00                	mov    (%eax),%al
  801a86:	84 c0                	test   %al,%al
  801a88:	74 18                	je     801aa2 <strsplit+0x52>
  801a8a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8d:	8a 00                	mov    (%eax),%al
  801a8f:	0f be c0             	movsbl %al,%eax
  801a92:	50                   	push   %eax
  801a93:	ff 75 0c             	pushl  0xc(%ebp)
  801a96:	e8 83 fa ff ff       	call   80151e <strchr>
  801a9b:	83 c4 08             	add    $0x8,%esp
  801a9e:	85 c0                	test   %eax,%eax
  801aa0:	75 d3                	jne    801a75 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801aa2:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa5:	8a 00                	mov    (%eax),%al
  801aa7:	84 c0                	test   %al,%al
  801aa9:	74 5a                	je     801b05 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801aab:	8b 45 14             	mov    0x14(%ebp),%eax
  801aae:	8b 00                	mov    (%eax),%eax
  801ab0:	83 f8 0f             	cmp    $0xf,%eax
  801ab3:	75 07                	jne    801abc <strsplit+0x6c>
		{
			return 0;
  801ab5:	b8 00 00 00 00       	mov    $0x0,%eax
  801aba:	eb 66                	jmp    801b22 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801abc:	8b 45 14             	mov    0x14(%ebp),%eax
  801abf:	8b 00                	mov    (%eax),%eax
  801ac1:	8d 48 01             	lea    0x1(%eax),%ecx
  801ac4:	8b 55 14             	mov    0x14(%ebp),%edx
  801ac7:	89 0a                	mov    %ecx,(%edx)
  801ac9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ad0:	8b 45 10             	mov    0x10(%ebp),%eax
  801ad3:	01 c2                	add    %eax,%edx
  801ad5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad8:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ada:	eb 03                	jmp    801adf <strsplit+0x8f>
			string++;
  801adc:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801adf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae2:	8a 00                	mov    (%eax),%al
  801ae4:	84 c0                	test   %al,%al
  801ae6:	74 8b                	je     801a73 <strsplit+0x23>
  801ae8:	8b 45 08             	mov    0x8(%ebp),%eax
  801aeb:	8a 00                	mov    (%eax),%al
  801aed:	0f be c0             	movsbl %al,%eax
  801af0:	50                   	push   %eax
  801af1:	ff 75 0c             	pushl  0xc(%ebp)
  801af4:	e8 25 fa ff ff       	call   80151e <strchr>
  801af9:	83 c4 08             	add    $0x8,%esp
  801afc:	85 c0                	test   %eax,%eax
  801afe:	74 dc                	je     801adc <strsplit+0x8c>
			string++;
	}
  801b00:	e9 6e ff ff ff       	jmp    801a73 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801b05:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801b06:	8b 45 14             	mov    0x14(%ebp),%eax
  801b09:	8b 00                	mov    (%eax),%eax
  801b0b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b12:	8b 45 10             	mov    0x10(%ebp),%eax
  801b15:	01 d0                	add    %edx,%eax
  801b17:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801b1d:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801b22:	c9                   	leave  
  801b23:	c3                   	ret    

00801b24 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801b24:	55                   	push   %ebp
  801b25:	89 e5                	mov    %esp,%ebp
  801b27:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801b2a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b2d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801b30:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b37:	eb 4a                	jmp    801b83 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b39:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b3c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3f:	01 c2                	add    %eax,%edx
  801b41:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b44:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b47:	01 c8                	add    %ecx,%eax
  801b49:	8a 00                	mov    (%eax),%al
  801b4b:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b4d:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b50:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b53:	01 d0                	add    %edx,%eax
  801b55:	8a 00                	mov    (%eax),%al
  801b57:	3c 40                	cmp    $0x40,%al
  801b59:	7e 25                	jle    801b80 <str2lower+0x5c>
  801b5b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b5e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b61:	01 d0                	add    %edx,%eax
  801b63:	8a 00                	mov    (%eax),%al
  801b65:	3c 5a                	cmp    $0x5a,%al
  801b67:	7f 17                	jg     801b80 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b69:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b6c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6f:	01 d0                	add    %edx,%eax
  801b71:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b74:	8b 55 08             	mov    0x8(%ebp),%edx
  801b77:	01 ca                	add    %ecx,%edx
  801b79:	8a 12                	mov    (%edx),%dl
  801b7b:	83 c2 20             	add    $0x20,%edx
  801b7e:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b80:	ff 45 fc             	incl   -0x4(%ebp)
  801b83:	ff 75 0c             	pushl  0xc(%ebp)
  801b86:	e8 01 f8 ff ff       	call   80138c <strlen>
  801b8b:	83 c4 04             	add    $0x4,%esp
  801b8e:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b91:	7f a6                	jg     801b39 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b93:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b96:	c9                   	leave  
  801b97:	c3                   	ret    

00801b98 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b98:	55                   	push   %ebp
  801b99:	89 e5                	mov    %esp,%ebp
  801b9b:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801b9e:	a1 10 40 80 00       	mov    0x804010,%eax
  801ba3:	85 c0                	test   %eax,%eax
  801ba5:	74 2d                	je     801bd4 <uheap_init+0x3c>
	{
		buddy_init();
  801ba7:	e8 38 0d 00 00       	call   8028e4 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801bac:	e8 e2 0b 00 00       	call   802793 <sys_get_uheap_strategy>
  801bb1:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801bb6:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801bbd:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801bc0:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801bc7:	00 00 80 
		__firstTimeFlag = 0;
  801bca:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801bd1:	00 00 00 
	}
}
  801bd4:	90                   	nop
  801bd5:	c9                   	leave  
  801bd6:	c3                   	ret    

00801bd7 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801bd7:	55                   	push   %ebp
  801bd8:	89 e5                	mov    %esp,%ebp
  801bda:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801bdd:	8b 45 08             	mov    0x8(%ebp),%eax
  801be0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801be3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801be6:	05 00 00 00 80       	add    $0x80000000,%eax
  801beb:	c1 e8 0c             	shr    $0xc,%eax
  801bee:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801bf1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801bf4:	c9                   	leave  
  801bf5:	c3                   	ret    

00801bf6 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801bf6:	55                   	push   %ebp
  801bf7:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801bf9:	8b 45 08             	mov    0x8(%ebp),%eax
  801bfc:	05 00 00 08 00       	add    $0x80000,%eax
  801c01:	c1 e0 0c             	shl    $0xc,%eax
}
  801c04:	5d                   	pop    %ebp
  801c05:	c3                   	ret    

00801c06 <uremgap>:

void uremgap(uint32 curgap)
{
  801c06:	55                   	push   %ebp
  801c07:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801c09:	8b 45 08             	mov    0x8(%ebp),%eax
  801c0c:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801c13:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c18:	74 1d                	je     801c37 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801c1a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c1d:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801c24:	8b 55 08             	mov    0x8(%ebp),%edx
  801c27:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801c2e:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801c35:	eb 0f                	jmp    801c46 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801c37:	8b 45 08             	mov    0x8(%ebp),%eax
  801c3a:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c41:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801c46:	8b 45 08             	mov    0x8(%ebp),%eax
  801c49:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c50:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c55:	74 1d                	je     801c74 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801c57:	8b 45 08             	mov    0x8(%ebp),%eax
  801c5a:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c61:	8b 55 08             	mov    0x8(%ebp),%edx
  801c64:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801c6b:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801c72:	eb 0f                	jmp    801c83 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801c74:	8b 45 08             	mov    0x8(%ebp),%eax
  801c77:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801c7e:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801c83:	8b 45 08             	mov    0x8(%ebp),%eax
  801c86:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801c8d:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801c91:	8b 45 08             	mov    0x8(%ebp),%eax
  801c94:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801c9b:	00 00 00 a0 
}
  801c9f:	90                   	nop
  801ca0:	5d                   	pop    %ebp
  801ca1:	c3                   	ret    

00801ca2 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801ca2:	55                   	push   %ebp
  801ca3:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801ca5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ca8:	8b 55 08             	mov    0x8(%ebp),%edx
  801cab:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801cb2:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801cb9:	75 1a                	jne    801cd5 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801cbb:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801cc1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cc4:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801ccb:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cce:	a3 08 40 80 00       	mov    %eax,0x804008
  801cd3:	eb 21                	jmp    801cf6 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801cd5:	8b 45 08             	mov    0x8(%ebp),%eax
  801cd8:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801cdf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ce2:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801ce9:	8b 45 08             	mov    0x8(%ebp),%eax
  801cec:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cef:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801cf6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cf9:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801d00:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d05:	74 16                	je     801d1d <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801d07:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d0a:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801d11:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d14:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801d1b:	eb 08                	jmp    801d25 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801d1d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d20:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801d25:	90                   	nop
  801d26:	5d                   	pop    %ebp
  801d27:	c3                   	ret    

00801d28 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801d28:	55                   	push   %ebp
  801d29:	89 e5                	mov    %esp,%ebp
  801d2b:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801d2e:	83 ec 0c             	sub    $0xc,%esp
  801d31:	68 00 10 00 00       	push   $0x1000
  801d36:	e8 6a 00 00 00       	call   801da5 <malloc>
  801d3b:	83 c4 10             	add    $0x10,%esp
  801d3e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801d41:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d45:	75 07                	jne    801d4e <create_buddy_space+0x26>
  801d47:	b8 00 00 00 00       	mov    $0x0,%eax
  801d4c:	eb 22                	jmp    801d70 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801d4e:	83 ec 0c             	sub    $0xc,%esp
  801d51:	ff 75 f4             	pushl  -0xc(%ebp)
  801d54:	e8 7e fe ff ff       	call   801bd7 <ugetindex>
  801d59:	83 c4 10             	add    $0x10,%esp
  801d5c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801d5f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d62:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801d69:	01 00 00 00 
	return va;
  801d6d:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d70:	c9                   	leave  
  801d71:	c3                   	ret    

00801d72 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801d72:	55                   	push   %ebp
  801d73:	89 e5                	mov    %esp,%ebp
  801d75:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801d78:	ff 75 08             	pushl  0x8(%ebp)
  801d7b:	e8 57 fe ff ff       	call   801bd7 <ugetindex>
  801d80:	83 c4 04             	add    $0x4,%esp
  801d83:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801d86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d89:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801d90:	00 00 00 00 
	free(va);
  801d94:	83 ec 0c             	sub    $0xc,%esp
  801d97:	ff 75 08             	pushl  0x8(%ebp)
  801d9a:	e8 4c 02 00 00       	call   801feb <free>
  801d9f:	83 c4 10             	add    $0x10,%esp
}
  801da2:	90                   	nop
  801da3:	c9                   	leave  
  801da4:	c3                   	ret    

00801da5 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801da5:	55                   	push   %ebp
  801da6:	89 e5                	mov    %esp,%ebp
  801da8:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801dab:	e8 e8 fd ff ff       	call   801b98 <uheap_init>
	if (size == 0) return NULL ;
  801db0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801db4:	75 0a                	jne    801dc0 <malloc+0x1b>
  801db6:	b8 00 00 00 00       	mov    $0x0,%eax
  801dbb:	e9 29 02 00 00       	jmp    801fe9 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801dc0:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801dc7:	77 13                	ja     801ddc <malloc+0x37>
  801dc9:	83 ec 0c             	sub    $0xc,%esp
  801dcc:	ff 75 08             	pushl  0x8(%ebp)
  801dcf:	e8 ca 0b 00 00       	call   80299e <alloc_block>
  801dd4:	83 c4 10             	add    $0x10,%esp
  801dd7:	e9 0d 02 00 00       	jmp    801fe9 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801ddc:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801de3:	76 0a                	jbe    801def <malloc+0x4a>
  801de5:	b8 00 00 00 00       	mov    $0x0,%eax
  801dea:	e9 fa 01 00 00       	jmp    801fe9 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801def:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801df6:	8b 55 08             	mov    0x8(%ebp),%edx
  801df9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801dfc:	01 d0                	add    %edx,%eax
  801dfe:	48                   	dec    %eax
  801dff:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801e02:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e05:	ba 00 00 00 00       	mov    $0x0,%edx
  801e0a:	f7 75 ec             	divl   -0x14(%ebp)
  801e0d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e10:	29 d0                	sub    %edx,%eax
  801e12:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801e15:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e1c:	a1 08 40 80 00       	mov    0x804008,%eax
  801e21:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e24:	eb 4b                	jmp    801e71 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801e26:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e29:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e30:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e33:	75 08                	jne    801e3d <malloc+0x98>
			mx = cur;
  801e35:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e38:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801e3b:	eb 3d                	jmp    801e7a <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801e3d:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e44:	74 18                	je     801e5e <malloc+0xb9>
  801e46:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e49:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801e50:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e53:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e5a:	39 c2                	cmp    %eax,%edx
  801e5c:	73 06                	jae    801e64 <malloc+0xbf>
  801e5e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e61:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e64:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e67:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801e6e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e71:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801e78:	75 ac                	jne    801e26 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801e7a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e81:	0f 84 a3 00 00 00    	je     801f2a <malloc+0x185>
  801e87:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e8a:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e91:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e94:	0f 86 90 00 00 00    	jbe    801f2a <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801e9a:	83 ec 0c             	sub    $0xc,%esp
  801e9d:	ff 75 f0             	pushl  -0x10(%ebp)
  801ea0:	e8 51 fd ff ff       	call   801bf6 <ugetaddr>
  801ea5:	83 c4 10             	add    $0x10,%esp
  801ea8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801eab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eae:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801eb5:	2b 45 08             	sub    0x8(%ebp),%eax
  801eb8:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801ebb:	8b 45 08             	mov    0x8(%ebp),%eax
  801ebe:	c1 e8 0c             	shr    $0xc,%eax
  801ec1:	89 c2                	mov    %eax,%edx
  801ec3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ec6:	01 d0                	add    %edx,%eax
  801ec8:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801ecb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ece:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801ed5:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801ed8:	83 ec 0c             	sub    $0xc,%esp
  801edb:	ff 75 f0             	pushl  -0x10(%ebp)
  801ede:	e8 23 fd ff ff       	call   801c06 <uremgap>
  801ee3:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801ee6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee9:	8b 55 08             	mov    0x8(%ebp),%edx
  801eec:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801ef3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ef6:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ef9:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801f00:	83 ec 08             	sub    $0x8,%esp
  801f03:	ff 75 dc             	pushl  -0x24(%ebp)
  801f06:	ff 75 d8             	pushl  -0x28(%ebp)
  801f09:	e8 94 fd ff ff       	call   801ca2 <uaddgap>
  801f0e:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801f11:	83 ec 08             	sub    $0x8,%esp
  801f14:	ff 75 08             	pushl  0x8(%ebp)
  801f17:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f1a:	e8 a9 09 00 00       	call   8028c8 <sys_allocate_user_mem>
  801f1f:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f22:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f25:	e9 bf 00 00 00       	jmp    801fe9 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801f2a:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f31:	74 51                	je     801f84 <malloc+0x1df>
  801f33:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f36:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f3d:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f40:	75 42                	jne    801f84 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801f42:	83 ec 0c             	sub    $0xc,%esp
  801f45:	ff 75 f0             	pushl  -0x10(%ebp)
  801f48:	e8 a9 fc ff ff       	call   801bf6 <ugetaddr>
  801f4d:	83 c4 10             	add    $0x10,%esp
  801f50:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801f53:	83 ec 0c             	sub    $0xc,%esp
  801f56:	ff 75 f0             	pushl  -0x10(%ebp)
  801f59:	e8 a8 fc ff ff       	call   801c06 <uremgap>
  801f5e:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f61:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f64:	8b 55 08             	mov    0x8(%ebp),%edx
  801f67:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801f6e:	83 ec 08             	sub    $0x8,%esp
  801f71:	ff 75 08             	pushl  0x8(%ebp)
  801f74:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f77:	e8 4c 09 00 00       	call   8028c8 <sys_allocate_user_mem>
  801f7c:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f7f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f82:	eb 65                	jmp    801fe9 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801f84:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801f89:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f8e:	29 c2                	sub    %eax,%edx
  801f90:	89 d0                	mov    %edx,%eax
  801f92:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f95:	73 07                	jae    801f9e <malloc+0x1f9>
  801f97:	b8 00 00 00 00       	mov    $0x0,%eax
  801f9c:	eb 4b                	jmp    801fe9 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801f9e:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801fa3:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801fa6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801fa9:	83 ec 0c             	sub    $0xc,%esp
  801fac:	50                   	push   %eax
  801fad:	e8 25 fc ff ff       	call   801bd7 <ugetindex>
  801fb2:	83 c4 10             	add    $0x10,%esp
  801fb5:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801fb8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801fbb:	8b 55 08             	mov    0x8(%ebp),%edx
  801fbe:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  801fc5:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  801fcb:	8b 45 08             	mov    0x8(%ebp),%eax
  801fce:	01 d0                	add    %edx,%eax
  801fd0:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801fd5:	83 ec 08             	sub    $0x8,%esp
  801fd8:	ff 75 08             	pushl  0x8(%ebp)
  801fdb:	ff 75 d0             	pushl  -0x30(%ebp)
  801fde:	e8 e5 08 00 00       	call   8028c8 <sys_allocate_user_mem>
  801fe3:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fe6:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801fe9:	c9                   	leave  
  801fea:	c3                   	ret    

00801feb <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801feb:	55                   	push   %ebp
  801fec:	89 e5                	mov    %esp,%ebp
  801fee:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801ff1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff4:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801ff7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ffa:	85 c0                	test   %eax,%eax
  801ffc:	0f 89 fd 01 00 00    	jns    8021ff <free+0x214>
  802002:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802007:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  80200a:	0f 83 ef 01 00 00    	jae    8021ff <free+0x214>
  802010:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802014:	0f 84 e5 01 00 00    	je     8021ff <free+0x214>
	uint32 index = ugetindex((void*)va);
  80201a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80201d:	50                   	push   %eax
  80201e:	e8 b4 fb ff ff       	call   801bd7 <ugetindex>
  802023:	83 c4 04             	add    $0x4,%esp
  802026:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802029:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80202c:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  802033:	85 c0                	test   %eax,%eax
  802035:	74 13                	je     80204a <free+0x5f>
		free_block(virtual_address);
  802037:	83 ec 0c             	sub    $0xc,%esp
  80203a:	ff 75 08             	pushl  0x8(%ebp)
  80203d:	e8 12 0e 00 00       	call   802e54 <free_block>
  802042:	83 c4 10             	add    $0x10,%esp
		return;
  802045:	e9 b9 01 00 00       	jmp    802203 <free+0x218>
	}
	uint32 size = usz[index];
  80204a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80204d:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802054:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802057:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80205a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80205d:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802064:	a1 08 40 80 00       	mov    0x804008,%eax
  802069:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80206c:	eb 1b                	jmp    802089 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80206e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802071:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802074:	73 1e                	jae    802094 <free+0xa9>
  802076:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802079:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80207c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80207f:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802086:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802089:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802090:	75 dc                	jne    80206e <free+0x83>
  802092:	eb 01                	jmp    802095 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802094:	90                   	nop
	}
	uaddgap(insertidx, cur);
  802095:	83 ec 08             	sub    $0x8,%esp
  802098:	ff 75 e0             	pushl  -0x20(%ebp)
  80209b:	ff 75 f0             	pushl  -0x10(%ebp)
  80209e:	e8 ff fb ff ff       	call   801ca2 <uaddgap>
  8020a3:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8020a6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020a9:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8020b0:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8020b3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020b6:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  8020bd:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8020c0:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8020c7:	74 55                	je     80211e <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8020c9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020cc:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020d3:	c1 e8 0c             	shr    $0xc,%eax
  8020d6:	89 c2                	mov    %eax,%edx
  8020d8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020db:	01 d0                	add    %edx,%eax
  8020dd:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8020e0:	75 3c                	jne    80211e <free+0x133>
			usz[cur] += usz[nxt];
  8020e2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020e5:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8020ec:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020ef:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020f6:	01 c2                	add    %eax,%edx
  8020f8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020fb:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  802102:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802105:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  80210c:	00 00 00 00 
			uremgap(nxt);
  802110:	83 ec 0c             	sub    $0xc,%esp
  802113:	ff 75 dc             	pushl  -0x24(%ebp)
  802116:	e8 eb fa ff ff       	call   801c06 <uremgap>
  80211b:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  80211e:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  802125:	74 5b                	je     802182 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  802127:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80212a:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802131:	c1 e8 0c             	shr    $0xc,%eax
  802134:	89 c2                	mov    %eax,%edx
  802136:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802139:	01 d0                	add    %edx,%eax
  80213b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80213e:	75 42                	jne    802182 <free+0x197>
			usz[prv] += usz[cur];
  802140:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802143:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  80214a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80214d:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802154:	01 c2                	add    %eax,%edx
  802156:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802159:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  802160:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802163:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  80216a:	00 00 00 00 
			uremgap(cur);
  80216e:	83 ec 0c             	sub    $0xc,%esp
  802171:	ff 75 e0             	pushl  -0x20(%ebp)
  802174:	e8 8d fa ff ff       	call   801c06 <uremgap>
  802179:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80217c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80217f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802182:	83 ec 08             	sub    $0x8,%esp
  802185:	ff 75 e4             	pushl  -0x1c(%ebp)
  802188:	ff 75 ec             	pushl  -0x14(%ebp)
  80218b:	e8 1c 07 00 00       	call   8028ac <sys_free_user_mem>
  802190:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802193:	eb 5c                	jmp    8021f1 <free+0x206>
		uint32 tmp = ULastGap;
  802195:	a1 0c 40 80 00       	mov    0x80400c,%eax
  80219a:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80219d:	83 ec 0c             	sub    $0xc,%esp
  8021a0:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021a3:	e8 4e fa ff ff       	call   801bf6 <ugetaddr>
  8021a8:	83 c4 10             	add    $0x10,%esp
  8021ab:	89 c2                	mov    %eax,%edx
  8021ad:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021b0:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8021b7:	01 c2                	add    %eax,%edx
  8021b9:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8021be:	39 c2                	cmp    %eax,%edx
  8021c0:	75 40                	jne    802202 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8021c2:	83 ec 0c             	sub    $0xc,%esp
  8021c5:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021c8:	e8 29 fa ff ff       	call   801bf6 <ugetaddr>
  8021cd:	83 c4 10             	add    $0x10,%esp
  8021d0:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  8021d5:	83 ec 0c             	sub    $0xc,%esp
  8021d8:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021db:	e8 26 fa ff ff       	call   801c06 <uremgap>
  8021e0:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8021e3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021e6:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8021ed:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8021f1:	a1 0c 40 80 00       	mov    0x80400c,%eax
  8021f6:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8021fb:	75 98                	jne    802195 <free+0x1aa>
  8021fd:	eb 04                	jmp    802203 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8021ff:	90                   	nop
  802200:	eb 01                	jmp    802203 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802202:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  802203:	c9                   	leave  
  802204:	c3                   	ret    

00802205 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  802205:	55                   	push   %ebp
  802206:	89 e5                	mov    %esp,%ebp
  802208:	83 ec 38             	sub    $0x38,%esp
  80220b:	8b 45 10             	mov    0x10(%ebp),%eax
  80220e:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802211:	e8 82 f9 ff ff       	call   801b98 <uheap_init>
	if (size == 0) return NULL ;
  802216:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80221a:	75 0a                	jne    802226 <smalloc+0x21>
  80221c:	b8 00 00 00 00       	mov    $0x0,%eax
  802221:	e9 87 00 00 00       	jmp    8022ad <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  802226:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80222d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802230:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802233:	01 d0                	add    %edx,%eax
  802235:	48                   	dec    %eax
  802236:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802239:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80223c:	ba 00 00 00 00       	mov    $0x0,%edx
  802241:	f7 75 f4             	divl   -0xc(%ebp)
  802244:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802247:	29 d0                	sub    %edx,%eax
  802249:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80224c:	83 ec 0c             	sub    $0xc,%esp
  80224f:	ff 75 ec             	pushl  -0x14(%ebp)
  802252:	e8 4e fb ff ff       	call   801da5 <malloc>
  802257:	83 c4 10             	add    $0x10,%esp
  80225a:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80225d:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802261:	75 07                	jne    80226a <smalloc+0x65>
  802263:	b8 00 00 00 00       	mov    $0x0,%eax
  802268:	eb 43                	jmp    8022ad <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  80226a:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80226e:	ff 75 e8             	pushl  -0x18(%ebp)
  802271:	50                   	push   %eax
  802272:	ff 75 0c             	pushl  0xc(%ebp)
  802275:	ff 75 08             	pushl  0x8(%ebp)
  802278:	e8 eb 02 00 00       	call   802568 <sys_create_shared_object>
  80227d:	83 c4 10             	add    $0x10,%esp
  802280:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  802283:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  802287:	74 0c                	je     802295 <smalloc+0x90>
  802289:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  80228d:	74 06                	je     802295 <smalloc+0x90>
  80228f:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  802293:	75 15                	jne    8022aa <smalloc+0xa5>
		free(va);
  802295:	83 ec 0c             	sub    $0xc,%esp
  802298:	ff 75 e8             	pushl  -0x18(%ebp)
  80229b:	e8 4b fd ff ff       	call   801feb <free>
  8022a0:	83 c4 10             	add    $0x10,%esp
		return NULL;
  8022a3:	b8 00 00 00 00       	mov    $0x0,%eax
  8022a8:	eb 03                	jmp    8022ad <smalloc+0xa8>
	}
	return va;
  8022aa:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8022ad:	c9                   	leave  
  8022ae:	c3                   	ret    

008022af <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8022af:	55                   	push   %ebp
  8022b0:	89 e5                	mov    %esp,%ebp
  8022b2:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022b5:	e8 de f8 ff ff       	call   801b98 <uheap_init>
	//==============================================================
	int size = 0;
  8022ba:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8022c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8022c4:	83 ec 04             	sub    $0x4,%esp
  8022c7:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8022ca:	52                   	push   %edx
  8022cb:	ff 75 0c             	pushl  0xc(%ebp)
  8022ce:	50                   	push   %eax
  8022cf:	e8 be 02 00 00       	call   802592 <sys_get_share_info>
  8022d4:	83 c4 10             	add    $0x10,%esp
  8022d7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8022da:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8022de:	75 07                	jne    8022e7 <sget+0x38>
  8022e0:	b8 00 00 00 00       	mov    $0x0,%eax
  8022e5:	eb 6b                	jmp    802352 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  8022e7:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8022ee:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022f1:	89 c2                	mov    %eax,%edx
  8022f3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022f6:	01 d0                	add    %edx,%eax
  8022f8:	48                   	dec    %eax
  8022f9:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8022fc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022ff:	ba 00 00 00 00       	mov    $0x0,%edx
  802304:	f7 75 f0             	divl   -0x10(%ebp)
  802307:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80230a:	29 d0                	sub    %edx,%eax
  80230c:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  80230f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802312:	83 ec 0c             	sub    $0xc,%esp
  802315:	50                   	push   %eax
  802316:	e8 8a fa ff ff       	call   801da5 <malloc>
  80231b:	83 c4 10             	add    $0x10,%esp
  80231e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802321:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802325:	75 07                	jne    80232e <sget+0x7f>
  802327:	b8 00 00 00 00       	mov    $0x0,%eax
  80232c:	eb 24                	jmp    802352 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  80232e:	83 ec 08             	sub    $0x8,%esp
  802331:	ff 75 e8             	pushl  -0x18(%ebp)
  802334:	ff 75 f4             	pushl  -0xc(%ebp)
  802337:	e8 74 02 00 00       	call   8025b0 <sys_get_shared_object>
  80233c:	83 c4 10             	add    $0x10,%esp
  80233f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  802342:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802346:	75 05                	jne    80234d <sget+0x9e>
  802348:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80234b:	eb 05                	jmp    802352 <sget+0xa3>
	else return NULL;
  80234d:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802352:	c9                   	leave  
  802353:	c3                   	ret    

00802354 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802354:	55                   	push   %ebp
  802355:	89 e5                	mov    %esp,%ebp
  802357:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80235a:	83 ec 04             	sub    $0x4,%esp
  80235d:	68 c8 3b 80 00       	push   $0x803bc8
  802362:	68 0b 01 00 00       	push   $0x10b
  802367:	68 ec 3b 80 00       	push   $0x803bec
  80236c:	e8 74 e6 ff ff       	call   8009e5 <_panic>

00802371 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802371:	55                   	push   %ebp
  802372:	89 e5                	mov    %esp,%ebp
  802374:	57                   	push   %edi
  802375:	56                   	push   %esi
  802376:	53                   	push   %ebx
  802377:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80237a:	8b 45 08             	mov    0x8(%ebp),%eax
  80237d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802380:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802383:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802386:	8b 7d 18             	mov    0x18(%ebp),%edi
  802389:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80238c:	cd 30                	int    $0x30
  80238e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802391:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802394:	83 c4 10             	add    $0x10,%esp
  802397:	5b                   	pop    %ebx
  802398:	5e                   	pop    %esi
  802399:	5f                   	pop    %edi
  80239a:	5d                   	pop    %ebp
  80239b:	c3                   	ret    

0080239c <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80239c:	55                   	push   %ebp
  80239d:	89 e5                	mov    %esp,%ebp
  80239f:	83 ec 04             	sub    $0x4,%esp
  8023a2:	8b 45 10             	mov    0x10(%ebp),%eax
  8023a5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8023a8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8023ab:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8023af:	8b 45 08             	mov    0x8(%ebp),%eax
  8023b2:	6a 00                	push   $0x0
  8023b4:	51                   	push   %ecx
  8023b5:	52                   	push   %edx
  8023b6:	ff 75 0c             	pushl  0xc(%ebp)
  8023b9:	50                   	push   %eax
  8023ba:	6a 00                	push   $0x0
  8023bc:	e8 b0 ff ff ff       	call   802371 <syscall>
  8023c1:	83 c4 18             	add    $0x18,%esp
}
  8023c4:	90                   	nop
  8023c5:	c9                   	leave  
  8023c6:	c3                   	ret    

008023c7 <sys_cgetc>:

int
sys_cgetc(void)
{
  8023c7:	55                   	push   %ebp
  8023c8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8023ca:	6a 00                	push   $0x0
  8023cc:	6a 00                	push   $0x0
  8023ce:	6a 00                	push   $0x0
  8023d0:	6a 00                	push   $0x0
  8023d2:	6a 00                	push   $0x0
  8023d4:	6a 02                	push   $0x2
  8023d6:	e8 96 ff ff ff       	call   802371 <syscall>
  8023db:	83 c4 18             	add    $0x18,%esp
}
  8023de:	c9                   	leave  
  8023df:	c3                   	ret    

008023e0 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8023e0:	55                   	push   %ebp
  8023e1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8023e3:	6a 00                	push   $0x0
  8023e5:	6a 00                	push   $0x0
  8023e7:	6a 00                	push   $0x0
  8023e9:	6a 00                	push   $0x0
  8023eb:	6a 00                	push   $0x0
  8023ed:	6a 03                	push   $0x3
  8023ef:	e8 7d ff ff ff       	call   802371 <syscall>
  8023f4:	83 c4 18             	add    $0x18,%esp
}
  8023f7:	90                   	nop
  8023f8:	c9                   	leave  
  8023f9:	c3                   	ret    

008023fa <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8023fa:	55                   	push   %ebp
  8023fb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8023fd:	6a 00                	push   $0x0
  8023ff:	6a 00                	push   $0x0
  802401:	6a 00                	push   $0x0
  802403:	6a 00                	push   $0x0
  802405:	6a 00                	push   $0x0
  802407:	6a 04                	push   $0x4
  802409:	e8 63 ff ff ff       	call   802371 <syscall>
  80240e:	83 c4 18             	add    $0x18,%esp
}
  802411:	90                   	nop
  802412:	c9                   	leave  
  802413:	c3                   	ret    

00802414 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802414:	55                   	push   %ebp
  802415:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802417:	8b 55 0c             	mov    0xc(%ebp),%edx
  80241a:	8b 45 08             	mov    0x8(%ebp),%eax
  80241d:	6a 00                	push   $0x0
  80241f:	6a 00                	push   $0x0
  802421:	6a 00                	push   $0x0
  802423:	52                   	push   %edx
  802424:	50                   	push   %eax
  802425:	6a 08                	push   $0x8
  802427:	e8 45 ff ff ff       	call   802371 <syscall>
  80242c:	83 c4 18             	add    $0x18,%esp
}
  80242f:	c9                   	leave  
  802430:	c3                   	ret    

00802431 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802431:	55                   	push   %ebp
  802432:	89 e5                	mov    %esp,%ebp
  802434:	56                   	push   %esi
  802435:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  802436:	8b 75 18             	mov    0x18(%ebp),%esi
  802439:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80243c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80243f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802442:	8b 45 08             	mov    0x8(%ebp),%eax
  802445:	56                   	push   %esi
  802446:	53                   	push   %ebx
  802447:	51                   	push   %ecx
  802448:	52                   	push   %edx
  802449:	50                   	push   %eax
  80244a:	6a 09                	push   $0x9
  80244c:	e8 20 ff ff ff       	call   802371 <syscall>
  802451:	83 c4 18             	add    $0x18,%esp
}
  802454:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802457:	5b                   	pop    %ebx
  802458:	5e                   	pop    %esi
  802459:	5d                   	pop    %ebp
  80245a:	c3                   	ret    

0080245b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80245b:	55                   	push   %ebp
  80245c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80245e:	6a 00                	push   $0x0
  802460:	6a 00                	push   $0x0
  802462:	6a 00                	push   $0x0
  802464:	6a 00                	push   $0x0
  802466:	ff 75 08             	pushl  0x8(%ebp)
  802469:	6a 0a                	push   $0xa
  80246b:	e8 01 ff ff ff       	call   802371 <syscall>
  802470:	83 c4 18             	add    $0x18,%esp
}
  802473:	c9                   	leave  
  802474:	c3                   	ret    

00802475 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802475:	55                   	push   %ebp
  802476:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802478:	6a 00                	push   $0x0
  80247a:	6a 00                	push   $0x0
  80247c:	6a 00                	push   $0x0
  80247e:	ff 75 0c             	pushl  0xc(%ebp)
  802481:	ff 75 08             	pushl  0x8(%ebp)
  802484:	6a 0b                	push   $0xb
  802486:	e8 e6 fe ff ff       	call   802371 <syscall>
  80248b:	83 c4 18             	add    $0x18,%esp
}
  80248e:	c9                   	leave  
  80248f:	c3                   	ret    

00802490 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802490:	55                   	push   %ebp
  802491:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802493:	6a 00                	push   $0x0
  802495:	6a 00                	push   $0x0
  802497:	6a 00                	push   $0x0
  802499:	6a 00                	push   $0x0
  80249b:	6a 00                	push   $0x0
  80249d:	6a 0c                	push   $0xc
  80249f:	e8 cd fe ff ff       	call   802371 <syscall>
  8024a4:	83 c4 18             	add    $0x18,%esp
}
  8024a7:	c9                   	leave  
  8024a8:	c3                   	ret    

008024a9 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8024a9:	55                   	push   %ebp
  8024aa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8024ac:	6a 00                	push   $0x0
  8024ae:	6a 00                	push   $0x0
  8024b0:	6a 00                	push   $0x0
  8024b2:	6a 00                	push   $0x0
  8024b4:	6a 00                	push   $0x0
  8024b6:	6a 0d                	push   $0xd
  8024b8:	e8 b4 fe ff ff       	call   802371 <syscall>
  8024bd:	83 c4 18             	add    $0x18,%esp
}
  8024c0:	c9                   	leave  
  8024c1:	c3                   	ret    

008024c2 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8024c2:	55                   	push   %ebp
  8024c3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8024c5:	6a 00                	push   $0x0
  8024c7:	6a 00                	push   $0x0
  8024c9:	6a 00                	push   $0x0
  8024cb:	6a 00                	push   $0x0
  8024cd:	6a 00                	push   $0x0
  8024cf:	6a 0e                	push   $0xe
  8024d1:	e8 9b fe ff ff       	call   802371 <syscall>
  8024d6:	83 c4 18             	add    $0x18,%esp
}
  8024d9:	c9                   	leave  
  8024da:	c3                   	ret    

008024db <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8024db:	55                   	push   %ebp
  8024dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8024de:	6a 00                	push   $0x0
  8024e0:	6a 00                	push   $0x0
  8024e2:	6a 00                	push   $0x0
  8024e4:	6a 00                	push   $0x0
  8024e6:	6a 00                	push   $0x0
  8024e8:	6a 0f                	push   $0xf
  8024ea:	e8 82 fe ff ff       	call   802371 <syscall>
  8024ef:	83 c4 18             	add    $0x18,%esp
}
  8024f2:	c9                   	leave  
  8024f3:	c3                   	ret    

008024f4 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8024f4:	55                   	push   %ebp
  8024f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8024f7:	6a 00                	push   $0x0
  8024f9:	6a 00                	push   $0x0
  8024fb:	6a 00                	push   $0x0
  8024fd:	6a 00                	push   $0x0
  8024ff:	ff 75 08             	pushl  0x8(%ebp)
  802502:	6a 10                	push   $0x10
  802504:	e8 68 fe ff ff       	call   802371 <syscall>
  802509:	83 c4 18             	add    $0x18,%esp
}
  80250c:	c9                   	leave  
  80250d:	c3                   	ret    

0080250e <sys_scarce_memory>:

void sys_scarce_memory()
{
  80250e:	55                   	push   %ebp
  80250f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802511:	6a 00                	push   $0x0
  802513:	6a 00                	push   $0x0
  802515:	6a 00                	push   $0x0
  802517:	6a 00                	push   $0x0
  802519:	6a 00                	push   $0x0
  80251b:	6a 11                	push   $0x11
  80251d:	e8 4f fe ff ff       	call   802371 <syscall>
  802522:	83 c4 18             	add    $0x18,%esp
}
  802525:	90                   	nop
  802526:	c9                   	leave  
  802527:	c3                   	ret    

00802528 <sys_cputc>:

void
sys_cputc(const char c)
{
  802528:	55                   	push   %ebp
  802529:	89 e5                	mov    %esp,%ebp
  80252b:	83 ec 04             	sub    $0x4,%esp
  80252e:	8b 45 08             	mov    0x8(%ebp),%eax
  802531:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  802534:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802538:	6a 00                	push   $0x0
  80253a:	6a 00                	push   $0x0
  80253c:	6a 00                	push   $0x0
  80253e:	6a 00                	push   $0x0
  802540:	50                   	push   %eax
  802541:	6a 01                	push   $0x1
  802543:	e8 29 fe ff ff       	call   802371 <syscall>
  802548:	83 c4 18             	add    $0x18,%esp
}
  80254b:	90                   	nop
  80254c:	c9                   	leave  
  80254d:	c3                   	ret    

0080254e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80254e:	55                   	push   %ebp
  80254f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802551:	6a 00                	push   $0x0
  802553:	6a 00                	push   $0x0
  802555:	6a 00                	push   $0x0
  802557:	6a 00                	push   $0x0
  802559:	6a 00                	push   $0x0
  80255b:	6a 14                	push   $0x14
  80255d:	e8 0f fe ff ff       	call   802371 <syscall>
  802562:	83 c4 18             	add    $0x18,%esp
}
  802565:	90                   	nop
  802566:	c9                   	leave  
  802567:	c3                   	ret    

00802568 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802568:	55                   	push   %ebp
  802569:	89 e5                	mov    %esp,%ebp
  80256b:	83 ec 04             	sub    $0x4,%esp
  80256e:	8b 45 10             	mov    0x10(%ebp),%eax
  802571:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802574:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802577:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80257b:	8b 45 08             	mov    0x8(%ebp),%eax
  80257e:	6a 00                	push   $0x0
  802580:	51                   	push   %ecx
  802581:	52                   	push   %edx
  802582:	ff 75 0c             	pushl  0xc(%ebp)
  802585:	50                   	push   %eax
  802586:	6a 15                	push   $0x15
  802588:	e8 e4 fd ff ff       	call   802371 <syscall>
  80258d:	83 c4 18             	add    $0x18,%esp
}
  802590:	c9                   	leave  
  802591:	c3                   	ret    

00802592 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802592:	55                   	push   %ebp
  802593:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802595:	8b 55 10             	mov    0x10(%ebp),%edx
  802598:	8b 45 0c             	mov    0xc(%ebp),%eax
  80259b:	6a 00                	push   $0x0
  80259d:	6a 00                	push   $0x0
  80259f:	52                   	push   %edx
  8025a0:	50                   	push   %eax
  8025a1:	ff 75 08             	pushl  0x8(%ebp)
  8025a4:	6a 16                	push   $0x16
  8025a6:	e8 c6 fd ff ff       	call   802371 <syscall>
  8025ab:	83 c4 18             	add    $0x18,%esp
}
  8025ae:	c9                   	leave  
  8025af:	c3                   	ret    

008025b0 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8025b0:	55                   	push   %ebp
  8025b1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8025b3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b9:	6a 00                	push   $0x0
  8025bb:	6a 00                	push   $0x0
  8025bd:	6a 00                	push   $0x0
  8025bf:	52                   	push   %edx
  8025c0:	50                   	push   %eax
  8025c1:	6a 17                	push   $0x17
  8025c3:	e8 a9 fd ff ff       	call   802371 <syscall>
  8025c8:	83 c4 18             	add    $0x18,%esp
}
  8025cb:	c9                   	leave  
  8025cc:	c3                   	ret    

008025cd <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8025cd:	55                   	push   %ebp
  8025ce:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8025d0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d6:	6a 00                	push   $0x0
  8025d8:	6a 00                	push   $0x0
  8025da:	6a 00                	push   $0x0
  8025dc:	52                   	push   %edx
  8025dd:	50                   	push   %eax
  8025de:	6a 18                	push   $0x18
  8025e0:	e8 8c fd ff ff       	call   802371 <syscall>
  8025e5:	83 c4 18             	add    $0x18,%esp
}
  8025e8:	c9                   	leave  
  8025e9:	c3                   	ret    

008025ea <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8025ea:	55                   	push   %ebp
  8025eb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8025ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8025f0:	6a 00                	push   $0x0
  8025f2:	ff 75 14             	pushl  0x14(%ebp)
  8025f5:	ff 75 10             	pushl  0x10(%ebp)
  8025f8:	ff 75 0c             	pushl  0xc(%ebp)
  8025fb:	50                   	push   %eax
  8025fc:	6a 19                	push   $0x19
  8025fe:	e8 6e fd ff ff       	call   802371 <syscall>
  802603:	83 c4 18             	add    $0x18,%esp
}
  802606:	c9                   	leave  
  802607:	c3                   	ret    

00802608 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802608:	55                   	push   %ebp
  802609:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80260b:	8b 45 08             	mov    0x8(%ebp),%eax
  80260e:	6a 00                	push   $0x0
  802610:	6a 00                	push   $0x0
  802612:	6a 00                	push   $0x0
  802614:	6a 00                	push   $0x0
  802616:	50                   	push   %eax
  802617:	6a 1a                	push   $0x1a
  802619:	e8 53 fd ff ff       	call   802371 <syscall>
  80261e:	83 c4 18             	add    $0x18,%esp
}
  802621:	90                   	nop
  802622:	c9                   	leave  
  802623:	c3                   	ret    

00802624 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802624:	55                   	push   %ebp
  802625:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802627:	8b 45 08             	mov    0x8(%ebp),%eax
  80262a:	6a 00                	push   $0x0
  80262c:	6a 00                	push   $0x0
  80262e:	6a 00                	push   $0x0
  802630:	6a 00                	push   $0x0
  802632:	50                   	push   %eax
  802633:	6a 1b                	push   $0x1b
  802635:	e8 37 fd ff ff       	call   802371 <syscall>
  80263a:	83 c4 18             	add    $0x18,%esp
}
  80263d:	c9                   	leave  
  80263e:	c3                   	ret    

0080263f <sys_getenvid>:

int32 sys_getenvid(void)
{
  80263f:	55                   	push   %ebp
  802640:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802642:	6a 00                	push   $0x0
  802644:	6a 00                	push   $0x0
  802646:	6a 00                	push   $0x0
  802648:	6a 00                	push   $0x0
  80264a:	6a 00                	push   $0x0
  80264c:	6a 05                	push   $0x5
  80264e:	e8 1e fd ff ff       	call   802371 <syscall>
  802653:	83 c4 18             	add    $0x18,%esp
}
  802656:	c9                   	leave  
  802657:	c3                   	ret    

00802658 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802658:	55                   	push   %ebp
  802659:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80265b:	6a 00                	push   $0x0
  80265d:	6a 00                	push   $0x0
  80265f:	6a 00                	push   $0x0
  802661:	6a 00                	push   $0x0
  802663:	6a 00                	push   $0x0
  802665:	6a 06                	push   $0x6
  802667:	e8 05 fd ff ff       	call   802371 <syscall>
  80266c:	83 c4 18             	add    $0x18,%esp
}
  80266f:	c9                   	leave  
  802670:	c3                   	ret    

00802671 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802671:	55                   	push   %ebp
  802672:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802674:	6a 00                	push   $0x0
  802676:	6a 00                	push   $0x0
  802678:	6a 00                	push   $0x0
  80267a:	6a 00                	push   $0x0
  80267c:	6a 00                	push   $0x0
  80267e:	6a 07                	push   $0x7
  802680:	e8 ec fc ff ff       	call   802371 <syscall>
  802685:	83 c4 18             	add    $0x18,%esp
}
  802688:	c9                   	leave  
  802689:	c3                   	ret    

0080268a <sys_exit_env>:


void sys_exit_env(void)
{
  80268a:	55                   	push   %ebp
  80268b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80268d:	6a 00                	push   $0x0
  80268f:	6a 00                	push   $0x0
  802691:	6a 00                	push   $0x0
  802693:	6a 00                	push   $0x0
  802695:	6a 00                	push   $0x0
  802697:	6a 1c                	push   $0x1c
  802699:	e8 d3 fc ff ff       	call   802371 <syscall>
  80269e:	83 c4 18             	add    $0x18,%esp
}
  8026a1:	90                   	nop
  8026a2:	c9                   	leave  
  8026a3:	c3                   	ret    

008026a4 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8026a4:	55                   	push   %ebp
  8026a5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8026a7:	6a 00                	push   $0x0
  8026a9:	6a 00                	push   $0x0
  8026ab:	ff 75 10             	pushl  0x10(%ebp)
  8026ae:	ff 75 0c             	pushl  0xc(%ebp)
  8026b1:	ff 75 08             	pushl  0x8(%ebp)
  8026b4:	6a 13                	push   $0x13
  8026b6:	e8 b6 fc ff ff       	call   802371 <syscall>
  8026bb:	83 c4 18             	add    $0x18,%esp
	return ;
  8026be:	90                   	nop
}
  8026bf:	c9                   	leave  
  8026c0:	c3                   	ret    

008026c1 <sys_rcr2>:
uint32 sys_rcr2()
{
  8026c1:	55                   	push   %ebp
  8026c2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8026c4:	6a 00                	push   $0x0
  8026c6:	6a 00                	push   $0x0
  8026c8:	6a 00                	push   $0x0
  8026ca:	6a 00                	push   $0x0
  8026cc:	6a 00                	push   $0x0
  8026ce:	6a 1e                	push   $0x1e
  8026d0:	e8 9c fc ff ff       	call   802371 <syscall>
  8026d5:	83 c4 18             	add    $0x18,%esp
}
  8026d8:	c9                   	leave  
  8026d9:	c3                   	ret    

008026da <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8026da:	55                   	push   %ebp
  8026db:	89 e5                	mov    %esp,%ebp
  8026dd:	83 ec 04             	sub    $0x4,%esp
  8026e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8026e6:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8026ea:	6a 00                	push   $0x0
  8026ec:	6a 00                	push   $0x0
  8026ee:	6a 00                	push   $0x0
  8026f0:	6a 00                	push   $0x0
  8026f2:	50                   	push   %eax
  8026f3:	6a 1f                	push   $0x1f
  8026f5:	e8 77 fc ff ff       	call   802371 <syscall>
  8026fa:	83 c4 18             	add    $0x18,%esp
	return ;
  8026fd:	90                   	nop
}
  8026fe:	c9                   	leave  
  8026ff:	c3                   	ret    

00802700 <rsttst>:
void rsttst()
{
  802700:	55                   	push   %ebp
  802701:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802703:	6a 00                	push   $0x0
  802705:	6a 00                	push   $0x0
  802707:	6a 00                	push   $0x0
  802709:	6a 00                	push   $0x0
  80270b:	6a 00                	push   $0x0
  80270d:	6a 21                	push   $0x21
  80270f:	e8 5d fc ff ff       	call   802371 <syscall>
  802714:	83 c4 18             	add    $0x18,%esp
	return ;
  802717:	90                   	nop
}
  802718:	c9                   	leave  
  802719:	c3                   	ret    

0080271a <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80271a:	55                   	push   %ebp
  80271b:	89 e5                	mov    %esp,%ebp
  80271d:	83 ec 04             	sub    $0x4,%esp
  802720:	8b 45 14             	mov    0x14(%ebp),%eax
  802723:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802726:	8b 55 18             	mov    0x18(%ebp),%edx
  802729:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80272d:	52                   	push   %edx
  80272e:	50                   	push   %eax
  80272f:	ff 75 10             	pushl  0x10(%ebp)
  802732:	ff 75 0c             	pushl  0xc(%ebp)
  802735:	ff 75 08             	pushl  0x8(%ebp)
  802738:	6a 20                	push   $0x20
  80273a:	e8 32 fc ff ff       	call   802371 <syscall>
  80273f:	83 c4 18             	add    $0x18,%esp
	return ;
  802742:	90                   	nop
}
  802743:	c9                   	leave  
  802744:	c3                   	ret    

00802745 <chktst>:
void chktst(uint32 n)
{
  802745:	55                   	push   %ebp
  802746:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802748:	6a 00                	push   $0x0
  80274a:	6a 00                	push   $0x0
  80274c:	6a 00                	push   $0x0
  80274e:	6a 00                	push   $0x0
  802750:	ff 75 08             	pushl  0x8(%ebp)
  802753:	6a 22                	push   $0x22
  802755:	e8 17 fc ff ff       	call   802371 <syscall>
  80275a:	83 c4 18             	add    $0x18,%esp
	return ;
  80275d:	90                   	nop
}
  80275e:	c9                   	leave  
  80275f:	c3                   	ret    

00802760 <inctst>:

void inctst()
{
  802760:	55                   	push   %ebp
  802761:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802763:	6a 00                	push   $0x0
  802765:	6a 00                	push   $0x0
  802767:	6a 00                	push   $0x0
  802769:	6a 00                	push   $0x0
  80276b:	6a 00                	push   $0x0
  80276d:	6a 23                	push   $0x23
  80276f:	e8 fd fb ff ff       	call   802371 <syscall>
  802774:	83 c4 18             	add    $0x18,%esp
	return ;
  802777:	90                   	nop
}
  802778:	c9                   	leave  
  802779:	c3                   	ret    

0080277a <gettst>:
uint32 gettst()
{
  80277a:	55                   	push   %ebp
  80277b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80277d:	6a 00                	push   $0x0
  80277f:	6a 00                	push   $0x0
  802781:	6a 00                	push   $0x0
  802783:	6a 00                	push   $0x0
  802785:	6a 00                	push   $0x0
  802787:	6a 24                	push   $0x24
  802789:	e8 e3 fb ff ff       	call   802371 <syscall>
  80278e:	83 c4 18             	add    $0x18,%esp
}
  802791:	c9                   	leave  
  802792:	c3                   	ret    

00802793 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802793:	55                   	push   %ebp
  802794:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802796:	6a 00                	push   $0x0
  802798:	6a 00                	push   $0x0
  80279a:	6a 00                	push   $0x0
  80279c:	6a 00                	push   $0x0
  80279e:	6a 00                	push   $0x0
  8027a0:	6a 25                	push   $0x25
  8027a2:	e8 ca fb ff ff       	call   802371 <syscall>
  8027a7:	83 c4 18             	add    $0x18,%esp
  8027aa:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  8027af:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  8027b4:	c9                   	leave  
  8027b5:	c3                   	ret    

008027b6 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8027b6:	55                   	push   %ebp
  8027b7:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8027b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8027bc:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8027c1:	6a 00                	push   $0x0
  8027c3:	6a 00                	push   $0x0
  8027c5:	6a 00                	push   $0x0
  8027c7:	6a 00                	push   $0x0
  8027c9:	ff 75 08             	pushl  0x8(%ebp)
  8027cc:	6a 26                	push   $0x26
  8027ce:	e8 9e fb ff ff       	call   802371 <syscall>
  8027d3:	83 c4 18             	add    $0x18,%esp
	return ;
  8027d6:	90                   	nop
}
  8027d7:	c9                   	leave  
  8027d8:	c3                   	ret    

008027d9 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8027d9:	55                   	push   %ebp
  8027da:	89 e5                	mov    %esp,%ebp
  8027dc:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8027dd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8027e0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8027e3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8027e9:	6a 00                	push   $0x0
  8027eb:	53                   	push   %ebx
  8027ec:	51                   	push   %ecx
  8027ed:	52                   	push   %edx
  8027ee:	50                   	push   %eax
  8027ef:	6a 27                	push   $0x27
  8027f1:	e8 7b fb ff ff       	call   802371 <syscall>
  8027f6:	83 c4 18             	add    $0x18,%esp
}
  8027f9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8027fc:	c9                   	leave  
  8027fd:	c3                   	ret    

008027fe <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8027fe:	55                   	push   %ebp
  8027ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802801:	8b 55 0c             	mov    0xc(%ebp),%edx
  802804:	8b 45 08             	mov    0x8(%ebp),%eax
  802807:	6a 00                	push   $0x0
  802809:	6a 00                	push   $0x0
  80280b:	6a 00                	push   $0x0
  80280d:	52                   	push   %edx
  80280e:	50                   	push   %eax
  80280f:	6a 28                	push   $0x28
  802811:	e8 5b fb ff ff       	call   802371 <syscall>
  802816:	83 c4 18             	add    $0x18,%esp
}
  802819:	c9                   	leave  
  80281a:	c3                   	ret    

0080281b <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80281b:	55                   	push   %ebp
  80281c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  80281e:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802821:	8b 55 0c             	mov    0xc(%ebp),%edx
  802824:	8b 45 08             	mov    0x8(%ebp),%eax
  802827:	6a 00                	push   $0x0
  802829:	51                   	push   %ecx
  80282a:	ff 75 10             	pushl  0x10(%ebp)
  80282d:	52                   	push   %edx
  80282e:	50                   	push   %eax
  80282f:	6a 29                	push   $0x29
  802831:	e8 3b fb ff ff       	call   802371 <syscall>
  802836:	83 c4 18             	add    $0x18,%esp
}
  802839:	c9                   	leave  
  80283a:	c3                   	ret    

0080283b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80283b:	55                   	push   %ebp
  80283c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80283e:	6a 00                	push   $0x0
  802840:	6a 00                	push   $0x0
  802842:	ff 75 10             	pushl  0x10(%ebp)
  802845:	ff 75 0c             	pushl  0xc(%ebp)
  802848:	ff 75 08             	pushl  0x8(%ebp)
  80284b:	6a 12                	push   $0x12
  80284d:	e8 1f fb ff ff       	call   802371 <syscall>
  802852:	83 c4 18             	add    $0x18,%esp
	return ;
  802855:	90                   	nop
}
  802856:	c9                   	leave  
  802857:	c3                   	ret    

00802858 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802858:	55                   	push   %ebp
  802859:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80285b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80285e:	8b 45 08             	mov    0x8(%ebp),%eax
  802861:	6a 00                	push   $0x0
  802863:	6a 00                	push   $0x0
  802865:	6a 00                	push   $0x0
  802867:	52                   	push   %edx
  802868:	50                   	push   %eax
  802869:	6a 2a                	push   $0x2a
  80286b:	e8 01 fb ff ff       	call   802371 <syscall>
  802870:	83 c4 18             	add    $0x18,%esp
	return;
  802873:	90                   	nop
}
  802874:	c9                   	leave  
  802875:	c3                   	ret    

00802876 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802876:	55                   	push   %ebp
  802877:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802879:	6a 00                	push   $0x0
  80287b:	6a 00                	push   $0x0
  80287d:	6a 00                	push   $0x0
  80287f:	6a 00                	push   $0x0
  802881:	6a 00                	push   $0x0
  802883:	6a 2b                	push   $0x2b
  802885:	e8 e7 fa ff ff       	call   802371 <syscall>
  80288a:	83 c4 18             	add    $0x18,%esp
}
  80288d:	c9                   	leave  
  80288e:	c3                   	ret    

0080288f <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80288f:	55                   	push   %ebp
  802890:	89 e5                	mov    %esp,%ebp
  802892:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802895:	83 ec 04             	sub    $0x4,%esp
  802898:	68 f8 3b 80 00       	push   $0x803bf8
  80289d:	68 0a 01 00 00       	push   $0x10a
  8028a2:	68 08 3c 80 00       	push   $0x803c08
  8028a7:	e8 39 e1 ff ff       	call   8009e5 <_panic>

008028ac <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8028ac:	55                   	push   %ebp
  8028ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8028af:	6a 00                	push   $0x0
  8028b1:	6a 00                	push   $0x0
  8028b3:	6a 00                	push   $0x0
  8028b5:	ff 75 0c             	pushl  0xc(%ebp)
  8028b8:	ff 75 08             	pushl  0x8(%ebp)
  8028bb:	6a 33                	push   $0x33
  8028bd:	e8 af fa ff ff       	call   802371 <syscall>
  8028c2:	83 c4 18             	add    $0x18,%esp
	return;
  8028c5:	90                   	nop
}
  8028c6:	c9                   	leave  
  8028c7:	c3                   	ret    

008028c8 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8028c8:	55                   	push   %ebp
  8028c9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8028cb:	6a 00                	push   $0x0
  8028cd:	6a 00                	push   $0x0
  8028cf:	6a 00                	push   $0x0
  8028d1:	ff 75 0c             	pushl  0xc(%ebp)
  8028d4:	ff 75 08             	pushl  0x8(%ebp)
  8028d7:	6a 34                	push   $0x34
  8028d9:	e8 93 fa ff ff       	call   802371 <syscall>
  8028de:	83 c4 18             	add    $0x18,%esp
	return ;
  8028e1:	90                   	nop
}
  8028e2:	c9                   	leave  
  8028e3:	c3                   	ret    

008028e4 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8028e4:	55                   	push   %ebp
  8028e5:	89 e5                	mov    %esp,%ebp
  8028e7:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028ea:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8028f1:	eb 36                	jmp    802929 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8028f3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028f6:	c1 e0 04             	shl    $0x4,%eax
  8028f9:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8028fe:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802904:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802907:	c1 e0 04             	shl    $0x4,%eax
  80290a:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  80290f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802915:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802918:	c1 e0 04             	shl    $0x4,%eax
  80291b:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802920:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802926:	ff 45 fc             	incl   -0x4(%ebp)
  802929:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  80292d:	7e c4                	jle    8028f3 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  80292f:	90                   	nop
  802930:	c9                   	leave  
  802931:	c3                   	ret    

00802932 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802932:	55                   	push   %ebp
  802933:	89 e5                	mov    %esp,%ebp
  802935:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802938:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  80293f:	eb 24                	jmp    802965 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802941:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802944:	c1 e0 04             	shl    $0x4,%eax
  802947:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80294c:	8b 00                	mov    (%eax),%eax
  80294e:	83 ec 04             	sub    $0x4,%esp
  802951:	50                   	push   %eax
  802952:	ff 75 f4             	pushl  -0xc(%ebp)
  802955:	68 18 3c 80 00       	push   $0x803c18
  80295a:	e8 54 e3 ff ff       	call   800cb3 <cprintf>
  80295f:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802962:	ff 45 f4             	incl   -0xc(%ebp)
  802965:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802969:	7e d6                	jle    802941 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80296b:	90                   	nop
  80296c:	c9                   	leave  
  80296d:	c3                   	ret    

0080296e <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80296e:	55                   	push   %ebp
  80296f:	89 e5                	mov    %esp,%ebp
  802971:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802974:	8b 45 08             	mov    0x8(%ebp),%eax
  802977:	83 e8 0a             	sub    $0xa,%eax
  80297a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  80297d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802980:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802983:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802986:	8a 00                	mov    (%eax),%al
  802988:	0f b6 c0             	movzbl %al,%eax
  80298b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  80298e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802991:	ba 01 00 00 00       	mov    $0x1,%edx
  802996:	88 c1                	mov    %al,%cl
  802998:	d3 e2                	shl    %cl,%edx
  80299a:	89 d0                	mov    %edx,%eax

}
  80299c:	c9                   	leave  
  80299d:	c3                   	ret    

0080299e <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  80299e:	55                   	push   %ebp
  80299f:	89 e5                	mov    %esp,%ebp
  8029a1:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8029a4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8029a8:	75 0a                	jne    8029b4 <alloc_block+0x16>
  8029aa:	b8 00 00 00 00       	mov    $0x0,%eax
  8029af:	e9 9e 04 00 00       	jmp    802e52 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8029b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8029b7:	83 c0 0a             	add    $0xa,%eax
  8029ba:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8029bd:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8029c4:	eb 1e                	jmp    8029e4 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8029c6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029c9:	ba 01 00 00 00       	mov    $0x1,%edx
  8029ce:	88 c1                	mov    %al,%cl
  8029d0:	d3 e2                	shl    %cl,%edx
  8029d2:	89 d0                	mov    %edx,%eax
  8029d4:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8029d7:	72 08                	jb     8029e1 <alloc_block+0x43>
			level=i;
  8029d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029dc:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8029df:	eb 09                	jmp    8029ea <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8029e1:	ff 45 f0             	incl   -0x10(%ebp)
  8029e4:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8029e8:	7e dc                	jle    8029c6 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8029ea:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8029f1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029f4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8029f7:	eb 23                	jmp    802a1c <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8029f9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029fc:	c1 e0 04             	shl    $0x4,%eax
  8029ff:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802a04:	8b 00                	mov    (%eax),%eax
  802a06:	85 c0                	test   %eax,%eax
  802a08:	74 0f                	je     802a19 <alloc_block+0x7b>
			found = 1;
  802a0a:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802a11:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a14:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802a17:	eb 09                	jmp    802a22 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a19:	ff 45 e4             	incl   -0x1c(%ebp)
  802a1c:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802a20:	7e d7                	jle    8029f9 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802a22:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802a26:	0f 85 4e 03 00 00    	jne    802d7a <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802a2c:	e8 f7 f2 ff ff       	call   801d28 <create_buddy_space>
  802a31:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802a34:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802a38:	75 0a                	jne    802a44 <alloc_block+0xa6>
  802a3a:	b8 00 00 00 00       	mov    $0x0,%eax
  802a3f:	e9 0e 04 00 00       	jmp    802e52 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802a44:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a47:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802a4a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a4d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802a50:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a53:	05 00 08 00 00       	add    $0x800,%eax
  802a58:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802a5b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802a5e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802a61:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a64:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802a68:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a6b:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802a6e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a71:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802a75:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a78:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802a7b:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802a7f:	75 14                	jne    802a95 <alloc_block+0xf7>
  802a81:	83 ec 04             	sub    $0x4,%esp
  802a84:	68 28 3c 80 00       	push   $0x803c28
  802a89:	6a 5a                	push   $0x5a
  802a8b:	68 4b 3c 80 00       	push   $0x803c4b
  802a90:	e8 50 df ff ff       	call   8009e5 <_panic>
  802a95:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802a9b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a9e:	89 50 02             	mov    %edx,0x2(%eax)
  802aa1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802aa4:	8b 40 02             	mov    0x2(%eax),%eax
  802aa7:	85 c0                	test   %eax,%eax
  802aa9:	74 0d                	je     802ab8 <alloc_block+0x11a>
  802aab:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802ab0:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802ab3:	89 50 06             	mov    %edx,0x6(%eax)
  802ab6:	eb 08                	jmp    802ac0 <alloc_block+0x122>
  802ab8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802abb:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802ac0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802ac3:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802ac8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802acb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ad2:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802ad7:	40                   	inc    %eax
  802ad8:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802add:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802ae1:	75 14                	jne    802af7 <alloc_block+0x159>
  802ae3:	83 ec 04             	sub    $0x4,%esp
  802ae6:	68 28 3c 80 00       	push   $0x803c28
  802aeb:	6a 5b                	push   $0x5b
  802aed:	68 4b 3c 80 00       	push   $0x803c4b
  802af2:	e8 ee de ff ff       	call   8009e5 <_panic>
  802af7:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802afd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b00:	89 50 02             	mov    %edx,0x2(%eax)
  802b03:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b06:	8b 40 02             	mov    0x2(%eax),%eax
  802b09:	85 c0                	test   %eax,%eax
  802b0b:	74 0d                	je     802b1a <alloc_block+0x17c>
  802b0d:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802b12:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802b15:	89 50 06             	mov    %edx,0x6(%eax)
  802b18:	eb 08                	jmp    802b22 <alloc_block+0x184>
  802b1a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b1d:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802b22:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b25:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802b2a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b2d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b34:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802b39:	40                   	inc    %eax
  802b3a:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802b3f:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802b46:	e9 2f 02 00 00       	jmp    802d7a <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802b4b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b4e:	c1 e0 04             	shl    $0x4,%eax
  802b51:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b56:	8b 00                	mov    (%eax),%eax
  802b58:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802b5b:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802b5f:	75 14                	jne    802b75 <alloc_block+0x1d7>
  802b61:	83 ec 04             	sub    $0x4,%esp
  802b64:	68 63 3c 80 00       	push   $0x803c63
  802b69:	6a 62                	push   $0x62
  802b6b:	68 4b 3c 80 00       	push   $0x803c4b
  802b70:	e8 70 de ff ff       	call   8009e5 <_panic>
  802b75:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b78:	8b 40 02             	mov    0x2(%eax),%eax
  802b7b:	85 c0                	test   %eax,%eax
  802b7d:	74 11                	je     802b90 <alloc_block+0x1f2>
  802b7f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b82:	8b 40 02             	mov    0x2(%eax),%eax
  802b85:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b88:	8b 52 06             	mov    0x6(%edx),%edx
  802b8b:	89 50 06             	mov    %edx,0x6(%eax)
  802b8e:	eb 14                	jmp    802ba4 <alloc_block+0x206>
  802b90:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b93:	8b 40 06             	mov    0x6(%eax),%eax
  802b96:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b99:	c1 e2 04             	shl    $0x4,%edx
  802b9c:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802ba2:	89 02                	mov    %eax,(%edx)
  802ba4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ba7:	8b 40 06             	mov    0x6(%eax),%eax
  802baa:	85 c0                	test   %eax,%eax
  802bac:	74 11                	je     802bbf <alloc_block+0x221>
  802bae:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bb1:	8b 40 06             	mov    0x6(%eax),%eax
  802bb4:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802bb7:	8b 52 02             	mov    0x2(%edx),%edx
  802bba:	89 50 02             	mov    %edx,0x2(%eax)
  802bbd:	eb 14                	jmp    802bd3 <alloc_block+0x235>
  802bbf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bc2:	8b 40 02             	mov    0x2(%eax),%eax
  802bc5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802bc8:	c1 e2 04             	shl    $0x4,%edx
  802bcb:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802bd1:	89 02                	mov    %eax,(%edx)
  802bd3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bd6:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802bdd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802be0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802be7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bea:	c1 e0 04             	shl    $0x4,%eax
  802bed:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802bf2:	8b 00                	mov    (%eax),%eax
  802bf4:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bf7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bfa:	c1 e0 04             	shl    $0x4,%eax
  802bfd:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c02:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802c04:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c07:	48                   	dec    %eax
  802c08:	ba 01 00 00 00       	mov    $0x1,%edx
  802c0d:	88 c1                	mov    %al,%cl
  802c0f:	d3 e2                	shl    %cl,%edx
  802c11:	89 d0                	mov    %edx,%eax
  802c13:	89 c2                	mov    %eax,%edx
  802c15:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c18:	31 d0                	xor    %edx,%eax
  802c1a:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802c1d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c20:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802c23:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c26:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c29:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c2c:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802c2e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c31:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802c35:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c38:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802c3c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c3f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c42:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c45:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802c47:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802c4b:	75 14                	jne    802c61 <alloc_block+0x2c3>
  802c4d:	83 ec 04             	sub    $0x4,%esp
  802c50:	68 28 3c 80 00       	push   $0x803c28
  802c55:	6a 69                	push   $0x69
  802c57:	68 4b 3c 80 00       	push   $0x803c4b
  802c5c:	e8 84 dd ff ff       	call   8009e5 <_panic>
  802c61:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c64:	48                   	dec    %eax
  802c65:	c1 e0 04             	shl    $0x4,%eax
  802c68:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c6d:	8b 10                	mov    (%eax),%edx
  802c6f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c72:	89 50 02             	mov    %edx,0x2(%eax)
  802c75:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c78:	8b 40 02             	mov    0x2(%eax),%eax
  802c7b:	85 c0                	test   %eax,%eax
  802c7d:	74 16                	je     802c95 <alloc_block+0x2f7>
  802c7f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c82:	48                   	dec    %eax
  802c83:	c1 e0 04             	shl    $0x4,%eax
  802c86:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c8b:	8b 00                	mov    (%eax),%eax
  802c8d:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802c90:	89 50 06             	mov    %edx,0x6(%eax)
  802c93:	eb 12                	jmp    802ca7 <alloc_block+0x309>
  802c95:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c98:	48                   	dec    %eax
  802c99:	c1 e0 04             	shl    $0x4,%eax
  802c9c:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802ca2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ca5:	89 02                	mov    %eax,(%edx)
  802ca7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802caa:	48                   	dec    %eax
  802cab:	c1 e0 04             	shl    $0x4,%eax
  802cae:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802cb4:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cb7:	89 02                	mov    %eax,(%edx)
  802cb9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cbc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802cc3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cc6:	48                   	dec    %eax
  802cc7:	89 c2                	mov    %eax,%edx
  802cc9:	c1 e2 04             	shl    $0x4,%edx
  802ccc:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802cd2:	8b 12                	mov    (%edx),%edx
  802cd4:	42                   	inc    %edx
  802cd5:	c1 e0 04             	shl    $0x4,%eax
  802cd8:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802cdd:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802cdf:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802ce3:	75 14                	jne    802cf9 <alloc_block+0x35b>
  802ce5:	83 ec 04             	sub    $0x4,%esp
  802ce8:	68 28 3c 80 00       	push   $0x803c28
  802ced:	6a 6a                	push   $0x6a
  802cef:	68 4b 3c 80 00       	push   $0x803c4b
  802cf4:	e8 ec dc ff ff       	call   8009e5 <_panic>
  802cf9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cfc:	48                   	dec    %eax
  802cfd:	c1 e0 04             	shl    $0x4,%eax
  802d00:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d05:	8b 10                	mov    (%eax),%edx
  802d07:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d0a:	89 50 02             	mov    %edx,0x2(%eax)
  802d0d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d10:	8b 40 02             	mov    0x2(%eax),%eax
  802d13:	85 c0                	test   %eax,%eax
  802d15:	74 16                	je     802d2d <alloc_block+0x38f>
  802d17:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d1a:	48                   	dec    %eax
  802d1b:	c1 e0 04             	shl    $0x4,%eax
  802d1e:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d23:	8b 00                	mov    (%eax),%eax
  802d25:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d28:	89 50 06             	mov    %edx,0x6(%eax)
  802d2b:	eb 12                	jmp    802d3f <alloc_block+0x3a1>
  802d2d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d30:	48                   	dec    %eax
  802d31:	c1 e0 04             	shl    $0x4,%eax
  802d34:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802d3a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d3d:	89 02                	mov    %eax,(%edx)
  802d3f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d42:	48                   	dec    %eax
  802d43:	c1 e0 04             	shl    $0x4,%eax
  802d46:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802d4c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d4f:	89 02                	mov    %eax,(%edx)
  802d51:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d54:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d5b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d5e:	48                   	dec    %eax
  802d5f:	89 c2                	mov    %eax,%edx
  802d61:	c1 e2 04             	shl    $0x4,%edx
  802d64:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802d6a:	8b 12                	mov    (%edx),%edx
  802d6c:	42                   	inc    %edx
  802d6d:	c1 e0 04             	shl    $0x4,%eax
  802d70:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802d75:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802d77:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802d7a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d7d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d80:	0f 87 c5 fd ff ff    	ja     802b4b <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802d86:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d89:	c1 e0 04             	shl    $0x4,%eax
  802d8c:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d91:	8b 00                	mov    (%eax),%eax
  802d93:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802d96:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802d9a:	75 14                	jne    802db0 <alloc_block+0x412>
  802d9c:	83 ec 04             	sub    $0x4,%esp
  802d9f:	68 63 3c 80 00       	push   $0x803c63
  802da4:	6a 6e                	push   $0x6e
  802da6:	68 4b 3c 80 00       	push   $0x803c4b
  802dab:	e8 35 dc ff ff       	call   8009e5 <_panic>
  802db0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802db3:	8b 40 02             	mov    0x2(%eax),%eax
  802db6:	85 c0                	test   %eax,%eax
  802db8:	74 11                	je     802dcb <alloc_block+0x42d>
  802dba:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dbd:	8b 40 02             	mov    0x2(%eax),%eax
  802dc0:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802dc3:	8b 52 06             	mov    0x6(%edx),%edx
  802dc6:	89 50 06             	mov    %edx,0x6(%eax)
  802dc9:	eb 14                	jmp    802ddf <alloc_block+0x441>
  802dcb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dce:	8b 40 06             	mov    0x6(%eax),%eax
  802dd1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802dd4:	c1 e2 04             	shl    $0x4,%edx
  802dd7:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802ddd:	89 02                	mov    %eax,(%edx)
  802ddf:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802de2:	8b 40 06             	mov    0x6(%eax),%eax
  802de5:	85 c0                	test   %eax,%eax
  802de7:	74 11                	je     802dfa <alloc_block+0x45c>
  802de9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dec:	8b 40 06             	mov    0x6(%eax),%eax
  802def:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802df2:	8b 52 02             	mov    0x2(%edx),%edx
  802df5:	89 50 02             	mov    %edx,0x2(%eax)
  802df8:	eb 14                	jmp    802e0e <alloc_block+0x470>
  802dfa:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dfd:	8b 40 02             	mov    0x2(%eax),%eax
  802e00:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e03:	c1 e2 04             	shl    $0x4,%edx
  802e06:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802e0c:	89 02                	mov    %eax,(%edx)
  802e0e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e11:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e18:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e1b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e22:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e25:	c1 e0 04             	shl    $0x4,%eax
  802e28:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802e2d:	8b 00                	mov    (%eax),%eax
  802e2f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802e32:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e35:	c1 e0 04             	shl    $0x4,%eax
  802e38:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802e3d:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802e3f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e42:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802e46:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e49:	83 c0 0a             	add    $0xa,%eax
  802e4c:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802e4f:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802e52:	c9                   	leave  
  802e53:	c3                   	ret    

00802e54 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802e54:	55                   	push   %ebp
  802e55:	89 e5                	mov    %esp,%ebp
  802e57:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802e5a:	8b 45 08             	mov    0x8(%ebp),%eax
  802e5d:	83 e8 0a             	sub    $0xa,%eax
  802e60:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802e63:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e66:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802e69:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e6c:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802e70:	e9 1a 01 00 00       	jmp    802f8f <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802e75:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e78:	83 c0 0a             	add    $0xa,%eax
  802e7b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802e7e:	ff 75 ec             	pushl  -0x14(%ebp)
  802e81:	e8 e8 fa ff ff       	call   80296e <get_block_size>
  802e86:	83 c4 04             	add    $0x4,%esp
  802e89:	33 45 f4             	xor    -0xc(%ebp),%eax
  802e8c:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802e8f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e92:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802e95:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e98:	8a 40 01             	mov    0x1(%eax),%al
  802e9b:	3c 01                	cmp    $0x1,%al
  802e9d:	0f 85 f9 00 00 00    	jne    802f9c <free_block+0x148>
  802ea3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ea6:	8a 10                	mov    (%eax),%dl
  802ea8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eab:	8a 00                	mov    (%eax),%al
  802ead:	38 c2                	cmp    %al,%dl
  802eaf:	0f 85 e7 00 00 00    	jne    802f9c <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802eb5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802eb8:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802ebb:	73 06                	jae    802ec3 <free_block+0x6f>
  802ebd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802ec0:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802ec3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802ec7:	75 17                	jne    802ee0 <free_block+0x8c>
  802ec9:	83 ec 04             	sub    $0x4,%esp
  802ecc:	68 63 3c 80 00       	push   $0x803c63
  802ed1:	68 83 00 00 00       	push   $0x83
  802ed6:	68 4b 3c 80 00       	push   $0x803c4b
  802edb:	e8 05 db ff ff       	call   8009e5 <_panic>
  802ee0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ee3:	8b 40 02             	mov    0x2(%eax),%eax
  802ee6:	85 c0                	test   %eax,%eax
  802ee8:	74 11                	je     802efb <free_block+0xa7>
  802eea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eed:	8b 40 02             	mov    0x2(%eax),%eax
  802ef0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802ef3:	8b 52 06             	mov    0x6(%edx),%edx
  802ef6:	89 50 06             	mov    %edx,0x6(%eax)
  802ef9:	eb 19                	jmp    802f14 <free_block+0xc0>
  802efb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802efe:	8a 00                	mov    (%eax),%al
  802f00:	0f b6 d0             	movzbl %al,%edx
  802f03:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f06:	8b 40 06             	mov    0x6(%eax),%eax
  802f09:	c1 e2 04             	shl    $0x4,%edx
  802f0c:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802f12:	89 02                	mov    %eax,(%edx)
  802f14:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f17:	8b 40 06             	mov    0x6(%eax),%eax
  802f1a:	85 c0                	test   %eax,%eax
  802f1c:	74 11                	je     802f2f <free_block+0xdb>
  802f1e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f21:	8b 40 06             	mov    0x6(%eax),%eax
  802f24:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f27:	8b 52 02             	mov    0x2(%edx),%edx
  802f2a:	89 50 02             	mov    %edx,0x2(%eax)
  802f2d:	eb 19                	jmp    802f48 <free_block+0xf4>
  802f2f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f32:	8a 00                	mov    (%eax),%al
  802f34:	0f b6 d0             	movzbl %al,%edx
  802f37:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f3a:	8b 40 02             	mov    0x2(%eax),%eax
  802f3d:	c1 e2 04             	shl    $0x4,%edx
  802f40:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802f46:	89 02                	mov    %eax,(%edx)
  802f48:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f4b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f52:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f55:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f5c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f5f:	8a 00                	mov    (%eax),%al
  802f61:	0f b6 c0             	movzbl %al,%eax
  802f64:	89 c2                	mov    %eax,%edx
  802f66:	c1 e2 04             	shl    $0x4,%edx
  802f69:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802f6f:	8b 12                	mov    (%edx),%edx
  802f71:	4a                   	dec    %edx
  802f72:	c1 e0 04             	shl    $0x4,%eax
  802f75:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802f7a:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802f7c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f7f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802f82:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f85:	8a 00                	mov    (%eax),%al
  802f87:	8d 50 01             	lea    0x1(%eax),%edx
  802f8a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f8d:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f8f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f92:	8a 00                	mov    (%eax),%al
  802f94:	3c 0b                	cmp    $0xb,%al
  802f96:	0f 86 d9 fe ff ff    	jbe    802e75 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802f9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f9f:	8a 00                	mov    (%eax),%al
  802fa1:	3c 0b                	cmp    $0xb,%al
  802fa3:	76 1c                	jbe    802fc1 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802fa5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802fa8:	83 c0 0a             	add    $0xa,%eax
  802fab:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802fae:	83 ec 0c             	sub    $0xc,%esp
  802fb1:	ff 75 e0             	pushl  -0x20(%ebp)
  802fb4:	e8 b9 ed ff ff       	call   801d72 <delete_buddy_space>
  802fb9:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802fbc:	e9 af 00 00 00       	jmp    803070 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802fc1:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802fc5:	75 17                	jne    802fde <free_block+0x18a>
  802fc7:	83 ec 04             	sub    $0x4,%esp
  802fca:	68 28 3c 80 00       	push   $0x803c28
  802fcf:	68 8d 00 00 00       	push   $0x8d
  802fd4:	68 4b 3c 80 00       	push   $0x803c4b
  802fd9:	e8 07 da ff ff       	call   8009e5 <_panic>
  802fde:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe1:	8a 00                	mov    (%eax),%al
  802fe3:	0f b6 c0             	movzbl %al,%eax
  802fe6:	c1 e0 04             	shl    $0x4,%eax
  802fe9:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802fee:	8b 10                	mov    (%eax),%edx
  802ff0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ff3:	89 50 02             	mov    %edx,0x2(%eax)
  802ff6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ff9:	8b 40 02             	mov    0x2(%eax),%eax
  802ffc:	85 c0                	test   %eax,%eax
  802ffe:	74 1a                	je     80301a <free_block+0x1c6>
  803000:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803003:	8a 00                	mov    (%eax),%al
  803005:	0f b6 c0             	movzbl %al,%eax
  803008:	c1 e0 04             	shl    $0x4,%eax
  80300b:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  803010:	8b 00                	mov    (%eax),%eax
  803012:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803015:	89 50 06             	mov    %edx,0x6(%eax)
  803018:	eb 16                	jmp    803030 <free_block+0x1dc>
  80301a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80301d:	8a 00                	mov    (%eax),%al
  80301f:	0f b6 c0             	movzbl %al,%eax
  803022:	c1 e0 04             	shl    $0x4,%eax
  803025:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  80302b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80302e:	89 02                	mov    %eax,(%edx)
  803030:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803033:	8a 00                	mov    (%eax),%al
  803035:	0f b6 c0             	movzbl %al,%eax
  803038:	c1 e0 04             	shl    $0x4,%eax
  80303b:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  803041:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803044:	89 02                	mov    %eax,(%edx)
  803046:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803049:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803050:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803053:	8a 00                	mov    (%eax),%al
  803055:	0f b6 c0             	movzbl %al,%eax
  803058:	89 c2                	mov    %eax,%edx
  80305a:	c1 e2 04             	shl    $0x4,%edx
  80305d:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  803063:	8b 12                	mov    (%edx),%edx
  803065:	42                   	inc    %edx
  803066:	c1 e0 04             	shl    $0x4,%eax
  803069:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80306e:	89 10                	mov    %edx,(%eax)
}
  803070:	90                   	nop
  803071:	c9                   	leave  
  803072:	c3                   	ret    

00803073 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803073:	55                   	push   %ebp
  803074:	89 e5                	mov    %esp,%ebp
  803076:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803079:	83 ec 04             	sub    $0x4,%esp
  80307c:	68 84 3c 80 00       	push   $0x803c84
  803081:	68 9c 00 00 00       	push   $0x9c
  803086:	68 4b 3c 80 00       	push   $0x803c4b
  80308b:	e8 55 d9 ff ff       	call   8009e5 <_panic>

00803090 <__udivdi3>:
  803090:	55                   	push   %ebp
  803091:	57                   	push   %edi
  803092:	56                   	push   %esi
  803093:	53                   	push   %ebx
  803094:	83 ec 1c             	sub    $0x1c,%esp
  803097:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80309b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80309f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8030a3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8030a7:	89 ca                	mov    %ecx,%edx
  8030a9:	89 f8                	mov    %edi,%eax
  8030ab:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8030af:	85 f6                	test   %esi,%esi
  8030b1:	75 2d                	jne    8030e0 <__udivdi3+0x50>
  8030b3:	39 cf                	cmp    %ecx,%edi
  8030b5:	77 65                	ja     80311c <__udivdi3+0x8c>
  8030b7:	89 fd                	mov    %edi,%ebp
  8030b9:	85 ff                	test   %edi,%edi
  8030bb:	75 0b                	jne    8030c8 <__udivdi3+0x38>
  8030bd:	b8 01 00 00 00       	mov    $0x1,%eax
  8030c2:	31 d2                	xor    %edx,%edx
  8030c4:	f7 f7                	div    %edi
  8030c6:	89 c5                	mov    %eax,%ebp
  8030c8:	31 d2                	xor    %edx,%edx
  8030ca:	89 c8                	mov    %ecx,%eax
  8030cc:	f7 f5                	div    %ebp
  8030ce:	89 c1                	mov    %eax,%ecx
  8030d0:	89 d8                	mov    %ebx,%eax
  8030d2:	f7 f5                	div    %ebp
  8030d4:	89 cf                	mov    %ecx,%edi
  8030d6:	89 fa                	mov    %edi,%edx
  8030d8:	83 c4 1c             	add    $0x1c,%esp
  8030db:	5b                   	pop    %ebx
  8030dc:	5e                   	pop    %esi
  8030dd:	5f                   	pop    %edi
  8030de:	5d                   	pop    %ebp
  8030df:	c3                   	ret    
  8030e0:	39 ce                	cmp    %ecx,%esi
  8030e2:	77 28                	ja     80310c <__udivdi3+0x7c>
  8030e4:	0f bd fe             	bsr    %esi,%edi
  8030e7:	83 f7 1f             	xor    $0x1f,%edi
  8030ea:	75 40                	jne    80312c <__udivdi3+0x9c>
  8030ec:	39 ce                	cmp    %ecx,%esi
  8030ee:	72 0a                	jb     8030fa <__udivdi3+0x6a>
  8030f0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8030f4:	0f 87 9e 00 00 00    	ja     803198 <__udivdi3+0x108>
  8030fa:	b8 01 00 00 00       	mov    $0x1,%eax
  8030ff:	89 fa                	mov    %edi,%edx
  803101:	83 c4 1c             	add    $0x1c,%esp
  803104:	5b                   	pop    %ebx
  803105:	5e                   	pop    %esi
  803106:	5f                   	pop    %edi
  803107:	5d                   	pop    %ebp
  803108:	c3                   	ret    
  803109:	8d 76 00             	lea    0x0(%esi),%esi
  80310c:	31 ff                	xor    %edi,%edi
  80310e:	31 c0                	xor    %eax,%eax
  803110:	89 fa                	mov    %edi,%edx
  803112:	83 c4 1c             	add    $0x1c,%esp
  803115:	5b                   	pop    %ebx
  803116:	5e                   	pop    %esi
  803117:	5f                   	pop    %edi
  803118:	5d                   	pop    %ebp
  803119:	c3                   	ret    
  80311a:	66 90                	xchg   %ax,%ax
  80311c:	89 d8                	mov    %ebx,%eax
  80311e:	f7 f7                	div    %edi
  803120:	31 ff                	xor    %edi,%edi
  803122:	89 fa                	mov    %edi,%edx
  803124:	83 c4 1c             	add    $0x1c,%esp
  803127:	5b                   	pop    %ebx
  803128:	5e                   	pop    %esi
  803129:	5f                   	pop    %edi
  80312a:	5d                   	pop    %ebp
  80312b:	c3                   	ret    
  80312c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803131:	89 eb                	mov    %ebp,%ebx
  803133:	29 fb                	sub    %edi,%ebx
  803135:	89 f9                	mov    %edi,%ecx
  803137:	d3 e6                	shl    %cl,%esi
  803139:	89 c5                	mov    %eax,%ebp
  80313b:	88 d9                	mov    %bl,%cl
  80313d:	d3 ed                	shr    %cl,%ebp
  80313f:	89 e9                	mov    %ebp,%ecx
  803141:	09 f1                	or     %esi,%ecx
  803143:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803147:	89 f9                	mov    %edi,%ecx
  803149:	d3 e0                	shl    %cl,%eax
  80314b:	89 c5                	mov    %eax,%ebp
  80314d:	89 d6                	mov    %edx,%esi
  80314f:	88 d9                	mov    %bl,%cl
  803151:	d3 ee                	shr    %cl,%esi
  803153:	89 f9                	mov    %edi,%ecx
  803155:	d3 e2                	shl    %cl,%edx
  803157:	8b 44 24 08          	mov    0x8(%esp),%eax
  80315b:	88 d9                	mov    %bl,%cl
  80315d:	d3 e8                	shr    %cl,%eax
  80315f:	09 c2                	or     %eax,%edx
  803161:	89 d0                	mov    %edx,%eax
  803163:	89 f2                	mov    %esi,%edx
  803165:	f7 74 24 0c          	divl   0xc(%esp)
  803169:	89 d6                	mov    %edx,%esi
  80316b:	89 c3                	mov    %eax,%ebx
  80316d:	f7 e5                	mul    %ebp
  80316f:	39 d6                	cmp    %edx,%esi
  803171:	72 19                	jb     80318c <__udivdi3+0xfc>
  803173:	74 0b                	je     803180 <__udivdi3+0xf0>
  803175:	89 d8                	mov    %ebx,%eax
  803177:	31 ff                	xor    %edi,%edi
  803179:	e9 58 ff ff ff       	jmp    8030d6 <__udivdi3+0x46>
  80317e:	66 90                	xchg   %ax,%ax
  803180:	8b 54 24 08          	mov    0x8(%esp),%edx
  803184:	89 f9                	mov    %edi,%ecx
  803186:	d3 e2                	shl    %cl,%edx
  803188:	39 c2                	cmp    %eax,%edx
  80318a:	73 e9                	jae    803175 <__udivdi3+0xe5>
  80318c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80318f:	31 ff                	xor    %edi,%edi
  803191:	e9 40 ff ff ff       	jmp    8030d6 <__udivdi3+0x46>
  803196:	66 90                	xchg   %ax,%ax
  803198:	31 c0                	xor    %eax,%eax
  80319a:	e9 37 ff ff ff       	jmp    8030d6 <__udivdi3+0x46>
  80319f:	90                   	nop

008031a0 <__umoddi3>:
  8031a0:	55                   	push   %ebp
  8031a1:	57                   	push   %edi
  8031a2:	56                   	push   %esi
  8031a3:	53                   	push   %ebx
  8031a4:	83 ec 1c             	sub    $0x1c,%esp
  8031a7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8031ab:	8b 74 24 34          	mov    0x34(%esp),%esi
  8031af:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8031b3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8031b7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8031bb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8031bf:	89 f3                	mov    %esi,%ebx
  8031c1:	89 fa                	mov    %edi,%edx
  8031c3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8031c7:	89 34 24             	mov    %esi,(%esp)
  8031ca:	85 c0                	test   %eax,%eax
  8031cc:	75 1a                	jne    8031e8 <__umoddi3+0x48>
  8031ce:	39 f7                	cmp    %esi,%edi
  8031d0:	0f 86 a2 00 00 00    	jbe    803278 <__umoddi3+0xd8>
  8031d6:	89 c8                	mov    %ecx,%eax
  8031d8:	89 f2                	mov    %esi,%edx
  8031da:	f7 f7                	div    %edi
  8031dc:	89 d0                	mov    %edx,%eax
  8031de:	31 d2                	xor    %edx,%edx
  8031e0:	83 c4 1c             	add    $0x1c,%esp
  8031e3:	5b                   	pop    %ebx
  8031e4:	5e                   	pop    %esi
  8031e5:	5f                   	pop    %edi
  8031e6:	5d                   	pop    %ebp
  8031e7:	c3                   	ret    
  8031e8:	39 f0                	cmp    %esi,%eax
  8031ea:	0f 87 ac 00 00 00    	ja     80329c <__umoddi3+0xfc>
  8031f0:	0f bd e8             	bsr    %eax,%ebp
  8031f3:	83 f5 1f             	xor    $0x1f,%ebp
  8031f6:	0f 84 ac 00 00 00    	je     8032a8 <__umoddi3+0x108>
  8031fc:	bf 20 00 00 00       	mov    $0x20,%edi
  803201:	29 ef                	sub    %ebp,%edi
  803203:	89 fe                	mov    %edi,%esi
  803205:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803209:	89 e9                	mov    %ebp,%ecx
  80320b:	d3 e0                	shl    %cl,%eax
  80320d:	89 d7                	mov    %edx,%edi
  80320f:	89 f1                	mov    %esi,%ecx
  803211:	d3 ef                	shr    %cl,%edi
  803213:	09 c7                	or     %eax,%edi
  803215:	89 e9                	mov    %ebp,%ecx
  803217:	d3 e2                	shl    %cl,%edx
  803219:	89 14 24             	mov    %edx,(%esp)
  80321c:	89 d8                	mov    %ebx,%eax
  80321e:	d3 e0                	shl    %cl,%eax
  803220:	89 c2                	mov    %eax,%edx
  803222:	8b 44 24 08          	mov    0x8(%esp),%eax
  803226:	d3 e0                	shl    %cl,%eax
  803228:	89 44 24 04          	mov    %eax,0x4(%esp)
  80322c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803230:	89 f1                	mov    %esi,%ecx
  803232:	d3 e8                	shr    %cl,%eax
  803234:	09 d0                	or     %edx,%eax
  803236:	d3 eb                	shr    %cl,%ebx
  803238:	89 da                	mov    %ebx,%edx
  80323a:	f7 f7                	div    %edi
  80323c:	89 d3                	mov    %edx,%ebx
  80323e:	f7 24 24             	mull   (%esp)
  803241:	89 c6                	mov    %eax,%esi
  803243:	89 d1                	mov    %edx,%ecx
  803245:	39 d3                	cmp    %edx,%ebx
  803247:	0f 82 87 00 00 00    	jb     8032d4 <__umoddi3+0x134>
  80324d:	0f 84 91 00 00 00    	je     8032e4 <__umoddi3+0x144>
  803253:	8b 54 24 04          	mov    0x4(%esp),%edx
  803257:	29 f2                	sub    %esi,%edx
  803259:	19 cb                	sbb    %ecx,%ebx
  80325b:	89 d8                	mov    %ebx,%eax
  80325d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803261:	d3 e0                	shl    %cl,%eax
  803263:	89 e9                	mov    %ebp,%ecx
  803265:	d3 ea                	shr    %cl,%edx
  803267:	09 d0                	or     %edx,%eax
  803269:	89 e9                	mov    %ebp,%ecx
  80326b:	d3 eb                	shr    %cl,%ebx
  80326d:	89 da                	mov    %ebx,%edx
  80326f:	83 c4 1c             	add    $0x1c,%esp
  803272:	5b                   	pop    %ebx
  803273:	5e                   	pop    %esi
  803274:	5f                   	pop    %edi
  803275:	5d                   	pop    %ebp
  803276:	c3                   	ret    
  803277:	90                   	nop
  803278:	89 fd                	mov    %edi,%ebp
  80327a:	85 ff                	test   %edi,%edi
  80327c:	75 0b                	jne    803289 <__umoddi3+0xe9>
  80327e:	b8 01 00 00 00       	mov    $0x1,%eax
  803283:	31 d2                	xor    %edx,%edx
  803285:	f7 f7                	div    %edi
  803287:	89 c5                	mov    %eax,%ebp
  803289:	89 f0                	mov    %esi,%eax
  80328b:	31 d2                	xor    %edx,%edx
  80328d:	f7 f5                	div    %ebp
  80328f:	89 c8                	mov    %ecx,%eax
  803291:	f7 f5                	div    %ebp
  803293:	89 d0                	mov    %edx,%eax
  803295:	e9 44 ff ff ff       	jmp    8031de <__umoddi3+0x3e>
  80329a:	66 90                	xchg   %ax,%ax
  80329c:	89 c8                	mov    %ecx,%eax
  80329e:	89 f2                	mov    %esi,%edx
  8032a0:	83 c4 1c             	add    $0x1c,%esp
  8032a3:	5b                   	pop    %ebx
  8032a4:	5e                   	pop    %esi
  8032a5:	5f                   	pop    %edi
  8032a6:	5d                   	pop    %ebp
  8032a7:	c3                   	ret    
  8032a8:	3b 04 24             	cmp    (%esp),%eax
  8032ab:	72 06                	jb     8032b3 <__umoddi3+0x113>
  8032ad:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8032b1:	77 0f                	ja     8032c2 <__umoddi3+0x122>
  8032b3:	89 f2                	mov    %esi,%edx
  8032b5:	29 f9                	sub    %edi,%ecx
  8032b7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8032bb:	89 14 24             	mov    %edx,(%esp)
  8032be:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8032c2:	8b 44 24 04          	mov    0x4(%esp),%eax
  8032c6:	8b 14 24             	mov    (%esp),%edx
  8032c9:	83 c4 1c             	add    $0x1c,%esp
  8032cc:	5b                   	pop    %ebx
  8032cd:	5e                   	pop    %esi
  8032ce:	5f                   	pop    %edi
  8032cf:	5d                   	pop    %ebp
  8032d0:	c3                   	ret    
  8032d1:	8d 76 00             	lea    0x0(%esi),%esi
  8032d4:	2b 04 24             	sub    (%esp),%eax
  8032d7:	19 fa                	sbb    %edi,%edx
  8032d9:	89 d1                	mov    %edx,%ecx
  8032db:	89 c6                	mov    %eax,%esi
  8032dd:	e9 71 ff ff ff       	jmp    803253 <__umoddi3+0xb3>
  8032e2:	66 90                	xchg   %ax,%ax
  8032e4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8032e8:	72 ea                	jb     8032d4 <__umoddi3+0x134>
  8032ea:	89 d9                	mov    %ebx,%ecx
  8032ec:	e9 62 ff ff ff       	jmp    803253 <__umoddi3+0xb3>
