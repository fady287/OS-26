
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
  80004b:	e8 99 22 00 00       	call   8022e9 <sys_lock_cons>

		cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 00 32 80 00       	push   $0x803200
  800058:	e8 55 0c 00 00       	call   800cb2 <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 02 32 80 00       	push   $0x803202
  800068:	e8 45 0c 00 00       	call   800cb2 <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 18 32 80 00       	push   $0x803218
  800078:	e8 35 0c 00 00       	call   800cb2 <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 02 32 80 00       	push   $0x803202
  800088:	e8 25 0c 00 00       	call   800cb2 <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 00 32 80 00       	push   $0x803200
  800098:	e8 15 0c 00 00       	call   800cb2 <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
		cprintf("Enter the number of elements: ");
  8000a0:	83 ec 0c             	sub    $0xc,%esp
  8000a3:	68 30 32 80 00       	push   $0x803230
  8000a8:	e8 05 0c 00 00       	call   800cb2 <cprintf>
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
  8000d2:	68 4f 32 80 00       	push   $0x80324f
  8000d7:	e8 d6 0b 00 00       	call   800cb2 <cprintf>
  8000dc:	83 c4 10             	add    $0x10,%esp

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  8000df:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8000e2:	c1 e0 02             	shl    $0x2,%eax
  8000e5:	83 ec 0c             	sub    $0xc,%esp
  8000e8:	50                   	push   %eax
  8000e9:	e8 b6 1c 00 00       	call   801da4 <malloc>
  8000ee:	83 c4 10             	add    $0x10,%esp
  8000f1:	89 45 e8             	mov    %eax,-0x18(%ebp)
		cprintf("Chose the initialization method:\n") ;
  8000f4:	83 ec 0c             	sub    $0xc,%esp
  8000f7:	68 54 32 80 00       	push   $0x803254
  8000fc:	e8 b1 0b 00 00       	call   800cb2 <cprintf>
  800101:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  800104:	83 ec 0c             	sub    $0xc,%esp
  800107:	68 76 32 80 00       	push   $0x803276
  80010c:	e8 a1 0b 00 00       	call   800cb2 <cprintf>
  800111:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	68 84 32 80 00       	push   $0x803284
  80011c:	e8 91 0b 00 00       	call   800cb2 <cprintf>
  800121:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  800124:	83 ec 0c             	sub    $0xc,%esp
  800127:	68 93 32 80 00       	push   $0x803293
  80012c:	e8 81 0b 00 00       	call   800cb2 <cprintf>
  800131:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  800134:	83 ec 0c             	sub    $0xc,%esp
  800137:	68 a3 32 80 00       	push   $0x8032a3
  80013c:	e8 71 0b 00 00       	call   800cb2 <cprintf>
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
  800189:	e8 75 21 00 00       	call   802303 <sys_unlock_cons>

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
  8001fe:	e8 e6 20 00 00       	call   8022e9 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  800203:	83 ec 0c             	sub    $0xc,%esp
  800206:	68 ac 32 80 00       	push   $0x8032ac
  80020b:	e8 a2 0a 00 00       	call   800cb2 <cprintf>
  800210:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  800213:	e8 eb 20 00 00       	call   802303 <sys_unlock_cons>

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
  800235:	68 e0 32 80 00       	push   $0x8032e0
  80023a:	6a 58                	push   $0x58
  80023c:	68 02 33 80 00       	push   $0x803302
  800241:	e8 9e 07 00 00       	call   8009e4 <_panic>
		else
		{
			sys_lock_cons();
  800246:	e8 9e 20 00 00       	call   8022e9 <sys_lock_cons>
			cprintf("===============================================\n") ;
  80024b:	83 ec 0c             	sub    $0xc,%esp
  80024e:	68 20 33 80 00       	push   $0x803320
  800253:	e8 5a 0a 00 00       	call   800cb2 <cprintf>
  800258:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  80025b:	83 ec 0c             	sub    $0xc,%esp
  80025e:	68 54 33 80 00       	push   $0x803354
  800263:	e8 4a 0a 00 00       	call   800cb2 <cprintf>
  800268:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  80026b:	83 ec 0c             	sub    $0xc,%esp
  80026e:	68 88 33 80 00       	push   $0x803388
  800273:	e8 3a 0a 00 00       	call   800cb2 <cprintf>
  800278:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  80027b:	e8 83 20 00 00       	call   802303 <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800280:	e8 64 20 00 00       	call   8022e9 <sys_lock_cons>
		Chose = 0 ;
  800285:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
		while (Chose != 'y' && Chose != 'n')
  800289:	eb 50                	jmp    8002db <_main+0x2a3>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  80028b:	83 ec 0c             	sub    $0xc,%esp
  80028e:	68 ba 33 80 00       	push   $0x8033ba
  800293:	e8 1a 0a 00 00       	call   800cb2 <cprintf>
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
  8002e7:	e8 17 20 00 00       	call   802303 <sys_unlock_cons>

	} while (Chose == 'y');
  8002ec:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002f0:	0f 84 52 fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002f6:	e8 6e 23 00 00       	call   802669 <inctst>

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
  80048d:	68 00 32 80 00       	push   $0x803200
  800492:	e8 1b 08 00 00       	call   800cb2 <cprintf>
  800497:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  80049a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80049d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8004a7:	01 d0                	add    %edx,%eax
  8004a9:	8b 00                	mov    (%eax),%eax
  8004ab:	83 ec 08             	sub    $0x8,%esp
  8004ae:	50                   	push   %eax
  8004af:	68 d8 33 80 00       	push   $0x8033d8
  8004b4:	e8 f9 07 00 00       	call   800cb2 <cprintf>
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
  8004dd:	68 4f 32 80 00       	push   $0x80324f
  8004e2:	e8 cb 07 00 00       	call   800cb2 <cprintf>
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
  800583:	e8 1c 18 00 00       	call   801da4 <malloc>
  800588:	83 c4 10             	add    $0x10,%esp
  80058b:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  80058e:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800591:	c1 e0 02             	shl    $0x2,%eax
  800594:	83 ec 0c             	sub    $0xc,%esp
  800597:	50                   	push   %eax
  800598:	e8 07 18 00 00       	call   801da4 <malloc>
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
  800756:	e8 d6 1c 00 00       	call   802431 <sys_cputc>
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
  800767:	e8 64 1b 00 00       	call   8022d0 <sys_cgetc>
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
  800790:	e8 cc 1d 00 00       	call   802561 <sys_getenvindex>
  800795:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800798:	8b 55 e0             	mov    -0x20(%ebp),%edx
  80079b:	89 d0                	mov    %edx,%eax
  80079d:	c1 e0 03             	shl    $0x3,%eax
  8007a0:	01 d0                	add    %edx,%eax
  8007a2:	c1 e0 07             	shl    $0x7,%eax
  8007a5:	29 d0                	sub    %edx,%eax
  8007a7:	c1 e0 02             	shl    $0x2,%eax
  8007aa:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8007af:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8007b4:	a1 24 40 80 00       	mov    0x804024,%eax
  8007b9:	8a 40 10             	mov    0x10(%eax),%al
  8007bc:	84 c0                	test   %al,%al
  8007be:	74 0d                	je     8007cd <libmain+0x49>
		binaryname = myEnv->prog_name;
  8007c0:	a1 24 40 80 00       	mov    0x804024,%eax
  8007c5:	83 c0 10             	add    $0x10,%eax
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
  8007f5:	0f 84 b7 01 00 00    	je     8009b2 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007fb:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800801:	bb 1c 35 80 00       	mov    $0x80351c,%ebx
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
  800839:	e8 23 1f 00 00       	call   802761 <sys_utilities>
  80083e:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800841:	e8 a3 1a 00 00       	call   8022e9 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  800846:	83 ec 0c             	sub    $0xc,%esp
  800849:	68 f8 33 80 00       	push   $0x8033f8
  80084e:	e8 5f 04 00 00       	call   800cb2 <cprintf>
  800853:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800856:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800859:	85 c0                	test   %eax,%eax
  80085b:	74 58                	je     8008b5 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80085d:	e8 1d 1f 00 00       	call   80277f <sys_get_optimal_num_faults>
  800862:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800865:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80086b:	bb 80 35 80 00       	mov    $0x803580,%ebx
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
  800898:	e8 c4 1e 00 00       	call   802761 <sys_utilities>
  80089d:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8008a0:	83 ec 08             	sub    $0x8,%esp
  8008a3:	ff 75 dc             	pushl  -0x24(%ebp)
  8008a6:	68 20 34 80 00       	push   $0x803420
  8008ab:	e8 02 04 00 00       	call   800cb2 <cprintf>
  8008b0:	83 c4 10             	add    $0x10,%esp
  8008b3:	eb 59                	jmp    80090e <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8008b5:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ba:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  8008c0:	a1 24 40 80 00       	mov    0x804024,%eax
  8008c5:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  8008cb:	83 ec 04             	sub    $0x4,%esp
  8008ce:	52                   	push   %edx
  8008cf:	50                   	push   %eax
  8008d0:	68 44 34 80 00       	push   $0x803444
  8008d5:	e8 d8 03 00 00       	call   800cb2 <cprintf>
  8008da:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8008dd:	a1 24 40 80 00       	mov    0x804024,%eax
  8008e2:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  8008e8:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ed:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  8008f3:	a1 24 40 80 00       	mov    0x804024,%eax
  8008f8:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8008fe:	51                   	push   %ecx
  8008ff:	52                   	push   %edx
  800900:	50                   	push   %eax
  800901:	68 6c 34 80 00       	push   $0x80346c
  800906:	e8 a7 03 00 00       	call   800cb2 <cprintf>
  80090b:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80090e:	a1 24 40 80 00       	mov    0x804024,%eax
  800913:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  800919:	83 ec 08             	sub    $0x8,%esp
  80091c:	50                   	push   %eax
  80091d:	68 c4 34 80 00       	push   $0x8034c4
  800922:	e8 8b 03 00 00       	call   800cb2 <cprintf>
  800927:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  80092a:	83 ec 0c             	sub    $0xc,%esp
  80092d:	68 d8 34 80 00       	push   $0x8034d8
  800932:	e8 7b 03 00 00       	call   800cb2 <cprintf>
  800937:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  80093a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800941:	eb 28                	jmp    80096b <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  800943:	a1 24 40 80 00       	mov    0x804024,%eax
  800948:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80094b:	81 c2 74 04 00 00    	add    $0x474,%edx
  800951:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800954:	83 ec 04             	sub    $0x4,%esp
  800957:	50                   	push   %eax
  800958:	ff 75 e4             	pushl  -0x1c(%ebp)
  80095b:	68 ef 34 80 00       	push   $0x8034ef
  800960:	e8 4d 03 00 00       	call   800cb2 <cprintf>
  800965:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800968:	ff 45 e4             	incl   -0x1c(%ebp)
  80096b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80096f:	7e d2                	jle    800943 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800971:	83 ec 0c             	sub    $0xc,%esp
  800974:	68 fe 34 80 00       	push   $0x8034fe
  800979:	e8 34 03 00 00       	call   800cb2 <cprintf>
  80097e:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800981:	a1 24 40 80 00       	mov    0x804024,%eax
  800986:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  80098c:	83 ec 08             	sub    $0x8,%esp
  80098f:	50                   	push   %eax
  800990:	68 02 35 80 00       	push   $0x803502
  800995:	e8 18 03 00 00       	call   800cb2 <cprintf>
  80099a:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80099d:	83 ec 0c             	sub    $0xc,%esp
  8009a0:	68 f8 33 80 00       	push   $0x8033f8
  8009a5:	e8 08 03 00 00       	call   800cb2 <cprintf>
  8009aa:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8009ad:	e8 51 19 00 00       	call   802303 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8009b2:	e8 1f 00 00 00       	call   8009d6 <exit>
}
  8009b7:	90                   	nop
  8009b8:	8d 65 f4             	lea    -0xc(%ebp),%esp
  8009bb:	5b                   	pop    %ebx
  8009bc:	5e                   	pop    %esi
  8009bd:	5f                   	pop    %edi
  8009be:	5d                   	pop    %ebp
  8009bf:	c3                   	ret    

008009c0 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  8009c0:	55                   	push   %ebp
  8009c1:	89 e5                	mov    %esp,%ebp
  8009c3:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  8009c6:	83 ec 0c             	sub    $0xc,%esp
  8009c9:	6a 00                	push   $0x0
  8009cb:	e8 5d 1b 00 00       	call   80252d <sys_destroy_env>
  8009d0:	83 c4 10             	add    $0x10,%esp
}
  8009d3:	90                   	nop
  8009d4:	c9                   	leave  
  8009d5:	c3                   	ret    

008009d6 <exit>:

void
exit(void)
{
  8009d6:	55                   	push   %ebp
  8009d7:	89 e5                	mov    %esp,%ebp
  8009d9:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009dc:	e8 b2 1b 00 00       	call   802593 <sys_exit_env>
}
  8009e1:	90                   	nop
  8009e2:	c9                   	leave  
  8009e3:	c3                   	ret    

008009e4 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009e4:	55                   	push   %ebp
  8009e5:	89 e5                	mov    %esp,%ebp
  8009e7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009ea:	8d 45 10             	lea    0x10(%ebp),%eax
  8009ed:	83 c0 04             	add    $0x4,%eax
  8009f0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009f3:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8009f8:	85 c0                	test   %eax,%eax
  8009fa:	74 16                	je     800a12 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009fc:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  800a01:	83 ec 08             	sub    $0x8,%esp
  800a04:	50                   	push   %eax
  800a05:	68 e4 35 80 00       	push   $0x8035e4
  800a0a:	e8 a3 02 00 00       	call   800cb2 <cprintf>
  800a0f:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800a12:	a1 04 40 80 00       	mov    0x804004,%eax
  800a17:	83 ec 0c             	sub    $0xc,%esp
  800a1a:	ff 75 0c             	pushl  0xc(%ebp)
  800a1d:	ff 75 08             	pushl  0x8(%ebp)
  800a20:	50                   	push   %eax
  800a21:	68 ec 35 80 00       	push   $0x8035ec
  800a26:	6a 74                	push   $0x74
  800a28:	e8 b2 02 00 00       	call   800cdf <cprintf_colored>
  800a2d:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a30:	8b 45 10             	mov    0x10(%ebp),%eax
  800a33:	83 ec 08             	sub    $0x8,%esp
  800a36:	ff 75 f4             	pushl  -0xc(%ebp)
  800a39:	50                   	push   %eax
  800a3a:	e8 04 02 00 00       	call   800c43 <vcprintf>
  800a3f:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a42:	83 ec 08             	sub    $0x8,%esp
  800a45:	6a 00                	push   $0x0
  800a47:	68 14 36 80 00       	push   $0x803614
  800a4c:	e8 f2 01 00 00       	call   800c43 <vcprintf>
  800a51:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a54:	e8 7d ff ff ff       	call   8009d6 <exit>

	// should not return here
	while (1) ;
  800a59:	eb fe                	jmp    800a59 <_panic+0x75>

00800a5b <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a5b:	55                   	push   %ebp
  800a5c:	89 e5                	mov    %esp,%ebp
  800a5e:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a61:	a1 24 40 80 00       	mov    0x804024,%eax
  800a66:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a6c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a6f:	39 c2                	cmp    %eax,%edx
  800a71:	74 14                	je     800a87 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a73:	83 ec 04             	sub    $0x4,%esp
  800a76:	68 18 36 80 00       	push   $0x803618
  800a7b:	6a 26                	push   $0x26
  800a7d:	68 64 36 80 00       	push   $0x803664
  800a82:	e8 5d ff ff ff       	call   8009e4 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a87:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a8e:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a95:	e9 c5 00 00 00       	jmp    800b5f <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a9a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a9d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800aa4:	8b 45 08             	mov    0x8(%ebp),%eax
  800aa7:	01 d0                	add    %edx,%eax
  800aa9:	8b 00                	mov    (%eax),%eax
  800aab:	85 c0                	test   %eax,%eax
  800aad:	75 08                	jne    800ab7 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800aaf:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800ab2:	e9 a5 00 00 00       	jmp    800b5c <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800ab7:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800abe:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800ac5:	eb 69                	jmp    800b30 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800ac7:	a1 24 40 80 00       	mov    0x804024,%eax
  800acc:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800ad2:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800ad5:	89 d0                	mov    %edx,%eax
  800ad7:	01 c0                	add    %eax,%eax
  800ad9:	01 d0                	add    %edx,%eax
  800adb:	c1 e0 03             	shl    $0x3,%eax
  800ade:	01 c8                	add    %ecx,%eax
  800ae0:	8a 40 04             	mov    0x4(%eax),%al
  800ae3:	84 c0                	test   %al,%al
  800ae5:	75 46                	jne    800b2d <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800ae7:	a1 24 40 80 00       	mov    0x804024,%eax
  800aec:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800af2:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800af5:	89 d0                	mov    %edx,%eax
  800af7:	01 c0                	add    %eax,%eax
  800af9:	01 d0                	add    %edx,%eax
  800afb:	c1 e0 03             	shl    $0x3,%eax
  800afe:	01 c8                	add    %ecx,%eax
  800b00:	8b 00                	mov    (%eax),%eax
  800b02:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800b05:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800b08:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800b0d:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800b0f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b12:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800b19:	8b 45 08             	mov    0x8(%ebp),%eax
  800b1c:	01 c8                	add    %ecx,%eax
  800b1e:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800b20:	39 c2                	cmp    %eax,%edx
  800b22:	75 09                	jne    800b2d <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800b24:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b2b:	eb 15                	jmp    800b42 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b2d:	ff 45 e8             	incl   -0x18(%ebp)
  800b30:	a1 24 40 80 00       	mov    0x804024,%eax
  800b35:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b3b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b3e:	39 c2                	cmp    %eax,%edx
  800b40:	77 85                	ja     800ac7 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b42:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b46:	75 14                	jne    800b5c <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b48:	83 ec 04             	sub    $0x4,%esp
  800b4b:	68 70 36 80 00       	push   $0x803670
  800b50:	6a 3a                	push   $0x3a
  800b52:	68 64 36 80 00       	push   $0x803664
  800b57:	e8 88 fe ff ff       	call   8009e4 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b5c:	ff 45 f0             	incl   -0x10(%ebp)
  800b5f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b62:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b65:	0f 8c 2f ff ff ff    	jl     800a9a <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b6b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b72:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b79:	eb 26                	jmp    800ba1 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b7b:	a1 24 40 80 00       	mov    0x804024,%eax
  800b80:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b86:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b89:	89 d0                	mov    %edx,%eax
  800b8b:	01 c0                	add    %eax,%eax
  800b8d:	01 d0                	add    %edx,%eax
  800b8f:	c1 e0 03             	shl    $0x3,%eax
  800b92:	01 c8                	add    %ecx,%eax
  800b94:	8a 40 04             	mov    0x4(%eax),%al
  800b97:	3c 01                	cmp    $0x1,%al
  800b99:	75 03                	jne    800b9e <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b9b:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b9e:	ff 45 e0             	incl   -0x20(%ebp)
  800ba1:	a1 24 40 80 00       	mov    0x804024,%eax
  800ba6:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800bac:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800baf:	39 c2                	cmp    %eax,%edx
  800bb1:	77 c8                	ja     800b7b <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800bb3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800bb6:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800bb9:	74 14                	je     800bcf <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800bbb:	83 ec 04             	sub    $0x4,%esp
  800bbe:	68 c4 36 80 00       	push   $0x8036c4
  800bc3:	6a 44                	push   $0x44
  800bc5:	68 64 36 80 00       	push   $0x803664
  800bca:	e8 15 fe ff ff       	call   8009e4 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800bcf:	90                   	nop
  800bd0:	c9                   	leave  
  800bd1:	c3                   	ret    

00800bd2 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800bd2:	55                   	push   %ebp
  800bd3:	89 e5                	mov    %esp,%ebp
  800bd5:	53                   	push   %ebx
  800bd6:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bd9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bdc:	8b 00                	mov    (%eax),%eax
  800bde:	8d 48 01             	lea    0x1(%eax),%ecx
  800be1:	8b 55 0c             	mov    0xc(%ebp),%edx
  800be4:	89 0a                	mov    %ecx,(%edx)
  800be6:	8b 55 08             	mov    0x8(%ebp),%edx
  800be9:	88 d1                	mov    %dl,%cl
  800beb:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bee:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800bf2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf5:	8b 00                	mov    (%eax),%eax
  800bf7:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bfc:	75 30                	jne    800c2e <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bfe:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800c04:	a0 40 40 80 00       	mov    0x804040,%al
  800c09:	0f b6 c0             	movzbl %al,%eax
  800c0c:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c0f:	8b 09                	mov    (%ecx),%ecx
  800c11:	89 cb                	mov    %ecx,%ebx
  800c13:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800c16:	83 c1 08             	add    $0x8,%ecx
  800c19:	52                   	push   %edx
  800c1a:	50                   	push   %eax
  800c1b:	53                   	push   %ebx
  800c1c:	51                   	push   %ecx
  800c1d:	e8 83 16 00 00       	call   8022a5 <sys_cputs>
  800c22:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800c25:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c28:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c2e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c31:	8b 40 04             	mov    0x4(%eax),%eax
  800c34:	8d 50 01             	lea    0x1(%eax),%edx
  800c37:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c3a:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c3d:	90                   	nop
  800c3e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c41:	c9                   	leave  
  800c42:	c3                   	ret    

00800c43 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c43:	55                   	push   %ebp
  800c44:	89 e5                	mov    %esp,%ebp
  800c46:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c4c:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c53:	00 00 00 
	b.cnt = 0;
  800c56:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c5d:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c60:	ff 75 0c             	pushl  0xc(%ebp)
  800c63:	ff 75 08             	pushl  0x8(%ebp)
  800c66:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c6c:	50                   	push   %eax
  800c6d:	68 d2 0b 80 00       	push   $0x800bd2
  800c72:	e8 5a 02 00 00       	call   800ed1 <vprintfmt>
  800c77:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c7a:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800c80:	a0 40 40 80 00       	mov    0x804040,%al
  800c85:	0f b6 c0             	movzbl %al,%eax
  800c88:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c8e:	52                   	push   %edx
  800c8f:	50                   	push   %eax
  800c90:	51                   	push   %ecx
  800c91:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c97:	83 c0 08             	add    $0x8,%eax
  800c9a:	50                   	push   %eax
  800c9b:	e8 05 16 00 00       	call   8022a5 <sys_cputs>
  800ca0:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800ca3:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800caa:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800cb0:	c9                   	leave  
  800cb1:	c3                   	ret    

00800cb2 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800cb2:	55                   	push   %ebp
  800cb3:	89 e5                	mov    %esp,%ebp
  800cb5:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cb8:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800cbf:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cc2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc8:	83 ec 08             	sub    $0x8,%esp
  800ccb:	ff 75 f4             	pushl  -0xc(%ebp)
  800cce:	50                   	push   %eax
  800ccf:	e8 6f ff ff ff       	call   800c43 <vcprintf>
  800cd4:	83 c4 10             	add    $0x10,%esp
  800cd7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800cda:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cdd:	c9                   	leave  
  800cde:	c3                   	ret    

00800cdf <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800cdf:	55                   	push   %ebp
  800ce0:	89 e5                	mov    %esp,%ebp
  800ce2:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800ce5:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cec:	8b 45 08             	mov    0x8(%ebp),%eax
  800cef:	c1 e0 08             	shl    $0x8,%eax
  800cf2:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800cf7:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cfa:	83 c0 04             	add    $0x4,%eax
  800cfd:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800d00:	8b 45 0c             	mov    0xc(%ebp),%eax
  800d03:	83 ec 08             	sub    $0x8,%esp
  800d06:	ff 75 f4             	pushl  -0xc(%ebp)
  800d09:	50                   	push   %eax
  800d0a:	e8 34 ff ff ff       	call   800c43 <vcprintf>
  800d0f:	83 c4 10             	add    $0x10,%esp
  800d12:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800d15:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800d1c:	07 00 00 

	return cnt;
  800d1f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d22:	c9                   	leave  
  800d23:	c3                   	ret    

00800d24 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800d24:	55                   	push   %ebp
  800d25:	89 e5                	mov    %esp,%ebp
  800d27:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800d2a:	e8 ba 15 00 00       	call   8022e9 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d2f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d32:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d35:	8b 45 08             	mov    0x8(%ebp),%eax
  800d38:	83 ec 08             	sub    $0x8,%esp
  800d3b:	ff 75 f4             	pushl  -0xc(%ebp)
  800d3e:	50                   	push   %eax
  800d3f:	e8 ff fe ff ff       	call   800c43 <vcprintf>
  800d44:	83 c4 10             	add    $0x10,%esp
  800d47:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d4a:	e8 b4 15 00 00       	call   802303 <sys_unlock_cons>
	return cnt;
  800d4f:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d52:	c9                   	leave  
  800d53:	c3                   	ret    

00800d54 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d54:	55                   	push   %ebp
  800d55:	89 e5                	mov    %esp,%ebp
  800d57:	53                   	push   %ebx
  800d58:	83 ec 14             	sub    $0x14,%esp
  800d5b:	8b 45 10             	mov    0x10(%ebp),%eax
  800d5e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d61:	8b 45 14             	mov    0x14(%ebp),%eax
  800d64:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d67:	8b 45 18             	mov    0x18(%ebp),%eax
  800d6a:	ba 00 00 00 00       	mov    $0x0,%edx
  800d6f:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d72:	77 55                	ja     800dc9 <printnum+0x75>
  800d74:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d77:	72 05                	jb     800d7e <printnum+0x2a>
  800d79:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d7c:	77 4b                	ja     800dc9 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d7e:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d81:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d84:	8b 45 18             	mov    0x18(%ebp),%eax
  800d87:	ba 00 00 00 00       	mov    $0x0,%edx
  800d8c:	52                   	push   %edx
  800d8d:	50                   	push   %eax
  800d8e:	ff 75 f4             	pushl  -0xc(%ebp)
  800d91:	ff 75 f0             	pushl  -0x10(%ebp)
  800d94:	e8 03 22 00 00       	call   802f9c <__udivdi3>
  800d99:	83 c4 10             	add    $0x10,%esp
  800d9c:	83 ec 04             	sub    $0x4,%esp
  800d9f:	ff 75 20             	pushl  0x20(%ebp)
  800da2:	53                   	push   %ebx
  800da3:	ff 75 18             	pushl  0x18(%ebp)
  800da6:	52                   	push   %edx
  800da7:	50                   	push   %eax
  800da8:	ff 75 0c             	pushl  0xc(%ebp)
  800dab:	ff 75 08             	pushl  0x8(%ebp)
  800dae:	e8 a1 ff ff ff       	call   800d54 <printnum>
  800db3:	83 c4 20             	add    $0x20,%esp
  800db6:	eb 1a                	jmp    800dd2 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800db8:	83 ec 08             	sub    $0x8,%esp
  800dbb:	ff 75 0c             	pushl  0xc(%ebp)
  800dbe:	ff 75 20             	pushl  0x20(%ebp)
  800dc1:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc4:	ff d0                	call   *%eax
  800dc6:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800dc9:	ff 4d 1c             	decl   0x1c(%ebp)
  800dcc:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800dd0:	7f e6                	jg     800db8 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800dd2:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800dd5:	bb 00 00 00 00       	mov    $0x0,%ebx
  800dda:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ddd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800de0:	53                   	push   %ebx
  800de1:	51                   	push   %ecx
  800de2:	52                   	push   %edx
  800de3:	50                   	push   %eax
  800de4:	e8 c3 22 00 00       	call   8030ac <__umoddi3>
  800de9:	83 c4 10             	add    $0x10,%esp
  800dec:	05 34 39 80 00       	add    $0x803934,%eax
  800df1:	8a 00                	mov    (%eax),%al
  800df3:	0f be c0             	movsbl %al,%eax
  800df6:	83 ec 08             	sub    $0x8,%esp
  800df9:	ff 75 0c             	pushl  0xc(%ebp)
  800dfc:	50                   	push   %eax
  800dfd:	8b 45 08             	mov    0x8(%ebp),%eax
  800e00:	ff d0                	call   *%eax
  800e02:	83 c4 10             	add    $0x10,%esp
}
  800e05:	90                   	nop
  800e06:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800e09:	c9                   	leave  
  800e0a:	c3                   	ret    

00800e0b <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800e0b:	55                   	push   %ebp
  800e0c:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e0e:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e12:	7e 1c                	jle    800e30 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800e14:	8b 45 08             	mov    0x8(%ebp),%eax
  800e17:	8b 00                	mov    (%eax),%eax
  800e19:	8d 50 08             	lea    0x8(%eax),%edx
  800e1c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1f:	89 10                	mov    %edx,(%eax)
  800e21:	8b 45 08             	mov    0x8(%ebp),%eax
  800e24:	8b 00                	mov    (%eax),%eax
  800e26:	83 e8 08             	sub    $0x8,%eax
  800e29:	8b 50 04             	mov    0x4(%eax),%edx
  800e2c:	8b 00                	mov    (%eax),%eax
  800e2e:	eb 40                	jmp    800e70 <getuint+0x65>
	else if (lflag)
  800e30:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e34:	74 1e                	je     800e54 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e36:	8b 45 08             	mov    0x8(%ebp),%eax
  800e39:	8b 00                	mov    (%eax),%eax
  800e3b:	8d 50 04             	lea    0x4(%eax),%edx
  800e3e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e41:	89 10                	mov    %edx,(%eax)
  800e43:	8b 45 08             	mov    0x8(%ebp),%eax
  800e46:	8b 00                	mov    (%eax),%eax
  800e48:	83 e8 04             	sub    $0x4,%eax
  800e4b:	8b 00                	mov    (%eax),%eax
  800e4d:	ba 00 00 00 00       	mov    $0x0,%edx
  800e52:	eb 1c                	jmp    800e70 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e54:	8b 45 08             	mov    0x8(%ebp),%eax
  800e57:	8b 00                	mov    (%eax),%eax
  800e59:	8d 50 04             	lea    0x4(%eax),%edx
  800e5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5f:	89 10                	mov    %edx,(%eax)
  800e61:	8b 45 08             	mov    0x8(%ebp),%eax
  800e64:	8b 00                	mov    (%eax),%eax
  800e66:	83 e8 04             	sub    $0x4,%eax
  800e69:	8b 00                	mov    (%eax),%eax
  800e6b:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e70:	5d                   	pop    %ebp
  800e71:	c3                   	ret    

00800e72 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e72:	55                   	push   %ebp
  800e73:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e75:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e79:	7e 1c                	jle    800e97 <getint+0x25>
		return va_arg(*ap, long long);
  800e7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7e:	8b 00                	mov    (%eax),%eax
  800e80:	8d 50 08             	lea    0x8(%eax),%edx
  800e83:	8b 45 08             	mov    0x8(%ebp),%eax
  800e86:	89 10                	mov    %edx,(%eax)
  800e88:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8b:	8b 00                	mov    (%eax),%eax
  800e8d:	83 e8 08             	sub    $0x8,%eax
  800e90:	8b 50 04             	mov    0x4(%eax),%edx
  800e93:	8b 00                	mov    (%eax),%eax
  800e95:	eb 38                	jmp    800ecf <getint+0x5d>
	else if (lflag)
  800e97:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e9b:	74 1a                	je     800eb7 <getint+0x45>
		return va_arg(*ap, long);
  800e9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea0:	8b 00                	mov    (%eax),%eax
  800ea2:	8d 50 04             	lea    0x4(%eax),%edx
  800ea5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea8:	89 10                	mov    %edx,(%eax)
  800eaa:	8b 45 08             	mov    0x8(%ebp),%eax
  800ead:	8b 00                	mov    (%eax),%eax
  800eaf:	83 e8 04             	sub    $0x4,%eax
  800eb2:	8b 00                	mov    (%eax),%eax
  800eb4:	99                   	cltd   
  800eb5:	eb 18                	jmp    800ecf <getint+0x5d>
	else
		return va_arg(*ap, int);
  800eb7:	8b 45 08             	mov    0x8(%ebp),%eax
  800eba:	8b 00                	mov    (%eax),%eax
  800ebc:	8d 50 04             	lea    0x4(%eax),%edx
  800ebf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec2:	89 10                	mov    %edx,(%eax)
  800ec4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec7:	8b 00                	mov    (%eax),%eax
  800ec9:	83 e8 04             	sub    $0x4,%eax
  800ecc:	8b 00                	mov    (%eax),%eax
  800ece:	99                   	cltd   
}
  800ecf:	5d                   	pop    %ebp
  800ed0:	c3                   	ret    

00800ed1 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800ed1:	55                   	push   %ebp
  800ed2:	89 e5                	mov    %esp,%ebp
  800ed4:	56                   	push   %esi
  800ed5:	53                   	push   %ebx
  800ed6:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ed9:	eb 17                	jmp    800ef2 <vprintfmt+0x21>
			if (ch == '\0')
  800edb:	85 db                	test   %ebx,%ebx
  800edd:	0f 84 c1 03 00 00    	je     8012a4 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800ee3:	83 ec 08             	sub    $0x8,%esp
  800ee6:	ff 75 0c             	pushl  0xc(%ebp)
  800ee9:	53                   	push   %ebx
  800eea:	8b 45 08             	mov    0x8(%ebp),%eax
  800eed:	ff d0                	call   *%eax
  800eef:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ef2:	8b 45 10             	mov    0x10(%ebp),%eax
  800ef5:	8d 50 01             	lea    0x1(%eax),%edx
  800ef8:	89 55 10             	mov    %edx,0x10(%ebp)
  800efb:	8a 00                	mov    (%eax),%al
  800efd:	0f b6 d8             	movzbl %al,%ebx
  800f00:	83 fb 25             	cmp    $0x25,%ebx
  800f03:	75 d6                	jne    800edb <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800f05:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800f09:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800f10:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800f17:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800f1e:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800f25:	8b 45 10             	mov    0x10(%ebp),%eax
  800f28:	8d 50 01             	lea    0x1(%eax),%edx
  800f2b:	89 55 10             	mov    %edx,0x10(%ebp)
  800f2e:	8a 00                	mov    (%eax),%al
  800f30:	0f b6 d8             	movzbl %al,%ebx
  800f33:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f36:	83 f8 5b             	cmp    $0x5b,%eax
  800f39:	0f 87 3d 03 00 00    	ja     80127c <vprintfmt+0x3ab>
  800f3f:	8b 04 85 58 39 80 00 	mov    0x803958(,%eax,4),%eax
  800f46:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f48:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f4c:	eb d7                	jmp    800f25 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f4e:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f52:	eb d1                	jmp    800f25 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f54:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f5b:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f5e:	89 d0                	mov    %edx,%eax
  800f60:	c1 e0 02             	shl    $0x2,%eax
  800f63:	01 d0                	add    %edx,%eax
  800f65:	01 c0                	add    %eax,%eax
  800f67:	01 d8                	add    %ebx,%eax
  800f69:	83 e8 30             	sub    $0x30,%eax
  800f6c:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f6f:	8b 45 10             	mov    0x10(%ebp),%eax
  800f72:	8a 00                	mov    (%eax),%al
  800f74:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f77:	83 fb 2f             	cmp    $0x2f,%ebx
  800f7a:	7e 3e                	jle    800fba <vprintfmt+0xe9>
  800f7c:	83 fb 39             	cmp    $0x39,%ebx
  800f7f:	7f 39                	jg     800fba <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f81:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f84:	eb d5                	jmp    800f5b <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f86:	8b 45 14             	mov    0x14(%ebp),%eax
  800f89:	83 c0 04             	add    $0x4,%eax
  800f8c:	89 45 14             	mov    %eax,0x14(%ebp)
  800f8f:	8b 45 14             	mov    0x14(%ebp),%eax
  800f92:	83 e8 04             	sub    $0x4,%eax
  800f95:	8b 00                	mov    (%eax),%eax
  800f97:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f9a:	eb 1f                	jmp    800fbb <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f9c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fa0:	79 83                	jns    800f25 <vprintfmt+0x54>
				width = 0;
  800fa2:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800fa9:	e9 77 ff ff ff       	jmp    800f25 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800fae:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800fb5:	e9 6b ff ff ff       	jmp    800f25 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800fba:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800fbb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800fbf:	0f 89 60 ff ff ff    	jns    800f25 <vprintfmt+0x54>
				width = precision, precision = -1;
  800fc5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800fc8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800fcb:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fd2:	e9 4e ff ff ff       	jmp    800f25 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800fd7:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800fda:	e9 46 ff ff ff       	jmp    800f25 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fdf:	8b 45 14             	mov    0x14(%ebp),%eax
  800fe2:	83 c0 04             	add    $0x4,%eax
  800fe5:	89 45 14             	mov    %eax,0x14(%ebp)
  800fe8:	8b 45 14             	mov    0x14(%ebp),%eax
  800feb:	83 e8 04             	sub    $0x4,%eax
  800fee:	8b 00                	mov    (%eax),%eax
  800ff0:	83 ec 08             	sub    $0x8,%esp
  800ff3:	ff 75 0c             	pushl  0xc(%ebp)
  800ff6:	50                   	push   %eax
  800ff7:	8b 45 08             	mov    0x8(%ebp),%eax
  800ffa:	ff d0                	call   *%eax
  800ffc:	83 c4 10             	add    $0x10,%esp
			break;
  800fff:	e9 9b 02 00 00       	jmp    80129f <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  801004:	8b 45 14             	mov    0x14(%ebp),%eax
  801007:	83 c0 04             	add    $0x4,%eax
  80100a:	89 45 14             	mov    %eax,0x14(%ebp)
  80100d:	8b 45 14             	mov    0x14(%ebp),%eax
  801010:	83 e8 04             	sub    $0x4,%eax
  801013:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  801015:	85 db                	test   %ebx,%ebx
  801017:	79 02                	jns    80101b <vprintfmt+0x14a>
				err = -err;
  801019:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  80101b:	83 fb 64             	cmp    $0x64,%ebx
  80101e:	7f 0b                	jg     80102b <vprintfmt+0x15a>
  801020:	8b 34 9d a0 37 80 00 	mov    0x8037a0(,%ebx,4),%esi
  801027:	85 f6                	test   %esi,%esi
  801029:	75 19                	jne    801044 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  80102b:	53                   	push   %ebx
  80102c:	68 45 39 80 00       	push   $0x803945
  801031:	ff 75 0c             	pushl  0xc(%ebp)
  801034:	ff 75 08             	pushl  0x8(%ebp)
  801037:	e8 70 02 00 00       	call   8012ac <printfmt>
  80103c:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  80103f:	e9 5b 02 00 00       	jmp    80129f <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801044:	56                   	push   %esi
  801045:	68 4e 39 80 00       	push   $0x80394e
  80104a:	ff 75 0c             	pushl  0xc(%ebp)
  80104d:	ff 75 08             	pushl  0x8(%ebp)
  801050:	e8 57 02 00 00       	call   8012ac <printfmt>
  801055:	83 c4 10             	add    $0x10,%esp
			break;
  801058:	e9 42 02 00 00       	jmp    80129f <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80105d:	8b 45 14             	mov    0x14(%ebp),%eax
  801060:	83 c0 04             	add    $0x4,%eax
  801063:	89 45 14             	mov    %eax,0x14(%ebp)
  801066:	8b 45 14             	mov    0x14(%ebp),%eax
  801069:	83 e8 04             	sub    $0x4,%eax
  80106c:	8b 30                	mov    (%eax),%esi
  80106e:	85 f6                	test   %esi,%esi
  801070:	75 05                	jne    801077 <vprintfmt+0x1a6>
				p = "(null)";
  801072:	be 51 39 80 00       	mov    $0x803951,%esi
			if (width > 0 && padc != '-')
  801077:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80107b:	7e 6d                	jle    8010ea <vprintfmt+0x219>
  80107d:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801081:	74 67                	je     8010ea <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801083:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801086:	83 ec 08             	sub    $0x8,%esp
  801089:	50                   	push   %eax
  80108a:	56                   	push   %esi
  80108b:	e8 1e 03 00 00       	call   8013ae <strnlen>
  801090:	83 c4 10             	add    $0x10,%esp
  801093:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801096:	eb 16                	jmp    8010ae <vprintfmt+0x1dd>
					putch(padc, putdat);
  801098:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80109c:	83 ec 08             	sub    $0x8,%esp
  80109f:	ff 75 0c             	pushl  0xc(%ebp)
  8010a2:	50                   	push   %eax
  8010a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a6:	ff d0                	call   *%eax
  8010a8:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  8010ab:	ff 4d e4             	decl   -0x1c(%ebp)
  8010ae:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010b2:	7f e4                	jg     801098 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010b4:	eb 34                	jmp    8010ea <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  8010b6:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8010ba:	74 1c                	je     8010d8 <vprintfmt+0x207>
  8010bc:	83 fb 1f             	cmp    $0x1f,%ebx
  8010bf:	7e 05                	jle    8010c6 <vprintfmt+0x1f5>
  8010c1:	83 fb 7e             	cmp    $0x7e,%ebx
  8010c4:	7e 12                	jle    8010d8 <vprintfmt+0x207>
					putch('?', putdat);
  8010c6:	83 ec 08             	sub    $0x8,%esp
  8010c9:	ff 75 0c             	pushl  0xc(%ebp)
  8010cc:	6a 3f                	push   $0x3f
  8010ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8010d1:	ff d0                	call   *%eax
  8010d3:	83 c4 10             	add    $0x10,%esp
  8010d6:	eb 0f                	jmp    8010e7 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010d8:	83 ec 08             	sub    $0x8,%esp
  8010db:	ff 75 0c             	pushl  0xc(%ebp)
  8010de:	53                   	push   %ebx
  8010df:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e2:	ff d0                	call   *%eax
  8010e4:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010e7:	ff 4d e4             	decl   -0x1c(%ebp)
  8010ea:	89 f0                	mov    %esi,%eax
  8010ec:	8d 70 01             	lea    0x1(%eax),%esi
  8010ef:	8a 00                	mov    (%eax),%al
  8010f1:	0f be d8             	movsbl %al,%ebx
  8010f4:	85 db                	test   %ebx,%ebx
  8010f6:	74 24                	je     80111c <vprintfmt+0x24b>
  8010f8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010fc:	78 b8                	js     8010b6 <vprintfmt+0x1e5>
  8010fe:	ff 4d e0             	decl   -0x20(%ebp)
  801101:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801105:	79 af                	jns    8010b6 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801107:	eb 13                	jmp    80111c <vprintfmt+0x24b>
				putch(' ', putdat);
  801109:	83 ec 08             	sub    $0x8,%esp
  80110c:	ff 75 0c             	pushl  0xc(%ebp)
  80110f:	6a 20                	push   $0x20
  801111:	8b 45 08             	mov    0x8(%ebp),%eax
  801114:	ff d0                	call   *%eax
  801116:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801119:	ff 4d e4             	decl   -0x1c(%ebp)
  80111c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801120:	7f e7                	jg     801109 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  801122:	e9 78 01 00 00       	jmp    80129f <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  801127:	83 ec 08             	sub    $0x8,%esp
  80112a:	ff 75 e8             	pushl  -0x18(%ebp)
  80112d:	8d 45 14             	lea    0x14(%ebp),%eax
  801130:	50                   	push   %eax
  801131:	e8 3c fd ff ff       	call   800e72 <getint>
  801136:	83 c4 10             	add    $0x10,%esp
  801139:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80113c:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  80113f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801142:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801145:	85 d2                	test   %edx,%edx
  801147:	79 23                	jns    80116c <vprintfmt+0x29b>
				putch('-', putdat);
  801149:	83 ec 08             	sub    $0x8,%esp
  80114c:	ff 75 0c             	pushl  0xc(%ebp)
  80114f:	6a 2d                	push   $0x2d
  801151:	8b 45 08             	mov    0x8(%ebp),%eax
  801154:	ff d0                	call   *%eax
  801156:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801159:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80115c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80115f:	f7 d8                	neg    %eax
  801161:	83 d2 00             	adc    $0x0,%edx
  801164:	f7 da                	neg    %edx
  801166:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801169:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80116c:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801173:	e9 bc 00 00 00       	jmp    801234 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801178:	83 ec 08             	sub    $0x8,%esp
  80117b:	ff 75 e8             	pushl  -0x18(%ebp)
  80117e:	8d 45 14             	lea    0x14(%ebp),%eax
  801181:	50                   	push   %eax
  801182:	e8 84 fc ff ff       	call   800e0b <getuint>
  801187:	83 c4 10             	add    $0x10,%esp
  80118a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80118d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801190:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801197:	e9 98 00 00 00       	jmp    801234 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80119c:	83 ec 08             	sub    $0x8,%esp
  80119f:	ff 75 0c             	pushl  0xc(%ebp)
  8011a2:	6a 58                	push   $0x58
  8011a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a7:	ff d0                	call   *%eax
  8011a9:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8011ac:	83 ec 08             	sub    $0x8,%esp
  8011af:	ff 75 0c             	pushl  0xc(%ebp)
  8011b2:	6a 58                	push   $0x58
  8011b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b7:	ff d0                	call   *%eax
  8011b9:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  8011bc:	83 ec 08             	sub    $0x8,%esp
  8011bf:	ff 75 0c             	pushl  0xc(%ebp)
  8011c2:	6a 58                	push   $0x58
  8011c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c7:	ff d0                	call   *%eax
  8011c9:	83 c4 10             	add    $0x10,%esp
			break;
  8011cc:	e9 ce 00 00 00       	jmp    80129f <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011d1:	83 ec 08             	sub    $0x8,%esp
  8011d4:	ff 75 0c             	pushl  0xc(%ebp)
  8011d7:	6a 30                	push   $0x30
  8011d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011dc:	ff d0                	call   *%eax
  8011de:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011e1:	83 ec 08             	sub    $0x8,%esp
  8011e4:	ff 75 0c             	pushl  0xc(%ebp)
  8011e7:	6a 78                	push   $0x78
  8011e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8011ec:	ff d0                	call   *%eax
  8011ee:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011f1:	8b 45 14             	mov    0x14(%ebp),%eax
  8011f4:	83 c0 04             	add    $0x4,%eax
  8011f7:	89 45 14             	mov    %eax,0x14(%ebp)
  8011fa:	8b 45 14             	mov    0x14(%ebp),%eax
  8011fd:	83 e8 04             	sub    $0x4,%eax
  801200:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801202:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801205:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80120c:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801213:	eb 1f                	jmp    801234 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801215:	83 ec 08             	sub    $0x8,%esp
  801218:	ff 75 e8             	pushl  -0x18(%ebp)
  80121b:	8d 45 14             	lea    0x14(%ebp),%eax
  80121e:	50                   	push   %eax
  80121f:	e8 e7 fb ff ff       	call   800e0b <getuint>
  801224:	83 c4 10             	add    $0x10,%esp
  801227:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80122a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  80122d:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801234:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801238:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80123b:	83 ec 04             	sub    $0x4,%esp
  80123e:	52                   	push   %edx
  80123f:	ff 75 e4             	pushl  -0x1c(%ebp)
  801242:	50                   	push   %eax
  801243:	ff 75 f4             	pushl  -0xc(%ebp)
  801246:	ff 75 f0             	pushl  -0x10(%ebp)
  801249:	ff 75 0c             	pushl  0xc(%ebp)
  80124c:	ff 75 08             	pushl  0x8(%ebp)
  80124f:	e8 00 fb ff ff       	call   800d54 <printnum>
  801254:	83 c4 20             	add    $0x20,%esp
			break;
  801257:	eb 46                	jmp    80129f <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801259:	83 ec 08             	sub    $0x8,%esp
  80125c:	ff 75 0c             	pushl  0xc(%ebp)
  80125f:	53                   	push   %ebx
  801260:	8b 45 08             	mov    0x8(%ebp),%eax
  801263:	ff d0                	call   *%eax
  801265:	83 c4 10             	add    $0x10,%esp
			break;
  801268:	eb 35                	jmp    80129f <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80126a:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801271:	eb 2c                	jmp    80129f <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801273:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  80127a:	eb 23                	jmp    80129f <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80127c:	83 ec 08             	sub    $0x8,%esp
  80127f:	ff 75 0c             	pushl  0xc(%ebp)
  801282:	6a 25                	push   $0x25
  801284:	8b 45 08             	mov    0x8(%ebp),%eax
  801287:	ff d0                	call   *%eax
  801289:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80128c:	ff 4d 10             	decl   0x10(%ebp)
  80128f:	eb 03                	jmp    801294 <vprintfmt+0x3c3>
  801291:	ff 4d 10             	decl   0x10(%ebp)
  801294:	8b 45 10             	mov    0x10(%ebp),%eax
  801297:	48                   	dec    %eax
  801298:	8a 00                	mov    (%eax),%al
  80129a:	3c 25                	cmp    $0x25,%al
  80129c:	75 f3                	jne    801291 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80129e:	90                   	nop
		}
	}
  80129f:	e9 35 fc ff ff       	jmp    800ed9 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8012a4:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8012a5:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8012a8:	5b                   	pop    %ebx
  8012a9:	5e                   	pop    %esi
  8012aa:	5d                   	pop    %ebp
  8012ab:	c3                   	ret    

008012ac <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8012ac:	55                   	push   %ebp
  8012ad:	89 e5                	mov    %esp,%ebp
  8012af:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8012b2:	8d 45 10             	lea    0x10(%ebp),%eax
  8012b5:	83 c0 04             	add    $0x4,%eax
  8012b8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  8012bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8012be:	ff 75 f4             	pushl  -0xc(%ebp)
  8012c1:	50                   	push   %eax
  8012c2:	ff 75 0c             	pushl  0xc(%ebp)
  8012c5:	ff 75 08             	pushl  0x8(%ebp)
  8012c8:	e8 04 fc ff ff       	call   800ed1 <vprintfmt>
  8012cd:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012d0:	90                   	nop
  8012d1:	c9                   	leave  
  8012d2:	c3                   	ret    

008012d3 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012d3:	55                   	push   %ebp
  8012d4:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d9:	8b 40 08             	mov    0x8(%eax),%eax
  8012dc:	8d 50 01             	lea    0x1(%eax),%edx
  8012df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e2:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e8:	8b 10                	mov    (%eax),%edx
  8012ea:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ed:	8b 40 04             	mov    0x4(%eax),%eax
  8012f0:	39 c2                	cmp    %eax,%edx
  8012f2:	73 12                	jae    801306 <sprintputch+0x33>
		*b->buf++ = ch;
  8012f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f7:	8b 00                	mov    (%eax),%eax
  8012f9:	8d 48 01             	lea    0x1(%eax),%ecx
  8012fc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012ff:	89 0a                	mov    %ecx,(%edx)
  801301:	8b 55 08             	mov    0x8(%ebp),%edx
  801304:	88 10                	mov    %dl,(%eax)
}
  801306:	90                   	nop
  801307:	5d                   	pop    %ebp
  801308:	c3                   	ret    

00801309 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801309:	55                   	push   %ebp
  80130a:	89 e5                	mov    %esp,%ebp
  80130c:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80130f:	8b 45 08             	mov    0x8(%ebp),%eax
  801312:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801315:	8b 45 0c             	mov    0xc(%ebp),%eax
  801318:	8d 50 ff             	lea    -0x1(%eax),%edx
  80131b:	8b 45 08             	mov    0x8(%ebp),%eax
  80131e:	01 d0                	add    %edx,%eax
  801320:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801323:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80132a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80132e:	74 06                	je     801336 <vsnprintf+0x2d>
  801330:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801334:	7f 07                	jg     80133d <vsnprintf+0x34>
		return -E_INVAL;
  801336:	b8 03 00 00 00       	mov    $0x3,%eax
  80133b:	eb 20                	jmp    80135d <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  80133d:	ff 75 14             	pushl  0x14(%ebp)
  801340:	ff 75 10             	pushl  0x10(%ebp)
  801343:	8d 45 ec             	lea    -0x14(%ebp),%eax
  801346:	50                   	push   %eax
  801347:	68 d3 12 80 00       	push   $0x8012d3
  80134c:	e8 80 fb ff ff       	call   800ed1 <vprintfmt>
  801351:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801354:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801357:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80135a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80135d:	c9                   	leave  
  80135e:	c3                   	ret    

0080135f <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80135f:	55                   	push   %ebp
  801360:	89 e5                	mov    %esp,%ebp
  801362:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801365:	8d 45 10             	lea    0x10(%ebp),%eax
  801368:	83 c0 04             	add    $0x4,%eax
  80136b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80136e:	8b 45 10             	mov    0x10(%ebp),%eax
  801371:	ff 75 f4             	pushl  -0xc(%ebp)
  801374:	50                   	push   %eax
  801375:	ff 75 0c             	pushl  0xc(%ebp)
  801378:	ff 75 08             	pushl  0x8(%ebp)
  80137b:	e8 89 ff ff ff       	call   801309 <vsnprintf>
  801380:	83 c4 10             	add    $0x10,%esp
  801383:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801386:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801389:	c9                   	leave  
  80138a:	c3                   	ret    

0080138b <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80138b:	55                   	push   %ebp
  80138c:	89 e5                	mov    %esp,%ebp
  80138e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801391:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801398:	eb 06                	jmp    8013a0 <strlen+0x15>
		n++;
  80139a:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80139d:	ff 45 08             	incl   0x8(%ebp)
  8013a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a3:	8a 00                	mov    (%eax),%al
  8013a5:	84 c0                	test   %al,%al
  8013a7:	75 f1                	jne    80139a <strlen+0xf>
		n++;
	return n;
  8013a9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013ac:	c9                   	leave  
  8013ad:	c3                   	ret    

008013ae <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8013ae:	55                   	push   %ebp
  8013af:	89 e5                	mov    %esp,%ebp
  8013b1:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013b4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013bb:	eb 09                	jmp    8013c6 <strnlen+0x18>
		n++;
  8013bd:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8013c0:	ff 45 08             	incl   0x8(%ebp)
  8013c3:	ff 4d 0c             	decl   0xc(%ebp)
  8013c6:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013ca:	74 09                	je     8013d5 <strnlen+0x27>
  8013cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cf:	8a 00                	mov    (%eax),%al
  8013d1:	84 c0                	test   %al,%al
  8013d3:	75 e8                	jne    8013bd <strnlen+0xf>
		n++;
	return n;
  8013d5:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013d8:	c9                   	leave  
  8013d9:	c3                   	ret    

008013da <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013da:	55                   	push   %ebp
  8013db:	89 e5                	mov    %esp,%ebp
  8013dd:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8013e6:	90                   	nop
  8013e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ea:	8d 50 01             	lea    0x1(%eax),%edx
  8013ed:	89 55 08             	mov    %edx,0x8(%ebp)
  8013f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013f3:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013f6:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013f9:	8a 12                	mov    (%edx),%dl
  8013fb:	88 10                	mov    %dl,(%eax)
  8013fd:	8a 00                	mov    (%eax),%al
  8013ff:	84 c0                	test   %al,%al
  801401:	75 e4                	jne    8013e7 <strcpy+0xd>
		/* do nothing */;
	return ret;
  801403:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801406:	c9                   	leave  
  801407:	c3                   	ret    

00801408 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801408:	55                   	push   %ebp
  801409:	89 e5                	mov    %esp,%ebp
  80140b:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80140e:	8b 45 08             	mov    0x8(%ebp),%eax
  801411:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801414:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80141b:	eb 1f                	jmp    80143c <strncpy+0x34>
		*dst++ = *src;
  80141d:	8b 45 08             	mov    0x8(%ebp),%eax
  801420:	8d 50 01             	lea    0x1(%eax),%edx
  801423:	89 55 08             	mov    %edx,0x8(%ebp)
  801426:	8b 55 0c             	mov    0xc(%ebp),%edx
  801429:	8a 12                	mov    (%edx),%dl
  80142b:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  80142d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801430:	8a 00                	mov    (%eax),%al
  801432:	84 c0                	test   %al,%al
  801434:	74 03                	je     801439 <strncpy+0x31>
			src++;
  801436:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801439:	ff 45 fc             	incl   -0x4(%ebp)
  80143c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80143f:	3b 45 10             	cmp    0x10(%ebp),%eax
  801442:	72 d9                	jb     80141d <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801444:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801447:	c9                   	leave  
  801448:	c3                   	ret    

00801449 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801449:	55                   	push   %ebp
  80144a:	89 e5                	mov    %esp,%ebp
  80144c:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  80144f:	8b 45 08             	mov    0x8(%ebp),%eax
  801452:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801455:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801459:	74 30                	je     80148b <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80145b:	eb 16                	jmp    801473 <strlcpy+0x2a>
			*dst++ = *src++;
  80145d:	8b 45 08             	mov    0x8(%ebp),%eax
  801460:	8d 50 01             	lea    0x1(%eax),%edx
  801463:	89 55 08             	mov    %edx,0x8(%ebp)
  801466:	8b 55 0c             	mov    0xc(%ebp),%edx
  801469:	8d 4a 01             	lea    0x1(%edx),%ecx
  80146c:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80146f:	8a 12                	mov    (%edx),%dl
  801471:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801473:	ff 4d 10             	decl   0x10(%ebp)
  801476:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80147a:	74 09                	je     801485 <strlcpy+0x3c>
  80147c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80147f:	8a 00                	mov    (%eax),%al
  801481:	84 c0                	test   %al,%al
  801483:	75 d8                	jne    80145d <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801485:	8b 45 08             	mov    0x8(%ebp),%eax
  801488:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80148b:	8b 55 08             	mov    0x8(%ebp),%edx
  80148e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801491:	29 c2                	sub    %eax,%edx
  801493:	89 d0                	mov    %edx,%eax
}
  801495:	c9                   	leave  
  801496:	c3                   	ret    

00801497 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801497:	55                   	push   %ebp
  801498:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80149a:	eb 06                	jmp    8014a2 <strcmp+0xb>
		p++, q++;
  80149c:	ff 45 08             	incl   0x8(%ebp)
  80149f:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8014a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a5:	8a 00                	mov    (%eax),%al
  8014a7:	84 c0                	test   %al,%al
  8014a9:	74 0e                	je     8014b9 <strcmp+0x22>
  8014ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ae:	8a 10                	mov    (%eax),%dl
  8014b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b3:	8a 00                	mov    (%eax),%al
  8014b5:	38 c2                	cmp    %al,%dl
  8014b7:	74 e3                	je     80149c <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  8014b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bc:	8a 00                	mov    (%eax),%al
  8014be:	0f b6 d0             	movzbl %al,%edx
  8014c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c4:	8a 00                	mov    (%eax),%al
  8014c6:	0f b6 c0             	movzbl %al,%eax
  8014c9:	29 c2                	sub    %eax,%edx
  8014cb:	89 d0                	mov    %edx,%eax
}
  8014cd:	5d                   	pop    %ebp
  8014ce:	c3                   	ret    

008014cf <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8014cf:	55                   	push   %ebp
  8014d0:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8014d2:	eb 09                	jmp    8014dd <strncmp+0xe>
		n--, p++, q++;
  8014d4:	ff 4d 10             	decl   0x10(%ebp)
  8014d7:	ff 45 08             	incl   0x8(%ebp)
  8014da:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014dd:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014e1:	74 17                	je     8014fa <strncmp+0x2b>
  8014e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e6:	8a 00                	mov    (%eax),%al
  8014e8:	84 c0                	test   %al,%al
  8014ea:	74 0e                	je     8014fa <strncmp+0x2b>
  8014ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ef:	8a 10                	mov    (%eax),%dl
  8014f1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f4:	8a 00                	mov    (%eax),%al
  8014f6:	38 c2                	cmp    %al,%dl
  8014f8:	74 da                	je     8014d4 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014fa:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014fe:	75 07                	jne    801507 <strncmp+0x38>
		return 0;
  801500:	b8 00 00 00 00       	mov    $0x0,%eax
  801505:	eb 14                	jmp    80151b <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801507:	8b 45 08             	mov    0x8(%ebp),%eax
  80150a:	8a 00                	mov    (%eax),%al
  80150c:	0f b6 d0             	movzbl %al,%edx
  80150f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801512:	8a 00                	mov    (%eax),%al
  801514:	0f b6 c0             	movzbl %al,%eax
  801517:	29 c2                	sub    %eax,%edx
  801519:	89 d0                	mov    %edx,%eax
}
  80151b:	5d                   	pop    %ebp
  80151c:	c3                   	ret    

0080151d <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  80151d:	55                   	push   %ebp
  80151e:	89 e5                	mov    %esp,%ebp
  801520:	83 ec 04             	sub    $0x4,%esp
  801523:	8b 45 0c             	mov    0xc(%ebp),%eax
  801526:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801529:	eb 12                	jmp    80153d <strchr+0x20>
		if (*s == c)
  80152b:	8b 45 08             	mov    0x8(%ebp),%eax
  80152e:	8a 00                	mov    (%eax),%al
  801530:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801533:	75 05                	jne    80153a <strchr+0x1d>
			return (char *) s;
  801535:	8b 45 08             	mov    0x8(%ebp),%eax
  801538:	eb 11                	jmp    80154b <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80153a:	ff 45 08             	incl   0x8(%ebp)
  80153d:	8b 45 08             	mov    0x8(%ebp),%eax
  801540:	8a 00                	mov    (%eax),%al
  801542:	84 c0                	test   %al,%al
  801544:	75 e5                	jne    80152b <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801546:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80154b:	c9                   	leave  
  80154c:	c3                   	ret    

0080154d <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  80154d:	55                   	push   %ebp
  80154e:	89 e5                	mov    %esp,%ebp
  801550:	83 ec 04             	sub    $0x4,%esp
  801553:	8b 45 0c             	mov    0xc(%ebp),%eax
  801556:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801559:	eb 0d                	jmp    801568 <strfind+0x1b>
		if (*s == c)
  80155b:	8b 45 08             	mov    0x8(%ebp),%eax
  80155e:	8a 00                	mov    (%eax),%al
  801560:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801563:	74 0e                	je     801573 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801565:	ff 45 08             	incl   0x8(%ebp)
  801568:	8b 45 08             	mov    0x8(%ebp),%eax
  80156b:	8a 00                	mov    (%eax),%al
  80156d:	84 c0                	test   %al,%al
  80156f:	75 ea                	jne    80155b <strfind+0xe>
  801571:	eb 01                	jmp    801574 <strfind+0x27>
		if (*s == c)
			break;
  801573:	90                   	nop
	return (char *) s;
  801574:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801577:	c9                   	leave  
  801578:	c3                   	ret    

00801579 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801579:	55                   	push   %ebp
  80157a:	89 e5                	mov    %esp,%ebp
  80157c:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80157f:	8b 45 08             	mov    0x8(%ebp),%eax
  801582:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801585:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801589:	76 63                	jbe    8015ee <memset+0x75>
		uint64 data_block = c;
  80158b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80158e:	99                   	cltd   
  80158f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801592:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801595:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801598:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80159b:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80159f:	c1 e0 08             	shl    $0x8,%eax
  8015a2:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015a5:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8015a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015ab:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015ae:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8015b2:	c1 e0 10             	shl    $0x10,%eax
  8015b5:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015b8:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  8015bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015be:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015c1:	89 c2                	mov    %eax,%edx
  8015c3:	b8 00 00 00 00       	mov    $0x0,%eax
  8015c8:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015cb:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8015ce:	eb 18                	jmp    8015e8 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8015d0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015d3:	8d 41 08             	lea    0x8(%ecx),%eax
  8015d6:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015dc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015df:	89 01                	mov    %eax,(%ecx)
  8015e1:	89 51 04             	mov    %edx,0x4(%ecx)
  8015e4:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8015e8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015ec:	77 e2                	ja     8015d0 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015ee:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015f2:	74 23                	je     801617 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015f4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015f7:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015fa:	eb 0e                	jmp    80160a <memset+0x91>
			*p8++ = (uint8)c;
  8015fc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015ff:	8d 50 01             	lea    0x1(%eax),%edx
  801602:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801605:	8b 55 0c             	mov    0xc(%ebp),%edx
  801608:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80160a:	8b 45 10             	mov    0x10(%ebp),%eax
  80160d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801610:	89 55 10             	mov    %edx,0x10(%ebp)
  801613:	85 c0                	test   %eax,%eax
  801615:	75 e5                	jne    8015fc <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  801617:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80161a:	c9                   	leave  
  80161b:	c3                   	ret    

0080161c <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  80161c:	55                   	push   %ebp
  80161d:	89 e5                	mov    %esp,%ebp
  80161f:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801622:	8b 45 0c             	mov    0xc(%ebp),%eax
  801625:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801628:	8b 45 08             	mov    0x8(%ebp),%eax
  80162b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  80162e:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801632:	76 24                	jbe    801658 <memcpy+0x3c>
		while(n >= 8){
  801634:	eb 1c                	jmp    801652 <memcpy+0x36>
			*d64 = *s64;
  801636:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801639:	8b 50 04             	mov    0x4(%eax),%edx
  80163c:	8b 00                	mov    (%eax),%eax
  80163e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801641:	89 01                	mov    %eax,(%ecx)
  801643:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801646:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80164a:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  80164e:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801652:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801656:	77 de                	ja     801636 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801658:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80165c:	74 31                	je     80168f <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80165e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801661:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801664:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801667:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80166a:	eb 16                	jmp    801682 <memcpy+0x66>
			*d8++ = *s8++;
  80166c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80166f:	8d 50 01             	lea    0x1(%eax),%edx
  801672:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801675:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801678:	8d 4a 01             	lea    0x1(%edx),%ecx
  80167b:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80167e:	8a 12                	mov    (%edx),%dl
  801680:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801682:	8b 45 10             	mov    0x10(%ebp),%eax
  801685:	8d 50 ff             	lea    -0x1(%eax),%edx
  801688:	89 55 10             	mov    %edx,0x10(%ebp)
  80168b:	85 c0                	test   %eax,%eax
  80168d:	75 dd                	jne    80166c <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80168f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801692:	c9                   	leave  
  801693:	c3                   	ret    

00801694 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801694:	55                   	push   %ebp
  801695:	89 e5                	mov    %esp,%ebp
  801697:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80169a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80169d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8016a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8016a6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016a9:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016ac:	73 50                	jae    8016fe <memmove+0x6a>
  8016ae:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b4:	01 d0                	add    %edx,%eax
  8016b6:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8016b9:	76 43                	jbe    8016fe <memmove+0x6a>
		s += n;
  8016bb:	8b 45 10             	mov    0x10(%ebp),%eax
  8016be:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  8016c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8016c4:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  8016c7:	eb 10                	jmp    8016d9 <memmove+0x45>
			*--d = *--s;
  8016c9:	ff 4d f8             	decl   -0x8(%ebp)
  8016cc:	ff 4d fc             	decl   -0x4(%ebp)
  8016cf:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016d2:	8a 10                	mov    (%eax),%dl
  8016d4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016d7:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016d9:	8b 45 10             	mov    0x10(%ebp),%eax
  8016dc:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016df:	89 55 10             	mov    %edx,0x10(%ebp)
  8016e2:	85 c0                	test   %eax,%eax
  8016e4:	75 e3                	jne    8016c9 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8016e6:	eb 23                	jmp    80170b <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8016e8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016eb:	8d 50 01             	lea    0x1(%eax),%edx
  8016ee:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016f1:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016f4:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016f7:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016fa:	8a 12                	mov    (%edx),%dl
  8016fc:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016fe:	8b 45 10             	mov    0x10(%ebp),%eax
  801701:	8d 50 ff             	lea    -0x1(%eax),%edx
  801704:	89 55 10             	mov    %edx,0x10(%ebp)
  801707:	85 c0                	test   %eax,%eax
  801709:	75 dd                	jne    8016e8 <memmove+0x54>
			*d++ = *s++;

	return dst;
  80170b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80170e:	c9                   	leave  
  80170f:	c3                   	ret    

00801710 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801710:	55                   	push   %ebp
  801711:	89 e5                	mov    %esp,%ebp
  801713:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  801716:	8b 45 08             	mov    0x8(%ebp),%eax
  801719:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  80171c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80171f:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801722:	eb 2a                	jmp    80174e <memcmp+0x3e>
		if (*s1 != *s2)
  801724:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801727:	8a 10                	mov    (%eax),%dl
  801729:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80172c:	8a 00                	mov    (%eax),%al
  80172e:	38 c2                	cmp    %al,%dl
  801730:	74 16                	je     801748 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801732:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801735:	8a 00                	mov    (%eax),%al
  801737:	0f b6 d0             	movzbl %al,%edx
  80173a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80173d:	8a 00                	mov    (%eax),%al
  80173f:	0f b6 c0             	movzbl %al,%eax
  801742:	29 c2                	sub    %eax,%edx
  801744:	89 d0                	mov    %edx,%eax
  801746:	eb 18                	jmp    801760 <memcmp+0x50>
		s1++, s2++;
  801748:	ff 45 fc             	incl   -0x4(%ebp)
  80174b:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  80174e:	8b 45 10             	mov    0x10(%ebp),%eax
  801751:	8d 50 ff             	lea    -0x1(%eax),%edx
  801754:	89 55 10             	mov    %edx,0x10(%ebp)
  801757:	85 c0                	test   %eax,%eax
  801759:	75 c9                	jne    801724 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80175b:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801760:	c9                   	leave  
  801761:	c3                   	ret    

00801762 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801762:	55                   	push   %ebp
  801763:	89 e5                	mov    %esp,%ebp
  801765:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801768:	8b 55 08             	mov    0x8(%ebp),%edx
  80176b:	8b 45 10             	mov    0x10(%ebp),%eax
  80176e:	01 d0                	add    %edx,%eax
  801770:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801773:	eb 15                	jmp    80178a <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801775:	8b 45 08             	mov    0x8(%ebp),%eax
  801778:	8a 00                	mov    (%eax),%al
  80177a:	0f b6 d0             	movzbl %al,%edx
  80177d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801780:	0f b6 c0             	movzbl %al,%eax
  801783:	39 c2                	cmp    %eax,%edx
  801785:	74 0d                	je     801794 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801787:	ff 45 08             	incl   0x8(%ebp)
  80178a:	8b 45 08             	mov    0x8(%ebp),%eax
  80178d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801790:	72 e3                	jb     801775 <memfind+0x13>
  801792:	eb 01                	jmp    801795 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801794:	90                   	nop
	return (void *) s;
  801795:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801798:	c9                   	leave  
  801799:	c3                   	ret    

0080179a <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80179a:	55                   	push   %ebp
  80179b:	89 e5                	mov    %esp,%ebp
  80179d:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8017a0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8017a7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017ae:	eb 03                	jmp    8017b3 <strtol+0x19>
		s++;
  8017b0:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8017b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b6:	8a 00                	mov    (%eax),%al
  8017b8:	3c 20                	cmp    $0x20,%al
  8017ba:	74 f4                	je     8017b0 <strtol+0x16>
  8017bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bf:	8a 00                	mov    (%eax),%al
  8017c1:	3c 09                	cmp    $0x9,%al
  8017c3:	74 eb                	je     8017b0 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  8017c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c8:	8a 00                	mov    (%eax),%al
  8017ca:	3c 2b                	cmp    $0x2b,%al
  8017cc:	75 05                	jne    8017d3 <strtol+0x39>
		s++;
  8017ce:	ff 45 08             	incl   0x8(%ebp)
  8017d1:	eb 13                	jmp    8017e6 <strtol+0x4c>
	else if (*s == '-')
  8017d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d6:	8a 00                	mov    (%eax),%al
  8017d8:	3c 2d                	cmp    $0x2d,%al
  8017da:	75 0a                	jne    8017e6 <strtol+0x4c>
		s++, neg = 1;
  8017dc:	ff 45 08             	incl   0x8(%ebp)
  8017df:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8017e6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017ea:	74 06                	je     8017f2 <strtol+0x58>
  8017ec:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017f0:	75 20                	jne    801812 <strtol+0x78>
  8017f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f5:	8a 00                	mov    (%eax),%al
  8017f7:	3c 30                	cmp    $0x30,%al
  8017f9:	75 17                	jne    801812 <strtol+0x78>
  8017fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017fe:	40                   	inc    %eax
  8017ff:	8a 00                	mov    (%eax),%al
  801801:	3c 78                	cmp    $0x78,%al
  801803:	75 0d                	jne    801812 <strtol+0x78>
		s += 2, base = 16;
  801805:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801809:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801810:	eb 28                	jmp    80183a <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801812:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801816:	75 15                	jne    80182d <strtol+0x93>
  801818:	8b 45 08             	mov    0x8(%ebp),%eax
  80181b:	8a 00                	mov    (%eax),%al
  80181d:	3c 30                	cmp    $0x30,%al
  80181f:	75 0c                	jne    80182d <strtol+0x93>
		s++, base = 8;
  801821:	ff 45 08             	incl   0x8(%ebp)
  801824:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80182b:	eb 0d                	jmp    80183a <strtol+0xa0>
	else if (base == 0)
  80182d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801831:	75 07                	jne    80183a <strtol+0xa0>
		base = 10;
  801833:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80183a:	8b 45 08             	mov    0x8(%ebp),%eax
  80183d:	8a 00                	mov    (%eax),%al
  80183f:	3c 2f                	cmp    $0x2f,%al
  801841:	7e 19                	jle    80185c <strtol+0xc2>
  801843:	8b 45 08             	mov    0x8(%ebp),%eax
  801846:	8a 00                	mov    (%eax),%al
  801848:	3c 39                	cmp    $0x39,%al
  80184a:	7f 10                	jg     80185c <strtol+0xc2>
			dig = *s - '0';
  80184c:	8b 45 08             	mov    0x8(%ebp),%eax
  80184f:	8a 00                	mov    (%eax),%al
  801851:	0f be c0             	movsbl %al,%eax
  801854:	83 e8 30             	sub    $0x30,%eax
  801857:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80185a:	eb 42                	jmp    80189e <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80185c:	8b 45 08             	mov    0x8(%ebp),%eax
  80185f:	8a 00                	mov    (%eax),%al
  801861:	3c 60                	cmp    $0x60,%al
  801863:	7e 19                	jle    80187e <strtol+0xe4>
  801865:	8b 45 08             	mov    0x8(%ebp),%eax
  801868:	8a 00                	mov    (%eax),%al
  80186a:	3c 7a                	cmp    $0x7a,%al
  80186c:	7f 10                	jg     80187e <strtol+0xe4>
			dig = *s - 'a' + 10;
  80186e:	8b 45 08             	mov    0x8(%ebp),%eax
  801871:	8a 00                	mov    (%eax),%al
  801873:	0f be c0             	movsbl %al,%eax
  801876:	83 e8 57             	sub    $0x57,%eax
  801879:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80187c:	eb 20                	jmp    80189e <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80187e:	8b 45 08             	mov    0x8(%ebp),%eax
  801881:	8a 00                	mov    (%eax),%al
  801883:	3c 40                	cmp    $0x40,%al
  801885:	7e 39                	jle    8018c0 <strtol+0x126>
  801887:	8b 45 08             	mov    0x8(%ebp),%eax
  80188a:	8a 00                	mov    (%eax),%al
  80188c:	3c 5a                	cmp    $0x5a,%al
  80188e:	7f 30                	jg     8018c0 <strtol+0x126>
			dig = *s - 'A' + 10;
  801890:	8b 45 08             	mov    0x8(%ebp),%eax
  801893:	8a 00                	mov    (%eax),%al
  801895:	0f be c0             	movsbl %al,%eax
  801898:	83 e8 37             	sub    $0x37,%eax
  80189b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80189e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018a1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8018a4:	7d 19                	jge    8018bf <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8018a6:	ff 45 08             	incl   0x8(%ebp)
  8018a9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ac:	0f af 45 10          	imul   0x10(%ebp),%eax
  8018b0:	89 c2                	mov    %eax,%edx
  8018b2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8018b5:	01 d0                	add    %edx,%eax
  8018b7:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  8018ba:	e9 7b ff ff ff       	jmp    80183a <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  8018bf:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  8018c0:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8018c4:	74 08                	je     8018ce <strtol+0x134>
		*endptr = (char *) s;
  8018c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018c9:	8b 55 08             	mov    0x8(%ebp),%edx
  8018cc:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8018ce:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8018d2:	74 07                	je     8018db <strtol+0x141>
  8018d4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018d7:	f7 d8                	neg    %eax
  8018d9:	eb 03                	jmp    8018de <strtol+0x144>
  8018db:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018de:	c9                   	leave  
  8018df:	c3                   	ret    

008018e0 <ltostr>:

void
ltostr(long value, char *str)
{
  8018e0:	55                   	push   %ebp
  8018e1:	89 e5                	mov    %esp,%ebp
  8018e3:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8018e6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018ed:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018f4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018f8:	79 13                	jns    80190d <ltostr+0x2d>
	{
		neg = 1;
  8018fa:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801901:	8b 45 0c             	mov    0xc(%ebp),%eax
  801904:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801907:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80190a:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80190d:	8b 45 08             	mov    0x8(%ebp),%eax
  801910:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801915:	99                   	cltd   
  801916:	f7 f9                	idiv   %ecx
  801918:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80191b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80191e:	8d 50 01             	lea    0x1(%eax),%edx
  801921:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801924:	89 c2                	mov    %eax,%edx
  801926:	8b 45 0c             	mov    0xc(%ebp),%eax
  801929:	01 d0                	add    %edx,%eax
  80192b:	8b 55 ec             	mov    -0x14(%ebp),%edx
  80192e:	83 c2 30             	add    $0x30,%edx
  801931:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801933:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801936:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80193b:	f7 e9                	imul   %ecx
  80193d:	c1 fa 02             	sar    $0x2,%edx
  801940:	89 c8                	mov    %ecx,%eax
  801942:	c1 f8 1f             	sar    $0x1f,%eax
  801945:	29 c2                	sub    %eax,%edx
  801947:	89 d0                	mov    %edx,%eax
  801949:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  80194c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801950:	75 bb                	jne    80190d <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801952:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801959:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80195c:	48                   	dec    %eax
  80195d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801960:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801964:	74 3d                	je     8019a3 <ltostr+0xc3>
		start = 1 ;
  801966:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80196d:	eb 34                	jmp    8019a3 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80196f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801972:	8b 45 0c             	mov    0xc(%ebp),%eax
  801975:	01 d0                	add    %edx,%eax
  801977:	8a 00                	mov    (%eax),%al
  801979:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80197c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80197f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801982:	01 c2                	add    %eax,%edx
  801984:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801987:	8b 45 0c             	mov    0xc(%ebp),%eax
  80198a:	01 c8                	add    %ecx,%eax
  80198c:	8a 00                	mov    (%eax),%al
  80198e:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801990:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801993:	8b 45 0c             	mov    0xc(%ebp),%eax
  801996:	01 c2                	add    %eax,%edx
  801998:	8a 45 eb             	mov    -0x15(%ebp),%al
  80199b:	88 02                	mov    %al,(%edx)
		start++ ;
  80199d:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8019a0:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8019a3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8019a6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8019a9:	7c c4                	jl     80196f <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8019ab:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8019ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b1:	01 d0                	add    %edx,%eax
  8019b3:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8019b6:	90                   	nop
  8019b7:	c9                   	leave  
  8019b8:	c3                   	ret    

008019b9 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  8019b9:	55                   	push   %ebp
  8019ba:	89 e5                	mov    %esp,%ebp
  8019bc:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  8019bf:	ff 75 08             	pushl  0x8(%ebp)
  8019c2:	e8 c4 f9 ff ff       	call   80138b <strlen>
  8019c7:	83 c4 04             	add    $0x4,%esp
  8019ca:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8019cd:	ff 75 0c             	pushl  0xc(%ebp)
  8019d0:	e8 b6 f9 ff ff       	call   80138b <strlen>
  8019d5:	83 c4 04             	add    $0x4,%esp
  8019d8:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019db:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019e2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019e9:	eb 17                	jmp    801a02 <strcconcat+0x49>
		final[s] = str1[s] ;
  8019eb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f1:	01 c2                	add    %eax,%edx
  8019f3:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8019f9:	01 c8                	add    %ecx,%eax
  8019fb:	8a 00                	mov    (%eax),%al
  8019fd:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019ff:	ff 45 fc             	incl   -0x4(%ebp)
  801a02:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a05:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801a08:	7c e1                	jl     8019eb <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801a0a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801a11:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801a18:	eb 1f                	jmp    801a39 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801a1a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801a1d:	8d 50 01             	lea    0x1(%eax),%edx
  801a20:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801a23:	89 c2                	mov    %eax,%edx
  801a25:	8b 45 10             	mov    0x10(%ebp),%eax
  801a28:	01 c2                	add    %eax,%edx
  801a2a:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a2d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a30:	01 c8                	add    %ecx,%eax
  801a32:	8a 00                	mov    (%eax),%al
  801a34:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a36:	ff 45 f8             	incl   -0x8(%ebp)
  801a39:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a3c:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a3f:	7c d9                	jl     801a1a <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a41:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a44:	8b 45 10             	mov    0x10(%ebp),%eax
  801a47:	01 d0                	add    %edx,%eax
  801a49:	c6 00 00             	movb   $0x0,(%eax)
}
  801a4c:	90                   	nop
  801a4d:	c9                   	leave  
  801a4e:	c3                   	ret    

00801a4f <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a4f:	55                   	push   %ebp
  801a50:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a52:	8b 45 14             	mov    0x14(%ebp),%eax
  801a55:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a5b:	8b 45 14             	mov    0x14(%ebp),%eax
  801a5e:	8b 00                	mov    (%eax),%eax
  801a60:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a67:	8b 45 10             	mov    0x10(%ebp),%eax
  801a6a:	01 d0                	add    %edx,%eax
  801a6c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a72:	eb 0c                	jmp    801a80 <strsplit+0x31>
			*string++ = 0;
  801a74:	8b 45 08             	mov    0x8(%ebp),%eax
  801a77:	8d 50 01             	lea    0x1(%eax),%edx
  801a7a:	89 55 08             	mov    %edx,0x8(%ebp)
  801a7d:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a80:	8b 45 08             	mov    0x8(%ebp),%eax
  801a83:	8a 00                	mov    (%eax),%al
  801a85:	84 c0                	test   %al,%al
  801a87:	74 18                	je     801aa1 <strsplit+0x52>
  801a89:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8c:	8a 00                	mov    (%eax),%al
  801a8e:	0f be c0             	movsbl %al,%eax
  801a91:	50                   	push   %eax
  801a92:	ff 75 0c             	pushl  0xc(%ebp)
  801a95:	e8 83 fa ff ff       	call   80151d <strchr>
  801a9a:	83 c4 08             	add    $0x8,%esp
  801a9d:	85 c0                	test   %eax,%eax
  801a9f:	75 d3                	jne    801a74 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801aa1:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa4:	8a 00                	mov    (%eax),%al
  801aa6:	84 c0                	test   %al,%al
  801aa8:	74 5a                	je     801b04 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801aaa:	8b 45 14             	mov    0x14(%ebp),%eax
  801aad:	8b 00                	mov    (%eax),%eax
  801aaf:	83 f8 0f             	cmp    $0xf,%eax
  801ab2:	75 07                	jne    801abb <strsplit+0x6c>
		{
			return 0;
  801ab4:	b8 00 00 00 00       	mov    $0x0,%eax
  801ab9:	eb 66                	jmp    801b21 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801abb:	8b 45 14             	mov    0x14(%ebp),%eax
  801abe:	8b 00                	mov    (%eax),%eax
  801ac0:	8d 48 01             	lea    0x1(%eax),%ecx
  801ac3:	8b 55 14             	mov    0x14(%ebp),%edx
  801ac6:	89 0a                	mov    %ecx,(%edx)
  801ac8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801acf:	8b 45 10             	mov    0x10(%ebp),%eax
  801ad2:	01 c2                	add    %eax,%edx
  801ad4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad7:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ad9:	eb 03                	jmp    801ade <strsplit+0x8f>
			string++;
  801adb:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ade:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae1:	8a 00                	mov    (%eax),%al
  801ae3:	84 c0                	test   %al,%al
  801ae5:	74 8b                	je     801a72 <strsplit+0x23>
  801ae7:	8b 45 08             	mov    0x8(%ebp),%eax
  801aea:	8a 00                	mov    (%eax),%al
  801aec:	0f be c0             	movsbl %al,%eax
  801aef:	50                   	push   %eax
  801af0:	ff 75 0c             	pushl  0xc(%ebp)
  801af3:	e8 25 fa ff ff       	call   80151d <strchr>
  801af8:	83 c4 08             	add    $0x8,%esp
  801afb:	85 c0                	test   %eax,%eax
  801afd:	74 dc                	je     801adb <strsplit+0x8c>
			string++;
	}
  801aff:	e9 6e ff ff ff       	jmp    801a72 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801b04:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801b05:	8b 45 14             	mov    0x14(%ebp),%eax
  801b08:	8b 00                	mov    (%eax),%eax
  801b0a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801b11:	8b 45 10             	mov    0x10(%ebp),%eax
  801b14:	01 d0                	add    %edx,%eax
  801b16:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801b1c:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801b21:	c9                   	leave  
  801b22:	c3                   	ret    

00801b23 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801b23:	55                   	push   %ebp
  801b24:	89 e5                	mov    %esp,%ebp
  801b26:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801b29:	8b 45 08             	mov    0x8(%ebp),%eax
  801b2c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801b2f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b36:	eb 4a                	jmp    801b82 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b38:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b3b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b3e:	01 c2                	add    %eax,%edx
  801b40:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b43:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b46:	01 c8                	add    %ecx,%eax
  801b48:	8a 00                	mov    (%eax),%al
  801b4a:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b4c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b4f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b52:	01 d0                	add    %edx,%eax
  801b54:	8a 00                	mov    (%eax),%al
  801b56:	3c 40                	cmp    $0x40,%al
  801b58:	7e 25                	jle    801b7f <str2lower+0x5c>
  801b5a:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b5d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b60:	01 d0                	add    %edx,%eax
  801b62:	8a 00                	mov    (%eax),%al
  801b64:	3c 5a                	cmp    $0x5a,%al
  801b66:	7f 17                	jg     801b7f <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b68:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b6b:	8b 45 08             	mov    0x8(%ebp),%eax
  801b6e:	01 d0                	add    %edx,%eax
  801b70:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b73:	8b 55 08             	mov    0x8(%ebp),%edx
  801b76:	01 ca                	add    %ecx,%edx
  801b78:	8a 12                	mov    (%edx),%dl
  801b7a:	83 c2 20             	add    $0x20,%edx
  801b7d:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b7f:	ff 45 fc             	incl   -0x4(%ebp)
  801b82:	ff 75 0c             	pushl  0xc(%ebp)
  801b85:	e8 01 f8 ff ff       	call   80138b <strlen>
  801b8a:	83 c4 04             	add    $0x4,%esp
  801b8d:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b90:	7f a6                	jg     801b38 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b92:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b95:	c9                   	leave  
  801b96:	c3                   	ret    

00801b97 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b97:	55                   	push   %ebp
  801b98:	89 e5                	mov    %esp,%ebp
  801b9a:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801b9d:	a1 10 40 80 00       	mov    0x804010,%eax
  801ba2:	85 c0                	test   %eax,%eax
  801ba4:	74 2d                	je     801bd3 <uheap_init+0x3c>
	{
		buddy_init();
  801ba6:	e8 42 0c 00 00       	call   8027ed <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801bab:	e8 ec 0a 00 00       	call   80269c <sys_get_uheap_strategy>
  801bb0:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801bb5:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801bbc:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801bbf:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801bc6:	00 00 80 
		__firstTimeFlag = 0;
  801bc9:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801bd0:	00 00 00 
	}
}
  801bd3:	90                   	nop
  801bd4:	c9                   	leave  
  801bd5:	c3                   	ret    

00801bd6 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801bd6:	55                   	push   %ebp
  801bd7:	89 e5                	mov    %esp,%ebp
  801bd9:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801bdc:	8b 45 08             	mov    0x8(%ebp),%eax
  801bdf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801be2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801be5:	05 00 00 00 80       	add    $0x80000000,%eax
  801bea:	c1 e8 0c             	shr    $0xc,%eax
  801bed:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801bf0:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801bf3:	c9                   	leave  
  801bf4:	c3                   	ret    

00801bf5 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801bf5:	55                   	push   %ebp
  801bf6:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801bf8:	8b 45 08             	mov    0x8(%ebp),%eax
  801bfb:	05 00 00 08 00       	add    $0x80000,%eax
  801c00:	c1 e0 0c             	shl    $0xc,%eax
}
  801c03:	5d                   	pop    %ebp
  801c04:	c3                   	ret    

00801c05 <uremgap>:

void uremgap(uint32 curgap)
{
  801c05:	55                   	push   %ebp
  801c06:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801c08:	8b 45 08             	mov    0x8(%ebp),%eax
  801c0b:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801c12:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c17:	74 1d                	je     801c36 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801c19:	8b 45 08             	mov    0x8(%ebp),%eax
  801c1c:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801c23:	8b 55 08             	mov    0x8(%ebp),%edx
  801c26:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801c2d:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801c34:	eb 0f                	jmp    801c45 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801c36:	8b 45 08             	mov    0x8(%ebp),%eax
  801c39:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c40:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801c45:	8b 45 08             	mov    0x8(%ebp),%eax
  801c48:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c4f:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c54:	74 1d                	je     801c73 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801c56:	8b 45 08             	mov    0x8(%ebp),%eax
  801c59:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c60:	8b 55 08             	mov    0x8(%ebp),%edx
  801c63:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801c6a:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801c71:	eb 0f                	jmp    801c82 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801c73:	8b 45 08             	mov    0x8(%ebp),%eax
  801c76:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801c7d:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801c82:	8b 45 08             	mov    0x8(%ebp),%eax
  801c85:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801c8c:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801c90:	8b 45 08             	mov    0x8(%ebp),%eax
  801c93:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801c9a:	00 00 00 a0 
}
  801c9e:	90                   	nop
  801c9f:	5d                   	pop    %ebp
  801ca0:	c3                   	ret    

00801ca1 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801ca1:	55                   	push   %ebp
  801ca2:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801ca4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ca7:	8b 55 08             	mov    0x8(%ebp),%edx
  801caa:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801cb1:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801cb8:	75 1a                	jne    801cd4 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801cba:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801cc0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cc3:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801cca:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ccd:	a3 08 40 80 00       	mov    %eax,0x804008
  801cd2:	eb 21                	jmp    801cf5 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801cd4:	8b 45 08             	mov    0x8(%ebp),%eax
  801cd7:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801cde:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ce1:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801ce8:	8b 45 08             	mov    0x8(%ebp),%eax
  801ceb:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cee:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801cf5:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cf8:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cff:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801d04:	74 16                	je     801d1c <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801d06:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d09:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801d10:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d13:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801d1a:	eb 08                	jmp    801d24 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801d1c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d1f:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801d24:	90                   	nop
  801d25:	5d                   	pop    %ebp
  801d26:	c3                   	ret    

00801d27 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801d27:	55                   	push   %ebp
  801d28:	89 e5                	mov    %esp,%ebp
  801d2a:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801d2d:	83 ec 0c             	sub    $0xc,%esp
  801d30:	68 00 10 00 00       	push   $0x1000
  801d35:	e8 6a 00 00 00       	call   801da4 <malloc>
  801d3a:	83 c4 10             	add    $0x10,%esp
  801d3d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801d40:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d44:	75 07                	jne    801d4d <create_buddy_space+0x26>
  801d46:	b8 00 00 00 00       	mov    $0x0,%eax
  801d4b:	eb 22                	jmp    801d6f <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801d4d:	83 ec 0c             	sub    $0xc,%esp
  801d50:	ff 75 f4             	pushl  -0xc(%ebp)
  801d53:	e8 7e fe ff ff       	call   801bd6 <ugetindex>
  801d58:	83 c4 10             	add    $0x10,%esp
  801d5b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801d5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d61:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801d68:	01 00 00 00 
	return va;
  801d6c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d6f:	c9                   	leave  
  801d70:	c3                   	ret    

00801d71 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801d71:	55                   	push   %ebp
  801d72:	89 e5                	mov    %esp,%ebp
  801d74:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801d77:	ff 75 08             	pushl  0x8(%ebp)
  801d7a:	e8 57 fe ff ff       	call   801bd6 <ugetindex>
  801d7f:	83 c4 04             	add    $0x4,%esp
  801d82:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801d85:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d88:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801d8f:	00 00 00 00 
	free(va);
  801d93:	83 ec 0c             	sub    $0xc,%esp
  801d96:	ff 75 08             	pushl  0x8(%ebp)
  801d99:	e8 4c 02 00 00       	call   801fea <free>
  801d9e:	83 c4 10             	add    $0x10,%esp
}
  801da1:	90                   	nop
  801da2:	c9                   	leave  
  801da3:	c3                   	ret    

00801da4 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801da4:	55                   	push   %ebp
  801da5:	89 e5                	mov    %esp,%ebp
  801da7:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801daa:	e8 e8 fd ff ff       	call   801b97 <uheap_init>
	if (size == 0) return NULL ;
  801daf:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801db3:	75 0a                	jne    801dbf <malloc+0x1b>
  801db5:	b8 00 00 00 00       	mov    $0x0,%eax
  801dba:	e9 29 02 00 00       	jmp    801fe8 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801dbf:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801dc6:	77 13                	ja     801ddb <malloc+0x37>
  801dc8:	83 ec 0c             	sub    $0xc,%esp
  801dcb:	ff 75 08             	pushl  0x8(%ebp)
  801dce:	e8 d4 0a 00 00       	call   8028a7 <alloc_block>
  801dd3:	83 c4 10             	add    $0x10,%esp
  801dd6:	e9 0d 02 00 00       	jmp    801fe8 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801ddb:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801de2:	76 0a                	jbe    801dee <malloc+0x4a>
  801de4:	b8 00 00 00 00       	mov    $0x0,%eax
  801de9:	e9 fa 01 00 00       	jmp    801fe8 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801dee:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801df5:	8b 55 08             	mov    0x8(%ebp),%edx
  801df8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801dfb:	01 d0                	add    %edx,%eax
  801dfd:	48                   	dec    %eax
  801dfe:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801e01:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e04:	ba 00 00 00 00       	mov    $0x0,%edx
  801e09:	f7 75 ec             	divl   -0x14(%ebp)
  801e0c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801e0f:	29 d0                	sub    %edx,%eax
  801e11:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801e14:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e1b:	a1 08 40 80 00       	mov    0x804008,%eax
  801e20:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e23:	eb 4b                	jmp    801e70 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801e25:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e28:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e2f:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e32:	75 08                	jne    801e3c <malloc+0x98>
			mx = cur;
  801e34:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e37:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801e3a:	eb 3d                	jmp    801e79 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801e3c:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e43:	74 18                	je     801e5d <malloc+0xb9>
  801e45:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e48:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801e4f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e52:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e59:	39 c2                	cmp    %eax,%edx
  801e5b:	73 06                	jae    801e63 <malloc+0xbf>
  801e5d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e60:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e63:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e66:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801e6d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e70:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801e77:	75 ac                	jne    801e25 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801e79:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e80:	0f 84 a3 00 00 00    	je     801f29 <malloc+0x185>
  801e86:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e89:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e90:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e93:	0f 86 90 00 00 00    	jbe    801f29 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801e99:	83 ec 0c             	sub    $0xc,%esp
  801e9c:	ff 75 f0             	pushl  -0x10(%ebp)
  801e9f:	e8 51 fd ff ff       	call   801bf5 <ugetaddr>
  801ea4:	83 c4 10             	add    $0x10,%esp
  801ea7:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801eaa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ead:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801eb4:	2b 45 08             	sub    0x8(%ebp),%eax
  801eb7:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801eba:	8b 45 08             	mov    0x8(%ebp),%eax
  801ebd:	c1 e8 0c             	shr    $0xc,%eax
  801ec0:	89 c2                	mov    %eax,%edx
  801ec2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ec5:	01 d0                	add    %edx,%eax
  801ec7:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801eca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ecd:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801ed4:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801ed7:	83 ec 0c             	sub    $0xc,%esp
  801eda:	ff 75 f0             	pushl  -0x10(%ebp)
  801edd:	e8 23 fd ff ff       	call   801c05 <uremgap>
  801ee2:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801ee5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee8:	8b 55 08             	mov    0x8(%ebp),%edx
  801eeb:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801ef2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ef5:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ef8:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801eff:	83 ec 08             	sub    $0x8,%esp
  801f02:	ff 75 dc             	pushl  -0x24(%ebp)
  801f05:	ff 75 d8             	pushl  -0x28(%ebp)
  801f08:	e8 94 fd ff ff       	call   801ca1 <uaddgap>
  801f0d:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801f10:	83 ec 08             	sub    $0x8,%esp
  801f13:	ff 75 08             	pushl  0x8(%ebp)
  801f16:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f19:	e8 b3 08 00 00       	call   8027d1 <sys_allocate_user_mem>
  801f1e:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f21:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f24:	e9 bf 00 00 00       	jmp    801fe8 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801f29:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f30:	74 51                	je     801f83 <malloc+0x1df>
  801f32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f35:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f3c:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f3f:	75 42                	jne    801f83 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801f41:	83 ec 0c             	sub    $0xc,%esp
  801f44:	ff 75 f0             	pushl  -0x10(%ebp)
  801f47:	e8 a9 fc ff ff       	call   801bf5 <ugetaddr>
  801f4c:	83 c4 10             	add    $0x10,%esp
  801f4f:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801f52:	83 ec 0c             	sub    $0xc,%esp
  801f55:	ff 75 f0             	pushl  -0x10(%ebp)
  801f58:	e8 a8 fc ff ff       	call   801c05 <uremgap>
  801f5d:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f60:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f63:	8b 55 08             	mov    0x8(%ebp),%edx
  801f66:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801f6d:	83 ec 08             	sub    $0x8,%esp
  801f70:	ff 75 08             	pushl  0x8(%ebp)
  801f73:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f76:	e8 56 08 00 00       	call   8027d1 <sys_allocate_user_mem>
  801f7b:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f7e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f81:	eb 65                	jmp    801fe8 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801f83:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801f88:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f8d:	29 c2                	sub    %eax,%edx
  801f8f:	89 d0                	mov    %edx,%eax
  801f91:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f94:	73 07                	jae    801f9d <malloc+0x1f9>
  801f96:	b8 00 00 00 00       	mov    $0x0,%eax
  801f9b:	eb 4b                	jmp    801fe8 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801f9d:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801fa2:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801fa5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801fa8:	83 ec 0c             	sub    $0xc,%esp
  801fab:	50                   	push   %eax
  801fac:	e8 25 fc ff ff       	call   801bd6 <ugetindex>
  801fb1:	83 c4 10             	add    $0x10,%esp
  801fb4:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801fb7:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801fba:	8b 55 08             	mov    0x8(%ebp),%edx
  801fbd:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  801fc4:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  801fca:	8b 45 08             	mov    0x8(%ebp),%eax
  801fcd:	01 d0                	add    %edx,%eax
  801fcf:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801fd4:	83 ec 08             	sub    $0x8,%esp
  801fd7:	ff 75 08             	pushl  0x8(%ebp)
  801fda:	ff 75 d0             	pushl  -0x30(%ebp)
  801fdd:	e8 ef 07 00 00       	call   8027d1 <sys_allocate_user_mem>
  801fe2:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fe5:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801fe8:	c9                   	leave  
  801fe9:	c3                   	ret    

00801fea <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801fea:	55                   	push   %ebp
  801feb:	89 e5                	mov    %esp,%ebp
  801fed:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801ff0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff3:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801ff6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ff9:	85 c0                	test   %eax,%eax
  801ffb:	0f 89 fd 01 00 00    	jns    8021fe <free+0x214>
  802001:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802006:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  802009:	0f 83 ef 01 00 00    	jae    8021fe <free+0x214>
  80200f:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  802013:	0f 84 e5 01 00 00    	je     8021fe <free+0x214>
	uint32 index = ugetindex((void*)va);
  802019:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80201c:	50                   	push   %eax
  80201d:	e8 b4 fb ff ff       	call   801bd6 <ugetindex>
  802022:	83 c4 04             	add    $0x4,%esp
  802025:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802028:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80202b:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  802032:	85 c0                	test   %eax,%eax
  802034:	74 13                	je     802049 <free+0x5f>
		free_block(virtual_address);
  802036:	83 ec 0c             	sub    $0xc,%esp
  802039:	ff 75 08             	pushl  0x8(%ebp)
  80203c:	e8 1c 0d 00 00       	call   802d5d <free_block>
  802041:	83 c4 10             	add    $0x10,%esp
		return;
  802044:	e9 b9 01 00 00       	jmp    802202 <free+0x218>
	}
	uint32 size = usz[index];
  802049:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80204c:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802053:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802056:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802059:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80205c:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802063:	a1 08 40 80 00       	mov    0x804008,%eax
  802068:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80206b:	eb 1b                	jmp    802088 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80206d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802070:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802073:	73 1e                	jae    802093 <free+0xa9>
  802075:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802078:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80207b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80207e:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802085:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802088:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80208f:	75 dc                	jne    80206d <free+0x83>
  802091:	eb 01                	jmp    802094 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802093:	90                   	nop
	}
	uaddgap(insertidx, cur);
  802094:	83 ec 08             	sub    $0x8,%esp
  802097:	ff 75 e0             	pushl  -0x20(%ebp)
  80209a:	ff 75 f0             	pushl  -0x10(%ebp)
  80209d:	e8 ff fb ff ff       	call   801ca1 <uaddgap>
  8020a2:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  8020a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020a8:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  8020af:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  8020b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020b5:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  8020bc:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8020bf:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8020c6:	74 55                	je     80211d <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8020c8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020cb:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020d2:	c1 e8 0c             	shr    $0xc,%eax
  8020d5:	89 c2                	mov    %eax,%edx
  8020d7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020da:	01 d0                	add    %edx,%eax
  8020dc:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8020df:	75 3c                	jne    80211d <free+0x133>
			usz[cur] += usz[nxt];
  8020e1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020e4:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8020eb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020ee:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020f5:	01 c2                	add    %eax,%edx
  8020f7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020fa:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  802101:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802104:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  80210b:	00 00 00 00 
			uremgap(nxt);
  80210f:	83 ec 0c             	sub    $0xc,%esp
  802112:	ff 75 dc             	pushl  -0x24(%ebp)
  802115:	e8 eb fa ff ff       	call   801c05 <uremgap>
  80211a:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  80211d:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  802124:	74 5b                	je     802181 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  802126:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802129:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802130:	c1 e8 0c             	shr    $0xc,%eax
  802133:	89 c2                	mov    %eax,%edx
  802135:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802138:	01 d0                	add    %edx,%eax
  80213a:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80213d:	75 42                	jne    802181 <free+0x197>
			usz[prv] += usz[cur];
  80213f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802142:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802149:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80214c:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802153:	01 c2                	add    %eax,%edx
  802155:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802158:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  80215f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802162:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802169:	00 00 00 00 
			uremgap(cur);
  80216d:	83 ec 0c             	sub    $0xc,%esp
  802170:	ff 75 e0             	pushl  -0x20(%ebp)
  802173:	e8 8d fa ff ff       	call   801c05 <uremgap>
  802178:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80217b:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80217e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802181:	83 ec 08             	sub    $0x8,%esp
  802184:	ff 75 e4             	pushl  -0x1c(%ebp)
  802187:	ff 75 ec             	pushl  -0x14(%ebp)
  80218a:	e8 26 06 00 00       	call   8027b5 <sys_free_user_mem>
  80218f:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802192:	eb 5c                	jmp    8021f0 <free+0x206>
		uint32 tmp = ULastGap;
  802194:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802199:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80219c:	83 ec 0c             	sub    $0xc,%esp
  80219f:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021a2:	e8 4e fa ff ff       	call   801bf5 <ugetaddr>
  8021a7:	83 c4 10             	add    $0x10,%esp
  8021aa:	89 c2                	mov    %eax,%edx
  8021ac:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021af:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8021b6:	01 c2                	add    %eax,%edx
  8021b8:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  8021bd:	39 c2                	cmp    %eax,%edx
  8021bf:	75 40                	jne    802201 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8021c1:	83 ec 0c             	sub    $0xc,%esp
  8021c4:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021c7:	e8 29 fa ff ff       	call   801bf5 <ugetaddr>
  8021cc:	83 c4 10             	add    $0x10,%esp
  8021cf:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  8021d4:	83 ec 0c             	sub    $0xc,%esp
  8021d7:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021da:	e8 26 fa ff ff       	call   801c05 <uremgap>
  8021df:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8021e2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021e5:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8021ec:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8021f0:	a1 0c 40 80 00       	mov    0x80400c,%eax
  8021f5:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8021fa:	75 98                	jne    802194 <free+0x1aa>
  8021fc:	eb 04                	jmp    802202 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8021fe:	90                   	nop
  8021ff:	eb 01                	jmp    802202 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802201:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  802202:	c9                   	leave  
  802203:	c3                   	ret    

00802204 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  802204:	55                   	push   %ebp
  802205:	89 e5                	mov    %esp,%ebp
  802207:	83 ec 18             	sub    $0x18,%esp
  80220a:	8b 45 10             	mov    0x10(%ebp),%eax
  80220d:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802210:	e8 82 f9 ff ff       	call   801b97 <uheap_init>
	if (size == 0) return NULL ;
  802215:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802219:	75 07                	jne    802222 <smalloc+0x1e>
  80221b:	b8 00 00 00 00       	mov    $0x0,%eax
  802220:	eb 17                	jmp    802239 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  802222:	83 ec 04             	sub    $0x4,%esp
  802225:	68 c8 3a 80 00       	push   $0x803ac8
  80222a:	68 e4 00 00 00       	push   $0xe4
  80222f:	68 ee 3a 80 00       	push   $0x803aee
  802234:	e8 ab e7 ff ff       	call   8009e4 <_panic>
}
  802239:	c9                   	leave  
  80223a:	c3                   	ret    

0080223b <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  80223b:	55                   	push   %ebp
  80223c:	89 e5                	mov    %esp,%ebp
  80223e:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802241:	e8 51 f9 ff ff       	call   801b97 <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  802246:	83 ec 04             	sub    $0x4,%esp
  802249:	68 fc 3a 80 00       	push   $0x803afc
  80224e:	68 f4 00 00 00       	push   $0xf4
  802253:	68 ee 3a 80 00       	push   $0x803aee
  802258:	e8 87 e7 ff ff       	call   8009e4 <_panic>

0080225d <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80225d:	55                   	push   %ebp
  80225e:	89 e5                	mov    %esp,%ebp
  802260:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802263:	83 ec 04             	sub    $0x4,%esp
  802266:	68 20 3b 80 00       	push   $0x803b20
  80226b:	68 03 01 00 00       	push   $0x103
  802270:	68 ee 3a 80 00       	push   $0x803aee
  802275:	e8 6a e7 ff ff       	call   8009e4 <_panic>

0080227a <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80227a:	55                   	push   %ebp
  80227b:	89 e5                	mov    %esp,%ebp
  80227d:	57                   	push   %edi
  80227e:	56                   	push   %esi
  80227f:	53                   	push   %ebx
  802280:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802283:	8b 45 08             	mov    0x8(%ebp),%eax
  802286:	8b 55 0c             	mov    0xc(%ebp),%edx
  802289:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80228c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80228f:	8b 7d 18             	mov    0x18(%ebp),%edi
  802292:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802295:	cd 30                	int    $0x30
  802297:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80229a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80229d:	83 c4 10             	add    $0x10,%esp
  8022a0:	5b                   	pop    %ebx
  8022a1:	5e                   	pop    %esi
  8022a2:	5f                   	pop    %edi
  8022a3:	5d                   	pop    %ebp
  8022a4:	c3                   	ret    

008022a5 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  8022a5:	55                   	push   %ebp
  8022a6:	89 e5                	mov    %esp,%ebp
  8022a8:	83 ec 04             	sub    $0x4,%esp
  8022ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8022ae:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  8022b1:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8022b4:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8022b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8022bb:	6a 00                	push   $0x0
  8022bd:	51                   	push   %ecx
  8022be:	52                   	push   %edx
  8022bf:	ff 75 0c             	pushl  0xc(%ebp)
  8022c2:	50                   	push   %eax
  8022c3:	6a 00                	push   $0x0
  8022c5:	e8 b0 ff ff ff       	call   80227a <syscall>
  8022ca:	83 c4 18             	add    $0x18,%esp
}
  8022cd:	90                   	nop
  8022ce:	c9                   	leave  
  8022cf:	c3                   	ret    

008022d0 <sys_cgetc>:

int
sys_cgetc(void)
{
  8022d0:	55                   	push   %ebp
  8022d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8022d3:	6a 00                	push   $0x0
  8022d5:	6a 00                	push   $0x0
  8022d7:	6a 00                	push   $0x0
  8022d9:	6a 00                	push   $0x0
  8022db:	6a 00                	push   $0x0
  8022dd:	6a 02                	push   $0x2
  8022df:	e8 96 ff ff ff       	call   80227a <syscall>
  8022e4:	83 c4 18             	add    $0x18,%esp
}
  8022e7:	c9                   	leave  
  8022e8:	c3                   	ret    

008022e9 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8022e9:	55                   	push   %ebp
  8022ea:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8022ec:	6a 00                	push   $0x0
  8022ee:	6a 00                	push   $0x0
  8022f0:	6a 00                	push   $0x0
  8022f2:	6a 00                	push   $0x0
  8022f4:	6a 00                	push   $0x0
  8022f6:	6a 03                	push   $0x3
  8022f8:	e8 7d ff ff ff       	call   80227a <syscall>
  8022fd:	83 c4 18             	add    $0x18,%esp
}
  802300:	90                   	nop
  802301:	c9                   	leave  
  802302:	c3                   	ret    

00802303 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802303:	55                   	push   %ebp
  802304:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802306:	6a 00                	push   $0x0
  802308:	6a 00                	push   $0x0
  80230a:	6a 00                	push   $0x0
  80230c:	6a 00                	push   $0x0
  80230e:	6a 00                	push   $0x0
  802310:	6a 04                	push   $0x4
  802312:	e8 63 ff ff ff       	call   80227a <syscall>
  802317:	83 c4 18             	add    $0x18,%esp
}
  80231a:	90                   	nop
  80231b:	c9                   	leave  
  80231c:	c3                   	ret    

0080231d <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80231d:	55                   	push   %ebp
  80231e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802320:	8b 55 0c             	mov    0xc(%ebp),%edx
  802323:	8b 45 08             	mov    0x8(%ebp),%eax
  802326:	6a 00                	push   $0x0
  802328:	6a 00                	push   $0x0
  80232a:	6a 00                	push   $0x0
  80232c:	52                   	push   %edx
  80232d:	50                   	push   %eax
  80232e:	6a 08                	push   $0x8
  802330:	e8 45 ff ff ff       	call   80227a <syscall>
  802335:	83 c4 18             	add    $0x18,%esp
}
  802338:	c9                   	leave  
  802339:	c3                   	ret    

0080233a <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  80233a:	55                   	push   %ebp
  80233b:	89 e5                	mov    %esp,%ebp
  80233d:	56                   	push   %esi
  80233e:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80233f:	8b 75 18             	mov    0x18(%ebp),%esi
  802342:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802345:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802348:	8b 55 0c             	mov    0xc(%ebp),%edx
  80234b:	8b 45 08             	mov    0x8(%ebp),%eax
  80234e:	56                   	push   %esi
  80234f:	53                   	push   %ebx
  802350:	51                   	push   %ecx
  802351:	52                   	push   %edx
  802352:	50                   	push   %eax
  802353:	6a 09                	push   $0x9
  802355:	e8 20 ff ff ff       	call   80227a <syscall>
  80235a:	83 c4 18             	add    $0x18,%esp
}
  80235d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802360:	5b                   	pop    %ebx
  802361:	5e                   	pop    %esi
  802362:	5d                   	pop    %ebp
  802363:	c3                   	ret    

00802364 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802364:	55                   	push   %ebp
  802365:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802367:	6a 00                	push   $0x0
  802369:	6a 00                	push   $0x0
  80236b:	6a 00                	push   $0x0
  80236d:	6a 00                	push   $0x0
  80236f:	ff 75 08             	pushl  0x8(%ebp)
  802372:	6a 0a                	push   $0xa
  802374:	e8 01 ff ff ff       	call   80227a <syscall>
  802379:	83 c4 18             	add    $0x18,%esp
}
  80237c:	c9                   	leave  
  80237d:	c3                   	ret    

0080237e <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80237e:	55                   	push   %ebp
  80237f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802381:	6a 00                	push   $0x0
  802383:	6a 00                	push   $0x0
  802385:	6a 00                	push   $0x0
  802387:	ff 75 0c             	pushl  0xc(%ebp)
  80238a:	ff 75 08             	pushl  0x8(%ebp)
  80238d:	6a 0b                	push   $0xb
  80238f:	e8 e6 fe ff ff       	call   80227a <syscall>
  802394:	83 c4 18             	add    $0x18,%esp
}
  802397:	c9                   	leave  
  802398:	c3                   	ret    

00802399 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802399:	55                   	push   %ebp
  80239a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80239c:	6a 00                	push   $0x0
  80239e:	6a 00                	push   $0x0
  8023a0:	6a 00                	push   $0x0
  8023a2:	6a 00                	push   $0x0
  8023a4:	6a 00                	push   $0x0
  8023a6:	6a 0c                	push   $0xc
  8023a8:	e8 cd fe ff ff       	call   80227a <syscall>
  8023ad:	83 c4 18             	add    $0x18,%esp
}
  8023b0:	c9                   	leave  
  8023b1:	c3                   	ret    

008023b2 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  8023b2:	55                   	push   %ebp
  8023b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  8023b5:	6a 00                	push   $0x0
  8023b7:	6a 00                	push   $0x0
  8023b9:	6a 00                	push   $0x0
  8023bb:	6a 00                	push   $0x0
  8023bd:	6a 00                	push   $0x0
  8023bf:	6a 0d                	push   $0xd
  8023c1:	e8 b4 fe ff ff       	call   80227a <syscall>
  8023c6:	83 c4 18             	add    $0x18,%esp
}
  8023c9:	c9                   	leave  
  8023ca:	c3                   	ret    

008023cb <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  8023cb:	55                   	push   %ebp
  8023cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  8023ce:	6a 00                	push   $0x0
  8023d0:	6a 00                	push   $0x0
  8023d2:	6a 00                	push   $0x0
  8023d4:	6a 00                	push   $0x0
  8023d6:	6a 00                	push   $0x0
  8023d8:	6a 0e                	push   $0xe
  8023da:	e8 9b fe ff ff       	call   80227a <syscall>
  8023df:	83 c4 18             	add    $0x18,%esp
}
  8023e2:	c9                   	leave  
  8023e3:	c3                   	ret    

008023e4 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8023e4:	55                   	push   %ebp
  8023e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8023e7:	6a 00                	push   $0x0
  8023e9:	6a 00                	push   $0x0
  8023eb:	6a 00                	push   $0x0
  8023ed:	6a 00                	push   $0x0
  8023ef:	6a 00                	push   $0x0
  8023f1:	6a 0f                	push   $0xf
  8023f3:	e8 82 fe ff ff       	call   80227a <syscall>
  8023f8:	83 c4 18             	add    $0x18,%esp
}
  8023fb:	c9                   	leave  
  8023fc:	c3                   	ret    

008023fd <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8023fd:	55                   	push   %ebp
  8023fe:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802400:	6a 00                	push   $0x0
  802402:	6a 00                	push   $0x0
  802404:	6a 00                	push   $0x0
  802406:	6a 00                	push   $0x0
  802408:	ff 75 08             	pushl  0x8(%ebp)
  80240b:	6a 10                	push   $0x10
  80240d:	e8 68 fe ff ff       	call   80227a <syscall>
  802412:	83 c4 18             	add    $0x18,%esp
}
  802415:	c9                   	leave  
  802416:	c3                   	ret    

00802417 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802417:	55                   	push   %ebp
  802418:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80241a:	6a 00                	push   $0x0
  80241c:	6a 00                	push   $0x0
  80241e:	6a 00                	push   $0x0
  802420:	6a 00                	push   $0x0
  802422:	6a 00                	push   $0x0
  802424:	6a 11                	push   $0x11
  802426:	e8 4f fe ff ff       	call   80227a <syscall>
  80242b:	83 c4 18             	add    $0x18,%esp
}
  80242e:	90                   	nop
  80242f:	c9                   	leave  
  802430:	c3                   	ret    

00802431 <sys_cputc>:

void
sys_cputc(const char c)
{
  802431:	55                   	push   %ebp
  802432:	89 e5                	mov    %esp,%ebp
  802434:	83 ec 04             	sub    $0x4,%esp
  802437:	8b 45 08             	mov    0x8(%ebp),%eax
  80243a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80243d:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802441:	6a 00                	push   $0x0
  802443:	6a 00                	push   $0x0
  802445:	6a 00                	push   $0x0
  802447:	6a 00                	push   $0x0
  802449:	50                   	push   %eax
  80244a:	6a 01                	push   $0x1
  80244c:	e8 29 fe ff ff       	call   80227a <syscall>
  802451:	83 c4 18             	add    $0x18,%esp
}
  802454:	90                   	nop
  802455:	c9                   	leave  
  802456:	c3                   	ret    

00802457 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802457:	55                   	push   %ebp
  802458:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80245a:	6a 00                	push   $0x0
  80245c:	6a 00                	push   $0x0
  80245e:	6a 00                	push   $0x0
  802460:	6a 00                	push   $0x0
  802462:	6a 00                	push   $0x0
  802464:	6a 14                	push   $0x14
  802466:	e8 0f fe ff ff       	call   80227a <syscall>
  80246b:	83 c4 18             	add    $0x18,%esp
}
  80246e:	90                   	nop
  80246f:	c9                   	leave  
  802470:	c3                   	ret    

00802471 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802471:	55                   	push   %ebp
  802472:	89 e5                	mov    %esp,%ebp
  802474:	83 ec 04             	sub    $0x4,%esp
  802477:	8b 45 10             	mov    0x10(%ebp),%eax
  80247a:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80247d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802480:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802484:	8b 45 08             	mov    0x8(%ebp),%eax
  802487:	6a 00                	push   $0x0
  802489:	51                   	push   %ecx
  80248a:	52                   	push   %edx
  80248b:	ff 75 0c             	pushl  0xc(%ebp)
  80248e:	50                   	push   %eax
  80248f:	6a 15                	push   $0x15
  802491:	e8 e4 fd ff ff       	call   80227a <syscall>
  802496:	83 c4 18             	add    $0x18,%esp
}
  802499:	c9                   	leave  
  80249a:	c3                   	ret    

0080249b <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80249b:	55                   	push   %ebp
  80249c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80249e:	8b 55 10             	mov    0x10(%ebp),%edx
  8024a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8024a4:	6a 00                	push   $0x0
  8024a6:	6a 00                	push   $0x0
  8024a8:	52                   	push   %edx
  8024a9:	50                   	push   %eax
  8024aa:	ff 75 08             	pushl  0x8(%ebp)
  8024ad:	6a 16                	push   $0x16
  8024af:	e8 c6 fd ff ff       	call   80227a <syscall>
  8024b4:	83 c4 18             	add    $0x18,%esp
}
  8024b7:	c9                   	leave  
  8024b8:	c3                   	ret    

008024b9 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  8024b9:	55                   	push   %ebp
  8024ba:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8024bc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c2:	6a 00                	push   $0x0
  8024c4:	6a 00                	push   $0x0
  8024c6:	6a 00                	push   $0x0
  8024c8:	52                   	push   %edx
  8024c9:	50                   	push   %eax
  8024ca:	6a 17                	push   $0x17
  8024cc:	e8 a9 fd ff ff       	call   80227a <syscall>
  8024d1:	83 c4 18             	add    $0x18,%esp
}
  8024d4:	c9                   	leave  
  8024d5:	c3                   	ret    

008024d6 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8024d6:	55                   	push   %ebp
  8024d7:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8024d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024dc:	8b 45 08             	mov    0x8(%ebp),%eax
  8024df:	6a 00                	push   $0x0
  8024e1:	6a 00                	push   $0x0
  8024e3:	6a 00                	push   $0x0
  8024e5:	52                   	push   %edx
  8024e6:	50                   	push   %eax
  8024e7:	6a 18                	push   $0x18
  8024e9:	e8 8c fd ff ff       	call   80227a <syscall>
  8024ee:	83 c4 18             	add    $0x18,%esp
}
  8024f1:	c9                   	leave  
  8024f2:	c3                   	ret    

008024f3 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8024f3:	55                   	push   %ebp
  8024f4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8024f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8024f9:	6a 00                	push   $0x0
  8024fb:	ff 75 14             	pushl  0x14(%ebp)
  8024fe:	ff 75 10             	pushl  0x10(%ebp)
  802501:	ff 75 0c             	pushl  0xc(%ebp)
  802504:	50                   	push   %eax
  802505:	6a 19                	push   $0x19
  802507:	e8 6e fd ff ff       	call   80227a <syscall>
  80250c:	83 c4 18             	add    $0x18,%esp
}
  80250f:	c9                   	leave  
  802510:	c3                   	ret    

00802511 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802511:	55                   	push   %ebp
  802512:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802514:	8b 45 08             	mov    0x8(%ebp),%eax
  802517:	6a 00                	push   $0x0
  802519:	6a 00                	push   $0x0
  80251b:	6a 00                	push   $0x0
  80251d:	6a 00                	push   $0x0
  80251f:	50                   	push   %eax
  802520:	6a 1a                	push   $0x1a
  802522:	e8 53 fd ff ff       	call   80227a <syscall>
  802527:	83 c4 18             	add    $0x18,%esp
}
  80252a:	90                   	nop
  80252b:	c9                   	leave  
  80252c:	c3                   	ret    

0080252d <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80252d:	55                   	push   %ebp
  80252e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  802530:	8b 45 08             	mov    0x8(%ebp),%eax
  802533:	6a 00                	push   $0x0
  802535:	6a 00                	push   $0x0
  802537:	6a 00                	push   $0x0
  802539:	6a 00                	push   $0x0
  80253b:	50                   	push   %eax
  80253c:	6a 1b                	push   $0x1b
  80253e:	e8 37 fd ff ff       	call   80227a <syscall>
  802543:	83 c4 18             	add    $0x18,%esp
}
  802546:	c9                   	leave  
  802547:	c3                   	ret    

00802548 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802548:	55                   	push   %ebp
  802549:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80254b:	6a 00                	push   $0x0
  80254d:	6a 00                	push   $0x0
  80254f:	6a 00                	push   $0x0
  802551:	6a 00                	push   $0x0
  802553:	6a 00                	push   $0x0
  802555:	6a 05                	push   $0x5
  802557:	e8 1e fd ff ff       	call   80227a <syscall>
  80255c:	83 c4 18             	add    $0x18,%esp
}
  80255f:	c9                   	leave  
  802560:	c3                   	ret    

00802561 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802561:	55                   	push   %ebp
  802562:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802564:	6a 00                	push   $0x0
  802566:	6a 00                	push   $0x0
  802568:	6a 00                	push   $0x0
  80256a:	6a 00                	push   $0x0
  80256c:	6a 00                	push   $0x0
  80256e:	6a 06                	push   $0x6
  802570:	e8 05 fd ff ff       	call   80227a <syscall>
  802575:	83 c4 18             	add    $0x18,%esp
}
  802578:	c9                   	leave  
  802579:	c3                   	ret    

0080257a <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80257a:	55                   	push   %ebp
  80257b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80257d:	6a 00                	push   $0x0
  80257f:	6a 00                	push   $0x0
  802581:	6a 00                	push   $0x0
  802583:	6a 00                	push   $0x0
  802585:	6a 00                	push   $0x0
  802587:	6a 07                	push   $0x7
  802589:	e8 ec fc ff ff       	call   80227a <syscall>
  80258e:	83 c4 18             	add    $0x18,%esp
}
  802591:	c9                   	leave  
  802592:	c3                   	ret    

00802593 <sys_exit_env>:


void sys_exit_env(void)
{
  802593:	55                   	push   %ebp
  802594:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802596:	6a 00                	push   $0x0
  802598:	6a 00                	push   $0x0
  80259a:	6a 00                	push   $0x0
  80259c:	6a 00                	push   $0x0
  80259e:	6a 00                	push   $0x0
  8025a0:	6a 1c                	push   $0x1c
  8025a2:	e8 d3 fc ff ff       	call   80227a <syscall>
  8025a7:	83 c4 18             	add    $0x18,%esp
}
  8025aa:	90                   	nop
  8025ab:	c9                   	leave  
  8025ac:	c3                   	ret    

008025ad <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  8025ad:	55                   	push   %ebp
  8025ae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  8025b0:	6a 00                	push   $0x0
  8025b2:	6a 00                	push   $0x0
  8025b4:	ff 75 10             	pushl  0x10(%ebp)
  8025b7:	ff 75 0c             	pushl  0xc(%ebp)
  8025ba:	ff 75 08             	pushl  0x8(%ebp)
  8025bd:	6a 13                	push   $0x13
  8025bf:	e8 b6 fc ff ff       	call   80227a <syscall>
  8025c4:	83 c4 18             	add    $0x18,%esp
	return ;
  8025c7:	90                   	nop
}
  8025c8:	c9                   	leave  
  8025c9:	c3                   	ret    

008025ca <sys_rcr2>:
uint32 sys_rcr2()
{
  8025ca:	55                   	push   %ebp
  8025cb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  8025cd:	6a 00                	push   $0x0
  8025cf:	6a 00                	push   $0x0
  8025d1:	6a 00                	push   $0x0
  8025d3:	6a 00                	push   $0x0
  8025d5:	6a 00                	push   $0x0
  8025d7:	6a 1e                	push   $0x1e
  8025d9:	e8 9c fc ff ff       	call   80227a <syscall>
  8025de:	83 c4 18             	add    $0x18,%esp
}
  8025e1:	c9                   	leave  
  8025e2:	c3                   	ret    

008025e3 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8025e3:	55                   	push   %ebp
  8025e4:	89 e5                	mov    %esp,%ebp
  8025e6:	83 ec 04             	sub    $0x4,%esp
  8025e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ec:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8025ef:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8025f3:	6a 00                	push   $0x0
  8025f5:	6a 00                	push   $0x0
  8025f7:	6a 00                	push   $0x0
  8025f9:	6a 00                	push   $0x0
  8025fb:	50                   	push   %eax
  8025fc:	6a 1f                	push   $0x1f
  8025fe:	e8 77 fc ff ff       	call   80227a <syscall>
  802603:	83 c4 18             	add    $0x18,%esp
	return ;
  802606:	90                   	nop
}
  802607:	c9                   	leave  
  802608:	c3                   	ret    

00802609 <rsttst>:
void rsttst()
{
  802609:	55                   	push   %ebp
  80260a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80260c:	6a 00                	push   $0x0
  80260e:	6a 00                	push   $0x0
  802610:	6a 00                	push   $0x0
  802612:	6a 00                	push   $0x0
  802614:	6a 00                	push   $0x0
  802616:	6a 21                	push   $0x21
  802618:	e8 5d fc ff ff       	call   80227a <syscall>
  80261d:	83 c4 18             	add    $0x18,%esp
	return ;
  802620:	90                   	nop
}
  802621:	c9                   	leave  
  802622:	c3                   	ret    

00802623 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802623:	55                   	push   %ebp
  802624:	89 e5                	mov    %esp,%ebp
  802626:	83 ec 04             	sub    $0x4,%esp
  802629:	8b 45 14             	mov    0x14(%ebp),%eax
  80262c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  80262f:	8b 55 18             	mov    0x18(%ebp),%edx
  802632:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802636:	52                   	push   %edx
  802637:	50                   	push   %eax
  802638:	ff 75 10             	pushl  0x10(%ebp)
  80263b:	ff 75 0c             	pushl  0xc(%ebp)
  80263e:	ff 75 08             	pushl  0x8(%ebp)
  802641:	6a 20                	push   $0x20
  802643:	e8 32 fc ff ff       	call   80227a <syscall>
  802648:	83 c4 18             	add    $0x18,%esp
	return ;
  80264b:	90                   	nop
}
  80264c:	c9                   	leave  
  80264d:	c3                   	ret    

0080264e <chktst>:
void chktst(uint32 n)
{
  80264e:	55                   	push   %ebp
  80264f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802651:	6a 00                	push   $0x0
  802653:	6a 00                	push   $0x0
  802655:	6a 00                	push   $0x0
  802657:	6a 00                	push   $0x0
  802659:	ff 75 08             	pushl  0x8(%ebp)
  80265c:	6a 22                	push   $0x22
  80265e:	e8 17 fc ff ff       	call   80227a <syscall>
  802663:	83 c4 18             	add    $0x18,%esp
	return ;
  802666:	90                   	nop
}
  802667:	c9                   	leave  
  802668:	c3                   	ret    

00802669 <inctst>:

void inctst()
{
  802669:	55                   	push   %ebp
  80266a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80266c:	6a 00                	push   $0x0
  80266e:	6a 00                	push   $0x0
  802670:	6a 00                	push   $0x0
  802672:	6a 00                	push   $0x0
  802674:	6a 00                	push   $0x0
  802676:	6a 23                	push   $0x23
  802678:	e8 fd fb ff ff       	call   80227a <syscall>
  80267d:	83 c4 18             	add    $0x18,%esp
	return ;
  802680:	90                   	nop
}
  802681:	c9                   	leave  
  802682:	c3                   	ret    

00802683 <gettst>:
uint32 gettst()
{
  802683:	55                   	push   %ebp
  802684:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802686:	6a 00                	push   $0x0
  802688:	6a 00                	push   $0x0
  80268a:	6a 00                	push   $0x0
  80268c:	6a 00                	push   $0x0
  80268e:	6a 00                	push   $0x0
  802690:	6a 24                	push   $0x24
  802692:	e8 e3 fb ff ff       	call   80227a <syscall>
  802697:	83 c4 18             	add    $0x18,%esp
}
  80269a:	c9                   	leave  
  80269b:	c3                   	ret    

0080269c <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80269c:	55                   	push   %ebp
  80269d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80269f:	6a 00                	push   $0x0
  8026a1:	6a 00                	push   $0x0
  8026a3:	6a 00                	push   $0x0
  8026a5:	6a 00                	push   $0x0
  8026a7:	6a 00                	push   $0x0
  8026a9:	6a 25                	push   $0x25
  8026ab:	e8 ca fb ff ff       	call   80227a <syscall>
  8026b0:	83 c4 18             	add    $0x18,%esp
  8026b3:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  8026b8:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  8026bd:	c9                   	leave  
  8026be:	c3                   	ret    

008026bf <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  8026bf:	55                   	push   %ebp
  8026c0:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  8026c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c5:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  8026ca:	6a 00                	push   $0x0
  8026cc:	6a 00                	push   $0x0
  8026ce:	6a 00                	push   $0x0
  8026d0:	6a 00                	push   $0x0
  8026d2:	ff 75 08             	pushl  0x8(%ebp)
  8026d5:	6a 26                	push   $0x26
  8026d7:	e8 9e fb ff ff       	call   80227a <syscall>
  8026dc:	83 c4 18             	add    $0x18,%esp
	return ;
  8026df:	90                   	nop
}
  8026e0:	c9                   	leave  
  8026e1:	c3                   	ret    

008026e2 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8026e2:	55                   	push   %ebp
  8026e3:	89 e5                	mov    %esp,%ebp
  8026e5:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8026e6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8026e9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8026ec:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8026f2:	6a 00                	push   $0x0
  8026f4:	53                   	push   %ebx
  8026f5:	51                   	push   %ecx
  8026f6:	52                   	push   %edx
  8026f7:	50                   	push   %eax
  8026f8:	6a 27                	push   $0x27
  8026fa:	e8 7b fb ff ff       	call   80227a <syscall>
  8026ff:	83 c4 18             	add    $0x18,%esp
}
  802702:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802705:	c9                   	leave  
  802706:	c3                   	ret    

00802707 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802707:	55                   	push   %ebp
  802708:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80270a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80270d:	8b 45 08             	mov    0x8(%ebp),%eax
  802710:	6a 00                	push   $0x0
  802712:	6a 00                	push   $0x0
  802714:	6a 00                	push   $0x0
  802716:	52                   	push   %edx
  802717:	50                   	push   %eax
  802718:	6a 28                	push   $0x28
  80271a:	e8 5b fb ff ff       	call   80227a <syscall>
  80271f:	83 c4 18             	add    $0x18,%esp
}
  802722:	c9                   	leave  
  802723:	c3                   	ret    

00802724 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802724:	55                   	push   %ebp
  802725:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802727:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80272a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80272d:	8b 45 08             	mov    0x8(%ebp),%eax
  802730:	6a 00                	push   $0x0
  802732:	51                   	push   %ecx
  802733:	ff 75 10             	pushl  0x10(%ebp)
  802736:	52                   	push   %edx
  802737:	50                   	push   %eax
  802738:	6a 29                	push   $0x29
  80273a:	e8 3b fb ff ff       	call   80227a <syscall>
  80273f:	83 c4 18             	add    $0x18,%esp
}
  802742:	c9                   	leave  
  802743:	c3                   	ret    

00802744 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802744:	55                   	push   %ebp
  802745:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802747:	6a 00                	push   $0x0
  802749:	6a 00                	push   $0x0
  80274b:	ff 75 10             	pushl  0x10(%ebp)
  80274e:	ff 75 0c             	pushl  0xc(%ebp)
  802751:	ff 75 08             	pushl  0x8(%ebp)
  802754:	6a 12                	push   $0x12
  802756:	e8 1f fb ff ff       	call   80227a <syscall>
  80275b:	83 c4 18             	add    $0x18,%esp
	return ;
  80275e:	90                   	nop
}
  80275f:	c9                   	leave  
  802760:	c3                   	ret    

00802761 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802761:	55                   	push   %ebp
  802762:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802764:	8b 55 0c             	mov    0xc(%ebp),%edx
  802767:	8b 45 08             	mov    0x8(%ebp),%eax
  80276a:	6a 00                	push   $0x0
  80276c:	6a 00                	push   $0x0
  80276e:	6a 00                	push   $0x0
  802770:	52                   	push   %edx
  802771:	50                   	push   %eax
  802772:	6a 2a                	push   $0x2a
  802774:	e8 01 fb ff ff       	call   80227a <syscall>
  802779:	83 c4 18             	add    $0x18,%esp
	return;
  80277c:	90                   	nop
}
  80277d:	c9                   	leave  
  80277e:	c3                   	ret    

0080277f <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80277f:	55                   	push   %ebp
  802780:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802782:	6a 00                	push   $0x0
  802784:	6a 00                	push   $0x0
  802786:	6a 00                	push   $0x0
  802788:	6a 00                	push   $0x0
  80278a:	6a 00                	push   $0x0
  80278c:	6a 2b                	push   $0x2b
  80278e:	e8 e7 fa ff ff       	call   80227a <syscall>
  802793:	83 c4 18             	add    $0x18,%esp
}
  802796:	c9                   	leave  
  802797:	c3                   	ret    

00802798 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802798:	55                   	push   %ebp
  802799:	89 e5                	mov    %esp,%ebp
  80279b:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80279e:	83 ec 04             	sub    $0x4,%esp
  8027a1:	68 44 3b 80 00       	push   $0x803b44
  8027a6:	68 0a 01 00 00       	push   $0x10a
  8027ab:	68 54 3b 80 00       	push   $0x803b54
  8027b0:	e8 2f e2 ff ff       	call   8009e4 <_panic>

008027b5 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  8027b5:	55                   	push   %ebp
  8027b6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  8027b8:	6a 00                	push   $0x0
  8027ba:	6a 00                	push   $0x0
  8027bc:	6a 00                	push   $0x0
  8027be:	ff 75 0c             	pushl  0xc(%ebp)
  8027c1:	ff 75 08             	pushl  0x8(%ebp)
  8027c4:	6a 33                	push   $0x33
  8027c6:	e8 af fa ff ff       	call   80227a <syscall>
  8027cb:	83 c4 18             	add    $0x18,%esp
	return;
  8027ce:	90                   	nop
}
  8027cf:	c9                   	leave  
  8027d0:	c3                   	ret    

008027d1 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  8027d1:	55                   	push   %ebp
  8027d2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8027d4:	6a 00                	push   $0x0
  8027d6:	6a 00                	push   $0x0
  8027d8:	6a 00                	push   $0x0
  8027da:	ff 75 0c             	pushl  0xc(%ebp)
  8027dd:	ff 75 08             	pushl  0x8(%ebp)
  8027e0:	6a 34                	push   $0x34
  8027e2:	e8 93 fa ff ff       	call   80227a <syscall>
  8027e7:	83 c4 18             	add    $0x18,%esp
	return ;
  8027ea:	90                   	nop
}
  8027eb:	c9                   	leave  
  8027ec:	c3                   	ret    

008027ed <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8027ed:	55                   	push   %ebp
  8027ee:	89 e5                	mov    %esp,%ebp
  8027f0:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8027f3:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8027fa:	eb 36                	jmp    802832 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8027fc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027ff:	c1 e0 04             	shl    $0x4,%eax
  802802:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802807:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80280d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802810:	c1 e0 04             	shl    $0x4,%eax
  802813:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  802818:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80281e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802821:	c1 e0 04             	shl    $0x4,%eax
  802824:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802829:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80282f:	ff 45 fc             	incl   -0x4(%ebp)
  802832:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802836:	7e c4                	jle    8027fc <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802838:	90                   	nop
  802839:	c9                   	leave  
  80283a:	c3                   	ret    

0080283b <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  80283b:	55                   	push   %ebp
  80283c:	89 e5                	mov    %esp,%ebp
  80283e:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802841:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802848:	eb 24                	jmp    80286e <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80284a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80284d:	c1 e0 04             	shl    $0x4,%eax
  802850:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802855:	8b 00                	mov    (%eax),%eax
  802857:	83 ec 04             	sub    $0x4,%esp
  80285a:	50                   	push   %eax
  80285b:	ff 75 f4             	pushl  -0xc(%ebp)
  80285e:	68 64 3b 80 00       	push   $0x803b64
  802863:	e8 4a e4 ff ff       	call   800cb2 <cprintf>
  802868:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80286b:	ff 45 f4             	incl   -0xc(%ebp)
  80286e:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802872:	7e d6                	jle    80284a <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802874:	90                   	nop
  802875:	c9                   	leave  
  802876:	c3                   	ret    

00802877 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802877:	55                   	push   %ebp
  802878:	89 e5                	mov    %esp,%ebp
  80287a:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80287d:	8b 45 08             	mov    0x8(%ebp),%eax
  802880:	83 e8 0a             	sub    $0xa,%eax
  802883:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802886:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802889:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80288c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80288f:	8a 00                	mov    (%eax),%al
  802891:	0f b6 c0             	movzbl %al,%eax
  802894:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802897:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80289a:	ba 01 00 00 00       	mov    $0x1,%edx
  80289f:	88 c1                	mov    %al,%cl
  8028a1:	d3 e2                	shl    %cl,%edx
  8028a3:	89 d0                	mov    %edx,%eax

}
  8028a5:	c9                   	leave  
  8028a6:	c3                   	ret    

008028a7 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  8028a7:	55                   	push   %ebp
  8028a8:	89 e5                	mov    %esp,%ebp
  8028aa:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  8028ad:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8028b1:	75 0a                	jne    8028bd <alloc_block+0x16>
  8028b3:	b8 00 00 00 00       	mov    $0x0,%eax
  8028b8:	e9 9e 04 00 00       	jmp    802d5b <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  8028bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8028c0:	83 c0 0a             	add    $0xa,%eax
  8028c3:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8028c6:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  8028cd:	eb 1e                	jmp    8028ed <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  8028cf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028d2:	ba 01 00 00 00       	mov    $0x1,%edx
  8028d7:	88 c1                	mov    %al,%cl
  8028d9:	d3 e2                	shl    %cl,%edx
  8028db:	89 d0                	mov    %edx,%eax
  8028dd:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8028e0:	72 08                	jb     8028ea <alloc_block+0x43>
			level=i;
  8028e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8028e5:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8028e8:	eb 09                	jmp    8028f3 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8028ea:	ff 45 f0             	incl   -0x10(%ebp)
  8028ed:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8028f1:	7e dc                	jle    8028cf <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8028f3:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8028fa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028fd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802900:	eb 23                	jmp    802925 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802902:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802905:	c1 e0 04             	shl    $0x4,%eax
  802908:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80290d:	8b 00                	mov    (%eax),%eax
  80290f:	85 c0                	test   %eax,%eax
  802911:	74 0f                	je     802922 <alloc_block+0x7b>
			found = 1;
  802913:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  80291a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80291d:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802920:	eb 09                	jmp    80292b <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802922:	ff 45 e4             	incl   -0x1c(%ebp)
  802925:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802929:	7e d7                	jle    802902 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  80292b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80292f:	0f 85 4e 03 00 00    	jne    802c83 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802935:	e8 ed f3 ff ff       	call   801d27 <create_buddy_space>
  80293a:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  80293d:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802941:	75 0a                	jne    80294d <alloc_block+0xa6>
  802943:	b8 00 00 00 00       	mov    $0x0,%eax
  802948:	e9 0e 04 00 00       	jmp    802d5b <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  80294d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802950:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802953:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802956:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802959:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80295c:	05 00 08 00 00       	add    $0x800,%eax
  802961:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802964:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802967:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  80296a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80296d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802971:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802974:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802977:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80297a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  80297e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802981:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802984:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802988:	75 14                	jne    80299e <alloc_block+0xf7>
  80298a:	83 ec 04             	sub    $0x4,%esp
  80298d:	68 74 3b 80 00       	push   $0x803b74
  802992:	6a 5a                	push   $0x5a
  802994:	68 97 3b 80 00       	push   $0x803b97
  802999:	e8 46 e0 ff ff       	call   8009e4 <_panic>
  80299e:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8029a4:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029a7:	89 50 02             	mov    %edx,0x2(%eax)
  8029aa:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029ad:	8b 40 02             	mov    0x2(%eax),%eax
  8029b0:	85 c0                	test   %eax,%eax
  8029b2:	74 0d                	je     8029c1 <alloc_block+0x11a>
  8029b4:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8029b9:	8b 55 cc             	mov    -0x34(%ebp),%edx
  8029bc:	89 50 06             	mov    %edx,0x6(%eax)
  8029bf:	eb 08                	jmp    8029c9 <alloc_block+0x122>
  8029c1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029c4:	a3 94 41 a0 00       	mov    %eax,0xa04194
  8029c9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029cc:	a3 90 41 a0 00       	mov    %eax,0xa04190
  8029d1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8029d4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029db:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  8029e0:	40                   	inc    %eax
  8029e1:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  8029e6:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8029ea:	75 14                	jne    802a00 <alloc_block+0x159>
  8029ec:	83 ec 04             	sub    $0x4,%esp
  8029ef:	68 74 3b 80 00       	push   $0x803b74
  8029f4:	6a 5b                	push   $0x5b
  8029f6:	68 97 3b 80 00       	push   $0x803b97
  8029fb:	e8 e4 df ff ff       	call   8009e4 <_panic>
  802a00:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802a06:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a09:	89 50 02             	mov    %edx,0x2(%eax)
  802a0c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a0f:	8b 40 02             	mov    0x2(%eax),%eax
  802a12:	85 c0                	test   %eax,%eax
  802a14:	74 0d                	je     802a23 <alloc_block+0x17c>
  802a16:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802a1b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802a1e:	89 50 06             	mov    %edx,0x6(%eax)
  802a21:	eb 08                	jmp    802a2b <alloc_block+0x184>
  802a23:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a26:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802a2b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a2e:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802a33:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a36:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a3d:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802a42:	40                   	inc    %eax
  802a43:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802a48:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802a4f:	e9 2f 02 00 00       	jmp    802c83 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802a54:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a57:	c1 e0 04             	shl    $0x4,%eax
  802a5a:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802a5f:	8b 00                	mov    (%eax),%eax
  802a61:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802a64:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802a68:	75 14                	jne    802a7e <alloc_block+0x1d7>
  802a6a:	83 ec 04             	sub    $0x4,%esp
  802a6d:	68 af 3b 80 00       	push   $0x803baf
  802a72:	6a 62                	push   $0x62
  802a74:	68 97 3b 80 00       	push   $0x803b97
  802a79:	e8 66 df ff ff       	call   8009e4 <_panic>
  802a7e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a81:	8b 40 02             	mov    0x2(%eax),%eax
  802a84:	85 c0                	test   %eax,%eax
  802a86:	74 11                	je     802a99 <alloc_block+0x1f2>
  802a88:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a8b:	8b 40 02             	mov    0x2(%eax),%eax
  802a8e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802a91:	8b 52 06             	mov    0x6(%edx),%edx
  802a94:	89 50 06             	mov    %edx,0x6(%eax)
  802a97:	eb 14                	jmp    802aad <alloc_block+0x206>
  802a99:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a9c:	8b 40 06             	mov    0x6(%eax),%eax
  802a9f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802aa2:	c1 e2 04             	shl    $0x4,%edx
  802aa5:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802aab:	89 02                	mov    %eax,(%edx)
  802aad:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ab0:	8b 40 06             	mov    0x6(%eax),%eax
  802ab3:	85 c0                	test   %eax,%eax
  802ab5:	74 11                	je     802ac8 <alloc_block+0x221>
  802ab7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802aba:	8b 40 06             	mov    0x6(%eax),%eax
  802abd:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802ac0:	8b 52 02             	mov    0x2(%edx),%edx
  802ac3:	89 50 02             	mov    %edx,0x2(%eax)
  802ac6:	eb 14                	jmp    802adc <alloc_block+0x235>
  802ac8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802acb:	8b 40 02             	mov    0x2(%eax),%eax
  802ace:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802ad1:	c1 e2 04             	shl    $0x4,%edx
  802ad4:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802ada:	89 02                	mov    %eax,(%edx)
  802adc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802adf:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ae6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ae9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802af0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802af3:	c1 e0 04             	shl    $0x4,%eax
  802af6:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802afb:	8b 00                	mov    (%eax),%eax
  802afd:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b00:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b03:	c1 e0 04             	shl    $0x4,%eax
  802b06:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802b0b:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802b0d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b10:	48                   	dec    %eax
  802b11:	ba 01 00 00 00       	mov    $0x1,%edx
  802b16:	88 c1                	mov    %al,%cl
  802b18:	d3 e2                	shl    %cl,%edx
  802b1a:	89 d0                	mov    %edx,%eax
  802b1c:	89 c2                	mov    %eax,%edx
  802b1e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b21:	31 d0                	xor    %edx,%eax
  802b23:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802b26:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802b29:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802b2c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b2f:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b32:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b35:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802b37:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b3a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802b3e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b41:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802b45:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b48:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b4b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b4e:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802b50:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802b54:	75 14                	jne    802b6a <alloc_block+0x2c3>
  802b56:	83 ec 04             	sub    $0x4,%esp
  802b59:	68 74 3b 80 00       	push   $0x803b74
  802b5e:	6a 69                	push   $0x69
  802b60:	68 97 3b 80 00       	push   $0x803b97
  802b65:	e8 7a de ff ff       	call   8009e4 <_panic>
  802b6a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b6d:	48                   	dec    %eax
  802b6e:	c1 e0 04             	shl    $0x4,%eax
  802b71:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b76:	8b 10                	mov    (%eax),%edx
  802b78:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b7b:	89 50 02             	mov    %edx,0x2(%eax)
  802b7e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b81:	8b 40 02             	mov    0x2(%eax),%eax
  802b84:	85 c0                	test   %eax,%eax
  802b86:	74 16                	je     802b9e <alloc_block+0x2f7>
  802b88:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b8b:	48                   	dec    %eax
  802b8c:	c1 e0 04             	shl    $0x4,%eax
  802b8f:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b94:	8b 00                	mov    (%eax),%eax
  802b96:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802b99:	89 50 06             	mov    %edx,0x6(%eax)
  802b9c:	eb 12                	jmp    802bb0 <alloc_block+0x309>
  802b9e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ba1:	48                   	dec    %eax
  802ba2:	c1 e0 04             	shl    $0x4,%eax
  802ba5:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802bab:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bae:	89 02                	mov    %eax,(%edx)
  802bb0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bb3:	48                   	dec    %eax
  802bb4:	c1 e0 04             	shl    $0x4,%eax
  802bb7:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802bbd:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bc0:	89 02                	mov    %eax,(%edx)
  802bc2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bc5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bcc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bcf:	48                   	dec    %eax
  802bd0:	89 c2                	mov    %eax,%edx
  802bd2:	c1 e2 04             	shl    $0x4,%edx
  802bd5:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802bdb:	8b 12                	mov    (%edx),%edx
  802bdd:	42                   	inc    %edx
  802bde:	c1 e0 04             	shl    $0x4,%eax
  802be1:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802be6:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802be8:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802bec:	75 14                	jne    802c02 <alloc_block+0x35b>
  802bee:	83 ec 04             	sub    $0x4,%esp
  802bf1:	68 74 3b 80 00       	push   $0x803b74
  802bf6:	6a 6a                	push   $0x6a
  802bf8:	68 97 3b 80 00       	push   $0x803b97
  802bfd:	e8 e2 dd ff ff       	call   8009e4 <_panic>
  802c02:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c05:	48                   	dec    %eax
  802c06:	c1 e0 04             	shl    $0x4,%eax
  802c09:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c0e:	8b 10                	mov    (%eax),%edx
  802c10:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c13:	89 50 02             	mov    %edx,0x2(%eax)
  802c16:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c19:	8b 40 02             	mov    0x2(%eax),%eax
  802c1c:	85 c0                	test   %eax,%eax
  802c1e:	74 16                	je     802c36 <alloc_block+0x38f>
  802c20:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c23:	48                   	dec    %eax
  802c24:	c1 e0 04             	shl    $0x4,%eax
  802c27:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c2c:	8b 00                	mov    (%eax),%eax
  802c2e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c31:	89 50 06             	mov    %edx,0x6(%eax)
  802c34:	eb 12                	jmp    802c48 <alloc_block+0x3a1>
  802c36:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c39:	48                   	dec    %eax
  802c3a:	c1 e0 04             	shl    $0x4,%eax
  802c3d:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802c43:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c46:	89 02                	mov    %eax,(%edx)
  802c48:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c4b:	48                   	dec    %eax
  802c4c:	c1 e0 04             	shl    $0x4,%eax
  802c4f:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802c55:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c58:	89 02                	mov    %eax,(%edx)
  802c5a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c5d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c64:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c67:	48                   	dec    %eax
  802c68:	89 c2                	mov    %eax,%edx
  802c6a:	c1 e2 04             	shl    $0x4,%edx
  802c6d:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802c73:	8b 12                	mov    (%edx),%edx
  802c75:	42                   	inc    %edx
  802c76:	c1 e0 04             	shl    $0x4,%eax
  802c79:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c7e:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802c80:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802c83:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c86:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c89:	0f 87 c5 fd ff ff    	ja     802a54 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802c8f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c92:	c1 e0 04             	shl    $0x4,%eax
  802c95:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c9a:	8b 00                	mov    (%eax),%eax
  802c9c:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802c9f:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802ca3:	75 14                	jne    802cb9 <alloc_block+0x412>
  802ca5:	83 ec 04             	sub    $0x4,%esp
  802ca8:	68 af 3b 80 00       	push   $0x803baf
  802cad:	6a 6e                	push   $0x6e
  802caf:	68 97 3b 80 00       	push   $0x803b97
  802cb4:	e8 2b dd ff ff       	call   8009e4 <_panic>
  802cb9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cbc:	8b 40 02             	mov    0x2(%eax),%eax
  802cbf:	85 c0                	test   %eax,%eax
  802cc1:	74 11                	je     802cd4 <alloc_block+0x42d>
  802cc3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cc6:	8b 40 02             	mov    0x2(%eax),%eax
  802cc9:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802ccc:	8b 52 06             	mov    0x6(%edx),%edx
  802ccf:	89 50 06             	mov    %edx,0x6(%eax)
  802cd2:	eb 14                	jmp    802ce8 <alloc_block+0x441>
  802cd4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cd7:	8b 40 06             	mov    0x6(%eax),%eax
  802cda:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802cdd:	c1 e2 04             	shl    $0x4,%edx
  802ce0:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802ce6:	89 02                	mov    %eax,(%edx)
  802ce8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ceb:	8b 40 06             	mov    0x6(%eax),%eax
  802cee:	85 c0                	test   %eax,%eax
  802cf0:	74 11                	je     802d03 <alloc_block+0x45c>
  802cf2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cf5:	8b 40 06             	mov    0x6(%eax),%eax
  802cf8:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802cfb:	8b 52 02             	mov    0x2(%edx),%edx
  802cfe:	89 50 02             	mov    %edx,0x2(%eax)
  802d01:	eb 14                	jmp    802d17 <alloc_block+0x470>
  802d03:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d06:	8b 40 02             	mov    0x2(%eax),%eax
  802d09:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802d0c:	c1 e2 04             	shl    $0x4,%edx
  802d0f:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802d15:	89 02                	mov    %eax,(%edx)
  802d17:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d1a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802d21:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d24:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d2b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d2e:	c1 e0 04             	shl    $0x4,%eax
  802d31:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802d36:	8b 00                	mov    (%eax),%eax
  802d38:	8d 50 ff             	lea    -0x1(%eax),%edx
  802d3b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d3e:	c1 e0 04             	shl    $0x4,%eax
  802d41:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802d46:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802d48:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d4b:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802d4f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d52:	83 c0 0a             	add    $0xa,%eax
  802d55:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802d58:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802d5b:	c9                   	leave  
  802d5c:	c3                   	ret    

00802d5d <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802d5d:	55                   	push   %ebp
  802d5e:	89 e5                	mov    %esp,%ebp
  802d60:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802d63:	8b 45 08             	mov    0x8(%ebp),%eax
  802d66:	83 e8 0a             	sub    $0xa,%eax
  802d69:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802d6c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d6f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802d72:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d75:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802d79:	e9 1a 01 00 00       	jmp    802e98 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802d7e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d81:	83 c0 0a             	add    $0xa,%eax
  802d84:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802d87:	ff 75 ec             	pushl  -0x14(%ebp)
  802d8a:	e8 e8 fa ff ff       	call   802877 <get_block_size>
  802d8f:	83 c4 04             	add    $0x4,%esp
  802d92:	33 45 f4             	xor    -0xc(%ebp),%eax
  802d95:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802d98:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d9b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802d9e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802da1:	8a 40 01             	mov    0x1(%eax),%al
  802da4:	3c 01                	cmp    $0x1,%al
  802da6:	0f 85 f9 00 00 00    	jne    802ea5 <free_block+0x148>
  802dac:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802daf:	8a 10                	mov    (%eax),%dl
  802db1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802db4:	8a 00                	mov    (%eax),%al
  802db6:	38 c2                	cmp    %al,%dl
  802db8:	0f 85 e7 00 00 00    	jne    802ea5 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802dbe:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802dc1:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802dc4:	73 06                	jae    802dcc <free_block+0x6f>
  802dc6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802dc9:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802dcc:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802dd0:	75 17                	jne    802de9 <free_block+0x8c>
  802dd2:	83 ec 04             	sub    $0x4,%esp
  802dd5:	68 af 3b 80 00       	push   $0x803baf
  802dda:	68 83 00 00 00       	push   $0x83
  802ddf:	68 97 3b 80 00       	push   $0x803b97
  802de4:	e8 fb db ff ff       	call   8009e4 <_panic>
  802de9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dec:	8b 40 02             	mov    0x2(%eax),%eax
  802def:	85 c0                	test   %eax,%eax
  802df1:	74 11                	je     802e04 <free_block+0xa7>
  802df3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802df6:	8b 40 02             	mov    0x2(%eax),%eax
  802df9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802dfc:	8b 52 06             	mov    0x6(%edx),%edx
  802dff:	89 50 06             	mov    %edx,0x6(%eax)
  802e02:	eb 19                	jmp    802e1d <free_block+0xc0>
  802e04:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e07:	8a 00                	mov    (%eax),%al
  802e09:	0f b6 d0             	movzbl %al,%edx
  802e0c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e0f:	8b 40 06             	mov    0x6(%eax),%eax
  802e12:	c1 e2 04             	shl    $0x4,%edx
  802e15:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802e1b:	89 02                	mov    %eax,(%edx)
  802e1d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e20:	8b 40 06             	mov    0x6(%eax),%eax
  802e23:	85 c0                	test   %eax,%eax
  802e25:	74 11                	je     802e38 <free_block+0xdb>
  802e27:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e2a:	8b 40 06             	mov    0x6(%eax),%eax
  802e2d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802e30:	8b 52 02             	mov    0x2(%edx),%edx
  802e33:	89 50 02             	mov    %edx,0x2(%eax)
  802e36:	eb 19                	jmp    802e51 <free_block+0xf4>
  802e38:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e3b:	8a 00                	mov    (%eax),%al
  802e3d:	0f b6 d0             	movzbl %al,%edx
  802e40:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e43:	8b 40 02             	mov    0x2(%eax),%eax
  802e46:	c1 e2 04             	shl    $0x4,%edx
  802e49:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802e4f:	89 02                	mov    %eax,(%edx)
  802e51:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e54:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e5b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e5e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e65:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e68:	8a 00                	mov    (%eax),%al
  802e6a:	0f b6 c0             	movzbl %al,%eax
  802e6d:	89 c2                	mov    %eax,%edx
  802e6f:	c1 e2 04             	shl    $0x4,%edx
  802e72:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802e78:	8b 12                	mov    (%edx),%edx
  802e7a:	4a                   	dec    %edx
  802e7b:	c1 e0 04             	shl    $0x4,%eax
  802e7e:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802e83:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802e85:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e88:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802e8b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e8e:	8a 00                	mov    (%eax),%al
  802e90:	8d 50 01             	lea    0x1(%eax),%edx
  802e93:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e96:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802e98:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e9b:	8a 00                	mov    (%eax),%al
  802e9d:	3c 0b                	cmp    $0xb,%al
  802e9f:	0f 86 d9 fe ff ff    	jbe    802d7e <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802ea5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ea8:	8a 00                	mov    (%eax),%al
  802eaa:	3c 0b                	cmp    $0xb,%al
  802eac:	76 1c                	jbe    802eca <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802eae:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eb1:	83 c0 0a             	add    $0xa,%eax
  802eb4:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802eb7:	83 ec 0c             	sub    $0xc,%esp
  802eba:	ff 75 e0             	pushl  -0x20(%ebp)
  802ebd:	e8 af ee ff ff       	call   801d71 <delete_buddy_space>
  802ec2:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802ec5:	e9 af 00 00 00       	jmp    802f79 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802eca:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802ece:	75 17                	jne    802ee7 <free_block+0x18a>
  802ed0:	83 ec 04             	sub    $0x4,%esp
  802ed3:	68 74 3b 80 00       	push   $0x803b74
  802ed8:	68 8d 00 00 00       	push   $0x8d
  802edd:	68 97 3b 80 00       	push   $0x803b97
  802ee2:	e8 fd da ff ff       	call   8009e4 <_panic>
  802ee7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eea:	8a 00                	mov    (%eax),%al
  802eec:	0f b6 c0             	movzbl %al,%eax
  802eef:	c1 e0 04             	shl    $0x4,%eax
  802ef2:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ef7:	8b 10                	mov    (%eax),%edx
  802ef9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802efc:	89 50 02             	mov    %edx,0x2(%eax)
  802eff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f02:	8b 40 02             	mov    0x2(%eax),%eax
  802f05:	85 c0                	test   %eax,%eax
  802f07:	74 1a                	je     802f23 <free_block+0x1c6>
  802f09:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f0c:	8a 00                	mov    (%eax),%al
  802f0e:	0f b6 c0             	movzbl %al,%eax
  802f11:	c1 e0 04             	shl    $0x4,%eax
  802f14:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802f19:	8b 00                	mov    (%eax),%eax
  802f1b:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802f1e:	89 50 06             	mov    %edx,0x6(%eax)
  802f21:	eb 16                	jmp    802f39 <free_block+0x1dc>
  802f23:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f26:	8a 00                	mov    (%eax),%al
  802f28:	0f b6 c0             	movzbl %al,%eax
  802f2b:	c1 e0 04             	shl    $0x4,%eax
  802f2e:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802f34:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f37:	89 02                	mov    %eax,(%edx)
  802f39:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f3c:	8a 00                	mov    (%eax),%al
  802f3e:	0f b6 c0             	movzbl %al,%eax
  802f41:	c1 e0 04             	shl    $0x4,%eax
  802f44:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802f4a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f4d:	89 02                	mov    %eax,(%edx)
  802f4f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f52:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f59:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f5c:	8a 00                	mov    (%eax),%al
  802f5e:	0f b6 c0             	movzbl %al,%eax
  802f61:	89 c2                	mov    %eax,%edx
  802f63:	c1 e2 04             	shl    $0x4,%edx
  802f66:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802f6c:	8b 12                	mov    (%edx),%edx
  802f6e:	42                   	inc    %edx
  802f6f:	c1 e0 04             	shl    $0x4,%eax
  802f72:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802f77:	89 10                	mov    %edx,(%eax)
}
  802f79:	90                   	nop
  802f7a:	c9                   	leave  
  802f7b:	c3                   	ret    

00802f7c <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802f7c:	55                   	push   %ebp
  802f7d:	89 e5                	mov    %esp,%ebp
  802f7f:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802f82:	83 ec 04             	sub    $0x4,%esp
  802f85:	68 d0 3b 80 00       	push   $0x803bd0
  802f8a:	68 9c 00 00 00       	push   $0x9c
  802f8f:	68 97 3b 80 00       	push   $0x803b97
  802f94:	e8 4b da ff ff       	call   8009e4 <_panic>
  802f99:	66 90                	xchg   %ax,%ax
  802f9b:	90                   	nop

00802f9c <__udivdi3>:
  802f9c:	55                   	push   %ebp
  802f9d:	57                   	push   %edi
  802f9e:	56                   	push   %esi
  802f9f:	53                   	push   %ebx
  802fa0:	83 ec 1c             	sub    $0x1c,%esp
  802fa3:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802fa7:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802fab:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802faf:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802fb3:	89 ca                	mov    %ecx,%edx
  802fb5:	89 f8                	mov    %edi,%eax
  802fb7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802fbb:	85 f6                	test   %esi,%esi
  802fbd:	75 2d                	jne    802fec <__udivdi3+0x50>
  802fbf:	39 cf                	cmp    %ecx,%edi
  802fc1:	77 65                	ja     803028 <__udivdi3+0x8c>
  802fc3:	89 fd                	mov    %edi,%ebp
  802fc5:	85 ff                	test   %edi,%edi
  802fc7:	75 0b                	jne    802fd4 <__udivdi3+0x38>
  802fc9:	b8 01 00 00 00       	mov    $0x1,%eax
  802fce:	31 d2                	xor    %edx,%edx
  802fd0:	f7 f7                	div    %edi
  802fd2:	89 c5                	mov    %eax,%ebp
  802fd4:	31 d2                	xor    %edx,%edx
  802fd6:	89 c8                	mov    %ecx,%eax
  802fd8:	f7 f5                	div    %ebp
  802fda:	89 c1                	mov    %eax,%ecx
  802fdc:	89 d8                	mov    %ebx,%eax
  802fde:	f7 f5                	div    %ebp
  802fe0:	89 cf                	mov    %ecx,%edi
  802fe2:	89 fa                	mov    %edi,%edx
  802fe4:	83 c4 1c             	add    $0x1c,%esp
  802fe7:	5b                   	pop    %ebx
  802fe8:	5e                   	pop    %esi
  802fe9:	5f                   	pop    %edi
  802fea:	5d                   	pop    %ebp
  802feb:	c3                   	ret    
  802fec:	39 ce                	cmp    %ecx,%esi
  802fee:	77 28                	ja     803018 <__udivdi3+0x7c>
  802ff0:	0f bd fe             	bsr    %esi,%edi
  802ff3:	83 f7 1f             	xor    $0x1f,%edi
  802ff6:	75 40                	jne    803038 <__udivdi3+0x9c>
  802ff8:	39 ce                	cmp    %ecx,%esi
  802ffa:	72 0a                	jb     803006 <__udivdi3+0x6a>
  802ffc:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803000:	0f 87 9e 00 00 00    	ja     8030a4 <__udivdi3+0x108>
  803006:	b8 01 00 00 00       	mov    $0x1,%eax
  80300b:	89 fa                	mov    %edi,%edx
  80300d:	83 c4 1c             	add    $0x1c,%esp
  803010:	5b                   	pop    %ebx
  803011:	5e                   	pop    %esi
  803012:	5f                   	pop    %edi
  803013:	5d                   	pop    %ebp
  803014:	c3                   	ret    
  803015:	8d 76 00             	lea    0x0(%esi),%esi
  803018:	31 ff                	xor    %edi,%edi
  80301a:	31 c0                	xor    %eax,%eax
  80301c:	89 fa                	mov    %edi,%edx
  80301e:	83 c4 1c             	add    $0x1c,%esp
  803021:	5b                   	pop    %ebx
  803022:	5e                   	pop    %esi
  803023:	5f                   	pop    %edi
  803024:	5d                   	pop    %ebp
  803025:	c3                   	ret    
  803026:	66 90                	xchg   %ax,%ax
  803028:	89 d8                	mov    %ebx,%eax
  80302a:	f7 f7                	div    %edi
  80302c:	31 ff                	xor    %edi,%edi
  80302e:	89 fa                	mov    %edi,%edx
  803030:	83 c4 1c             	add    $0x1c,%esp
  803033:	5b                   	pop    %ebx
  803034:	5e                   	pop    %esi
  803035:	5f                   	pop    %edi
  803036:	5d                   	pop    %ebp
  803037:	c3                   	ret    
  803038:	bd 20 00 00 00       	mov    $0x20,%ebp
  80303d:	89 eb                	mov    %ebp,%ebx
  80303f:	29 fb                	sub    %edi,%ebx
  803041:	89 f9                	mov    %edi,%ecx
  803043:	d3 e6                	shl    %cl,%esi
  803045:	89 c5                	mov    %eax,%ebp
  803047:	88 d9                	mov    %bl,%cl
  803049:	d3 ed                	shr    %cl,%ebp
  80304b:	89 e9                	mov    %ebp,%ecx
  80304d:	09 f1                	or     %esi,%ecx
  80304f:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803053:	89 f9                	mov    %edi,%ecx
  803055:	d3 e0                	shl    %cl,%eax
  803057:	89 c5                	mov    %eax,%ebp
  803059:	89 d6                	mov    %edx,%esi
  80305b:	88 d9                	mov    %bl,%cl
  80305d:	d3 ee                	shr    %cl,%esi
  80305f:	89 f9                	mov    %edi,%ecx
  803061:	d3 e2                	shl    %cl,%edx
  803063:	8b 44 24 08          	mov    0x8(%esp),%eax
  803067:	88 d9                	mov    %bl,%cl
  803069:	d3 e8                	shr    %cl,%eax
  80306b:	09 c2                	or     %eax,%edx
  80306d:	89 d0                	mov    %edx,%eax
  80306f:	89 f2                	mov    %esi,%edx
  803071:	f7 74 24 0c          	divl   0xc(%esp)
  803075:	89 d6                	mov    %edx,%esi
  803077:	89 c3                	mov    %eax,%ebx
  803079:	f7 e5                	mul    %ebp
  80307b:	39 d6                	cmp    %edx,%esi
  80307d:	72 19                	jb     803098 <__udivdi3+0xfc>
  80307f:	74 0b                	je     80308c <__udivdi3+0xf0>
  803081:	89 d8                	mov    %ebx,%eax
  803083:	31 ff                	xor    %edi,%edi
  803085:	e9 58 ff ff ff       	jmp    802fe2 <__udivdi3+0x46>
  80308a:	66 90                	xchg   %ax,%ax
  80308c:	8b 54 24 08          	mov    0x8(%esp),%edx
  803090:	89 f9                	mov    %edi,%ecx
  803092:	d3 e2                	shl    %cl,%edx
  803094:	39 c2                	cmp    %eax,%edx
  803096:	73 e9                	jae    803081 <__udivdi3+0xe5>
  803098:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80309b:	31 ff                	xor    %edi,%edi
  80309d:	e9 40 ff ff ff       	jmp    802fe2 <__udivdi3+0x46>
  8030a2:	66 90                	xchg   %ax,%ax
  8030a4:	31 c0                	xor    %eax,%eax
  8030a6:	e9 37 ff ff ff       	jmp    802fe2 <__udivdi3+0x46>
  8030ab:	90                   	nop

008030ac <__umoddi3>:
  8030ac:	55                   	push   %ebp
  8030ad:	57                   	push   %edi
  8030ae:	56                   	push   %esi
  8030af:	53                   	push   %ebx
  8030b0:	83 ec 1c             	sub    $0x1c,%esp
  8030b3:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8030b7:	8b 74 24 34          	mov    0x34(%esp),%esi
  8030bb:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8030bf:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8030c3:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8030c7:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8030cb:	89 f3                	mov    %esi,%ebx
  8030cd:	89 fa                	mov    %edi,%edx
  8030cf:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8030d3:	89 34 24             	mov    %esi,(%esp)
  8030d6:	85 c0                	test   %eax,%eax
  8030d8:	75 1a                	jne    8030f4 <__umoddi3+0x48>
  8030da:	39 f7                	cmp    %esi,%edi
  8030dc:	0f 86 a2 00 00 00    	jbe    803184 <__umoddi3+0xd8>
  8030e2:	89 c8                	mov    %ecx,%eax
  8030e4:	89 f2                	mov    %esi,%edx
  8030e6:	f7 f7                	div    %edi
  8030e8:	89 d0                	mov    %edx,%eax
  8030ea:	31 d2                	xor    %edx,%edx
  8030ec:	83 c4 1c             	add    $0x1c,%esp
  8030ef:	5b                   	pop    %ebx
  8030f0:	5e                   	pop    %esi
  8030f1:	5f                   	pop    %edi
  8030f2:	5d                   	pop    %ebp
  8030f3:	c3                   	ret    
  8030f4:	39 f0                	cmp    %esi,%eax
  8030f6:	0f 87 ac 00 00 00    	ja     8031a8 <__umoddi3+0xfc>
  8030fc:	0f bd e8             	bsr    %eax,%ebp
  8030ff:	83 f5 1f             	xor    $0x1f,%ebp
  803102:	0f 84 ac 00 00 00    	je     8031b4 <__umoddi3+0x108>
  803108:	bf 20 00 00 00       	mov    $0x20,%edi
  80310d:	29 ef                	sub    %ebp,%edi
  80310f:	89 fe                	mov    %edi,%esi
  803111:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803115:	89 e9                	mov    %ebp,%ecx
  803117:	d3 e0                	shl    %cl,%eax
  803119:	89 d7                	mov    %edx,%edi
  80311b:	89 f1                	mov    %esi,%ecx
  80311d:	d3 ef                	shr    %cl,%edi
  80311f:	09 c7                	or     %eax,%edi
  803121:	89 e9                	mov    %ebp,%ecx
  803123:	d3 e2                	shl    %cl,%edx
  803125:	89 14 24             	mov    %edx,(%esp)
  803128:	89 d8                	mov    %ebx,%eax
  80312a:	d3 e0                	shl    %cl,%eax
  80312c:	89 c2                	mov    %eax,%edx
  80312e:	8b 44 24 08          	mov    0x8(%esp),%eax
  803132:	d3 e0                	shl    %cl,%eax
  803134:	89 44 24 04          	mov    %eax,0x4(%esp)
  803138:	8b 44 24 08          	mov    0x8(%esp),%eax
  80313c:	89 f1                	mov    %esi,%ecx
  80313e:	d3 e8                	shr    %cl,%eax
  803140:	09 d0                	or     %edx,%eax
  803142:	d3 eb                	shr    %cl,%ebx
  803144:	89 da                	mov    %ebx,%edx
  803146:	f7 f7                	div    %edi
  803148:	89 d3                	mov    %edx,%ebx
  80314a:	f7 24 24             	mull   (%esp)
  80314d:	89 c6                	mov    %eax,%esi
  80314f:	89 d1                	mov    %edx,%ecx
  803151:	39 d3                	cmp    %edx,%ebx
  803153:	0f 82 87 00 00 00    	jb     8031e0 <__umoddi3+0x134>
  803159:	0f 84 91 00 00 00    	je     8031f0 <__umoddi3+0x144>
  80315f:	8b 54 24 04          	mov    0x4(%esp),%edx
  803163:	29 f2                	sub    %esi,%edx
  803165:	19 cb                	sbb    %ecx,%ebx
  803167:	89 d8                	mov    %ebx,%eax
  803169:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80316d:	d3 e0                	shl    %cl,%eax
  80316f:	89 e9                	mov    %ebp,%ecx
  803171:	d3 ea                	shr    %cl,%edx
  803173:	09 d0                	or     %edx,%eax
  803175:	89 e9                	mov    %ebp,%ecx
  803177:	d3 eb                	shr    %cl,%ebx
  803179:	89 da                	mov    %ebx,%edx
  80317b:	83 c4 1c             	add    $0x1c,%esp
  80317e:	5b                   	pop    %ebx
  80317f:	5e                   	pop    %esi
  803180:	5f                   	pop    %edi
  803181:	5d                   	pop    %ebp
  803182:	c3                   	ret    
  803183:	90                   	nop
  803184:	89 fd                	mov    %edi,%ebp
  803186:	85 ff                	test   %edi,%edi
  803188:	75 0b                	jne    803195 <__umoddi3+0xe9>
  80318a:	b8 01 00 00 00       	mov    $0x1,%eax
  80318f:	31 d2                	xor    %edx,%edx
  803191:	f7 f7                	div    %edi
  803193:	89 c5                	mov    %eax,%ebp
  803195:	89 f0                	mov    %esi,%eax
  803197:	31 d2                	xor    %edx,%edx
  803199:	f7 f5                	div    %ebp
  80319b:	89 c8                	mov    %ecx,%eax
  80319d:	f7 f5                	div    %ebp
  80319f:	89 d0                	mov    %edx,%eax
  8031a1:	e9 44 ff ff ff       	jmp    8030ea <__umoddi3+0x3e>
  8031a6:	66 90                	xchg   %ax,%ax
  8031a8:	89 c8                	mov    %ecx,%eax
  8031aa:	89 f2                	mov    %esi,%edx
  8031ac:	83 c4 1c             	add    $0x1c,%esp
  8031af:	5b                   	pop    %ebx
  8031b0:	5e                   	pop    %esi
  8031b1:	5f                   	pop    %edi
  8031b2:	5d                   	pop    %ebp
  8031b3:	c3                   	ret    
  8031b4:	3b 04 24             	cmp    (%esp),%eax
  8031b7:	72 06                	jb     8031bf <__umoddi3+0x113>
  8031b9:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8031bd:	77 0f                	ja     8031ce <__umoddi3+0x122>
  8031bf:	89 f2                	mov    %esi,%edx
  8031c1:	29 f9                	sub    %edi,%ecx
  8031c3:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8031c7:	89 14 24             	mov    %edx,(%esp)
  8031ca:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8031ce:	8b 44 24 04          	mov    0x4(%esp),%eax
  8031d2:	8b 14 24             	mov    (%esp),%edx
  8031d5:	83 c4 1c             	add    $0x1c,%esp
  8031d8:	5b                   	pop    %ebx
  8031d9:	5e                   	pop    %esi
  8031da:	5f                   	pop    %edi
  8031db:	5d                   	pop    %ebp
  8031dc:	c3                   	ret    
  8031dd:	8d 76 00             	lea    0x0(%esi),%esi
  8031e0:	2b 04 24             	sub    (%esp),%eax
  8031e3:	19 fa                	sbb    %edi,%edx
  8031e5:	89 d1                	mov    %edx,%ecx
  8031e7:	89 c6                	mov    %eax,%esi
  8031e9:	e9 71 ff ff ff       	jmp    80315f <__umoddi3+0xb3>
  8031ee:	66 90                	xchg   %ax,%ax
  8031f0:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8031f4:	72 ea                	jb     8031e0 <__umoddi3+0x134>
  8031f6:	89 d9                	mov    %ebx,%ecx
  8031f8:	e9 62 ff ff ff       	jmp    80315f <__umoddi3+0xb3>
