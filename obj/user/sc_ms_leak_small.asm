
obj/user/sc_ms_leak_small:     file format elf32-i386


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
  800031:	e8 fb 06 00 00       	call   800731 <libmain>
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
		int NumOfElements ;
		//2012: lock the interrupt
		sys_lock_cons();
  80004b:	e8 59 23 00 00       	call   8023a9 <sys_lock_cons>
		{
			cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 20 36 80 00       	push   $0x803620
  800058:	e8 1f 0c 00 00       	call   800c7c <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 22 36 80 00       	push   $0x803622
  800068:	e8 0f 0c 00 00       	call   800c7c <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 38 36 80 00       	push   $0x803638
  800078:	e8 ff 0b 00 00       	call   800c7c <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 22 36 80 00       	push   $0x803622
  800088:	e8 ef 0b 00 00       	call   800c7c <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 20 36 80 00       	push   $0x803620
  800098:	e8 df 0b 00 00       	call   800c7c <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
			if (numOfRep == 1)
  8000a0:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  8000a4:	75 09                	jne    8000af <_main+0x77>
				NumOfElements = 4000;
  8000a6:	c7 45 ec a0 0f 00 00 	movl   $0xfa0,-0x14(%ebp)
  8000ad:	eb 0d                	jmp    8000bc <_main+0x84>
			else if (numOfRep == 2)
  8000af:	83 7d f0 02          	cmpl   $0x2,-0x10(%ebp)
  8000b3:	75 07                	jne    8000bc <_main+0x84>
				NumOfElements = 1000;
  8000b5:	c7 45 ec e8 03 00 00 	movl   $0x3e8,-0x14(%ebp)
			cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000bc:	83 ec 08             	sub    $0x8,%esp
  8000bf:	ff 75 ec             	pushl  -0x14(%ebp)
  8000c2:	68 50 36 80 00       	push   $0x803650
  8000c7:	e8 b0 0b 00 00       	call   800c7c <cprintf>
  8000cc:	83 c4 10             	add    $0x10,%esp
			//		cprintf("a) Ascending\n") ;
			//		cprintf("b) Descending\n") ;
			//		cprintf("c) Semi random\n");
			do
			{
				cprintf("Select: ") ;
  8000cf:	83 ec 0c             	sub    $0xc,%esp
  8000d2:	68 72 36 80 00       	push   $0x803672
  8000d7:	e8 a0 0b 00 00       	call   800c7c <cprintf>
  8000dc:	83 c4 10             	add    $0x10,%esp
				if (numOfRep == 1)
  8000df:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  8000e3:	75 16                	jne    8000fb <_main+0xc3>
				{
					Chose = 'a' ;
  8000e5:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
					cprintf("a) Ascending\n");
  8000e9:	83 ec 0c             	sub    $0xc,%esp
  8000ec:	68 7b 36 80 00       	push   $0x80367b
  8000f1:	e8 86 0b 00 00       	call   800c7c <cprintf>
  8000f6:	83 c4 10             	add    $0x10,%esp
  8000f9:	eb 1a                	jmp    800115 <_main+0xdd>
				}
				else if (numOfRep == 2)
  8000fb:	83 7d f0 02          	cmpl   $0x2,-0x10(%ebp)
  8000ff:	75 14                	jne    800115 <_main+0xdd>
				{
					Chose = 'c' ;
  800101:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
					cprintf("c) Semi random\n");
  800105:	83 ec 0c             	sub    $0xc,%esp
  800108:	68 89 36 80 00       	push   $0x803689
  80010d:	e8 6a 0b 00 00       	call   800c7c <cprintf>
  800112:	83 c4 10             	add    $0x10,%esp
				}
				//			cputchar(Chose);
				//			cputchar('\n');
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800115:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  800119:	74 0c                	je     800127 <_main+0xef>
  80011b:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  80011f:	74 06                	je     800127 <_main+0xef>
  800121:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800125:	75 a8                	jne    8000cf <_main+0x97>

		}
		sys_unlock_cons();
  800127:	e8 97 22 00 00       	call   8023c3 <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  80012c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80012f:	c1 e0 02             	shl    $0x2,%eax
  800132:	83 ec 0c             	sub    $0xc,%esp
  800135:	50                   	push   %eax
  800136:	e8 33 1c 00 00       	call   801d6e <malloc>
  80013b:	83 c4 10             	add    $0x10,%esp
  80013e:	89 45 e8             	mov    %eax,-0x18(%ebp)

		int  i ;
		switch (Chose)
  800141:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800145:	83 f8 62             	cmp    $0x62,%eax
  800148:	74 1d                	je     800167 <_main+0x12f>
  80014a:	83 f8 63             	cmp    $0x63,%eax
  80014d:	74 2b                	je     80017a <_main+0x142>
  80014f:	83 f8 61             	cmp    $0x61,%eax
  800152:	75 39                	jne    80018d <_main+0x155>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  800154:	83 ec 08             	sub    $0x8,%esp
  800157:	ff 75 ec             	pushl  -0x14(%ebp)
  80015a:	ff 75 e8             	pushl  -0x18(%ebp)
  80015d:	e8 f3 01 00 00       	call   800355 <InitializeAscending>
  800162:	83 c4 10             	add    $0x10,%esp
			break ;
  800165:	eb 37                	jmp    80019e <_main+0x166>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  800167:	83 ec 08             	sub    $0x8,%esp
  80016a:	ff 75 ec             	pushl  -0x14(%ebp)
  80016d:	ff 75 e8             	pushl  -0x18(%ebp)
  800170:	e8 11 02 00 00       	call   800386 <InitializeIdentical>
  800175:	83 c4 10             	add    $0x10,%esp
			break ;
  800178:	eb 24                	jmp    80019e <_main+0x166>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  80017a:	83 ec 08             	sub    $0x8,%esp
  80017d:	ff 75 ec             	pushl  -0x14(%ebp)
  800180:	ff 75 e8             	pushl  -0x18(%ebp)
  800183:	e8 33 02 00 00       	call   8003bb <InitializeSemiRandom>
  800188:	83 c4 10             	add    $0x10,%esp
			break ;
  80018b:	eb 11                	jmp    80019e <_main+0x166>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  80018d:	83 ec 08             	sub    $0x8,%esp
  800190:	ff 75 ec             	pushl  -0x14(%ebp)
  800193:	ff 75 e8             	pushl  -0x18(%ebp)
  800196:	e8 20 02 00 00       	call   8003bb <InitializeSemiRandom>
  80019b:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  80019e:	83 ec 04             	sub    $0x4,%esp
  8001a1:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a4:	6a 01                	push   $0x1
  8001a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8001a9:	e8 ec 02 00 00       	call   80049a <MSort>
  8001ae:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001b1:	e8 f3 21 00 00       	call   8023a9 <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001b6:	83 ec 0c             	sub    $0xc,%esp
  8001b9:	68 9c 36 80 00       	push   $0x80369c
  8001be:	e8 b9 0a 00 00       	call   800c7c <cprintf>
  8001c3:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8001c6:	e8 f8 21 00 00       	call   8023c3 <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001cb:	83 ec 08             	sub    $0x8,%esp
  8001ce:	ff 75 ec             	pushl  -0x14(%ebp)
  8001d1:	ff 75 e8             	pushl  -0x18(%ebp)
  8001d4:	e8 d2 00 00 00       	call   8002ab <CheckSorted>
  8001d9:	83 c4 10             	add    $0x10,%esp
  8001dc:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001df:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8001e3:	75 14                	jne    8001f9 <_main+0x1c1>
  8001e5:	83 ec 04             	sub    $0x4,%esp
  8001e8:	68 d0 36 80 00       	push   $0x8036d0
  8001ed:	6a 5c                	push   $0x5c
  8001ef:	68 f2 36 80 00       	push   $0x8036f2
  8001f4:	e8 b5 07 00 00       	call   8009ae <_panic>
		else
		{
			sys_lock_cons();
  8001f9:	e8 ab 21 00 00       	call   8023a9 <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  8001fe:	83 ec 0c             	sub    $0xc,%esp
  800201:	68 0c 37 80 00       	push   $0x80370c
  800206:	e8 71 0a 00 00       	call   800c7c <cprintf>
  80020b:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  80020e:	83 ec 0c             	sub    $0xc,%esp
  800211:	68 40 37 80 00       	push   $0x803740
  800216:	e8 61 0a 00 00       	call   800c7c <cprintf>
  80021b:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  80021e:	83 ec 0c             	sub    $0xc,%esp
  800221:	68 74 37 80 00       	push   $0x803774
  800226:	e8 51 0a 00 00       	call   800c7c <cprintf>
  80022b:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  80022e:	e8 90 21 00 00       	call   8023c3 <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800233:	e8 71 21 00 00       	call   8023a9 <sys_lock_cons>
		{
			Chose = 0 ;
  800238:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  80023c:	eb 4a                	jmp    800288 <_main+0x250>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  80023e:	83 ec 0c             	sub    $0xc,%esp
  800241:	68 a6 37 80 00       	push   $0x8037a6
  800246:	e8 31 0a 00 00       	call   800c7c <cprintf>
  80024b:	83 c4 10             	add    $0x10,%esp
				if (numOfRep == 1)
  80024e:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  800252:	75 06                	jne    80025a <_main+0x222>
					Chose = 'y' ;
  800254:	c6 45 f7 79          	movb   $0x79,-0x9(%ebp)
  800258:	eb 04                	jmp    80025e <_main+0x226>
				else
					Chose = 'n' ;
  80025a:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
				cputchar(Chose);
  80025e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800262:	83 ec 0c             	sub    $0xc,%esp
  800265:	50                   	push   %eax
  800266:	e8 84 04 00 00       	call   8006ef <cputchar>
  80026b:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80026e:	83 ec 0c             	sub    $0xc,%esp
  800271:	6a 0a                	push   $0xa
  800273:	e8 77 04 00 00       	call   8006ef <cputchar>
  800278:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80027b:	83 ec 0c             	sub    $0xc,%esp
  80027e:	6a 0a                	push   $0xa
  800280:	e8 6a 04 00 00       	call   8006ef <cputchar>
  800285:	83 c4 10             	add    $0x10,%esp
		//free(Elements) ;

		sys_lock_cons();
		{
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  800288:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  80028c:	74 06                	je     800294 <_main+0x25c>
  80028e:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  800292:	75 aa                	jne    80023e <_main+0x206>
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		}
		sys_unlock_cons();
  800294:	e8 2a 21 00 00       	call   8023c3 <sys_unlock_cons>

	} while (Chose == 'y');
  800299:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  80029d:	0f 84 a5 fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002a3:	e8 81 24 00 00       	call   802729 <inctst>

}
  8002a8:	90                   	nop
  8002a9:	c9                   	leave  
  8002aa:	c3                   	ret    

008002ab <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002ab:	55                   	push   %ebp
  8002ac:	89 e5                	mov    %esp,%ebp
  8002ae:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8002b1:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002b8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8002bf:	eb 33                	jmp    8002f4 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8002c1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002c4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ce:	01 d0                	add    %edx,%eax
  8002d0:	8b 10                	mov    (%eax),%edx
  8002d2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002d5:	40                   	inc    %eax
  8002d6:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8002e0:	01 c8                	add    %ecx,%eax
  8002e2:	8b 00                	mov    (%eax),%eax
  8002e4:	39 c2                	cmp    %eax,%edx
  8002e6:	7e 09                	jle    8002f1 <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8002e8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8002ef:	eb 0c                	jmp    8002fd <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002f1:	ff 45 f8             	incl   -0x8(%ebp)
  8002f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f7:	48                   	dec    %eax
  8002f8:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8002fb:	7f c4                	jg     8002c1 <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  8002fd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  800300:	c9                   	leave  
  800301:	c3                   	ret    

00800302 <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  800302:	55                   	push   %ebp
  800303:	89 e5                	mov    %esp,%ebp
  800305:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800308:	8b 45 0c             	mov    0xc(%ebp),%eax
  80030b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800312:	8b 45 08             	mov    0x8(%ebp),%eax
  800315:	01 d0                	add    %edx,%eax
  800317:	8b 00                	mov    (%eax),%eax
  800319:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  80031c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80031f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800326:	8b 45 08             	mov    0x8(%ebp),%eax
  800329:	01 c2                	add    %eax,%edx
  80032b:	8b 45 10             	mov    0x10(%ebp),%eax
  80032e:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800335:	8b 45 08             	mov    0x8(%ebp),%eax
  800338:	01 c8                	add    %ecx,%eax
  80033a:	8b 00                	mov    (%eax),%eax
  80033c:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  80033e:	8b 45 10             	mov    0x10(%ebp),%eax
  800341:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800348:	8b 45 08             	mov    0x8(%ebp),%eax
  80034b:	01 c2                	add    %eax,%edx
  80034d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800350:	89 02                	mov    %eax,(%edx)
}
  800352:	90                   	nop
  800353:	c9                   	leave  
  800354:	c3                   	ret    

00800355 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800355:	55                   	push   %ebp
  800356:	89 e5                	mov    %esp,%ebp
  800358:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  80035b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800362:	eb 17                	jmp    80037b <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  800364:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800367:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80036e:	8b 45 08             	mov    0x8(%ebp),%eax
  800371:	01 c2                	add    %eax,%edx
  800373:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800376:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800378:	ff 45 fc             	incl   -0x4(%ebp)
  80037b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80037e:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800381:	7c e1                	jl     800364 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  800383:	90                   	nop
  800384:	c9                   	leave  
  800385:	c3                   	ret    

00800386 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800386:	55                   	push   %ebp
  800387:	89 e5                	mov    %esp,%ebp
  800389:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  80038c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800393:	eb 1b                	jmp    8003b0 <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  800395:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800398:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80039f:	8b 45 08             	mov    0x8(%ebp),%eax
  8003a2:	01 c2                	add    %eax,%edx
  8003a4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a7:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003aa:	48                   	dec    %eax
  8003ab:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003ad:	ff 45 fc             	incl   -0x4(%ebp)
  8003b0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003b3:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003b6:	7c dd                	jl     800395 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8003b8:	90                   	nop
  8003b9:	c9                   	leave  
  8003ba:	c3                   	ret    

008003bb <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8003bb:	55                   	push   %ebp
  8003bc:	89 e5                	mov    %esp,%ebp
  8003be:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8003c1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003c4:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8003c9:	f7 e9                	imul   %ecx
  8003cb:	c1 f9 1f             	sar    $0x1f,%ecx
  8003ce:	89 d0                	mov    %edx,%eax
  8003d0:	29 c8                	sub    %ecx,%eax
  8003d2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8003d5:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8003d9:	75 07                	jne    8003e2 <InitializeSemiRandom+0x27>
		Repetition = 3;
  8003db:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8003e2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003e9:	eb 1e                	jmp    800409 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8003eb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003ee:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8003f8:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8003fb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003fe:	99                   	cltd   
  8003ff:	f7 7d f8             	idivl  -0x8(%ebp)
  800402:	89 d0                	mov    %edx,%eax
  800404:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
		Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800406:	ff 45 fc             	incl   -0x4(%ebp)
  800409:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80040c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80040f:	7c da                	jl     8003eb <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  800411:	90                   	nop
  800412:	c9                   	leave  
  800413:	c3                   	ret    

00800414 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800414:	55                   	push   %ebp
  800415:	89 e5                	mov    %esp,%ebp
  800417:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  80041a:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800421:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800428:	eb 42                	jmp    80046c <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  80042a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80042d:	99                   	cltd   
  80042e:	f7 7d f0             	idivl  -0x10(%ebp)
  800431:	89 d0                	mov    %edx,%eax
  800433:	85 c0                	test   %eax,%eax
  800435:	75 10                	jne    800447 <PrintElements+0x33>
			cprintf("\n");
  800437:	83 ec 0c             	sub    $0xc,%esp
  80043a:	68 20 36 80 00       	push   $0x803620
  80043f:	e8 38 08 00 00       	call   800c7c <cprintf>
  800444:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800447:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80044a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800451:	8b 45 08             	mov    0x8(%ebp),%eax
  800454:	01 d0                	add    %edx,%eax
  800456:	8b 00                	mov    (%eax),%eax
  800458:	83 ec 08             	sub    $0x8,%esp
  80045b:	50                   	push   %eax
  80045c:	68 c4 37 80 00       	push   $0x8037c4
  800461:	e8 16 08 00 00       	call   800c7c <cprintf>
  800466:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800469:	ff 45 f4             	incl   -0xc(%ebp)
  80046c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80046f:	48                   	dec    %eax
  800470:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800473:	7f b5                	jg     80042a <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800475:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800478:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80047f:	8b 45 08             	mov    0x8(%ebp),%eax
  800482:	01 d0                	add    %edx,%eax
  800484:	8b 00                	mov    (%eax),%eax
  800486:	83 ec 08             	sub    $0x8,%esp
  800489:	50                   	push   %eax
  80048a:	68 c9 37 80 00       	push   $0x8037c9
  80048f:	e8 e8 07 00 00       	call   800c7c <cprintf>
  800494:	83 c4 10             	add    $0x10,%esp

}
  800497:	90                   	nop
  800498:	c9                   	leave  
  800499:	c3                   	ret    

0080049a <MSort>:


void MSort(int* A, int p, int r)
{
  80049a:	55                   	push   %ebp
  80049b:	89 e5                	mov    %esp,%ebp
  80049d:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  8004a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004a3:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004a6:	7d 54                	jge    8004fc <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8004ae:	01 d0                	add    %edx,%eax
  8004b0:	89 c2                	mov    %eax,%edx
  8004b2:	c1 ea 1f             	shr    $0x1f,%edx
  8004b5:	01 d0                	add    %edx,%eax
  8004b7:	d1 f8                	sar    %eax
  8004b9:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  8004bc:	83 ec 04             	sub    $0x4,%esp
  8004bf:	ff 75 f4             	pushl  -0xc(%ebp)
  8004c2:	ff 75 0c             	pushl  0xc(%ebp)
  8004c5:	ff 75 08             	pushl  0x8(%ebp)
  8004c8:	e8 cd ff ff ff       	call   80049a <MSort>
  8004cd:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  8004d0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004d3:	40                   	inc    %eax
  8004d4:	83 ec 04             	sub    $0x4,%esp
  8004d7:	ff 75 10             	pushl  0x10(%ebp)
  8004da:	50                   	push   %eax
  8004db:	ff 75 08             	pushl  0x8(%ebp)
  8004de:	e8 b7 ff ff ff       	call   80049a <MSort>
  8004e3:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  8004e6:	ff 75 10             	pushl  0x10(%ebp)
  8004e9:	ff 75 f4             	pushl  -0xc(%ebp)
  8004ec:	ff 75 0c             	pushl  0xc(%ebp)
  8004ef:	ff 75 08             	pushl  0x8(%ebp)
  8004f2:	e8 08 00 00 00       	call   8004ff <Merge>
  8004f7:	83 c4 10             	add    $0x10,%esp
  8004fa:	eb 01                	jmp    8004fd <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  8004fc:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  8004fd:	c9                   	leave  
  8004fe:	c3                   	ret    

008004ff <Merge>:

void Merge(int* A, int p, int q, int r)
{
  8004ff:	55                   	push   %ebp
  800500:	89 e5                	mov    %esp,%ebp
  800502:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  800505:	8b 45 10             	mov    0x10(%ebp),%eax
  800508:	2b 45 0c             	sub    0xc(%ebp),%eax
  80050b:	40                   	inc    %eax
  80050c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  80050f:	8b 45 14             	mov    0x14(%ebp),%eax
  800512:	2b 45 10             	sub    0x10(%ebp),%eax
  800515:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  800518:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  80051f:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  800526:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800529:	c1 e0 02             	shl    $0x2,%eax
  80052c:	83 ec 0c             	sub    $0xc,%esp
  80052f:	50                   	push   %eax
  800530:	e8 39 18 00 00       	call   801d6e <malloc>
  800535:	83 c4 10             	add    $0x10,%esp
  800538:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  80053b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80053e:	c1 e0 02             	shl    $0x2,%eax
  800541:	83 ec 0c             	sub    $0xc,%esp
  800544:	50                   	push   %eax
  800545:	e8 24 18 00 00       	call   801d6e <malloc>
  80054a:	83 c4 10             	add    $0x10,%esp
  80054d:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800550:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800557:	eb 2f                	jmp    800588 <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  800559:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80055c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800563:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800566:	01 c2                	add    %eax,%edx
  800568:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80056b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80056e:	01 c8                	add    %ecx,%eax
  800570:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800575:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80057c:	8b 45 08             	mov    0x8(%ebp),%eax
  80057f:	01 c8                	add    %ecx,%eax
  800581:	8b 00                	mov    (%eax),%eax
  800583:	89 02                	mov    %eax,(%edx)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800585:	ff 45 ec             	incl   -0x14(%ebp)
  800588:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80058b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80058e:	7c c9                	jl     800559 <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  800590:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800597:	eb 2a                	jmp    8005c3 <Merge+0xc4>
	{
		Right[j] = A[q + j];
  800599:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80059c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005a3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005a6:	01 c2                	add    %eax,%edx
  8005a8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8005ab:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005ae:	01 c8                	add    %ecx,%eax
  8005b0:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8005ba:	01 c8                	add    %ecx,%eax
  8005bc:	8b 00                	mov    (%eax),%eax
  8005be:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005c0:	ff 45 e8             	incl   -0x18(%ebp)
  8005c3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005c6:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005c9:	7c ce                	jl     800599 <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8005cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ce:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005d1:	e9 0a 01 00 00       	jmp    8006e0 <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  8005d6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005d9:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005dc:	0f 8d 95 00 00 00    	jge    800677 <Merge+0x178>
  8005e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005e5:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005e8:	0f 8d 89 00 00 00    	jge    800677 <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8005ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005f1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005f8:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8005fb:	01 d0                	add    %edx,%eax
  8005fd:	8b 10                	mov    (%eax),%edx
  8005ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800602:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800609:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80060c:	01 c8                	add    %ecx,%eax
  80060e:	8b 00                	mov    (%eax),%eax
  800610:	39 c2                	cmp    %eax,%edx
  800612:	7d 33                	jge    800647 <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  800614:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800617:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80061c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800623:	8b 45 08             	mov    0x8(%ebp),%eax
  800626:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800629:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80062c:	8d 50 01             	lea    0x1(%eax),%edx
  80062f:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800632:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800639:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80063c:	01 d0                	add    %edx,%eax
  80063e:	8b 00                	mov    (%eax),%eax
  800640:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800642:	e9 96 00 00 00       	jmp    8006dd <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  800647:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80064a:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80064f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800656:	8b 45 08             	mov    0x8(%ebp),%eax
  800659:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80065c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80065f:	8d 50 01             	lea    0x1(%eax),%edx
  800662:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800665:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80066c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80066f:	01 d0                	add    %edx,%eax
  800671:	8b 00                	mov    (%eax),%eax
  800673:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800675:	eb 66                	jmp    8006dd <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  800677:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80067a:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80067d:	7d 30                	jge    8006af <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  80067f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800682:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800687:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80068e:	8b 45 08             	mov    0x8(%ebp),%eax
  800691:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800694:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800697:	8d 50 01             	lea    0x1(%eax),%edx
  80069a:	89 55 f4             	mov    %edx,-0xc(%ebp)
  80069d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006a4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006a7:	01 d0                	add    %edx,%eax
  8006a9:	8b 00                	mov    (%eax),%eax
  8006ab:	89 01                	mov    %eax,(%ecx)
  8006ad:	eb 2e                	jmp    8006dd <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  8006af:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006b2:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006b7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006be:	8b 45 08             	mov    0x8(%ebp),%eax
  8006c1:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006c4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006c7:	8d 50 01             	lea    0x1(%eax),%edx
  8006ca:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006cd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006d4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006d7:	01 d0                	add    %edx,%eax
  8006d9:	8b 00                	mov    (%eax),%eax
  8006db:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8006dd:	ff 45 e4             	incl   -0x1c(%ebp)
  8006e0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006e3:	3b 45 14             	cmp    0x14(%ebp),%eax
  8006e6:	0f 8e ea fe ff ff    	jle    8005d6 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

}
  8006ec:	90                   	nop
  8006ed:	c9                   	leave  
  8006ee:	c3                   	ret    

008006ef <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8006ef:	55                   	push   %ebp
  8006f0:	89 e5                	mov    %esp,%ebp
  8006f2:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8006f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8006f8:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8006fb:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8006ff:	83 ec 0c             	sub    $0xc,%esp
  800702:	50                   	push   %eax
  800703:	e8 e9 1d 00 00       	call   8024f1 <sys_cputc>
  800708:	83 c4 10             	add    $0x10,%esp
}
  80070b:	90                   	nop
  80070c:	c9                   	leave  
  80070d:	c3                   	ret    

0080070e <getchar>:


int
getchar(void)
{
  80070e:	55                   	push   %ebp
  80070f:	89 e5                	mov    %esp,%ebp
  800711:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  800714:	e8 77 1c 00 00       	call   802390 <sys_cgetc>
  800719:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80071c:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800720:	74 f2                	je     800714 <getchar+0x6>
	return c;
  800722:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800725:	c9                   	leave  
  800726:	c3                   	ret    

00800727 <iscons>:

int iscons(int fdnum)
{
  800727:	55                   	push   %ebp
  800728:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  80072a:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80072f:	5d                   	pop    %ebp
  800730:	c3                   	ret    

00800731 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800731:	55                   	push   %ebp
  800732:	89 e5                	mov    %esp,%ebp
  800734:	57                   	push   %edi
  800735:	56                   	push   %esi
  800736:	53                   	push   %ebx
  800737:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80073d:	e8 df 1e 00 00       	call   802621 <sys_getenvindex>
  800742:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800745:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800748:	89 d0                	mov    %edx,%eax
  80074a:	c1 e0 03             	shl    $0x3,%eax
  80074d:	01 d0                	add    %edx,%eax
  80074f:	c1 e0 07             	shl    $0x7,%eax
  800752:	01 d0                	add    %edx,%eax
  800754:	c1 e0 02             	shl    $0x2,%eax
  800757:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80075c:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800761:	a1 24 40 80 00       	mov    0x804024,%eax
  800766:	8a 40 18             	mov    0x18(%eax),%al
  800769:	84 c0                	test   %al,%al
  80076b:	74 0d                	je     80077a <libmain+0x49>
		binaryname = myEnv->prog_name;
  80076d:	a1 24 40 80 00       	mov    0x804024,%eax
  800772:	83 c0 18             	add    $0x18,%eax
  800775:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80077a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80077e:	7e 0a                	jle    80078a <libmain+0x59>
		binaryname = argv[0];
  800780:	8b 45 0c             	mov    0xc(%ebp),%eax
  800783:	8b 00                	mov    (%eax),%eax
  800785:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  80078a:	83 ec 08             	sub    $0x8,%esp
  80078d:	ff 75 0c             	pushl  0xc(%ebp)
  800790:	ff 75 08             	pushl  0x8(%ebp)
  800793:	e8 a0 f8 ff ff       	call   800038 <_main>
  800798:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80079b:	a1 00 40 80 00       	mov    0x804000,%eax
  8007a0:	85 c0                	test   %eax,%eax
  8007a2:	0f 84 d4 01 00 00    	je     80097c <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007a8:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007ae:	bb 4b 39 80 00       	mov    $0x80394b,%ebx
  8007b3:	ba 0e 00 00 00       	mov    $0xe,%edx
  8007b8:	89 c7                	mov    %eax,%edi
  8007ba:	89 de                	mov    %ebx,%esi
  8007bc:	89 d1                	mov    %edx,%ecx
  8007be:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8007c0:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8007c6:	b9 56 00 00 00       	mov    $0x56,%ecx
  8007cb:	b0 00                	mov    $0x0,%al
  8007cd:	89 d7                	mov    %edx,%edi
  8007cf:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8007d1:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8007d8:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8007db:	83 ec 08             	sub    $0x8,%esp
  8007de:	50                   	push   %eax
  8007df:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007e5:	50                   	push   %eax
  8007e6:	e8 36 20 00 00       	call   802821 <sys_utilities>
  8007eb:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007ee:	e8 b6 1b 00 00       	call   8023a9 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007f3:	83 ec 0c             	sub    $0xc,%esp
  8007f6:	68 e8 37 80 00       	push   $0x8037e8
  8007fb:	e8 7c 04 00 00       	call   800c7c <cprintf>
  800800:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800803:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800806:	85 c0                	test   %eax,%eax
  800808:	74 58                	je     800862 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80080a:	e8 30 20 00 00       	call   80283f <sys_get_optimal_num_faults>
  80080f:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800812:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800818:	bb af 39 80 00       	mov    $0x8039af,%ebx
  80081d:	ba 11 00 00 00       	mov    $0x11,%edx
  800822:	89 c7                	mov    %eax,%edi
  800824:	89 de                	mov    %ebx,%esi
  800826:	89 d1                	mov    %edx,%ecx
  800828:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80082a:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80082d:	b9 53 00 00 00       	mov    $0x53,%ecx
  800832:	b0 00                	mov    $0x0,%al
  800834:	89 d7                	mov    %edx,%edi
  800836:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800838:	83 ec 08             	sub    $0x8,%esp
  80083b:	ff 75 dc             	pushl  -0x24(%ebp)
  80083e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800844:	50                   	push   %eax
  800845:	e8 d7 1f 00 00       	call   802821 <sys_utilities>
  80084a:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80084d:	83 ec 08             	sub    $0x8,%esp
  800850:	ff 75 dc             	pushl  -0x24(%ebp)
  800853:	68 10 38 80 00       	push   $0x803810
  800858:	e8 1f 04 00 00       	call   800c7c <cprintf>
  80085d:	83 c4 10             	add    $0x10,%esp
  800860:	eb 59                	jmp    8008bb <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800862:	a1 24 40 80 00       	mov    0x804024,%eax
  800867:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80086d:	a1 24 40 80 00       	mov    0x804024,%eax
  800872:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800878:	83 ec 04             	sub    $0x4,%esp
  80087b:	52                   	push   %edx
  80087c:	50                   	push   %eax
  80087d:	68 34 38 80 00       	push   $0x803834
  800882:	e8 f5 03 00 00       	call   800c7c <cprintf>
  800887:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80088a:	a1 24 40 80 00       	mov    0x804024,%eax
  80088f:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800895:	a1 24 40 80 00       	mov    0x804024,%eax
  80089a:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8008a0:	a1 24 40 80 00       	mov    0x804024,%eax
  8008a5:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008ab:	51                   	push   %ecx
  8008ac:	52                   	push   %edx
  8008ad:	50                   	push   %eax
  8008ae:	68 60 38 80 00       	push   $0x803860
  8008b3:	e8 c4 03 00 00       	call   800c7c <cprintf>
  8008b8:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008bb:	a1 24 40 80 00       	mov    0x804024,%eax
  8008c0:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8008c6:	83 ec 08             	sub    $0x8,%esp
  8008c9:	50                   	push   %eax
  8008ca:	68 bd 38 80 00       	push   $0x8038bd
  8008cf:	e8 a8 03 00 00       	call   800c7c <cprintf>
  8008d4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8008d7:	83 ec 0c             	sub    $0xc,%esp
  8008da:	68 d6 38 80 00       	push   $0x8038d6
  8008df:	e8 98 03 00 00       	call   800c7c <cprintf>
  8008e4:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008e7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8008ee:	eb 29                	jmp    800919 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8008f0:	a1 24 40 80 00       	mov    0x804024,%eax
  8008f5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8008f8:	81 c2 74 04 00 00    	add    $0x474,%edx
  8008fe:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800902:	83 ec 04             	sub    $0x4,%esp
  800905:	50                   	push   %eax
  800906:	ff 75 e4             	pushl  -0x1c(%ebp)
  800909:	68 f2 38 80 00       	push   $0x8038f2
  80090e:	e8 69 03 00 00       	call   800c7c <cprintf>
  800913:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800916:	ff 45 e4             	incl   -0x1c(%ebp)
  800919:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80091d:	7e d1                	jle    8008f0 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80091f:	83 ec 0c             	sub    $0xc,%esp
  800922:	68 01 39 80 00       	push   $0x803901
  800927:	e8 50 03 00 00       	call   800c7c <cprintf>
  80092c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80092f:	a1 24 40 80 00       	mov    0x804024,%eax
  800934:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80093a:	83 ec 08             	sub    $0x8,%esp
  80093d:	50                   	push   %eax
  80093e:	68 08 39 80 00       	push   $0x803908
  800943:	e8 34 03 00 00       	call   800c7c <cprintf>
  800948:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80094b:	a1 24 40 80 00       	mov    0x804024,%eax
  800950:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800956:	83 ec 08             	sub    $0x8,%esp
  800959:	50                   	push   %eax
  80095a:	68 28 39 80 00       	push   $0x803928
  80095f:	e8 18 03 00 00       	call   800c7c <cprintf>
  800964:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800967:	83 ec 0c             	sub    $0xc,%esp
  80096a:	68 e8 37 80 00       	push   $0x8037e8
  80096f:	e8 08 03 00 00       	call   800c7c <cprintf>
  800974:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800977:	e8 47 1a 00 00       	call   8023c3 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80097c:	e8 1f 00 00 00       	call   8009a0 <exit>
}
  800981:	90                   	nop
  800982:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800985:	5b                   	pop    %ebx
  800986:	5e                   	pop    %esi
  800987:	5f                   	pop    %edi
  800988:	5d                   	pop    %ebp
  800989:	c3                   	ret    

0080098a <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80098a:	55                   	push   %ebp
  80098b:	89 e5                	mov    %esp,%ebp
  80098d:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800990:	83 ec 0c             	sub    $0xc,%esp
  800993:	6a 00                	push   $0x0
  800995:	e8 53 1c 00 00       	call   8025ed <sys_destroy_env>
  80099a:	83 c4 10             	add    $0x10,%esp
}
  80099d:	90                   	nop
  80099e:	c9                   	leave  
  80099f:	c3                   	ret    

008009a0 <exit>:

void
exit(void)
{
  8009a0:	55                   	push   %ebp
  8009a1:	89 e5                	mov    %esp,%ebp
  8009a3:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009a6:	e8 a8 1c 00 00       	call   802653 <sys_exit_env>
}
  8009ab:	90                   	nop
  8009ac:	c9                   	leave  
  8009ad:	c3                   	ret    

008009ae <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009ae:	55                   	push   %ebp
  8009af:	89 e5                	mov    %esp,%ebp
  8009b1:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009b4:	8d 45 10             	lea    0x10(%ebp),%eax
  8009b7:	83 c0 04             	add    $0x4,%eax
  8009ba:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009bd:	a1 28 41 80 00       	mov    0x804128,%eax
  8009c2:	85 c0                	test   %eax,%eax
  8009c4:	74 16                	je     8009dc <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009c6:	a1 28 41 80 00       	mov    0x804128,%eax
  8009cb:	83 ec 08             	sub    $0x8,%esp
  8009ce:	50                   	push   %eax
  8009cf:	68 14 3a 80 00       	push   $0x803a14
  8009d4:	e8 a3 02 00 00       	call   800c7c <cprintf>
  8009d9:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009dc:	a1 04 40 80 00       	mov    0x804004,%eax
  8009e1:	83 ec 0c             	sub    $0xc,%esp
  8009e4:	ff 75 0c             	pushl  0xc(%ebp)
  8009e7:	ff 75 08             	pushl  0x8(%ebp)
  8009ea:	50                   	push   %eax
  8009eb:	68 1c 3a 80 00       	push   $0x803a1c
  8009f0:	6a 74                	push   $0x74
  8009f2:	e8 b2 02 00 00       	call   800ca9 <cprintf_colored>
  8009f7:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8009fa:	8b 45 10             	mov    0x10(%ebp),%eax
  8009fd:	83 ec 08             	sub    $0x8,%esp
  800a00:	ff 75 f4             	pushl  -0xc(%ebp)
  800a03:	50                   	push   %eax
  800a04:	e8 04 02 00 00       	call   800c0d <vcprintf>
  800a09:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a0c:	83 ec 08             	sub    $0x8,%esp
  800a0f:	6a 00                	push   $0x0
  800a11:	68 44 3a 80 00       	push   $0x803a44
  800a16:	e8 f2 01 00 00       	call   800c0d <vcprintf>
  800a1b:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a1e:	e8 7d ff ff ff       	call   8009a0 <exit>

	// should not return here
	while (1) ;
  800a23:	eb fe                	jmp    800a23 <_panic+0x75>

00800a25 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a25:	55                   	push   %ebp
  800a26:	89 e5                	mov    %esp,%ebp
  800a28:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a2b:	a1 24 40 80 00       	mov    0x804024,%eax
  800a30:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a36:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a39:	39 c2                	cmp    %eax,%edx
  800a3b:	74 14                	je     800a51 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a3d:	83 ec 04             	sub    $0x4,%esp
  800a40:	68 48 3a 80 00       	push   $0x803a48
  800a45:	6a 26                	push   $0x26
  800a47:	68 94 3a 80 00       	push   $0x803a94
  800a4c:	e8 5d ff ff ff       	call   8009ae <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a51:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a58:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a5f:	e9 c5 00 00 00       	jmp    800b29 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a64:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a67:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a71:	01 d0                	add    %edx,%eax
  800a73:	8b 00                	mov    (%eax),%eax
  800a75:	85 c0                	test   %eax,%eax
  800a77:	75 08                	jne    800a81 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a79:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a7c:	e9 a5 00 00 00       	jmp    800b26 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a81:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a88:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a8f:	eb 69                	jmp    800afa <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a91:	a1 24 40 80 00       	mov    0x804024,%eax
  800a96:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800a9c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800a9f:	89 d0                	mov    %edx,%eax
  800aa1:	01 c0                	add    %eax,%eax
  800aa3:	01 d0                	add    %edx,%eax
  800aa5:	c1 e0 03             	shl    $0x3,%eax
  800aa8:	01 c8                	add    %ecx,%eax
  800aaa:	8a 40 04             	mov    0x4(%eax),%al
  800aad:	84 c0                	test   %al,%al
  800aaf:	75 46                	jne    800af7 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800ab1:	a1 24 40 80 00       	mov    0x804024,%eax
  800ab6:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800abc:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800abf:	89 d0                	mov    %edx,%eax
  800ac1:	01 c0                	add    %eax,%eax
  800ac3:	01 d0                	add    %edx,%eax
  800ac5:	c1 e0 03             	shl    $0x3,%eax
  800ac8:	01 c8                	add    %ecx,%eax
  800aca:	8b 00                	mov    (%eax),%eax
  800acc:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800acf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800ad2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800ad7:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800ad9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800adc:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800ae3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ae6:	01 c8                	add    %ecx,%eax
  800ae8:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800aea:	39 c2                	cmp    %eax,%edx
  800aec:	75 09                	jne    800af7 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800aee:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800af5:	eb 15                	jmp    800b0c <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800af7:	ff 45 e8             	incl   -0x18(%ebp)
  800afa:	a1 24 40 80 00       	mov    0x804024,%eax
  800aff:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b05:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b08:	39 c2                	cmp    %eax,%edx
  800b0a:	77 85                	ja     800a91 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b0c:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b10:	75 14                	jne    800b26 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b12:	83 ec 04             	sub    $0x4,%esp
  800b15:	68 a0 3a 80 00       	push   $0x803aa0
  800b1a:	6a 3a                	push   $0x3a
  800b1c:	68 94 3a 80 00       	push   $0x803a94
  800b21:	e8 88 fe ff ff       	call   8009ae <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b26:	ff 45 f0             	incl   -0x10(%ebp)
  800b29:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b2c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b2f:	0f 8c 2f ff ff ff    	jl     800a64 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b35:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b3c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b43:	eb 26                	jmp    800b6b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b45:	a1 24 40 80 00       	mov    0x804024,%eax
  800b4a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b50:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b53:	89 d0                	mov    %edx,%eax
  800b55:	01 c0                	add    %eax,%eax
  800b57:	01 d0                	add    %edx,%eax
  800b59:	c1 e0 03             	shl    $0x3,%eax
  800b5c:	01 c8                	add    %ecx,%eax
  800b5e:	8a 40 04             	mov    0x4(%eax),%al
  800b61:	3c 01                	cmp    $0x1,%al
  800b63:	75 03                	jne    800b68 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b65:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b68:	ff 45 e0             	incl   -0x20(%ebp)
  800b6b:	a1 24 40 80 00       	mov    0x804024,%eax
  800b70:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b76:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b79:	39 c2                	cmp    %eax,%edx
  800b7b:	77 c8                	ja     800b45 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b7d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b80:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b83:	74 14                	je     800b99 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b85:	83 ec 04             	sub    $0x4,%esp
  800b88:	68 f4 3a 80 00       	push   $0x803af4
  800b8d:	6a 44                	push   $0x44
  800b8f:	68 94 3a 80 00       	push   $0x803a94
  800b94:	e8 15 fe ff ff       	call   8009ae <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800b99:	90                   	nop
  800b9a:	c9                   	leave  
  800b9b:	c3                   	ret    

00800b9c <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800b9c:	55                   	push   %ebp
  800b9d:	89 e5                	mov    %esp,%ebp
  800b9f:	53                   	push   %ebx
  800ba0:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800ba3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba6:	8b 00                	mov    (%eax),%eax
  800ba8:	8d 48 01             	lea    0x1(%eax),%ecx
  800bab:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bae:	89 0a                	mov    %ecx,(%edx)
  800bb0:	8b 55 08             	mov    0x8(%ebp),%edx
  800bb3:	88 d1                	mov    %dl,%cl
  800bb5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bb8:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800bbc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bbf:	8b 00                	mov    (%eax),%eax
  800bc1:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bc6:	75 30                	jne    800bf8 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bc8:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800bce:	a0 40 40 80 00       	mov    0x804040,%al
  800bd3:	0f b6 c0             	movzbl %al,%eax
  800bd6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bd9:	8b 09                	mov    (%ecx),%ecx
  800bdb:	89 cb                	mov    %ecx,%ebx
  800bdd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800be0:	83 c1 08             	add    $0x8,%ecx
  800be3:	52                   	push   %edx
  800be4:	50                   	push   %eax
  800be5:	53                   	push   %ebx
  800be6:	51                   	push   %ecx
  800be7:	e8 79 17 00 00       	call   802365 <sys_cputs>
  800bec:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bef:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800bf8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bfb:	8b 40 04             	mov    0x4(%eax),%eax
  800bfe:	8d 50 01             	lea    0x1(%eax),%edx
  800c01:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c04:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c07:	90                   	nop
  800c08:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c0b:	c9                   	leave  
  800c0c:	c3                   	ret    

00800c0d <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c0d:	55                   	push   %ebp
  800c0e:	89 e5                	mov    %esp,%ebp
  800c10:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c16:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c1d:	00 00 00 
	b.cnt = 0;
  800c20:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c27:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c2a:	ff 75 0c             	pushl  0xc(%ebp)
  800c2d:	ff 75 08             	pushl  0x8(%ebp)
  800c30:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c36:	50                   	push   %eax
  800c37:	68 9c 0b 80 00       	push   $0x800b9c
  800c3c:	e8 5a 02 00 00       	call   800e9b <vprintfmt>
  800c41:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c44:	8b 15 2c 41 80 00    	mov    0x80412c,%edx
  800c4a:	a0 40 40 80 00       	mov    0x804040,%al
  800c4f:	0f b6 c0             	movzbl %al,%eax
  800c52:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c58:	52                   	push   %edx
  800c59:	50                   	push   %eax
  800c5a:	51                   	push   %ecx
  800c5b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c61:	83 c0 08             	add    $0x8,%eax
  800c64:	50                   	push   %eax
  800c65:	e8 fb 16 00 00       	call   802365 <sys_cputs>
  800c6a:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c6d:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800c74:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c7a:	c9                   	leave  
  800c7b:	c3                   	ret    

00800c7c <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c7c:	55                   	push   %ebp
  800c7d:	89 e5                	mov    %esp,%ebp
  800c7f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c82:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800c89:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c8c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c92:	83 ec 08             	sub    $0x8,%esp
  800c95:	ff 75 f4             	pushl  -0xc(%ebp)
  800c98:	50                   	push   %eax
  800c99:	e8 6f ff ff ff       	call   800c0d <vcprintf>
  800c9e:	83 c4 10             	add    $0x10,%esp
  800ca1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800ca4:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ca7:	c9                   	leave  
  800ca8:	c3                   	ret    

00800ca9 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800ca9:	55                   	push   %ebp
  800caa:	89 e5                	mov    %esp,%ebp
  800cac:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800caf:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb9:	c1 e0 08             	shl    $0x8,%eax
  800cbc:	a3 2c 41 80 00       	mov    %eax,0x80412c
	va_start(ap, fmt);
  800cc1:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cc4:	83 c0 04             	add    $0x4,%eax
  800cc7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cca:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ccd:	83 ec 08             	sub    $0x8,%esp
  800cd0:	ff 75 f4             	pushl  -0xc(%ebp)
  800cd3:	50                   	push   %eax
  800cd4:	e8 34 ff ff ff       	call   800c0d <vcprintf>
  800cd9:	83 c4 10             	add    $0x10,%esp
  800cdc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800cdf:	c7 05 2c 41 80 00 00 	movl   $0x700,0x80412c
  800ce6:	07 00 00 

	return cnt;
  800ce9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cec:	c9                   	leave  
  800ced:	c3                   	ret    

00800cee <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800cee:	55                   	push   %ebp
  800cef:	89 e5                	mov    %esp,%ebp
  800cf1:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800cf4:	e8 b0 16 00 00       	call   8023a9 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800cf9:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cfc:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800cff:	8b 45 08             	mov    0x8(%ebp),%eax
  800d02:	83 ec 08             	sub    $0x8,%esp
  800d05:	ff 75 f4             	pushl  -0xc(%ebp)
  800d08:	50                   	push   %eax
  800d09:	e8 ff fe ff ff       	call   800c0d <vcprintf>
  800d0e:	83 c4 10             	add    $0x10,%esp
  800d11:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d14:	e8 aa 16 00 00       	call   8023c3 <sys_unlock_cons>
	return cnt;
  800d19:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d1c:	c9                   	leave  
  800d1d:	c3                   	ret    

00800d1e <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d1e:	55                   	push   %ebp
  800d1f:	89 e5                	mov    %esp,%ebp
  800d21:	53                   	push   %ebx
  800d22:	83 ec 14             	sub    $0x14,%esp
  800d25:	8b 45 10             	mov    0x10(%ebp),%eax
  800d28:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d2b:	8b 45 14             	mov    0x14(%ebp),%eax
  800d2e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d31:	8b 45 18             	mov    0x18(%ebp),%eax
  800d34:	ba 00 00 00 00       	mov    $0x0,%edx
  800d39:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d3c:	77 55                	ja     800d93 <printnum+0x75>
  800d3e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d41:	72 05                	jb     800d48 <printnum+0x2a>
  800d43:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d46:	77 4b                	ja     800d93 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d48:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d4b:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d4e:	8b 45 18             	mov    0x18(%ebp),%eax
  800d51:	ba 00 00 00 00       	mov    $0x0,%edx
  800d56:	52                   	push   %edx
  800d57:	50                   	push   %eax
  800d58:	ff 75 f4             	pushl  -0xc(%ebp)
  800d5b:	ff 75 f0             	pushl  -0x10(%ebp)
  800d5e:	e8 55 26 00 00       	call   8033b8 <__udivdi3>
  800d63:	83 c4 10             	add    $0x10,%esp
  800d66:	83 ec 04             	sub    $0x4,%esp
  800d69:	ff 75 20             	pushl  0x20(%ebp)
  800d6c:	53                   	push   %ebx
  800d6d:	ff 75 18             	pushl  0x18(%ebp)
  800d70:	52                   	push   %edx
  800d71:	50                   	push   %eax
  800d72:	ff 75 0c             	pushl  0xc(%ebp)
  800d75:	ff 75 08             	pushl  0x8(%ebp)
  800d78:	e8 a1 ff ff ff       	call   800d1e <printnum>
  800d7d:	83 c4 20             	add    $0x20,%esp
  800d80:	eb 1a                	jmp    800d9c <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d82:	83 ec 08             	sub    $0x8,%esp
  800d85:	ff 75 0c             	pushl  0xc(%ebp)
  800d88:	ff 75 20             	pushl  0x20(%ebp)
  800d8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8e:	ff d0                	call   *%eax
  800d90:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800d93:	ff 4d 1c             	decl   0x1c(%ebp)
  800d96:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800d9a:	7f e6                	jg     800d82 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800d9c:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800d9f:	bb 00 00 00 00       	mov    $0x0,%ebx
  800da4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800da7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800daa:	53                   	push   %ebx
  800dab:	51                   	push   %ecx
  800dac:	52                   	push   %edx
  800dad:	50                   	push   %eax
  800dae:	e8 15 27 00 00       	call   8034c8 <__umoddi3>
  800db3:	83 c4 10             	add    $0x10,%esp
  800db6:	05 54 3d 80 00       	add    $0x803d54,%eax
  800dbb:	8a 00                	mov    (%eax),%al
  800dbd:	0f be c0             	movsbl %al,%eax
  800dc0:	83 ec 08             	sub    $0x8,%esp
  800dc3:	ff 75 0c             	pushl  0xc(%ebp)
  800dc6:	50                   	push   %eax
  800dc7:	8b 45 08             	mov    0x8(%ebp),%eax
  800dca:	ff d0                	call   *%eax
  800dcc:	83 c4 10             	add    $0x10,%esp
}
  800dcf:	90                   	nop
  800dd0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800dd3:	c9                   	leave  
  800dd4:	c3                   	ret    

00800dd5 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800dd5:	55                   	push   %ebp
  800dd6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800dd8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800ddc:	7e 1c                	jle    800dfa <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800dde:	8b 45 08             	mov    0x8(%ebp),%eax
  800de1:	8b 00                	mov    (%eax),%eax
  800de3:	8d 50 08             	lea    0x8(%eax),%edx
  800de6:	8b 45 08             	mov    0x8(%ebp),%eax
  800de9:	89 10                	mov    %edx,(%eax)
  800deb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dee:	8b 00                	mov    (%eax),%eax
  800df0:	83 e8 08             	sub    $0x8,%eax
  800df3:	8b 50 04             	mov    0x4(%eax),%edx
  800df6:	8b 00                	mov    (%eax),%eax
  800df8:	eb 40                	jmp    800e3a <getuint+0x65>
	else if (lflag)
  800dfa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dfe:	74 1e                	je     800e1e <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e00:	8b 45 08             	mov    0x8(%ebp),%eax
  800e03:	8b 00                	mov    (%eax),%eax
  800e05:	8d 50 04             	lea    0x4(%eax),%edx
  800e08:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0b:	89 10                	mov    %edx,(%eax)
  800e0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e10:	8b 00                	mov    (%eax),%eax
  800e12:	83 e8 04             	sub    $0x4,%eax
  800e15:	8b 00                	mov    (%eax),%eax
  800e17:	ba 00 00 00 00       	mov    $0x0,%edx
  800e1c:	eb 1c                	jmp    800e3a <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e1e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e21:	8b 00                	mov    (%eax),%eax
  800e23:	8d 50 04             	lea    0x4(%eax),%edx
  800e26:	8b 45 08             	mov    0x8(%ebp),%eax
  800e29:	89 10                	mov    %edx,(%eax)
  800e2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2e:	8b 00                	mov    (%eax),%eax
  800e30:	83 e8 04             	sub    $0x4,%eax
  800e33:	8b 00                	mov    (%eax),%eax
  800e35:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e3a:	5d                   	pop    %ebp
  800e3b:	c3                   	ret    

00800e3c <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e3c:	55                   	push   %ebp
  800e3d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e3f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e43:	7e 1c                	jle    800e61 <getint+0x25>
		return va_arg(*ap, long long);
  800e45:	8b 45 08             	mov    0x8(%ebp),%eax
  800e48:	8b 00                	mov    (%eax),%eax
  800e4a:	8d 50 08             	lea    0x8(%eax),%edx
  800e4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e50:	89 10                	mov    %edx,(%eax)
  800e52:	8b 45 08             	mov    0x8(%ebp),%eax
  800e55:	8b 00                	mov    (%eax),%eax
  800e57:	83 e8 08             	sub    $0x8,%eax
  800e5a:	8b 50 04             	mov    0x4(%eax),%edx
  800e5d:	8b 00                	mov    (%eax),%eax
  800e5f:	eb 38                	jmp    800e99 <getint+0x5d>
	else if (lflag)
  800e61:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e65:	74 1a                	je     800e81 <getint+0x45>
		return va_arg(*ap, long);
  800e67:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6a:	8b 00                	mov    (%eax),%eax
  800e6c:	8d 50 04             	lea    0x4(%eax),%edx
  800e6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e72:	89 10                	mov    %edx,(%eax)
  800e74:	8b 45 08             	mov    0x8(%ebp),%eax
  800e77:	8b 00                	mov    (%eax),%eax
  800e79:	83 e8 04             	sub    $0x4,%eax
  800e7c:	8b 00                	mov    (%eax),%eax
  800e7e:	99                   	cltd   
  800e7f:	eb 18                	jmp    800e99 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e81:	8b 45 08             	mov    0x8(%ebp),%eax
  800e84:	8b 00                	mov    (%eax),%eax
  800e86:	8d 50 04             	lea    0x4(%eax),%edx
  800e89:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8c:	89 10                	mov    %edx,(%eax)
  800e8e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e91:	8b 00                	mov    (%eax),%eax
  800e93:	83 e8 04             	sub    $0x4,%eax
  800e96:	8b 00                	mov    (%eax),%eax
  800e98:	99                   	cltd   
}
  800e99:	5d                   	pop    %ebp
  800e9a:	c3                   	ret    

00800e9b <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800e9b:	55                   	push   %ebp
  800e9c:	89 e5                	mov    %esp,%ebp
  800e9e:	56                   	push   %esi
  800e9f:	53                   	push   %ebx
  800ea0:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ea3:	eb 17                	jmp    800ebc <vprintfmt+0x21>
			if (ch == '\0')
  800ea5:	85 db                	test   %ebx,%ebx
  800ea7:	0f 84 c1 03 00 00    	je     80126e <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800ead:	83 ec 08             	sub    $0x8,%esp
  800eb0:	ff 75 0c             	pushl  0xc(%ebp)
  800eb3:	53                   	push   %ebx
  800eb4:	8b 45 08             	mov    0x8(%ebp),%eax
  800eb7:	ff d0                	call   *%eax
  800eb9:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ebc:	8b 45 10             	mov    0x10(%ebp),%eax
  800ebf:	8d 50 01             	lea    0x1(%eax),%edx
  800ec2:	89 55 10             	mov    %edx,0x10(%ebp)
  800ec5:	8a 00                	mov    (%eax),%al
  800ec7:	0f b6 d8             	movzbl %al,%ebx
  800eca:	83 fb 25             	cmp    $0x25,%ebx
  800ecd:	75 d6                	jne    800ea5 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800ecf:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800ed3:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800eda:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800ee1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ee8:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800eef:	8b 45 10             	mov    0x10(%ebp),%eax
  800ef2:	8d 50 01             	lea    0x1(%eax),%edx
  800ef5:	89 55 10             	mov    %edx,0x10(%ebp)
  800ef8:	8a 00                	mov    (%eax),%al
  800efa:	0f b6 d8             	movzbl %al,%ebx
  800efd:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f00:	83 f8 5b             	cmp    $0x5b,%eax
  800f03:	0f 87 3d 03 00 00    	ja     801246 <vprintfmt+0x3ab>
  800f09:	8b 04 85 78 3d 80 00 	mov    0x803d78(,%eax,4),%eax
  800f10:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f12:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f16:	eb d7                	jmp    800eef <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f18:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f1c:	eb d1                	jmp    800eef <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f1e:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f25:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f28:	89 d0                	mov    %edx,%eax
  800f2a:	c1 e0 02             	shl    $0x2,%eax
  800f2d:	01 d0                	add    %edx,%eax
  800f2f:	01 c0                	add    %eax,%eax
  800f31:	01 d8                	add    %ebx,%eax
  800f33:	83 e8 30             	sub    $0x30,%eax
  800f36:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f39:	8b 45 10             	mov    0x10(%ebp),%eax
  800f3c:	8a 00                	mov    (%eax),%al
  800f3e:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f41:	83 fb 2f             	cmp    $0x2f,%ebx
  800f44:	7e 3e                	jle    800f84 <vprintfmt+0xe9>
  800f46:	83 fb 39             	cmp    $0x39,%ebx
  800f49:	7f 39                	jg     800f84 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f4b:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f4e:	eb d5                	jmp    800f25 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f50:	8b 45 14             	mov    0x14(%ebp),%eax
  800f53:	83 c0 04             	add    $0x4,%eax
  800f56:	89 45 14             	mov    %eax,0x14(%ebp)
  800f59:	8b 45 14             	mov    0x14(%ebp),%eax
  800f5c:	83 e8 04             	sub    $0x4,%eax
  800f5f:	8b 00                	mov    (%eax),%eax
  800f61:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f64:	eb 1f                	jmp    800f85 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f66:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f6a:	79 83                	jns    800eef <vprintfmt+0x54>
				width = 0;
  800f6c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f73:	e9 77 ff ff ff       	jmp    800eef <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f78:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f7f:	e9 6b ff ff ff       	jmp    800eef <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f84:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f85:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f89:	0f 89 60 ff ff ff    	jns    800eef <vprintfmt+0x54>
				width = precision, precision = -1;
  800f8f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f92:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800f95:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800f9c:	e9 4e ff ff ff       	jmp    800eef <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800fa1:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800fa4:	e9 46 ff ff ff       	jmp    800eef <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fa9:	8b 45 14             	mov    0x14(%ebp),%eax
  800fac:	83 c0 04             	add    $0x4,%eax
  800faf:	89 45 14             	mov    %eax,0x14(%ebp)
  800fb2:	8b 45 14             	mov    0x14(%ebp),%eax
  800fb5:	83 e8 04             	sub    $0x4,%eax
  800fb8:	8b 00                	mov    (%eax),%eax
  800fba:	83 ec 08             	sub    $0x8,%esp
  800fbd:	ff 75 0c             	pushl  0xc(%ebp)
  800fc0:	50                   	push   %eax
  800fc1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fc4:	ff d0                	call   *%eax
  800fc6:	83 c4 10             	add    $0x10,%esp
			break;
  800fc9:	e9 9b 02 00 00       	jmp    801269 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fce:	8b 45 14             	mov    0x14(%ebp),%eax
  800fd1:	83 c0 04             	add    $0x4,%eax
  800fd4:	89 45 14             	mov    %eax,0x14(%ebp)
  800fd7:	8b 45 14             	mov    0x14(%ebp),%eax
  800fda:	83 e8 04             	sub    $0x4,%eax
  800fdd:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800fdf:	85 db                	test   %ebx,%ebx
  800fe1:	79 02                	jns    800fe5 <vprintfmt+0x14a>
				err = -err;
  800fe3:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800fe5:	83 fb 64             	cmp    $0x64,%ebx
  800fe8:	7f 0b                	jg     800ff5 <vprintfmt+0x15a>
  800fea:	8b 34 9d c0 3b 80 00 	mov    0x803bc0(,%ebx,4),%esi
  800ff1:	85 f6                	test   %esi,%esi
  800ff3:	75 19                	jne    80100e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ff5:	53                   	push   %ebx
  800ff6:	68 65 3d 80 00       	push   $0x803d65
  800ffb:	ff 75 0c             	pushl  0xc(%ebp)
  800ffe:	ff 75 08             	pushl  0x8(%ebp)
  801001:	e8 70 02 00 00       	call   801276 <printfmt>
  801006:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801009:	e9 5b 02 00 00       	jmp    801269 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80100e:	56                   	push   %esi
  80100f:	68 6e 3d 80 00       	push   $0x803d6e
  801014:	ff 75 0c             	pushl  0xc(%ebp)
  801017:	ff 75 08             	pushl  0x8(%ebp)
  80101a:	e8 57 02 00 00       	call   801276 <printfmt>
  80101f:	83 c4 10             	add    $0x10,%esp
			break;
  801022:	e9 42 02 00 00       	jmp    801269 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801027:	8b 45 14             	mov    0x14(%ebp),%eax
  80102a:	83 c0 04             	add    $0x4,%eax
  80102d:	89 45 14             	mov    %eax,0x14(%ebp)
  801030:	8b 45 14             	mov    0x14(%ebp),%eax
  801033:	83 e8 04             	sub    $0x4,%eax
  801036:	8b 30                	mov    (%eax),%esi
  801038:	85 f6                	test   %esi,%esi
  80103a:	75 05                	jne    801041 <vprintfmt+0x1a6>
				p = "(null)";
  80103c:	be 71 3d 80 00       	mov    $0x803d71,%esi
			if (width > 0 && padc != '-')
  801041:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801045:	7e 6d                	jle    8010b4 <vprintfmt+0x219>
  801047:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80104b:	74 67                	je     8010b4 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80104d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801050:	83 ec 08             	sub    $0x8,%esp
  801053:	50                   	push   %eax
  801054:	56                   	push   %esi
  801055:	e8 1e 03 00 00       	call   801378 <strnlen>
  80105a:	83 c4 10             	add    $0x10,%esp
  80105d:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801060:	eb 16                	jmp    801078 <vprintfmt+0x1dd>
					putch(padc, putdat);
  801062:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801066:	83 ec 08             	sub    $0x8,%esp
  801069:	ff 75 0c             	pushl  0xc(%ebp)
  80106c:	50                   	push   %eax
  80106d:	8b 45 08             	mov    0x8(%ebp),%eax
  801070:	ff d0                	call   *%eax
  801072:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801075:	ff 4d e4             	decl   -0x1c(%ebp)
  801078:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80107c:	7f e4                	jg     801062 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80107e:	eb 34                	jmp    8010b4 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  801080:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801084:	74 1c                	je     8010a2 <vprintfmt+0x207>
  801086:	83 fb 1f             	cmp    $0x1f,%ebx
  801089:	7e 05                	jle    801090 <vprintfmt+0x1f5>
  80108b:	83 fb 7e             	cmp    $0x7e,%ebx
  80108e:	7e 12                	jle    8010a2 <vprintfmt+0x207>
					putch('?', putdat);
  801090:	83 ec 08             	sub    $0x8,%esp
  801093:	ff 75 0c             	pushl  0xc(%ebp)
  801096:	6a 3f                	push   $0x3f
  801098:	8b 45 08             	mov    0x8(%ebp),%eax
  80109b:	ff d0                	call   *%eax
  80109d:	83 c4 10             	add    $0x10,%esp
  8010a0:	eb 0f                	jmp    8010b1 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010a2:	83 ec 08             	sub    $0x8,%esp
  8010a5:	ff 75 0c             	pushl  0xc(%ebp)
  8010a8:	53                   	push   %ebx
  8010a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ac:	ff d0                	call   *%eax
  8010ae:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010b1:	ff 4d e4             	decl   -0x1c(%ebp)
  8010b4:	89 f0                	mov    %esi,%eax
  8010b6:	8d 70 01             	lea    0x1(%eax),%esi
  8010b9:	8a 00                	mov    (%eax),%al
  8010bb:	0f be d8             	movsbl %al,%ebx
  8010be:	85 db                	test   %ebx,%ebx
  8010c0:	74 24                	je     8010e6 <vprintfmt+0x24b>
  8010c2:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010c6:	78 b8                	js     801080 <vprintfmt+0x1e5>
  8010c8:	ff 4d e0             	decl   -0x20(%ebp)
  8010cb:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010cf:	79 af                	jns    801080 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010d1:	eb 13                	jmp    8010e6 <vprintfmt+0x24b>
				putch(' ', putdat);
  8010d3:	83 ec 08             	sub    $0x8,%esp
  8010d6:	ff 75 0c             	pushl  0xc(%ebp)
  8010d9:	6a 20                	push   $0x20
  8010db:	8b 45 08             	mov    0x8(%ebp),%eax
  8010de:	ff d0                	call   *%eax
  8010e0:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010e3:	ff 4d e4             	decl   -0x1c(%ebp)
  8010e6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010ea:	7f e7                	jg     8010d3 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010ec:	e9 78 01 00 00       	jmp    801269 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010f1:	83 ec 08             	sub    $0x8,%esp
  8010f4:	ff 75 e8             	pushl  -0x18(%ebp)
  8010f7:	8d 45 14             	lea    0x14(%ebp),%eax
  8010fa:	50                   	push   %eax
  8010fb:	e8 3c fd ff ff       	call   800e3c <getint>
  801100:	83 c4 10             	add    $0x10,%esp
  801103:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801106:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801109:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80110c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80110f:	85 d2                	test   %edx,%edx
  801111:	79 23                	jns    801136 <vprintfmt+0x29b>
				putch('-', putdat);
  801113:	83 ec 08             	sub    $0x8,%esp
  801116:	ff 75 0c             	pushl  0xc(%ebp)
  801119:	6a 2d                	push   $0x2d
  80111b:	8b 45 08             	mov    0x8(%ebp),%eax
  80111e:	ff d0                	call   *%eax
  801120:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801123:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801126:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801129:	f7 d8                	neg    %eax
  80112b:	83 d2 00             	adc    $0x0,%edx
  80112e:	f7 da                	neg    %edx
  801130:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801133:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801136:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80113d:	e9 bc 00 00 00       	jmp    8011fe <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801142:	83 ec 08             	sub    $0x8,%esp
  801145:	ff 75 e8             	pushl  -0x18(%ebp)
  801148:	8d 45 14             	lea    0x14(%ebp),%eax
  80114b:	50                   	push   %eax
  80114c:	e8 84 fc ff ff       	call   800dd5 <getuint>
  801151:	83 c4 10             	add    $0x10,%esp
  801154:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801157:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80115a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801161:	e9 98 00 00 00       	jmp    8011fe <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801166:	83 ec 08             	sub    $0x8,%esp
  801169:	ff 75 0c             	pushl  0xc(%ebp)
  80116c:	6a 58                	push   $0x58
  80116e:	8b 45 08             	mov    0x8(%ebp),%eax
  801171:	ff d0                	call   *%eax
  801173:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801176:	83 ec 08             	sub    $0x8,%esp
  801179:	ff 75 0c             	pushl  0xc(%ebp)
  80117c:	6a 58                	push   $0x58
  80117e:	8b 45 08             	mov    0x8(%ebp),%eax
  801181:	ff d0                	call   *%eax
  801183:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801186:	83 ec 08             	sub    $0x8,%esp
  801189:	ff 75 0c             	pushl  0xc(%ebp)
  80118c:	6a 58                	push   $0x58
  80118e:	8b 45 08             	mov    0x8(%ebp),%eax
  801191:	ff d0                	call   *%eax
  801193:	83 c4 10             	add    $0x10,%esp
			break;
  801196:	e9 ce 00 00 00       	jmp    801269 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80119b:	83 ec 08             	sub    $0x8,%esp
  80119e:	ff 75 0c             	pushl  0xc(%ebp)
  8011a1:	6a 30                	push   $0x30
  8011a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a6:	ff d0                	call   *%eax
  8011a8:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011ab:	83 ec 08             	sub    $0x8,%esp
  8011ae:	ff 75 0c             	pushl  0xc(%ebp)
  8011b1:	6a 78                	push   $0x78
  8011b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b6:	ff d0                	call   *%eax
  8011b8:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011bb:	8b 45 14             	mov    0x14(%ebp),%eax
  8011be:	83 c0 04             	add    $0x4,%eax
  8011c1:	89 45 14             	mov    %eax,0x14(%ebp)
  8011c4:	8b 45 14             	mov    0x14(%ebp),%eax
  8011c7:	83 e8 04             	sub    $0x4,%eax
  8011ca:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011cc:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011cf:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011d6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011dd:	eb 1f                	jmp    8011fe <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011df:	83 ec 08             	sub    $0x8,%esp
  8011e2:	ff 75 e8             	pushl  -0x18(%ebp)
  8011e5:	8d 45 14             	lea    0x14(%ebp),%eax
  8011e8:	50                   	push   %eax
  8011e9:	e8 e7 fb ff ff       	call   800dd5 <getuint>
  8011ee:	83 c4 10             	add    $0x10,%esp
  8011f1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011f4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8011f7:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8011fe:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801202:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801205:	83 ec 04             	sub    $0x4,%esp
  801208:	52                   	push   %edx
  801209:	ff 75 e4             	pushl  -0x1c(%ebp)
  80120c:	50                   	push   %eax
  80120d:	ff 75 f4             	pushl  -0xc(%ebp)
  801210:	ff 75 f0             	pushl  -0x10(%ebp)
  801213:	ff 75 0c             	pushl  0xc(%ebp)
  801216:	ff 75 08             	pushl  0x8(%ebp)
  801219:	e8 00 fb ff ff       	call   800d1e <printnum>
  80121e:	83 c4 20             	add    $0x20,%esp
			break;
  801221:	eb 46                	jmp    801269 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801223:	83 ec 08             	sub    $0x8,%esp
  801226:	ff 75 0c             	pushl  0xc(%ebp)
  801229:	53                   	push   %ebx
  80122a:	8b 45 08             	mov    0x8(%ebp),%eax
  80122d:	ff d0                	call   *%eax
  80122f:	83 c4 10             	add    $0x10,%esp
			break;
  801232:	eb 35                	jmp    801269 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801234:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  80123b:	eb 2c                	jmp    801269 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80123d:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801244:	eb 23                	jmp    801269 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801246:	83 ec 08             	sub    $0x8,%esp
  801249:	ff 75 0c             	pushl  0xc(%ebp)
  80124c:	6a 25                	push   $0x25
  80124e:	8b 45 08             	mov    0x8(%ebp),%eax
  801251:	ff d0                	call   *%eax
  801253:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801256:	ff 4d 10             	decl   0x10(%ebp)
  801259:	eb 03                	jmp    80125e <vprintfmt+0x3c3>
  80125b:	ff 4d 10             	decl   0x10(%ebp)
  80125e:	8b 45 10             	mov    0x10(%ebp),%eax
  801261:	48                   	dec    %eax
  801262:	8a 00                	mov    (%eax),%al
  801264:	3c 25                	cmp    $0x25,%al
  801266:	75 f3                	jne    80125b <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801268:	90                   	nop
		}
	}
  801269:	e9 35 fc ff ff       	jmp    800ea3 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80126e:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80126f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801272:	5b                   	pop    %ebx
  801273:	5e                   	pop    %esi
  801274:	5d                   	pop    %ebp
  801275:	c3                   	ret    

00801276 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801276:	55                   	push   %ebp
  801277:	89 e5                	mov    %esp,%ebp
  801279:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80127c:	8d 45 10             	lea    0x10(%ebp),%eax
  80127f:	83 c0 04             	add    $0x4,%eax
  801282:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801285:	8b 45 10             	mov    0x10(%ebp),%eax
  801288:	ff 75 f4             	pushl  -0xc(%ebp)
  80128b:	50                   	push   %eax
  80128c:	ff 75 0c             	pushl  0xc(%ebp)
  80128f:	ff 75 08             	pushl  0x8(%ebp)
  801292:	e8 04 fc ff ff       	call   800e9b <vprintfmt>
  801297:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80129a:	90                   	nop
  80129b:	c9                   	leave  
  80129c:	c3                   	ret    

0080129d <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80129d:	55                   	push   %ebp
  80129e:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a3:	8b 40 08             	mov    0x8(%eax),%eax
  8012a6:	8d 50 01             	lea    0x1(%eax),%edx
  8012a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ac:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b2:	8b 10                	mov    (%eax),%edx
  8012b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b7:	8b 40 04             	mov    0x4(%eax),%eax
  8012ba:	39 c2                	cmp    %eax,%edx
  8012bc:	73 12                	jae    8012d0 <sprintputch+0x33>
		*b->buf++ = ch;
  8012be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c1:	8b 00                	mov    (%eax),%eax
  8012c3:	8d 48 01             	lea    0x1(%eax),%ecx
  8012c6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012c9:	89 0a                	mov    %ecx,(%edx)
  8012cb:	8b 55 08             	mov    0x8(%ebp),%edx
  8012ce:	88 10                	mov    %dl,(%eax)
}
  8012d0:	90                   	nop
  8012d1:	5d                   	pop    %ebp
  8012d2:	c3                   	ret    

008012d3 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012d3:	55                   	push   %ebp
  8012d4:	89 e5                	mov    %esp,%ebp
  8012d6:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012dc:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012df:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e8:	01 d0                	add    %edx,%eax
  8012ea:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012ed:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8012f4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012f8:	74 06                	je     801300 <vsnprintf+0x2d>
  8012fa:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012fe:	7f 07                	jg     801307 <vsnprintf+0x34>
		return -E_INVAL;
  801300:	b8 03 00 00 00       	mov    $0x3,%eax
  801305:	eb 20                	jmp    801327 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801307:	ff 75 14             	pushl  0x14(%ebp)
  80130a:	ff 75 10             	pushl  0x10(%ebp)
  80130d:	8d 45 ec             	lea    -0x14(%ebp),%eax
  801310:	50                   	push   %eax
  801311:	68 9d 12 80 00       	push   $0x80129d
  801316:	e8 80 fb ff ff       	call   800e9b <vprintfmt>
  80131b:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80131e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801321:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801324:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801327:	c9                   	leave  
  801328:	c3                   	ret    

00801329 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801329:	55                   	push   %ebp
  80132a:	89 e5                	mov    %esp,%ebp
  80132c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80132f:	8d 45 10             	lea    0x10(%ebp),%eax
  801332:	83 c0 04             	add    $0x4,%eax
  801335:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801338:	8b 45 10             	mov    0x10(%ebp),%eax
  80133b:	ff 75 f4             	pushl  -0xc(%ebp)
  80133e:	50                   	push   %eax
  80133f:	ff 75 0c             	pushl  0xc(%ebp)
  801342:	ff 75 08             	pushl  0x8(%ebp)
  801345:	e8 89 ff ff ff       	call   8012d3 <vsnprintf>
  80134a:	83 c4 10             	add    $0x10,%esp
  80134d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801350:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801353:	c9                   	leave  
  801354:	c3                   	ret    

00801355 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801355:	55                   	push   %ebp
  801356:	89 e5                	mov    %esp,%ebp
  801358:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80135b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801362:	eb 06                	jmp    80136a <strlen+0x15>
		n++;
  801364:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801367:	ff 45 08             	incl   0x8(%ebp)
  80136a:	8b 45 08             	mov    0x8(%ebp),%eax
  80136d:	8a 00                	mov    (%eax),%al
  80136f:	84 c0                	test   %al,%al
  801371:	75 f1                	jne    801364 <strlen+0xf>
		n++;
	return n;
  801373:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801376:	c9                   	leave  
  801377:	c3                   	ret    

00801378 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801378:	55                   	push   %ebp
  801379:	89 e5                	mov    %esp,%ebp
  80137b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80137e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801385:	eb 09                	jmp    801390 <strnlen+0x18>
		n++;
  801387:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80138a:	ff 45 08             	incl   0x8(%ebp)
  80138d:	ff 4d 0c             	decl   0xc(%ebp)
  801390:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801394:	74 09                	je     80139f <strnlen+0x27>
  801396:	8b 45 08             	mov    0x8(%ebp),%eax
  801399:	8a 00                	mov    (%eax),%al
  80139b:	84 c0                	test   %al,%al
  80139d:	75 e8                	jne    801387 <strnlen+0xf>
		n++;
	return n;
  80139f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013a2:	c9                   	leave  
  8013a3:	c3                   	ret    

008013a4 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013a4:	55                   	push   %ebp
  8013a5:	89 e5                	mov    %esp,%ebp
  8013a7:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ad:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8013b0:	90                   	nop
  8013b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b4:	8d 50 01             	lea    0x1(%eax),%edx
  8013b7:	89 55 08             	mov    %edx,0x8(%ebp)
  8013ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013bd:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013c0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013c3:	8a 12                	mov    (%edx),%dl
  8013c5:	88 10                	mov    %dl,(%eax)
  8013c7:	8a 00                	mov    (%eax),%al
  8013c9:	84 c0                	test   %al,%al
  8013cb:	75 e4                	jne    8013b1 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8013cd:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013d0:	c9                   	leave  
  8013d1:	c3                   	ret    

008013d2 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8013d2:	55                   	push   %ebp
  8013d3:	89 e5                	mov    %esp,%ebp
  8013d5:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8013d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013db:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8013de:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013e5:	eb 1f                	jmp    801406 <strncpy+0x34>
		*dst++ = *src;
  8013e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ea:	8d 50 01             	lea    0x1(%eax),%edx
  8013ed:	89 55 08             	mov    %edx,0x8(%ebp)
  8013f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013f3:	8a 12                	mov    (%edx),%dl
  8013f5:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8013f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013fa:	8a 00                	mov    (%eax),%al
  8013fc:	84 c0                	test   %al,%al
  8013fe:	74 03                	je     801403 <strncpy+0x31>
			src++;
  801400:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801403:	ff 45 fc             	incl   -0x4(%ebp)
  801406:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801409:	3b 45 10             	cmp    0x10(%ebp),%eax
  80140c:	72 d9                	jb     8013e7 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80140e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801411:	c9                   	leave  
  801412:	c3                   	ret    

00801413 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801413:	55                   	push   %ebp
  801414:	89 e5                	mov    %esp,%ebp
  801416:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801419:	8b 45 08             	mov    0x8(%ebp),%eax
  80141c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80141f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801423:	74 30                	je     801455 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801425:	eb 16                	jmp    80143d <strlcpy+0x2a>
			*dst++ = *src++;
  801427:	8b 45 08             	mov    0x8(%ebp),%eax
  80142a:	8d 50 01             	lea    0x1(%eax),%edx
  80142d:	89 55 08             	mov    %edx,0x8(%ebp)
  801430:	8b 55 0c             	mov    0xc(%ebp),%edx
  801433:	8d 4a 01             	lea    0x1(%edx),%ecx
  801436:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801439:	8a 12                	mov    (%edx),%dl
  80143b:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80143d:	ff 4d 10             	decl   0x10(%ebp)
  801440:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801444:	74 09                	je     80144f <strlcpy+0x3c>
  801446:	8b 45 0c             	mov    0xc(%ebp),%eax
  801449:	8a 00                	mov    (%eax),%al
  80144b:	84 c0                	test   %al,%al
  80144d:	75 d8                	jne    801427 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80144f:	8b 45 08             	mov    0x8(%ebp),%eax
  801452:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801455:	8b 55 08             	mov    0x8(%ebp),%edx
  801458:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80145b:	29 c2                	sub    %eax,%edx
  80145d:	89 d0                	mov    %edx,%eax
}
  80145f:	c9                   	leave  
  801460:	c3                   	ret    

00801461 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801461:	55                   	push   %ebp
  801462:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801464:	eb 06                	jmp    80146c <strcmp+0xb>
		p++, q++;
  801466:	ff 45 08             	incl   0x8(%ebp)
  801469:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80146c:	8b 45 08             	mov    0x8(%ebp),%eax
  80146f:	8a 00                	mov    (%eax),%al
  801471:	84 c0                	test   %al,%al
  801473:	74 0e                	je     801483 <strcmp+0x22>
  801475:	8b 45 08             	mov    0x8(%ebp),%eax
  801478:	8a 10                	mov    (%eax),%dl
  80147a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80147d:	8a 00                	mov    (%eax),%al
  80147f:	38 c2                	cmp    %al,%dl
  801481:	74 e3                	je     801466 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801483:	8b 45 08             	mov    0x8(%ebp),%eax
  801486:	8a 00                	mov    (%eax),%al
  801488:	0f b6 d0             	movzbl %al,%edx
  80148b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80148e:	8a 00                	mov    (%eax),%al
  801490:	0f b6 c0             	movzbl %al,%eax
  801493:	29 c2                	sub    %eax,%edx
  801495:	89 d0                	mov    %edx,%eax
}
  801497:	5d                   	pop    %ebp
  801498:	c3                   	ret    

00801499 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801499:	55                   	push   %ebp
  80149a:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80149c:	eb 09                	jmp    8014a7 <strncmp+0xe>
		n--, p++, q++;
  80149e:	ff 4d 10             	decl   0x10(%ebp)
  8014a1:	ff 45 08             	incl   0x8(%ebp)
  8014a4:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014a7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014ab:	74 17                	je     8014c4 <strncmp+0x2b>
  8014ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b0:	8a 00                	mov    (%eax),%al
  8014b2:	84 c0                	test   %al,%al
  8014b4:	74 0e                	je     8014c4 <strncmp+0x2b>
  8014b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b9:	8a 10                	mov    (%eax),%dl
  8014bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014be:	8a 00                	mov    (%eax),%al
  8014c0:	38 c2                	cmp    %al,%dl
  8014c2:	74 da                	je     80149e <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014c4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014c8:	75 07                	jne    8014d1 <strncmp+0x38>
		return 0;
  8014ca:	b8 00 00 00 00       	mov    $0x0,%eax
  8014cf:	eb 14                	jmp    8014e5 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8014d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d4:	8a 00                	mov    (%eax),%al
  8014d6:	0f b6 d0             	movzbl %al,%edx
  8014d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014dc:	8a 00                	mov    (%eax),%al
  8014de:	0f b6 c0             	movzbl %al,%eax
  8014e1:	29 c2                	sub    %eax,%edx
  8014e3:	89 d0                	mov    %edx,%eax
}
  8014e5:	5d                   	pop    %ebp
  8014e6:	c3                   	ret    

008014e7 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8014e7:	55                   	push   %ebp
  8014e8:	89 e5                	mov    %esp,%ebp
  8014ea:	83 ec 04             	sub    $0x4,%esp
  8014ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014f0:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8014f3:	eb 12                	jmp    801507 <strchr+0x20>
		if (*s == c)
  8014f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f8:	8a 00                	mov    (%eax),%al
  8014fa:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8014fd:	75 05                	jne    801504 <strchr+0x1d>
			return (char *) s;
  8014ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801502:	eb 11                	jmp    801515 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801504:	ff 45 08             	incl   0x8(%ebp)
  801507:	8b 45 08             	mov    0x8(%ebp),%eax
  80150a:	8a 00                	mov    (%eax),%al
  80150c:	84 c0                	test   %al,%al
  80150e:	75 e5                	jne    8014f5 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  801510:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801515:	c9                   	leave  
  801516:	c3                   	ret    

00801517 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801517:	55                   	push   %ebp
  801518:	89 e5                	mov    %esp,%ebp
  80151a:	83 ec 04             	sub    $0x4,%esp
  80151d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801520:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801523:	eb 0d                	jmp    801532 <strfind+0x1b>
		if (*s == c)
  801525:	8b 45 08             	mov    0x8(%ebp),%eax
  801528:	8a 00                	mov    (%eax),%al
  80152a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80152d:	74 0e                	je     80153d <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80152f:	ff 45 08             	incl   0x8(%ebp)
  801532:	8b 45 08             	mov    0x8(%ebp),%eax
  801535:	8a 00                	mov    (%eax),%al
  801537:	84 c0                	test   %al,%al
  801539:	75 ea                	jne    801525 <strfind+0xe>
  80153b:	eb 01                	jmp    80153e <strfind+0x27>
		if (*s == c)
			break;
  80153d:	90                   	nop
	return (char *) s;
  80153e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801541:	c9                   	leave  
  801542:	c3                   	ret    

00801543 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801543:	55                   	push   %ebp
  801544:	89 e5                	mov    %esp,%ebp
  801546:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801549:	8b 45 08             	mov    0x8(%ebp),%eax
  80154c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80154f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801553:	76 63                	jbe    8015b8 <memset+0x75>
		uint64 data_block = c;
  801555:	8b 45 0c             	mov    0xc(%ebp),%eax
  801558:	99                   	cltd   
  801559:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80155c:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80155f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801562:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801565:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801569:	c1 e0 08             	shl    $0x8,%eax
  80156c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80156f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801572:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801575:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801578:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80157c:	c1 e0 10             	shl    $0x10,%eax
  80157f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801582:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801585:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801588:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80158b:	89 c2                	mov    %eax,%edx
  80158d:	b8 00 00 00 00       	mov    $0x0,%eax
  801592:	09 45 f0             	or     %eax,-0x10(%ebp)
  801595:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801598:	eb 18                	jmp    8015b2 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80159a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80159d:	8d 41 08             	lea    0x8(%ecx),%eax
  8015a0:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015a6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015a9:	89 01                	mov    %eax,(%ecx)
  8015ab:	89 51 04             	mov    %edx,0x4(%ecx)
  8015ae:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8015b2:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015b6:	77 e2                	ja     80159a <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015b8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015bc:	74 23                	je     8015e1 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015be:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015c1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015c4:	eb 0e                	jmp    8015d4 <memset+0x91>
			*p8++ = (uint8)c;
  8015c6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015c9:	8d 50 01             	lea    0x1(%eax),%edx
  8015cc:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8015cf:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015d2:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8015d4:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015da:	89 55 10             	mov    %edx,0x10(%ebp)
  8015dd:	85 c0                	test   %eax,%eax
  8015df:	75 e5                	jne    8015c6 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8015e1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015e4:	c9                   	leave  
  8015e5:	c3                   	ret    

008015e6 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8015e6:	55                   	push   %ebp
  8015e7:	89 e5                	mov    %esp,%ebp
  8015e9:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8015ec:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015ef:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8015f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8015f8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015fc:	76 24                	jbe    801622 <memcpy+0x3c>
		while(n >= 8){
  8015fe:	eb 1c                	jmp    80161c <memcpy+0x36>
			*d64 = *s64;
  801600:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801603:	8b 50 04             	mov    0x4(%eax),%edx
  801606:	8b 00                	mov    (%eax),%eax
  801608:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  80160b:	89 01                	mov    %eax,(%ecx)
  80160d:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  801610:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801614:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801618:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80161c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801620:	77 de                	ja     801600 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801622:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801626:	74 31                	je     801659 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801628:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80162b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80162e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801631:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801634:	eb 16                	jmp    80164c <memcpy+0x66>
			*d8++ = *s8++;
  801636:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801639:	8d 50 01             	lea    0x1(%eax),%edx
  80163c:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80163f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801642:	8d 4a 01             	lea    0x1(%edx),%ecx
  801645:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801648:	8a 12                	mov    (%edx),%dl
  80164a:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80164c:	8b 45 10             	mov    0x10(%ebp),%eax
  80164f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801652:	89 55 10             	mov    %edx,0x10(%ebp)
  801655:	85 c0                	test   %eax,%eax
  801657:	75 dd                	jne    801636 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801659:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80165c:	c9                   	leave  
  80165d:	c3                   	ret    

0080165e <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80165e:	55                   	push   %ebp
  80165f:	89 e5                	mov    %esp,%ebp
  801661:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801664:	8b 45 0c             	mov    0xc(%ebp),%eax
  801667:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80166a:	8b 45 08             	mov    0x8(%ebp),%eax
  80166d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801670:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801673:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801676:	73 50                	jae    8016c8 <memmove+0x6a>
  801678:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80167b:	8b 45 10             	mov    0x10(%ebp),%eax
  80167e:	01 d0                	add    %edx,%eax
  801680:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801683:	76 43                	jbe    8016c8 <memmove+0x6a>
		s += n;
  801685:	8b 45 10             	mov    0x10(%ebp),%eax
  801688:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80168b:	8b 45 10             	mov    0x10(%ebp),%eax
  80168e:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801691:	eb 10                	jmp    8016a3 <memmove+0x45>
			*--d = *--s;
  801693:	ff 4d f8             	decl   -0x8(%ebp)
  801696:	ff 4d fc             	decl   -0x4(%ebp)
  801699:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80169c:	8a 10                	mov    (%eax),%dl
  80169e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016a1:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016a3:	8b 45 10             	mov    0x10(%ebp),%eax
  8016a6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016a9:	89 55 10             	mov    %edx,0x10(%ebp)
  8016ac:	85 c0                	test   %eax,%eax
  8016ae:	75 e3                	jne    801693 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8016b0:	eb 23                	jmp    8016d5 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8016b2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016b5:	8d 50 01             	lea    0x1(%eax),%edx
  8016b8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016bb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016be:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016c1:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016c4:	8a 12                	mov    (%edx),%dl
  8016c6:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016c8:	8b 45 10             	mov    0x10(%ebp),%eax
  8016cb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016ce:	89 55 10             	mov    %edx,0x10(%ebp)
  8016d1:	85 c0                	test   %eax,%eax
  8016d3:	75 dd                	jne    8016b2 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8016d5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016d8:	c9                   	leave  
  8016d9:	c3                   	ret    

008016da <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8016da:	55                   	push   %ebp
  8016db:	89 e5                	mov    %esp,%ebp
  8016dd:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8016e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8016e6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016e9:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8016ec:	eb 2a                	jmp    801718 <memcmp+0x3e>
		if (*s1 != *s2)
  8016ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016f1:	8a 10                	mov    (%eax),%dl
  8016f3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016f6:	8a 00                	mov    (%eax),%al
  8016f8:	38 c2                	cmp    %al,%dl
  8016fa:	74 16                	je     801712 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8016fc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016ff:	8a 00                	mov    (%eax),%al
  801701:	0f b6 d0             	movzbl %al,%edx
  801704:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801707:	8a 00                	mov    (%eax),%al
  801709:	0f b6 c0             	movzbl %al,%eax
  80170c:	29 c2                	sub    %eax,%edx
  80170e:	89 d0                	mov    %edx,%eax
  801710:	eb 18                	jmp    80172a <memcmp+0x50>
		s1++, s2++;
  801712:	ff 45 fc             	incl   -0x4(%ebp)
  801715:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801718:	8b 45 10             	mov    0x10(%ebp),%eax
  80171b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80171e:	89 55 10             	mov    %edx,0x10(%ebp)
  801721:	85 c0                	test   %eax,%eax
  801723:	75 c9                	jne    8016ee <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801725:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80172a:	c9                   	leave  
  80172b:	c3                   	ret    

0080172c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80172c:	55                   	push   %ebp
  80172d:	89 e5                	mov    %esp,%ebp
  80172f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801732:	8b 55 08             	mov    0x8(%ebp),%edx
  801735:	8b 45 10             	mov    0x10(%ebp),%eax
  801738:	01 d0                	add    %edx,%eax
  80173a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80173d:	eb 15                	jmp    801754 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80173f:	8b 45 08             	mov    0x8(%ebp),%eax
  801742:	8a 00                	mov    (%eax),%al
  801744:	0f b6 d0             	movzbl %al,%edx
  801747:	8b 45 0c             	mov    0xc(%ebp),%eax
  80174a:	0f b6 c0             	movzbl %al,%eax
  80174d:	39 c2                	cmp    %eax,%edx
  80174f:	74 0d                	je     80175e <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801751:	ff 45 08             	incl   0x8(%ebp)
  801754:	8b 45 08             	mov    0x8(%ebp),%eax
  801757:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80175a:	72 e3                	jb     80173f <memfind+0x13>
  80175c:	eb 01                	jmp    80175f <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80175e:	90                   	nop
	return (void *) s;
  80175f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801762:	c9                   	leave  
  801763:	c3                   	ret    

00801764 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801764:	55                   	push   %ebp
  801765:	89 e5                	mov    %esp,%ebp
  801767:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80176a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801771:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801778:	eb 03                	jmp    80177d <strtol+0x19>
		s++;
  80177a:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80177d:	8b 45 08             	mov    0x8(%ebp),%eax
  801780:	8a 00                	mov    (%eax),%al
  801782:	3c 20                	cmp    $0x20,%al
  801784:	74 f4                	je     80177a <strtol+0x16>
  801786:	8b 45 08             	mov    0x8(%ebp),%eax
  801789:	8a 00                	mov    (%eax),%al
  80178b:	3c 09                	cmp    $0x9,%al
  80178d:	74 eb                	je     80177a <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80178f:	8b 45 08             	mov    0x8(%ebp),%eax
  801792:	8a 00                	mov    (%eax),%al
  801794:	3c 2b                	cmp    $0x2b,%al
  801796:	75 05                	jne    80179d <strtol+0x39>
		s++;
  801798:	ff 45 08             	incl   0x8(%ebp)
  80179b:	eb 13                	jmp    8017b0 <strtol+0x4c>
	else if (*s == '-')
  80179d:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a0:	8a 00                	mov    (%eax),%al
  8017a2:	3c 2d                	cmp    $0x2d,%al
  8017a4:	75 0a                	jne    8017b0 <strtol+0x4c>
		s++, neg = 1;
  8017a6:	ff 45 08             	incl   0x8(%ebp)
  8017a9:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8017b0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017b4:	74 06                	je     8017bc <strtol+0x58>
  8017b6:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017ba:	75 20                	jne    8017dc <strtol+0x78>
  8017bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8017bf:	8a 00                	mov    (%eax),%al
  8017c1:	3c 30                	cmp    $0x30,%al
  8017c3:	75 17                	jne    8017dc <strtol+0x78>
  8017c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c8:	40                   	inc    %eax
  8017c9:	8a 00                	mov    (%eax),%al
  8017cb:	3c 78                	cmp    $0x78,%al
  8017cd:	75 0d                	jne    8017dc <strtol+0x78>
		s += 2, base = 16;
  8017cf:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8017d3:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8017da:	eb 28                	jmp    801804 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8017dc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017e0:	75 15                	jne    8017f7 <strtol+0x93>
  8017e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e5:	8a 00                	mov    (%eax),%al
  8017e7:	3c 30                	cmp    $0x30,%al
  8017e9:	75 0c                	jne    8017f7 <strtol+0x93>
		s++, base = 8;
  8017eb:	ff 45 08             	incl   0x8(%ebp)
  8017ee:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8017f5:	eb 0d                	jmp    801804 <strtol+0xa0>
	else if (base == 0)
  8017f7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017fb:	75 07                	jne    801804 <strtol+0xa0>
		base = 10;
  8017fd:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801804:	8b 45 08             	mov    0x8(%ebp),%eax
  801807:	8a 00                	mov    (%eax),%al
  801809:	3c 2f                	cmp    $0x2f,%al
  80180b:	7e 19                	jle    801826 <strtol+0xc2>
  80180d:	8b 45 08             	mov    0x8(%ebp),%eax
  801810:	8a 00                	mov    (%eax),%al
  801812:	3c 39                	cmp    $0x39,%al
  801814:	7f 10                	jg     801826 <strtol+0xc2>
			dig = *s - '0';
  801816:	8b 45 08             	mov    0x8(%ebp),%eax
  801819:	8a 00                	mov    (%eax),%al
  80181b:	0f be c0             	movsbl %al,%eax
  80181e:	83 e8 30             	sub    $0x30,%eax
  801821:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801824:	eb 42                	jmp    801868 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801826:	8b 45 08             	mov    0x8(%ebp),%eax
  801829:	8a 00                	mov    (%eax),%al
  80182b:	3c 60                	cmp    $0x60,%al
  80182d:	7e 19                	jle    801848 <strtol+0xe4>
  80182f:	8b 45 08             	mov    0x8(%ebp),%eax
  801832:	8a 00                	mov    (%eax),%al
  801834:	3c 7a                	cmp    $0x7a,%al
  801836:	7f 10                	jg     801848 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801838:	8b 45 08             	mov    0x8(%ebp),%eax
  80183b:	8a 00                	mov    (%eax),%al
  80183d:	0f be c0             	movsbl %al,%eax
  801840:	83 e8 57             	sub    $0x57,%eax
  801843:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801846:	eb 20                	jmp    801868 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801848:	8b 45 08             	mov    0x8(%ebp),%eax
  80184b:	8a 00                	mov    (%eax),%al
  80184d:	3c 40                	cmp    $0x40,%al
  80184f:	7e 39                	jle    80188a <strtol+0x126>
  801851:	8b 45 08             	mov    0x8(%ebp),%eax
  801854:	8a 00                	mov    (%eax),%al
  801856:	3c 5a                	cmp    $0x5a,%al
  801858:	7f 30                	jg     80188a <strtol+0x126>
			dig = *s - 'A' + 10;
  80185a:	8b 45 08             	mov    0x8(%ebp),%eax
  80185d:	8a 00                	mov    (%eax),%al
  80185f:	0f be c0             	movsbl %al,%eax
  801862:	83 e8 37             	sub    $0x37,%eax
  801865:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801868:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80186b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80186e:	7d 19                	jge    801889 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801870:	ff 45 08             	incl   0x8(%ebp)
  801873:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801876:	0f af 45 10          	imul   0x10(%ebp),%eax
  80187a:	89 c2                	mov    %eax,%edx
  80187c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80187f:	01 d0                	add    %edx,%eax
  801881:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801884:	e9 7b ff ff ff       	jmp    801804 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801889:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80188a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80188e:	74 08                	je     801898 <strtol+0x134>
		*endptr = (char *) s;
  801890:	8b 45 0c             	mov    0xc(%ebp),%eax
  801893:	8b 55 08             	mov    0x8(%ebp),%edx
  801896:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801898:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80189c:	74 07                	je     8018a5 <strtol+0x141>
  80189e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018a1:	f7 d8                	neg    %eax
  8018a3:	eb 03                	jmp    8018a8 <strtol+0x144>
  8018a5:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018a8:	c9                   	leave  
  8018a9:	c3                   	ret    

008018aa <ltostr>:

void
ltostr(long value, char *str)
{
  8018aa:	55                   	push   %ebp
  8018ab:	89 e5                	mov    %esp,%ebp
  8018ad:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8018b0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018b7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018be:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018c2:	79 13                	jns    8018d7 <ltostr+0x2d>
	{
		neg = 1;
  8018c4:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8018cb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018ce:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8018d1:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8018d4:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8018d7:	8b 45 08             	mov    0x8(%ebp),%eax
  8018da:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8018df:	99                   	cltd   
  8018e0:	f7 f9                	idiv   %ecx
  8018e2:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8018e5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018e8:	8d 50 01             	lea    0x1(%eax),%edx
  8018eb:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018ee:	89 c2                	mov    %eax,%edx
  8018f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018f3:	01 d0                	add    %edx,%eax
  8018f5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8018f8:	83 c2 30             	add    $0x30,%edx
  8018fb:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8018fd:	8b 4d 08             	mov    0x8(%ebp),%ecx
  801900:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801905:	f7 e9                	imul   %ecx
  801907:	c1 fa 02             	sar    $0x2,%edx
  80190a:	89 c8                	mov    %ecx,%eax
  80190c:	c1 f8 1f             	sar    $0x1f,%eax
  80190f:	29 c2                	sub    %eax,%edx
  801911:	89 d0                	mov    %edx,%eax
  801913:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801916:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80191a:	75 bb                	jne    8018d7 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80191c:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801923:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801926:	48                   	dec    %eax
  801927:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80192a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80192e:	74 3d                	je     80196d <ltostr+0xc3>
		start = 1 ;
  801930:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801937:	eb 34                	jmp    80196d <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801939:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80193c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80193f:	01 d0                	add    %edx,%eax
  801941:	8a 00                	mov    (%eax),%al
  801943:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801946:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801949:	8b 45 0c             	mov    0xc(%ebp),%eax
  80194c:	01 c2                	add    %eax,%edx
  80194e:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801951:	8b 45 0c             	mov    0xc(%ebp),%eax
  801954:	01 c8                	add    %ecx,%eax
  801956:	8a 00                	mov    (%eax),%al
  801958:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80195a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80195d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801960:	01 c2                	add    %eax,%edx
  801962:	8a 45 eb             	mov    -0x15(%ebp),%al
  801965:	88 02                	mov    %al,(%edx)
		start++ ;
  801967:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80196a:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80196d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801970:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801973:	7c c4                	jl     801939 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801975:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801978:	8b 45 0c             	mov    0xc(%ebp),%eax
  80197b:	01 d0                	add    %edx,%eax
  80197d:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801980:	90                   	nop
  801981:	c9                   	leave  
  801982:	c3                   	ret    

00801983 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801983:	55                   	push   %ebp
  801984:	89 e5                	mov    %esp,%ebp
  801986:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801989:	ff 75 08             	pushl  0x8(%ebp)
  80198c:	e8 c4 f9 ff ff       	call   801355 <strlen>
  801991:	83 c4 04             	add    $0x4,%esp
  801994:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801997:	ff 75 0c             	pushl  0xc(%ebp)
  80199a:	e8 b6 f9 ff ff       	call   801355 <strlen>
  80199f:	83 c4 04             	add    $0x4,%esp
  8019a2:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019a5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019ac:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019b3:	eb 17                	jmp    8019cc <strcconcat+0x49>
		final[s] = str1[s] ;
  8019b5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8019bb:	01 c2                	add    %eax,%edx
  8019bd:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8019c3:	01 c8                	add    %ecx,%eax
  8019c5:	8a 00                	mov    (%eax),%al
  8019c7:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019c9:	ff 45 fc             	incl   -0x4(%ebp)
  8019cc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019cf:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019d2:	7c e1                	jl     8019b5 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8019d4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8019db:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8019e2:	eb 1f                	jmp    801a03 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8019e4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019e7:	8d 50 01             	lea    0x1(%eax),%edx
  8019ea:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8019ed:	89 c2                	mov    %eax,%edx
  8019ef:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f2:	01 c2                	add    %eax,%edx
  8019f4:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8019f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019fa:	01 c8                	add    %ecx,%eax
  8019fc:	8a 00                	mov    (%eax),%al
  8019fe:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a00:	ff 45 f8             	incl   -0x8(%ebp)
  801a03:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a06:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a09:	7c d9                	jl     8019e4 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a0b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a0e:	8b 45 10             	mov    0x10(%ebp),%eax
  801a11:	01 d0                	add    %edx,%eax
  801a13:	c6 00 00             	movb   $0x0,(%eax)
}
  801a16:	90                   	nop
  801a17:	c9                   	leave  
  801a18:	c3                   	ret    

00801a19 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a19:	55                   	push   %ebp
  801a1a:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a1c:	8b 45 14             	mov    0x14(%ebp),%eax
  801a1f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a25:	8b 45 14             	mov    0x14(%ebp),%eax
  801a28:	8b 00                	mov    (%eax),%eax
  801a2a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a31:	8b 45 10             	mov    0x10(%ebp),%eax
  801a34:	01 d0                	add    %edx,%eax
  801a36:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a3c:	eb 0c                	jmp    801a4a <strsplit+0x31>
			*string++ = 0;
  801a3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a41:	8d 50 01             	lea    0x1(%eax),%edx
  801a44:	89 55 08             	mov    %edx,0x8(%ebp)
  801a47:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a4a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4d:	8a 00                	mov    (%eax),%al
  801a4f:	84 c0                	test   %al,%al
  801a51:	74 18                	je     801a6b <strsplit+0x52>
  801a53:	8b 45 08             	mov    0x8(%ebp),%eax
  801a56:	8a 00                	mov    (%eax),%al
  801a58:	0f be c0             	movsbl %al,%eax
  801a5b:	50                   	push   %eax
  801a5c:	ff 75 0c             	pushl  0xc(%ebp)
  801a5f:	e8 83 fa ff ff       	call   8014e7 <strchr>
  801a64:	83 c4 08             	add    $0x8,%esp
  801a67:	85 c0                	test   %eax,%eax
  801a69:	75 d3                	jne    801a3e <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a6b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a6e:	8a 00                	mov    (%eax),%al
  801a70:	84 c0                	test   %al,%al
  801a72:	74 5a                	je     801ace <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a74:	8b 45 14             	mov    0x14(%ebp),%eax
  801a77:	8b 00                	mov    (%eax),%eax
  801a79:	83 f8 0f             	cmp    $0xf,%eax
  801a7c:	75 07                	jne    801a85 <strsplit+0x6c>
		{
			return 0;
  801a7e:	b8 00 00 00 00       	mov    $0x0,%eax
  801a83:	eb 66                	jmp    801aeb <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801a85:	8b 45 14             	mov    0x14(%ebp),%eax
  801a88:	8b 00                	mov    (%eax),%eax
  801a8a:	8d 48 01             	lea    0x1(%eax),%ecx
  801a8d:	8b 55 14             	mov    0x14(%ebp),%edx
  801a90:	89 0a                	mov    %ecx,(%edx)
  801a92:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a99:	8b 45 10             	mov    0x10(%ebp),%eax
  801a9c:	01 c2                	add    %eax,%edx
  801a9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa1:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801aa3:	eb 03                	jmp    801aa8 <strsplit+0x8f>
			string++;
  801aa5:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801aa8:	8b 45 08             	mov    0x8(%ebp),%eax
  801aab:	8a 00                	mov    (%eax),%al
  801aad:	84 c0                	test   %al,%al
  801aaf:	74 8b                	je     801a3c <strsplit+0x23>
  801ab1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab4:	8a 00                	mov    (%eax),%al
  801ab6:	0f be c0             	movsbl %al,%eax
  801ab9:	50                   	push   %eax
  801aba:	ff 75 0c             	pushl  0xc(%ebp)
  801abd:	e8 25 fa ff ff       	call   8014e7 <strchr>
  801ac2:	83 c4 08             	add    $0x8,%esp
  801ac5:	85 c0                	test   %eax,%eax
  801ac7:	74 dc                	je     801aa5 <strsplit+0x8c>
			string++;
	}
  801ac9:	e9 6e ff ff ff       	jmp    801a3c <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801ace:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801acf:	8b 45 14             	mov    0x14(%ebp),%eax
  801ad2:	8b 00                	mov    (%eax),%eax
  801ad4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801adb:	8b 45 10             	mov    0x10(%ebp),%eax
  801ade:	01 d0                	add    %edx,%eax
  801ae0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801ae6:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801aeb:	c9                   	leave  
  801aec:	c3                   	ret    

00801aed <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801aed:	55                   	push   %ebp
  801aee:	89 e5                	mov    %esp,%ebp
  801af0:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801af3:	8b 45 08             	mov    0x8(%ebp),%eax
  801af6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801af9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b00:	eb 4a                	jmp    801b4c <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b02:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b05:	8b 45 08             	mov    0x8(%ebp),%eax
  801b08:	01 c2                	add    %eax,%edx
  801b0a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b0d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b10:	01 c8                	add    %ecx,%eax
  801b12:	8a 00                	mov    (%eax),%al
  801b14:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b16:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b19:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b1c:	01 d0                	add    %edx,%eax
  801b1e:	8a 00                	mov    (%eax),%al
  801b20:	3c 40                	cmp    $0x40,%al
  801b22:	7e 25                	jle    801b49 <str2lower+0x5c>
  801b24:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b27:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b2a:	01 d0                	add    %edx,%eax
  801b2c:	8a 00                	mov    (%eax),%al
  801b2e:	3c 5a                	cmp    $0x5a,%al
  801b30:	7f 17                	jg     801b49 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b32:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b35:	8b 45 08             	mov    0x8(%ebp),%eax
  801b38:	01 d0                	add    %edx,%eax
  801b3a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b3d:	8b 55 08             	mov    0x8(%ebp),%edx
  801b40:	01 ca                	add    %ecx,%edx
  801b42:	8a 12                	mov    (%edx),%dl
  801b44:	83 c2 20             	add    $0x20,%edx
  801b47:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b49:	ff 45 fc             	incl   -0x4(%ebp)
  801b4c:	ff 75 0c             	pushl  0xc(%ebp)
  801b4f:	e8 01 f8 ff ff       	call   801355 <strlen>
  801b54:	83 c4 04             	add    $0x4,%esp
  801b57:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b5a:	7f a6                	jg     801b02 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b5c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b5f:	c9                   	leave  
  801b60:	c3                   	ret    

00801b61 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b61:	55                   	push   %ebp
  801b62:	89 e5                	mov    %esp,%ebp
  801b64:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801b67:	a1 10 40 80 00       	mov    0x804010,%eax
  801b6c:	85 c0                	test   %eax,%eax
  801b6e:	74 2d                	je     801b9d <uheap_init+0x3c>
	{
		buddy_init();
  801b70:	e8 38 0d 00 00       	call   8028ad <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b75:	e8 e2 0b 00 00       	call   80275c <sys_get_uheap_strategy>
  801b7a:	a3 48 40 80 00       	mov    %eax,0x804048
		uheapPageAllocStart = USER_HEAP_START;
  801b7f:	c7 05 20 41 80 00 00 	movl   $0x80000000,0x804120
  801b86:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801b89:	c7 05 4c 40 80 00 00 	movl   $0x80000000,0x80404c
  801b90:	00 00 80 
		__firstTimeFlag = 0;
  801b93:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801b9a:	00 00 00 
	}
}
  801b9d:	90                   	nop
  801b9e:	c9                   	leave  
  801b9f:	c3                   	ret    

00801ba0 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801ba0:	55                   	push   %ebp
  801ba1:	89 e5                	mov    %esp,%ebp
  801ba3:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801ba6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ba9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801bac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801baf:	05 00 00 00 80       	add    $0x80000000,%eax
  801bb4:	c1 e8 0c             	shr    $0xc,%eax
  801bb7:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801bba:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801bbd:	c9                   	leave  
  801bbe:	c3                   	ret    

00801bbf <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801bbf:	55                   	push   %ebp
  801bc0:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801bc2:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc5:	05 00 00 08 00       	add    $0x80000,%eax
  801bca:	c1 e0 0c             	shl    $0xc,%eax
}
  801bcd:	5d                   	pop    %ebp
  801bce:	c3                   	ret    

00801bcf <uremgap>:

void uremgap(uint32 curgap)
{
  801bcf:	55                   	push   %ebp
  801bd0:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801bd2:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd5:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801bdc:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801be1:	74 1d                	je     801c00 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801be3:	8b 45 08             	mov    0x8(%ebp),%eax
  801be6:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801bed:	8b 55 08             	mov    0x8(%ebp),%edx
  801bf0:	8b 14 95 80 41 90 00 	mov    0x904180(,%edx,4),%edx
  801bf7:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
  801bfe:	eb 0f                	jmp    801c0f <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801c00:	8b 45 08             	mov    0x8(%ebp),%eax
  801c03:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801c0a:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801c0f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c12:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801c19:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c1e:	74 1d                	je     801c3d <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801c20:	8b 45 08             	mov    0x8(%ebp),%eax
  801c23:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801c2a:	8b 55 08             	mov    0x8(%ebp),%edx
  801c2d:	8b 14 95 60 41 88 00 	mov    0x884160(,%edx,4),%edx
  801c34:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
  801c3b:	eb 0f                	jmp    801c4c <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801c3d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c40:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801c47:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801c4c:	8b 45 08             	mov    0x8(%ebp),%eax
  801c4f:	c7 04 85 60 41 88 00 	movl   $0xa0000000,0x884160(,%eax,4)
  801c56:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801c5a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c5d:	c7 04 85 80 41 90 00 	movl   $0xa0000000,0x904180(,%eax,4)
  801c64:	00 00 00 a0 
}
  801c68:	90                   	nop
  801c69:	5d                   	pop    %ebp
  801c6a:	c3                   	ret    

00801c6b <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801c6b:	55                   	push   %ebp
  801c6c:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801c6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c71:	8b 55 08             	mov    0x8(%ebp),%edx
  801c74:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)

    if (idxafter == UMAXXING)
  801c7b:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801c82:	75 1a                	jne    801c9e <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801c84:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801c8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c8d:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        UFirstGap = curgap;
  801c94:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c97:	a3 08 40 80 00       	mov    %eax,0x804008
  801c9c:	eb 21                	jmp    801cbf <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801c9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801ca1:	8b 14 85 60 41 88 00 	mov    0x884160(,%eax,4),%edx
  801ca8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cab:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
        unext[idxafter] = curgap;
  801cb2:	8b 45 08             	mov    0x8(%ebp),%eax
  801cb5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cb8:	89 14 85 60 41 88 00 	mov    %edx,0x884160(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801cbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cc2:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801cc9:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cce:	74 16                	je     801ce6 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801cd0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cd3:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801cda:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cdd:	89 14 85 80 41 90 00 	mov    %edx,0x904180(,%eax,4)
    else
        ULastGap = curgap;
}
  801ce4:	eb 08                	jmp    801cee <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801ce6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ce9:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801cee:	90                   	nop
  801cef:	5d                   	pop    %ebp
  801cf0:	c3                   	ret    

00801cf1 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801cf1:	55                   	push   %ebp
  801cf2:	89 e5                	mov    %esp,%ebp
  801cf4:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801cf7:	83 ec 0c             	sub    $0xc,%esp
  801cfa:	68 00 10 00 00       	push   $0x1000
  801cff:	e8 6a 00 00 00       	call   801d6e <malloc>
  801d04:	83 c4 10             	add    $0x10,%esp
  801d07:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801d0a:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d0e:	75 07                	jne    801d17 <create_buddy_space+0x26>
  801d10:	b8 00 00 00 00       	mov    $0x0,%eax
  801d15:	eb 22                	jmp    801d39 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801d17:	83 ec 0c             	sub    $0xc,%esp
  801d1a:	ff 75 f4             	pushl  -0xc(%ebp)
  801d1d:	e8 7e fe ff ff       	call   801ba0 <ugetindex>
  801d22:	83 c4 10             	add    $0x10,%esp
  801d25:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801d28:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d2b:	c7 04 85 a0 41 98 00 	movl   $0x1,0x9841a0(,%eax,4)
  801d32:	01 00 00 00 
	return va;
  801d36:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d39:	c9                   	leave  
  801d3a:	c3                   	ret    

00801d3b <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801d3b:	55                   	push   %ebp
  801d3c:	89 e5                	mov    %esp,%ebp
  801d3e:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801d41:	ff 75 08             	pushl  0x8(%ebp)
  801d44:	e8 57 fe ff ff       	call   801ba0 <ugetindex>
  801d49:	83 c4 04             	add    $0x4,%esp
  801d4c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801d4f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d52:	c7 04 85 a0 41 98 00 	movl   $0x0,0x9841a0(,%eax,4)
  801d59:	00 00 00 00 
	free(va);
  801d5d:	83 ec 0c             	sub    $0xc,%esp
  801d60:	ff 75 08             	pushl  0x8(%ebp)
  801d63:	e8 4c 02 00 00       	call   801fb4 <free>
  801d68:	83 c4 10             	add    $0x10,%esp
}
  801d6b:	90                   	nop
  801d6c:	c9                   	leave  
  801d6d:	c3                   	ret    

00801d6e <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801d6e:	55                   	push   %ebp
  801d6f:	89 e5                	mov    %esp,%ebp
  801d71:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d74:	e8 e8 fd ff ff       	call   801b61 <uheap_init>
	if (size == 0) return NULL ;
  801d79:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d7d:	75 0a                	jne    801d89 <malloc+0x1b>
  801d7f:	b8 00 00 00 00       	mov    $0x0,%eax
  801d84:	e9 29 02 00 00       	jmp    801fb2 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801d89:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801d90:	77 13                	ja     801da5 <malloc+0x37>
  801d92:	83 ec 0c             	sub    $0xc,%esp
  801d95:	ff 75 08             	pushl  0x8(%ebp)
  801d98:	e8 ca 0b 00 00       	call   802967 <alloc_block>
  801d9d:	83 c4 10             	add    $0x10,%esp
  801da0:	e9 0d 02 00 00       	jmp    801fb2 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801da5:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801dac:	76 0a                	jbe    801db8 <malloc+0x4a>
  801dae:	b8 00 00 00 00       	mov    $0x0,%eax
  801db3:	e9 fa 01 00 00       	jmp    801fb2 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801db8:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801dbf:	8b 55 08             	mov    0x8(%ebp),%edx
  801dc2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801dc5:	01 d0                	add    %edx,%eax
  801dc7:	48                   	dec    %eax
  801dc8:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801dcb:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dce:	ba 00 00 00 00       	mov    $0x0,%edx
  801dd3:	f7 75 ec             	divl   -0x14(%ebp)
  801dd6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dd9:	29 d0                	sub    %edx,%eax
  801ddb:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801dde:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801de5:	a1 08 40 80 00       	mov    0x804008,%eax
  801dea:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ded:	eb 4b                	jmp    801e3a <malloc+0xcc>
	{
		if(usz[cur] == size){
  801def:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801df2:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801df9:	3b 45 08             	cmp    0x8(%ebp),%eax
  801dfc:	75 08                	jne    801e06 <malloc+0x98>
			mx = cur;
  801dfe:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e01:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801e04:	eb 3d                	jmp    801e43 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801e06:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e0d:	74 18                	je     801e27 <malloc+0xb9>
  801e0f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e12:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  801e19:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e1c:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801e23:	39 c2                	cmp    %eax,%edx
  801e25:	73 06                	jae    801e2d <malloc+0xbf>
  801e27:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e2a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e2d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e30:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  801e37:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e3a:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801e41:	75 ac                	jne    801def <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801e43:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e4a:	0f 84 a3 00 00 00    	je     801ef3 <malloc+0x185>
  801e50:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e53:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801e5a:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e5d:	0f 86 90 00 00 00    	jbe    801ef3 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801e63:	83 ec 0c             	sub    $0xc,%esp
  801e66:	ff 75 f0             	pushl  -0x10(%ebp)
  801e69:	e8 51 fd ff ff       	call   801bbf <ugetaddr>
  801e6e:	83 c4 10             	add    $0x10,%esp
  801e71:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801e74:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e77:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801e7e:	2b 45 08             	sub    0x8(%ebp),%eax
  801e81:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801e84:	8b 45 08             	mov    0x8(%ebp),%eax
  801e87:	c1 e8 0c             	shr    $0xc,%eax
  801e8a:	89 c2                	mov    %eax,%edx
  801e8c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e8f:	01 d0                	add    %edx,%eax
  801e91:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801e94:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e97:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  801e9e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801ea1:	83 ec 0c             	sub    $0xc,%esp
  801ea4:	ff 75 f0             	pushl  -0x10(%ebp)
  801ea7:	e8 23 fd ff ff       	call   801bcf <uremgap>
  801eac:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801eaf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eb2:	8b 55 08             	mov    0x8(%ebp),%edx
  801eb5:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		usz[newadd] = newsz;
  801ebc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ebf:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ec2:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uaddgap(prv, newadd);
  801ec9:	83 ec 08             	sub    $0x8,%esp
  801ecc:	ff 75 dc             	pushl  -0x24(%ebp)
  801ecf:	ff 75 d8             	pushl  -0x28(%ebp)
  801ed2:	e8 94 fd ff ff       	call   801c6b <uaddgap>
  801ed7:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801eda:	83 ec 08             	sub    $0x8,%esp
  801edd:	ff 75 08             	pushl  0x8(%ebp)
  801ee0:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ee3:	e8 a9 09 00 00       	call   802891 <sys_allocate_user_mem>
  801ee8:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801eeb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801eee:	e9 bf 00 00 00       	jmp    801fb2 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801ef3:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801efa:	74 51                	je     801f4d <malloc+0x1df>
  801efc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eff:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  801f06:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f09:	75 42                	jne    801f4d <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801f0b:	83 ec 0c             	sub    $0xc,%esp
  801f0e:	ff 75 f0             	pushl  -0x10(%ebp)
  801f11:	e8 a9 fc ff ff       	call   801bbf <ugetaddr>
  801f16:	83 c4 10             	add    $0x10,%esp
  801f19:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801f1c:	83 ec 0c             	sub    $0xc,%esp
  801f1f:	ff 75 f0             	pushl  -0x10(%ebp)
  801f22:	e8 a8 fc ff ff       	call   801bcf <uremgap>
  801f27:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f2a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f2d:	8b 55 08             	mov    0x8(%ebp),%edx
  801f30:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801f37:	83 ec 08             	sub    $0x8,%esp
  801f3a:	ff 75 08             	pushl  0x8(%ebp)
  801f3d:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f40:	e8 4c 09 00 00       	call   802891 <sys_allocate_user_mem>
  801f45:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f48:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f4b:	eb 65                	jmp    801fb2 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801f4d:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801f52:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f57:	29 c2                	sub    %eax,%edx
  801f59:	89 d0                	mov    %edx,%eax
  801f5b:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f5e:	73 07                	jae    801f67 <malloc+0x1f9>
  801f60:	b8 00 00 00 00       	mov    $0x0,%eax
  801f65:	eb 4b                	jmp    801fb2 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801f67:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801f6c:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801f6f:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801f72:	83 ec 0c             	sub    $0xc,%esp
  801f75:	50                   	push   %eax
  801f76:	e8 25 fc ff ff       	call   801ba0 <ugetindex>
  801f7b:	83 c4 10             	add    $0x10,%esp
  801f7e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801f81:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f84:	8b 55 08             	mov    0x8(%ebp),%edx
  801f87:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
		uheapPageAllocBreak += size;
  801f8e:	8b 15 4c 40 80 00    	mov    0x80404c,%edx
  801f94:	8b 45 08             	mov    0x8(%ebp),%eax
  801f97:	01 d0                	add    %edx,%eax
  801f99:	a3 4c 40 80 00       	mov    %eax,0x80404c
		sys_allocate_user_mem(ret, size);
  801f9e:	83 ec 08             	sub    $0x8,%esp
  801fa1:	ff 75 08             	pushl  0x8(%ebp)
  801fa4:	ff 75 d0             	pushl  -0x30(%ebp)
  801fa7:	e8 e5 08 00 00       	call   802891 <sys_allocate_user_mem>
  801fac:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801faf:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801fb2:	c9                   	leave  
  801fb3:	c3                   	ret    

00801fb4 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801fb4:	55                   	push   %ebp
  801fb5:	89 e5                	mov    %esp,%ebp
  801fb7:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801fba:	8b 45 08             	mov    0x8(%ebp),%eax
  801fbd:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801fc0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fc3:	85 c0                	test   %eax,%eax
  801fc5:	0f 89 fd 01 00 00    	jns    8021c8 <free+0x214>
  801fcb:	a1 4c 40 80 00       	mov    0x80404c,%eax
  801fd0:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801fd3:	0f 83 ef 01 00 00    	jae    8021c8 <free+0x214>
  801fd9:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801fdd:	0f 84 e5 01 00 00    	je     8021c8 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801fe3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fe6:	50                   	push   %eax
  801fe7:	e8 b4 fb ff ff       	call   801ba0 <ugetindex>
  801fec:	83 c4 04             	add    $0x4,%esp
  801fef:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801ff2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ff5:	8b 04 85 a0 41 98 00 	mov    0x9841a0(,%eax,4),%eax
  801ffc:	85 c0                	test   %eax,%eax
  801ffe:	74 13                	je     802013 <free+0x5f>
		free_block(virtual_address);
  802000:	83 ec 0c             	sub    $0xc,%esp
  802003:	ff 75 08             	pushl  0x8(%ebp)
  802006:	e8 12 0e 00 00       	call   802e1d <free_block>
  80200b:	83 c4 10             	add    $0x10,%esp
		return;
  80200e:	e9 b9 01 00 00       	jmp    8021cc <free+0x218>
	}
	uint32 size = usz[index];
  802013:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802016:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80201d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802020:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802023:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802026:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80202d:	a1 08 40 80 00       	mov    0x804008,%eax
  802032:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802035:	eb 1b                	jmp    802052 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802037:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80203a:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80203d:	73 1e                	jae    80205d <free+0xa9>
  80203f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802042:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802045:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802048:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  80204f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802052:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802059:	75 dc                	jne    802037 <free+0x83>
  80205b:	eb 01                	jmp    80205e <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80205d:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80205e:	83 ec 08             	sub    $0x8,%esp
  802061:	ff 75 e0             	pushl  -0x20(%ebp)
  802064:	ff 75 f0             	pushl  -0x10(%ebp)
  802067:	e8 ff fb ff ff       	call   801c6b <uaddgap>
  80206c:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80206f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802072:	8b 04 85 60 41 88 00 	mov    0x884160(,%eax,4),%eax
  802079:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80207c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80207f:	8b 04 85 80 41 90 00 	mov    0x904180(,%eax,4),%eax
  802086:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802089:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  802090:	74 55                	je     8020e7 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802092:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802095:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80209c:	c1 e8 0c             	shr    $0xc,%eax
  80209f:	89 c2                	mov    %eax,%edx
  8020a1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020a4:	01 d0                	add    %edx,%eax
  8020a6:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8020a9:	75 3c                	jne    8020e7 <free+0x133>
			usz[cur] += usz[nxt];
  8020ab:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020ae:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  8020b5:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020b8:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8020bf:	01 c2                	add    %eax,%edx
  8020c1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020c4:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[nxt] = 0;
  8020cb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020ce:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8020d5:	00 00 00 00 
			uremgap(nxt);
  8020d9:	83 ec 0c             	sub    $0xc,%esp
  8020dc:	ff 75 dc             	pushl  -0x24(%ebp)
  8020df:	e8 eb fa ff ff       	call   801bcf <uremgap>
  8020e4:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8020e7:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8020ee:	74 5b                	je     80214b <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8020f0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020f3:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  8020fa:	c1 e8 0c             	shr    $0xc,%eax
  8020fd:	89 c2                	mov    %eax,%edx
  8020ff:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802102:	01 d0                	add    %edx,%eax
  802104:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802107:	75 42                	jne    80214b <free+0x197>
			usz[prv] += usz[cur];
  802109:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80210c:	8b 14 85 40 41 80 00 	mov    0x804140(,%eax,4),%edx
  802113:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802116:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  80211d:	01 c2                	add    %eax,%edx
  80211f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802122:	89 14 85 40 41 80 00 	mov    %edx,0x804140(,%eax,4)
			usz[cur] = 0;
  802129:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80212c:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  802133:	00 00 00 00 
			uremgap(cur);
  802137:	83 ec 0c             	sub    $0xc,%esp
  80213a:	ff 75 e0             	pushl  -0x20(%ebp)
  80213d:	e8 8d fa ff ff       	call   801bcf <uremgap>
  802142:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802145:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802148:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80214b:	83 ec 08             	sub    $0x8,%esp
  80214e:	ff 75 e4             	pushl  -0x1c(%ebp)
  802151:	ff 75 ec             	pushl  -0x14(%ebp)
  802154:	e8 1c 07 00 00       	call   802875 <sys_free_user_mem>
  802159:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80215c:	eb 5c                	jmp    8021ba <free+0x206>
		uint32 tmp = ULastGap;
  80215e:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802163:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802166:	83 ec 0c             	sub    $0xc,%esp
  802169:	ff 75 d4             	pushl  -0x2c(%ebp)
  80216c:	e8 4e fa ff ff       	call   801bbf <ugetaddr>
  802171:	83 c4 10             	add    $0x10,%esp
  802174:	89 c2                	mov    %eax,%edx
  802176:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802179:	8b 04 85 40 41 80 00 	mov    0x804140(,%eax,4),%eax
  802180:	01 c2                	add    %eax,%edx
  802182:	a1 4c 40 80 00       	mov    0x80404c,%eax
  802187:	39 c2                	cmp    %eax,%edx
  802189:	75 40                	jne    8021cb <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  80218b:	83 ec 0c             	sub    $0xc,%esp
  80218e:	ff 75 d4             	pushl  -0x2c(%ebp)
  802191:	e8 29 fa ff ff       	call   801bbf <ugetaddr>
  802196:	83 c4 10             	add    $0x10,%esp
  802199:	a3 4c 40 80 00       	mov    %eax,0x80404c
		uremgap(tmp);
  80219e:	83 ec 0c             	sub    $0xc,%esp
  8021a1:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021a4:	e8 26 fa ff ff       	call   801bcf <uremgap>
  8021a9:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8021ac:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021af:	c7 04 85 40 41 80 00 	movl   $0x0,0x804140(,%eax,4)
  8021b6:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8021ba:	a1 0c 40 80 00       	mov    0x80400c,%eax
  8021bf:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8021c4:	75 98                	jne    80215e <free+0x1aa>
  8021c6:	eb 04                	jmp    8021cc <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8021c8:	90                   	nop
  8021c9:	eb 01                	jmp    8021cc <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8021cb:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8021cc:	c9                   	leave  
  8021cd:	c3                   	ret    

008021ce <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8021ce:	55                   	push   %ebp
  8021cf:	89 e5                	mov    %esp,%ebp
  8021d1:	83 ec 38             	sub    $0x38,%esp
  8021d4:	8b 45 10             	mov    0x10(%ebp),%eax
  8021d7:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8021da:	e8 82 f9 ff ff       	call   801b61 <uheap_init>
	if (size == 0) return NULL ;
  8021df:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8021e3:	75 0a                	jne    8021ef <smalloc+0x21>
  8021e5:	b8 00 00 00 00       	mov    $0x0,%eax
  8021ea:	e9 87 00 00 00       	jmp    802276 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8021ef:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8021f6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021f9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021fc:	01 d0                	add    %edx,%eax
  8021fe:	48                   	dec    %eax
  8021ff:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802202:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802205:	ba 00 00 00 00       	mov    $0x0,%edx
  80220a:	f7 75 f4             	divl   -0xc(%ebp)
  80220d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802210:	29 d0                	sub    %edx,%eax
  802212:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802215:	83 ec 0c             	sub    $0xc,%esp
  802218:	ff 75 ec             	pushl  -0x14(%ebp)
  80221b:	e8 4e fb ff ff       	call   801d6e <malloc>
  802220:	83 c4 10             	add    $0x10,%esp
  802223:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802226:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80222a:	75 07                	jne    802233 <smalloc+0x65>
  80222c:	b8 00 00 00 00       	mov    $0x0,%eax
  802231:	eb 43                	jmp    802276 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802233:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802237:	ff 75 e8             	pushl  -0x18(%ebp)
  80223a:	50                   	push   %eax
  80223b:	ff 75 0c             	pushl  0xc(%ebp)
  80223e:	ff 75 08             	pushl  0x8(%ebp)
  802241:	e8 eb 02 00 00       	call   802531 <sys_create_shared_object>
  802246:	83 c4 10             	add    $0x10,%esp
  802249:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  80224c:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  802250:	74 0c                	je     80225e <smalloc+0x90>
  802252:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  802256:	74 06                	je     80225e <smalloc+0x90>
  802258:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  80225c:	75 15                	jne    802273 <smalloc+0xa5>
		free(va);
  80225e:	83 ec 0c             	sub    $0xc,%esp
  802261:	ff 75 e8             	pushl  -0x18(%ebp)
  802264:	e8 4b fd ff ff       	call   801fb4 <free>
  802269:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80226c:	b8 00 00 00 00       	mov    $0x0,%eax
  802271:	eb 03                	jmp    802276 <smalloc+0xa8>
	}
	return va;
  802273:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802276:	c9                   	leave  
  802277:	c3                   	ret    

00802278 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802278:	55                   	push   %ebp
  802279:	89 e5                	mov    %esp,%ebp
  80227b:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80227e:	e8 de f8 ff ff       	call   801b61 <uheap_init>
	//==============================================================
	int size = 0;
  802283:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  80228a:	8b 45 08             	mov    0x8(%ebp),%eax
  80228d:	83 ec 04             	sub    $0x4,%esp
  802290:	8d 55 e0             	lea    -0x20(%ebp),%edx
  802293:	52                   	push   %edx
  802294:	ff 75 0c             	pushl  0xc(%ebp)
  802297:	50                   	push   %eax
  802298:	e8 be 02 00 00       	call   80255b <sys_get_share_info>
  80229d:	83 c4 10             	add    $0x10,%esp
  8022a0:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8022a3:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8022a7:	75 07                	jne    8022b0 <sget+0x38>
  8022a9:	b8 00 00 00 00       	mov    $0x0,%eax
  8022ae:	eb 6b                	jmp    80231b <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  8022b0:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8022b7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022ba:	89 c2                	mov    %eax,%edx
  8022bc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022bf:	01 d0                	add    %edx,%eax
  8022c1:	48                   	dec    %eax
  8022c2:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8022c5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022c8:	ba 00 00 00 00       	mov    $0x0,%edx
  8022cd:	f7 75 f0             	divl   -0x10(%ebp)
  8022d0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022d3:	29 d0                	sub    %edx,%eax
  8022d5:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8022d8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022db:	83 ec 0c             	sub    $0xc,%esp
  8022de:	50                   	push   %eax
  8022df:	e8 8a fa ff ff       	call   801d6e <malloc>
  8022e4:	83 c4 10             	add    $0x10,%esp
  8022e7:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8022ea:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8022ee:	75 07                	jne    8022f7 <sget+0x7f>
  8022f0:	b8 00 00 00 00       	mov    $0x0,%eax
  8022f5:	eb 24                	jmp    80231b <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8022f7:	83 ec 08             	sub    $0x8,%esp
  8022fa:	ff 75 e8             	pushl  -0x18(%ebp)
  8022fd:	ff 75 f4             	pushl  -0xc(%ebp)
  802300:	e8 74 02 00 00       	call   802579 <sys_get_shared_object>
  802305:	83 c4 10             	add    $0x10,%esp
  802308:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  80230b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80230f:	75 05                	jne    802316 <sget+0x9e>
  802311:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802314:	eb 05                	jmp    80231b <sget+0xa3>
	else return NULL;
  802316:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80231b:	c9                   	leave  
  80231c:	c3                   	ret    

0080231d <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80231d:	55                   	push   %ebp
  80231e:	89 e5                	mov    %esp,%ebp
  802320:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802323:	83 ec 04             	sub    $0x4,%esp
  802326:	68 e8 3e 80 00       	push   $0x803ee8
  80232b:	68 0f 01 00 00       	push   $0x10f
  802330:	68 0c 3f 80 00       	push   $0x803f0c
  802335:	e8 74 e6 ff ff       	call   8009ae <_panic>

0080233a <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80233a:	55                   	push   %ebp
  80233b:	89 e5                	mov    %esp,%ebp
  80233d:	57                   	push   %edi
  80233e:	56                   	push   %esi
  80233f:	53                   	push   %ebx
  802340:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802343:	8b 45 08             	mov    0x8(%ebp),%eax
  802346:	8b 55 0c             	mov    0xc(%ebp),%edx
  802349:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80234c:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80234f:	8b 7d 18             	mov    0x18(%ebp),%edi
  802352:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802355:	cd 30                	int    $0x30
  802357:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80235a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80235d:	83 c4 10             	add    $0x10,%esp
  802360:	5b                   	pop    %ebx
  802361:	5e                   	pop    %esi
  802362:	5f                   	pop    %edi
  802363:	5d                   	pop    %ebp
  802364:	c3                   	ret    

00802365 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802365:	55                   	push   %ebp
  802366:	89 e5                	mov    %esp,%ebp
  802368:	83 ec 04             	sub    $0x4,%esp
  80236b:	8b 45 10             	mov    0x10(%ebp),%eax
  80236e:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802371:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802374:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802378:	8b 45 08             	mov    0x8(%ebp),%eax
  80237b:	6a 00                	push   $0x0
  80237d:	51                   	push   %ecx
  80237e:	52                   	push   %edx
  80237f:	ff 75 0c             	pushl  0xc(%ebp)
  802382:	50                   	push   %eax
  802383:	6a 00                	push   $0x0
  802385:	e8 b0 ff ff ff       	call   80233a <syscall>
  80238a:	83 c4 18             	add    $0x18,%esp
}
  80238d:	90                   	nop
  80238e:	c9                   	leave  
  80238f:	c3                   	ret    

00802390 <sys_cgetc>:

int
sys_cgetc(void)
{
  802390:	55                   	push   %ebp
  802391:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802393:	6a 00                	push   $0x0
  802395:	6a 00                	push   $0x0
  802397:	6a 00                	push   $0x0
  802399:	6a 00                	push   $0x0
  80239b:	6a 00                	push   $0x0
  80239d:	6a 02                	push   $0x2
  80239f:	e8 96 ff ff ff       	call   80233a <syscall>
  8023a4:	83 c4 18             	add    $0x18,%esp
}
  8023a7:	c9                   	leave  
  8023a8:	c3                   	ret    

008023a9 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8023a9:	55                   	push   %ebp
  8023aa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8023ac:	6a 00                	push   $0x0
  8023ae:	6a 00                	push   $0x0
  8023b0:	6a 00                	push   $0x0
  8023b2:	6a 00                	push   $0x0
  8023b4:	6a 00                	push   $0x0
  8023b6:	6a 03                	push   $0x3
  8023b8:	e8 7d ff ff ff       	call   80233a <syscall>
  8023bd:	83 c4 18             	add    $0x18,%esp
}
  8023c0:	90                   	nop
  8023c1:	c9                   	leave  
  8023c2:	c3                   	ret    

008023c3 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8023c3:	55                   	push   %ebp
  8023c4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8023c6:	6a 00                	push   $0x0
  8023c8:	6a 00                	push   $0x0
  8023ca:	6a 00                	push   $0x0
  8023cc:	6a 00                	push   $0x0
  8023ce:	6a 00                	push   $0x0
  8023d0:	6a 04                	push   $0x4
  8023d2:	e8 63 ff ff ff       	call   80233a <syscall>
  8023d7:	83 c4 18             	add    $0x18,%esp
}
  8023da:	90                   	nop
  8023db:	c9                   	leave  
  8023dc:	c3                   	ret    

008023dd <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8023dd:	55                   	push   %ebp
  8023de:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8023e0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8023e6:	6a 00                	push   $0x0
  8023e8:	6a 00                	push   $0x0
  8023ea:	6a 00                	push   $0x0
  8023ec:	52                   	push   %edx
  8023ed:	50                   	push   %eax
  8023ee:	6a 08                	push   $0x8
  8023f0:	e8 45 ff ff ff       	call   80233a <syscall>
  8023f5:	83 c4 18             	add    $0x18,%esp
}
  8023f8:	c9                   	leave  
  8023f9:	c3                   	ret    

008023fa <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8023fa:	55                   	push   %ebp
  8023fb:	89 e5                	mov    %esp,%ebp
  8023fd:	56                   	push   %esi
  8023fe:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8023ff:	8b 75 18             	mov    0x18(%ebp),%esi
  802402:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802405:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802408:	8b 55 0c             	mov    0xc(%ebp),%edx
  80240b:	8b 45 08             	mov    0x8(%ebp),%eax
  80240e:	56                   	push   %esi
  80240f:	53                   	push   %ebx
  802410:	51                   	push   %ecx
  802411:	52                   	push   %edx
  802412:	50                   	push   %eax
  802413:	6a 09                	push   $0x9
  802415:	e8 20 ff ff ff       	call   80233a <syscall>
  80241a:	83 c4 18             	add    $0x18,%esp
}
  80241d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802420:	5b                   	pop    %ebx
  802421:	5e                   	pop    %esi
  802422:	5d                   	pop    %ebp
  802423:	c3                   	ret    

00802424 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802424:	55                   	push   %ebp
  802425:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802427:	6a 00                	push   $0x0
  802429:	6a 00                	push   $0x0
  80242b:	6a 00                	push   $0x0
  80242d:	6a 00                	push   $0x0
  80242f:	ff 75 08             	pushl  0x8(%ebp)
  802432:	6a 0a                	push   $0xa
  802434:	e8 01 ff ff ff       	call   80233a <syscall>
  802439:	83 c4 18             	add    $0x18,%esp
}
  80243c:	c9                   	leave  
  80243d:	c3                   	ret    

0080243e <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80243e:	55                   	push   %ebp
  80243f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802441:	6a 00                	push   $0x0
  802443:	6a 00                	push   $0x0
  802445:	6a 00                	push   $0x0
  802447:	ff 75 0c             	pushl  0xc(%ebp)
  80244a:	ff 75 08             	pushl  0x8(%ebp)
  80244d:	6a 0b                	push   $0xb
  80244f:	e8 e6 fe ff ff       	call   80233a <syscall>
  802454:	83 c4 18             	add    $0x18,%esp
}
  802457:	c9                   	leave  
  802458:	c3                   	ret    

00802459 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802459:	55                   	push   %ebp
  80245a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80245c:	6a 00                	push   $0x0
  80245e:	6a 00                	push   $0x0
  802460:	6a 00                	push   $0x0
  802462:	6a 00                	push   $0x0
  802464:	6a 00                	push   $0x0
  802466:	6a 0c                	push   $0xc
  802468:	e8 cd fe ff ff       	call   80233a <syscall>
  80246d:	83 c4 18             	add    $0x18,%esp
}
  802470:	c9                   	leave  
  802471:	c3                   	ret    

00802472 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802472:	55                   	push   %ebp
  802473:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802475:	6a 00                	push   $0x0
  802477:	6a 00                	push   $0x0
  802479:	6a 00                	push   $0x0
  80247b:	6a 00                	push   $0x0
  80247d:	6a 00                	push   $0x0
  80247f:	6a 0d                	push   $0xd
  802481:	e8 b4 fe ff ff       	call   80233a <syscall>
  802486:	83 c4 18             	add    $0x18,%esp
}
  802489:	c9                   	leave  
  80248a:	c3                   	ret    

0080248b <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80248b:	55                   	push   %ebp
  80248c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80248e:	6a 00                	push   $0x0
  802490:	6a 00                	push   $0x0
  802492:	6a 00                	push   $0x0
  802494:	6a 00                	push   $0x0
  802496:	6a 00                	push   $0x0
  802498:	6a 0e                	push   $0xe
  80249a:	e8 9b fe ff ff       	call   80233a <syscall>
  80249f:	83 c4 18             	add    $0x18,%esp
}
  8024a2:	c9                   	leave  
  8024a3:	c3                   	ret    

008024a4 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8024a4:	55                   	push   %ebp
  8024a5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8024a7:	6a 00                	push   $0x0
  8024a9:	6a 00                	push   $0x0
  8024ab:	6a 00                	push   $0x0
  8024ad:	6a 00                	push   $0x0
  8024af:	6a 00                	push   $0x0
  8024b1:	6a 0f                	push   $0xf
  8024b3:	e8 82 fe ff ff       	call   80233a <syscall>
  8024b8:	83 c4 18             	add    $0x18,%esp
}
  8024bb:	c9                   	leave  
  8024bc:	c3                   	ret    

008024bd <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8024bd:	55                   	push   %ebp
  8024be:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8024c0:	6a 00                	push   $0x0
  8024c2:	6a 00                	push   $0x0
  8024c4:	6a 00                	push   $0x0
  8024c6:	6a 00                	push   $0x0
  8024c8:	ff 75 08             	pushl  0x8(%ebp)
  8024cb:	6a 10                	push   $0x10
  8024cd:	e8 68 fe ff ff       	call   80233a <syscall>
  8024d2:	83 c4 18             	add    $0x18,%esp
}
  8024d5:	c9                   	leave  
  8024d6:	c3                   	ret    

008024d7 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8024d7:	55                   	push   %ebp
  8024d8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8024da:	6a 00                	push   $0x0
  8024dc:	6a 00                	push   $0x0
  8024de:	6a 00                	push   $0x0
  8024e0:	6a 00                	push   $0x0
  8024e2:	6a 00                	push   $0x0
  8024e4:	6a 11                	push   $0x11
  8024e6:	e8 4f fe ff ff       	call   80233a <syscall>
  8024eb:	83 c4 18             	add    $0x18,%esp
}
  8024ee:	90                   	nop
  8024ef:	c9                   	leave  
  8024f0:	c3                   	ret    

008024f1 <sys_cputc>:

void
sys_cputc(const char c)
{
  8024f1:	55                   	push   %ebp
  8024f2:	89 e5                	mov    %esp,%ebp
  8024f4:	83 ec 04             	sub    $0x4,%esp
  8024f7:	8b 45 08             	mov    0x8(%ebp),%eax
  8024fa:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8024fd:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802501:	6a 00                	push   $0x0
  802503:	6a 00                	push   $0x0
  802505:	6a 00                	push   $0x0
  802507:	6a 00                	push   $0x0
  802509:	50                   	push   %eax
  80250a:	6a 01                	push   $0x1
  80250c:	e8 29 fe ff ff       	call   80233a <syscall>
  802511:	83 c4 18             	add    $0x18,%esp
}
  802514:	90                   	nop
  802515:	c9                   	leave  
  802516:	c3                   	ret    

00802517 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802517:	55                   	push   %ebp
  802518:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  80251a:	6a 00                	push   $0x0
  80251c:	6a 00                	push   $0x0
  80251e:	6a 00                	push   $0x0
  802520:	6a 00                	push   $0x0
  802522:	6a 00                	push   $0x0
  802524:	6a 14                	push   $0x14
  802526:	e8 0f fe ff ff       	call   80233a <syscall>
  80252b:	83 c4 18             	add    $0x18,%esp
}
  80252e:	90                   	nop
  80252f:	c9                   	leave  
  802530:	c3                   	ret    

00802531 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802531:	55                   	push   %ebp
  802532:	89 e5                	mov    %esp,%ebp
  802534:	83 ec 04             	sub    $0x4,%esp
  802537:	8b 45 10             	mov    0x10(%ebp),%eax
  80253a:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80253d:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802540:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802544:	8b 45 08             	mov    0x8(%ebp),%eax
  802547:	6a 00                	push   $0x0
  802549:	51                   	push   %ecx
  80254a:	52                   	push   %edx
  80254b:	ff 75 0c             	pushl  0xc(%ebp)
  80254e:	50                   	push   %eax
  80254f:	6a 15                	push   $0x15
  802551:	e8 e4 fd ff ff       	call   80233a <syscall>
  802556:	83 c4 18             	add    $0x18,%esp
}
  802559:	c9                   	leave  
  80255a:	c3                   	ret    

0080255b <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80255b:	55                   	push   %ebp
  80255c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80255e:	8b 55 10             	mov    0x10(%ebp),%edx
  802561:	8b 45 0c             	mov    0xc(%ebp),%eax
  802564:	6a 00                	push   $0x0
  802566:	6a 00                	push   $0x0
  802568:	52                   	push   %edx
  802569:	50                   	push   %eax
  80256a:	ff 75 08             	pushl  0x8(%ebp)
  80256d:	6a 16                	push   $0x16
  80256f:	e8 c6 fd ff ff       	call   80233a <syscall>
  802574:	83 c4 18             	add    $0x18,%esp
}
  802577:	c9                   	leave  
  802578:	c3                   	ret    

00802579 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802579:	55                   	push   %ebp
  80257a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80257c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80257f:	8b 45 08             	mov    0x8(%ebp),%eax
  802582:	6a 00                	push   $0x0
  802584:	6a 00                	push   $0x0
  802586:	6a 00                	push   $0x0
  802588:	52                   	push   %edx
  802589:	50                   	push   %eax
  80258a:	6a 17                	push   $0x17
  80258c:	e8 a9 fd ff ff       	call   80233a <syscall>
  802591:	83 c4 18             	add    $0x18,%esp
}
  802594:	c9                   	leave  
  802595:	c3                   	ret    

00802596 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802596:	55                   	push   %ebp
  802597:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802599:	8b 55 0c             	mov    0xc(%ebp),%edx
  80259c:	8b 45 08             	mov    0x8(%ebp),%eax
  80259f:	6a 00                	push   $0x0
  8025a1:	6a 00                	push   $0x0
  8025a3:	6a 00                	push   $0x0
  8025a5:	52                   	push   %edx
  8025a6:	50                   	push   %eax
  8025a7:	6a 18                	push   $0x18
  8025a9:	e8 8c fd ff ff       	call   80233a <syscall>
  8025ae:	83 c4 18             	add    $0x18,%esp
}
  8025b1:	c9                   	leave  
  8025b2:	c3                   	ret    

008025b3 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8025b3:	55                   	push   %ebp
  8025b4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8025b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b9:	6a 00                	push   $0x0
  8025bb:	ff 75 14             	pushl  0x14(%ebp)
  8025be:	ff 75 10             	pushl  0x10(%ebp)
  8025c1:	ff 75 0c             	pushl  0xc(%ebp)
  8025c4:	50                   	push   %eax
  8025c5:	6a 19                	push   $0x19
  8025c7:	e8 6e fd ff ff       	call   80233a <syscall>
  8025cc:	83 c4 18             	add    $0x18,%esp
}
  8025cf:	c9                   	leave  
  8025d0:	c3                   	ret    

008025d1 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8025d1:	55                   	push   %ebp
  8025d2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8025d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d7:	6a 00                	push   $0x0
  8025d9:	6a 00                	push   $0x0
  8025db:	6a 00                	push   $0x0
  8025dd:	6a 00                	push   $0x0
  8025df:	50                   	push   %eax
  8025e0:	6a 1a                	push   $0x1a
  8025e2:	e8 53 fd ff ff       	call   80233a <syscall>
  8025e7:	83 c4 18             	add    $0x18,%esp
}
  8025ea:	90                   	nop
  8025eb:	c9                   	leave  
  8025ec:	c3                   	ret    

008025ed <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8025ed:	55                   	push   %ebp
  8025ee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8025f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8025f3:	6a 00                	push   $0x0
  8025f5:	6a 00                	push   $0x0
  8025f7:	6a 00                	push   $0x0
  8025f9:	6a 00                	push   $0x0
  8025fb:	50                   	push   %eax
  8025fc:	6a 1b                	push   $0x1b
  8025fe:	e8 37 fd ff ff       	call   80233a <syscall>
  802603:	83 c4 18             	add    $0x18,%esp
}
  802606:	c9                   	leave  
  802607:	c3                   	ret    

00802608 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802608:	55                   	push   %ebp
  802609:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  80260b:	6a 00                	push   $0x0
  80260d:	6a 00                	push   $0x0
  80260f:	6a 00                	push   $0x0
  802611:	6a 00                	push   $0x0
  802613:	6a 00                	push   $0x0
  802615:	6a 05                	push   $0x5
  802617:	e8 1e fd ff ff       	call   80233a <syscall>
  80261c:	83 c4 18             	add    $0x18,%esp
}
  80261f:	c9                   	leave  
  802620:	c3                   	ret    

00802621 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802621:	55                   	push   %ebp
  802622:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802624:	6a 00                	push   $0x0
  802626:	6a 00                	push   $0x0
  802628:	6a 00                	push   $0x0
  80262a:	6a 00                	push   $0x0
  80262c:	6a 00                	push   $0x0
  80262e:	6a 06                	push   $0x6
  802630:	e8 05 fd ff ff       	call   80233a <syscall>
  802635:	83 c4 18             	add    $0x18,%esp
}
  802638:	c9                   	leave  
  802639:	c3                   	ret    

0080263a <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80263a:	55                   	push   %ebp
  80263b:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80263d:	6a 00                	push   $0x0
  80263f:	6a 00                	push   $0x0
  802641:	6a 00                	push   $0x0
  802643:	6a 00                	push   $0x0
  802645:	6a 00                	push   $0x0
  802647:	6a 07                	push   $0x7
  802649:	e8 ec fc ff ff       	call   80233a <syscall>
  80264e:	83 c4 18             	add    $0x18,%esp
}
  802651:	c9                   	leave  
  802652:	c3                   	ret    

00802653 <sys_exit_env>:


void sys_exit_env(void)
{
  802653:	55                   	push   %ebp
  802654:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802656:	6a 00                	push   $0x0
  802658:	6a 00                	push   $0x0
  80265a:	6a 00                	push   $0x0
  80265c:	6a 00                	push   $0x0
  80265e:	6a 00                	push   $0x0
  802660:	6a 1c                	push   $0x1c
  802662:	e8 d3 fc ff ff       	call   80233a <syscall>
  802667:	83 c4 18             	add    $0x18,%esp
}
  80266a:	90                   	nop
  80266b:	c9                   	leave  
  80266c:	c3                   	ret    

0080266d <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80266d:	55                   	push   %ebp
  80266e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802670:	6a 00                	push   $0x0
  802672:	6a 00                	push   $0x0
  802674:	ff 75 10             	pushl  0x10(%ebp)
  802677:	ff 75 0c             	pushl  0xc(%ebp)
  80267a:	ff 75 08             	pushl  0x8(%ebp)
  80267d:	6a 13                	push   $0x13
  80267f:	e8 b6 fc ff ff       	call   80233a <syscall>
  802684:	83 c4 18             	add    $0x18,%esp
	return ;
  802687:	90                   	nop
}
  802688:	c9                   	leave  
  802689:	c3                   	ret    

0080268a <sys_rcr2>:
uint32 sys_rcr2()
{
  80268a:	55                   	push   %ebp
  80268b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80268d:	6a 00                	push   $0x0
  80268f:	6a 00                	push   $0x0
  802691:	6a 00                	push   $0x0
  802693:	6a 00                	push   $0x0
  802695:	6a 00                	push   $0x0
  802697:	6a 1e                	push   $0x1e
  802699:	e8 9c fc ff ff       	call   80233a <syscall>
  80269e:	83 c4 18             	add    $0x18,%esp
}
  8026a1:	c9                   	leave  
  8026a2:	c3                   	ret    

008026a3 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8026a3:	55                   	push   %ebp
  8026a4:	89 e5                	mov    %esp,%ebp
  8026a6:	83 ec 04             	sub    $0x4,%esp
  8026a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ac:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8026af:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8026b3:	6a 00                	push   $0x0
  8026b5:	6a 00                	push   $0x0
  8026b7:	6a 00                	push   $0x0
  8026b9:	6a 00                	push   $0x0
  8026bb:	50                   	push   %eax
  8026bc:	6a 1f                	push   $0x1f
  8026be:	e8 77 fc ff ff       	call   80233a <syscall>
  8026c3:	83 c4 18             	add    $0x18,%esp
	return ;
  8026c6:	90                   	nop
}
  8026c7:	c9                   	leave  
  8026c8:	c3                   	ret    

008026c9 <rsttst>:
void rsttst()
{
  8026c9:	55                   	push   %ebp
  8026ca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8026cc:	6a 00                	push   $0x0
  8026ce:	6a 00                	push   $0x0
  8026d0:	6a 00                	push   $0x0
  8026d2:	6a 00                	push   $0x0
  8026d4:	6a 00                	push   $0x0
  8026d6:	6a 21                	push   $0x21
  8026d8:	e8 5d fc ff ff       	call   80233a <syscall>
  8026dd:	83 c4 18             	add    $0x18,%esp
	return ;
  8026e0:	90                   	nop
}
  8026e1:	c9                   	leave  
  8026e2:	c3                   	ret    

008026e3 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8026e3:	55                   	push   %ebp
  8026e4:	89 e5                	mov    %esp,%ebp
  8026e6:	83 ec 04             	sub    $0x4,%esp
  8026e9:	8b 45 14             	mov    0x14(%ebp),%eax
  8026ec:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8026ef:	8b 55 18             	mov    0x18(%ebp),%edx
  8026f2:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8026f6:	52                   	push   %edx
  8026f7:	50                   	push   %eax
  8026f8:	ff 75 10             	pushl  0x10(%ebp)
  8026fb:	ff 75 0c             	pushl  0xc(%ebp)
  8026fe:	ff 75 08             	pushl  0x8(%ebp)
  802701:	6a 20                	push   $0x20
  802703:	e8 32 fc ff ff       	call   80233a <syscall>
  802708:	83 c4 18             	add    $0x18,%esp
	return ;
  80270b:	90                   	nop
}
  80270c:	c9                   	leave  
  80270d:	c3                   	ret    

0080270e <chktst>:
void chktst(uint32 n)
{
  80270e:	55                   	push   %ebp
  80270f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802711:	6a 00                	push   $0x0
  802713:	6a 00                	push   $0x0
  802715:	6a 00                	push   $0x0
  802717:	6a 00                	push   $0x0
  802719:	ff 75 08             	pushl  0x8(%ebp)
  80271c:	6a 22                	push   $0x22
  80271e:	e8 17 fc ff ff       	call   80233a <syscall>
  802723:	83 c4 18             	add    $0x18,%esp
	return ;
  802726:	90                   	nop
}
  802727:	c9                   	leave  
  802728:	c3                   	ret    

00802729 <inctst>:

void inctst()
{
  802729:	55                   	push   %ebp
  80272a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80272c:	6a 00                	push   $0x0
  80272e:	6a 00                	push   $0x0
  802730:	6a 00                	push   $0x0
  802732:	6a 00                	push   $0x0
  802734:	6a 00                	push   $0x0
  802736:	6a 23                	push   $0x23
  802738:	e8 fd fb ff ff       	call   80233a <syscall>
  80273d:	83 c4 18             	add    $0x18,%esp
	return ;
  802740:	90                   	nop
}
  802741:	c9                   	leave  
  802742:	c3                   	ret    

00802743 <gettst>:
uint32 gettst()
{
  802743:	55                   	push   %ebp
  802744:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802746:	6a 00                	push   $0x0
  802748:	6a 00                	push   $0x0
  80274a:	6a 00                	push   $0x0
  80274c:	6a 00                	push   $0x0
  80274e:	6a 00                	push   $0x0
  802750:	6a 24                	push   $0x24
  802752:	e8 e3 fb ff ff       	call   80233a <syscall>
  802757:	83 c4 18             	add    $0x18,%esp
}
  80275a:	c9                   	leave  
  80275b:	c3                   	ret    

0080275c <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80275c:	55                   	push   %ebp
  80275d:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80275f:	6a 00                	push   $0x0
  802761:	6a 00                	push   $0x0
  802763:	6a 00                	push   $0x0
  802765:	6a 00                	push   $0x0
  802767:	6a 00                	push   $0x0
  802769:	6a 25                	push   $0x25
  80276b:	e8 ca fb ff ff       	call   80233a <syscall>
  802770:	83 c4 18             	add    $0x18,%esp
  802773:	a3 48 40 80 00       	mov    %eax,0x804048
	return uheapPlaceStrategy ;
  802778:	a1 48 40 80 00       	mov    0x804048,%eax
}
  80277d:	c9                   	leave  
  80277e:	c3                   	ret    

0080277f <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80277f:	55                   	push   %ebp
  802780:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802782:	8b 45 08             	mov    0x8(%ebp),%eax
  802785:	a3 48 40 80 00       	mov    %eax,0x804048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80278a:	6a 00                	push   $0x0
  80278c:	6a 00                	push   $0x0
  80278e:	6a 00                	push   $0x0
  802790:	6a 00                	push   $0x0
  802792:	ff 75 08             	pushl  0x8(%ebp)
  802795:	6a 26                	push   $0x26
  802797:	e8 9e fb ff ff       	call   80233a <syscall>
  80279c:	83 c4 18             	add    $0x18,%esp
	return ;
  80279f:	90                   	nop
}
  8027a0:	c9                   	leave  
  8027a1:	c3                   	ret    

008027a2 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8027a2:	55                   	push   %ebp
  8027a3:	89 e5                	mov    %esp,%ebp
  8027a5:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8027a6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8027a9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8027ac:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027af:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b2:	6a 00                	push   $0x0
  8027b4:	53                   	push   %ebx
  8027b5:	51                   	push   %ecx
  8027b6:	52                   	push   %edx
  8027b7:	50                   	push   %eax
  8027b8:	6a 27                	push   $0x27
  8027ba:	e8 7b fb ff ff       	call   80233a <syscall>
  8027bf:	83 c4 18             	add    $0x18,%esp
}
  8027c2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8027c5:	c9                   	leave  
  8027c6:	c3                   	ret    

008027c7 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8027c7:	55                   	push   %ebp
  8027c8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8027ca:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8027d0:	6a 00                	push   $0x0
  8027d2:	6a 00                	push   $0x0
  8027d4:	6a 00                	push   $0x0
  8027d6:	52                   	push   %edx
  8027d7:	50                   	push   %eax
  8027d8:	6a 28                	push   $0x28
  8027da:	e8 5b fb ff ff       	call   80233a <syscall>
  8027df:	83 c4 18             	add    $0x18,%esp
}
  8027e2:	c9                   	leave  
  8027e3:	c3                   	ret    

008027e4 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8027e4:	55                   	push   %ebp
  8027e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8027e7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8027ea:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8027f0:	6a 00                	push   $0x0
  8027f2:	51                   	push   %ecx
  8027f3:	ff 75 10             	pushl  0x10(%ebp)
  8027f6:	52                   	push   %edx
  8027f7:	50                   	push   %eax
  8027f8:	6a 29                	push   $0x29
  8027fa:	e8 3b fb ff ff       	call   80233a <syscall>
  8027ff:	83 c4 18             	add    $0x18,%esp
}
  802802:	c9                   	leave  
  802803:	c3                   	ret    

00802804 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802804:	55                   	push   %ebp
  802805:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802807:	6a 00                	push   $0x0
  802809:	6a 00                	push   $0x0
  80280b:	ff 75 10             	pushl  0x10(%ebp)
  80280e:	ff 75 0c             	pushl  0xc(%ebp)
  802811:	ff 75 08             	pushl  0x8(%ebp)
  802814:	6a 12                	push   $0x12
  802816:	e8 1f fb ff ff       	call   80233a <syscall>
  80281b:	83 c4 18             	add    $0x18,%esp
	return ;
  80281e:	90                   	nop
}
  80281f:	c9                   	leave  
  802820:	c3                   	ret    

00802821 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802821:	55                   	push   %ebp
  802822:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802824:	8b 55 0c             	mov    0xc(%ebp),%edx
  802827:	8b 45 08             	mov    0x8(%ebp),%eax
  80282a:	6a 00                	push   $0x0
  80282c:	6a 00                	push   $0x0
  80282e:	6a 00                	push   $0x0
  802830:	52                   	push   %edx
  802831:	50                   	push   %eax
  802832:	6a 2a                	push   $0x2a
  802834:	e8 01 fb ff ff       	call   80233a <syscall>
  802839:	83 c4 18             	add    $0x18,%esp
	return;
  80283c:	90                   	nop
}
  80283d:	c9                   	leave  
  80283e:	c3                   	ret    

0080283f <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80283f:	55                   	push   %ebp
  802840:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802842:	6a 00                	push   $0x0
  802844:	6a 00                	push   $0x0
  802846:	6a 00                	push   $0x0
  802848:	6a 00                	push   $0x0
  80284a:	6a 00                	push   $0x0
  80284c:	6a 2b                	push   $0x2b
  80284e:	e8 e7 fa ff ff       	call   80233a <syscall>
  802853:	83 c4 18             	add    $0x18,%esp
}
  802856:	c9                   	leave  
  802857:	c3                   	ret    

00802858 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802858:	55                   	push   %ebp
  802859:	89 e5                	mov    %esp,%ebp
  80285b:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80285e:	83 ec 04             	sub    $0x4,%esp
  802861:	68 18 3f 80 00       	push   $0x803f18
  802866:	68 0a 01 00 00       	push   $0x10a
  80286b:	68 28 3f 80 00       	push   $0x803f28
  802870:	e8 39 e1 ff ff       	call   8009ae <_panic>

00802875 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802875:	55                   	push   %ebp
  802876:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802878:	6a 00                	push   $0x0
  80287a:	6a 00                	push   $0x0
  80287c:	6a 00                	push   $0x0
  80287e:	ff 75 0c             	pushl  0xc(%ebp)
  802881:	ff 75 08             	pushl  0x8(%ebp)
  802884:	6a 33                	push   $0x33
  802886:	e8 af fa ff ff       	call   80233a <syscall>
  80288b:	83 c4 18             	add    $0x18,%esp
	return;
  80288e:	90                   	nop
}
  80288f:	c9                   	leave  
  802890:	c3                   	ret    

00802891 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802891:	55                   	push   %ebp
  802892:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802894:	6a 00                	push   $0x0
  802896:	6a 00                	push   $0x0
  802898:	6a 00                	push   $0x0
  80289a:	ff 75 0c             	pushl  0xc(%ebp)
  80289d:	ff 75 08             	pushl  0x8(%ebp)
  8028a0:	6a 34                	push   $0x34
  8028a2:	e8 93 fa ff ff       	call   80233a <syscall>
  8028a7:	83 c4 18             	add    $0x18,%esp
	return ;
  8028aa:	90                   	nop
}
  8028ab:	c9                   	leave  
  8028ac:	c3                   	ret    

008028ad <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8028ad:	55                   	push   %ebp
  8028ae:	89 e5                	mov    %esp,%ebp
  8028b0:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028b3:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8028ba:	eb 36                	jmp    8028f2 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8028bc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028bf:	c1 e0 04             	shl    $0x4,%eax
  8028c2:	05 60 40 80 00       	add    $0x804060,%eax
  8028c7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028cd:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028d0:	c1 e0 04             	shl    $0x4,%eax
  8028d3:	05 64 40 80 00       	add    $0x804064,%eax
  8028d8:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028de:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028e1:	c1 e0 04             	shl    $0x4,%eax
  8028e4:	05 6c 40 80 00       	add    $0x80406c,%eax
  8028e9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028ef:	ff 45 fc             	incl   -0x4(%ebp)
  8028f2:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8028f6:	7e c4                	jle    8028bc <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8028f8:	90                   	nop
  8028f9:	c9                   	leave  
  8028fa:	c3                   	ret    

008028fb <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8028fb:	55                   	push   %ebp
  8028fc:	89 e5                	mov    %esp,%ebp
  8028fe:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802901:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802908:	eb 24                	jmp    80292e <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  80290a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80290d:	c1 e0 04             	shl    $0x4,%eax
  802910:	05 6c 40 80 00       	add    $0x80406c,%eax
  802915:	8b 00                	mov    (%eax),%eax
  802917:	83 ec 04             	sub    $0x4,%esp
  80291a:	50                   	push   %eax
  80291b:	ff 75 f4             	pushl  -0xc(%ebp)
  80291e:	68 38 3f 80 00       	push   $0x803f38
  802923:	e8 54 e3 ff ff       	call   800c7c <cprintf>
  802928:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80292b:	ff 45 f4             	incl   -0xc(%ebp)
  80292e:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802932:	7e d6                	jle    80290a <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802934:	90                   	nop
  802935:	c9                   	leave  
  802936:	c3                   	ret    

00802937 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802937:	55                   	push   %ebp
  802938:	89 e5                	mov    %esp,%ebp
  80293a:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80293d:	8b 45 08             	mov    0x8(%ebp),%eax
  802940:	83 e8 0a             	sub    $0xa,%eax
  802943:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802946:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802949:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80294c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80294f:	8a 00                	mov    (%eax),%al
  802951:	0f b6 c0             	movzbl %al,%eax
  802954:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802957:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80295a:	ba 01 00 00 00       	mov    $0x1,%edx
  80295f:	88 c1                	mov    %al,%cl
  802961:	d3 e2                	shl    %cl,%edx
  802963:	89 d0                	mov    %edx,%eax

}
  802965:	c9                   	leave  
  802966:	c3                   	ret    

00802967 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802967:	55                   	push   %ebp
  802968:	89 e5                	mov    %esp,%ebp
  80296a:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  80296d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802971:	75 0a                	jne    80297d <alloc_block+0x16>
  802973:	b8 00 00 00 00       	mov    $0x0,%eax
  802978:	e9 9e 04 00 00       	jmp    802e1b <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  80297d:	8b 45 08             	mov    0x8(%ebp),%eax
  802980:	83 c0 0a             	add    $0xa,%eax
  802983:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802986:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80298d:	eb 1e                	jmp    8029ad <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  80298f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802992:	ba 01 00 00 00       	mov    $0x1,%edx
  802997:	88 c1                	mov    %al,%cl
  802999:	d3 e2                	shl    %cl,%edx
  80299b:	89 d0                	mov    %edx,%eax
  80299d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8029a0:	72 08                	jb     8029aa <alloc_block+0x43>
			level=i;
  8029a2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a5:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8029a8:	eb 09                	jmp    8029b3 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8029aa:	ff 45 f0             	incl   -0x10(%ebp)
  8029ad:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8029b1:	7e dc                	jle    80298f <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8029b3:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8029ba:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029bd:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8029c0:	eb 23                	jmp    8029e5 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8029c2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029c5:	c1 e0 04             	shl    $0x4,%eax
  8029c8:	05 6c 40 80 00       	add    $0x80406c,%eax
  8029cd:	8b 00                	mov    (%eax),%eax
  8029cf:	85 c0                	test   %eax,%eax
  8029d1:	74 0f                	je     8029e2 <alloc_block+0x7b>
			found = 1;
  8029d3:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8029da:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029dd:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8029e0:	eb 09                	jmp    8029eb <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8029e2:	ff 45 e4             	incl   -0x1c(%ebp)
  8029e5:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8029e9:	7e d7                	jle    8029c2 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8029eb:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8029ef:	0f 85 4e 03 00 00    	jne    802d43 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8029f5:	e8 f7 f2 ff ff       	call   801cf1 <create_buddy_space>
  8029fa:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8029fd:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802a01:	75 0a                	jne    802a0d <alloc_block+0xa6>
  802a03:	b8 00 00 00 00       	mov    $0x0,%eax
  802a08:	e9 0e 04 00 00       	jmp    802e1b <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802a0d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a10:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802a13:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a16:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802a19:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a1c:	05 00 08 00 00       	add    $0x800,%eax
  802a21:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802a24:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802a27:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802a2a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a2d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802a31:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a34:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802a37:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a3a:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802a3e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a41:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802a44:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802a48:	75 14                	jne    802a5e <alloc_block+0xf7>
  802a4a:	83 ec 04             	sub    $0x4,%esp
  802a4d:	68 48 3f 80 00       	push   $0x803f48
  802a52:	6a 5a                	push   $0x5a
  802a54:	68 6b 3f 80 00       	push   $0x803f6b
  802a59:	e8 50 df ff ff       	call   8009ae <_panic>
  802a5e:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802a64:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a67:	89 50 02             	mov    %edx,0x2(%eax)
  802a6a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a6d:	8b 40 02             	mov    0x2(%eax),%eax
  802a70:	85 c0                	test   %eax,%eax
  802a72:	74 0d                	je     802a81 <alloc_block+0x11a>
  802a74:	a1 10 41 80 00       	mov    0x804110,%eax
  802a79:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802a7c:	89 50 06             	mov    %edx,0x6(%eax)
  802a7f:	eb 08                	jmp    802a89 <alloc_block+0x122>
  802a81:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a84:	a3 14 41 80 00       	mov    %eax,0x804114
  802a89:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a8c:	a3 10 41 80 00       	mov    %eax,0x804110
  802a91:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a94:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a9b:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802aa0:	40                   	inc    %eax
  802aa1:	a3 1c 41 80 00       	mov    %eax,0x80411c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802aa6:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802aaa:	75 14                	jne    802ac0 <alloc_block+0x159>
  802aac:	83 ec 04             	sub    $0x4,%esp
  802aaf:	68 48 3f 80 00       	push   $0x803f48
  802ab4:	6a 5b                	push   $0x5b
  802ab6:	68 6b 3f 80 00       	push   $0x803f6b
  802abb:	e8 ee de ff ff       	call   8009ae <_panic>
  802ac0:	8b 15 10 41 80 00    	mov    0x804110,%edx
  802ac6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ac9:	89 50 02             	mov    %edx,0x2(%eax)
  802acc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802acf:	8b 40 02             	mov    0x2(%eax),%eax
  802ad2:	85 c0                	test   %eax,%eax
  802ad4:	74 0d                	je     802ae3 <alloc_block+0x17c>
  802ad6:	a1 10 41 80 00       	mov    0x804110,%eax
  802adb:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802ade:	89 50 06             	mov    %edx,0x6(%eax)
  802ae1:	eb 08                	jmp    802aeb <alloc_block+0x184>
  802ae3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ae6:	a3 14 41 80 00       	mov    %eax,0x804114
  802aeb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802aee:	a3 10 41 80 00       	mov    %eax,0x804110
  802af3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802af6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802afd:	a1 1c 41 80 00       	mov    0x80411c,%eax
  802b02:	40                   	inc    %eax
  802b03:	a3 1c 41 80 00       	mov    %eax,0x80411c
		first_free_level=BUDDY_UPPER_LEVEL;
  802b08:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802b0f:	e9 2f 02 00 00       	jmp    802d43 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802b14:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b17:	c1 e0 04             	shl    $0x4,%eax
  802b1a:	05 60 40 80 00       	add    $0x804060,%eax
  802b1f:	8b 00                	mov    (%eax),%eax
  802b21:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802b24:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802b28:	75 14                	jne    802b3e <alloc_block+0x1d7>
  802b2a:	83 ec 04             	sub    $0x4,%esp
  802b2d:	68 83 3f 80 00       	push   $0x803f83
  802b32:	6a 62                	push   $0x62
  802b34:	68 6b 3f 80 00       	push   $0x803f6b
  802b39:	e8 70 de ff ff       	call   8009ae <_panic>
  802b3e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b41:	8b 40 02             	mov    0x2(%eax),%eax
  802b44:	85 c0                	test   %eax,%eax
  802b46:	74 11                	je     802b59 <alloc_block+0x1f2>
  802b48:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b4b:	8b 40 02             	mov    0x2(%eax),%eax
  802b4e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b51:	8b 52 06             	mov    0x6(%edx),%edx
  802b54:	89 50 06             	mov    %edx,0x6(%eax)
  802b57:	eb 14                	jmp    802b6d <alloc_block+0x206>
  802b59:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b5c:	8b 40 06             	mov    0x6(%eax),%eax
  802b5f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b62:	c1 e2 04             	shl    $0x4,%edx
  802b65:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802b6b:	89 02                	mov    %eax,(%edx)
  802b6d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b70:	8b 40 06             	mov    0x6(%eax),%eax
  802b73:	85 c0                	test   %eax,%eax
  802b75:	74 11                	je     802b88 <alloc_block+0x221>
  802b77:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b7a:	8b 40 06             	mov    0x6(%eax),%eax
  802b7d:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b80:	8b 52 02             	mov    0x2(%edx),%edx
  802b83:	89 50 02             	mov    %edx,0x2(%eax)
  802b86:	eb 14                	jmp    802b9c <alloc_block+0x235>
  802b88:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b8b:	8b 40 02             	mov    0x2(%eax),%eax
  802b8e:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b91:	c1 e2 04             	shl    $0x4,%edx
  802b94:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802b9a:	89 02                	mov    %eax,(%edx)
  802b9c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b9f:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802ba6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ba9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bb0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bb3:	c1 e0 04             	shl    $0x4,%eax
  802bb6:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bbb:	8b 00                	mov    (%eax),%eax
  802bbd:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bc0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bc3:	c1 e0 04             	shl    $0x4,%eax
  802bc6:	05 6c 40 80 00       	add    $0x80406c,%eax
  802bcb:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802bcd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bd0:	48                   	dec    %eax
  802bd1:	ba 01 00 00 00       	mov    $0x1,%edx
  802bd6:	88 c1                	mov    %al,%cl
  802bd8:	d3 e2                	shl    %cl,%edx
  802bda:	89 d0                	mov    %edx,%eax
  802bdc:	89 c2                	mov    %eax,%edx
  802bde:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802be1:	31 d0                	xor    %edx,%eax
  802be3:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802be6:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802be9:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802bec:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bef:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bf2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bf5:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802bf7:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bfa:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802bfe:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c01:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802c05:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c08:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c0b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c0e:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802c10:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802c14:	75 14                	jne    802c2a <alloc_block+0x2c3>
  802c16:	83 ec 04             	sub    $0x4,%esp
  802c19:	68 48 3f 80 00       	push   $0x803f48
  802c1e:	6a 69                	push   $0x69
  802c20:	68 6b 3f 80 00       	push   $0x803f6b
  802c25:	e8 84 dd ff ff       	call   8009ae <_panic>
  802c2a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c2d:	48                   	dec    %eax
  802c2e:	c1 e0 04             	shl    $0x4,%eax
  802c31:	05 60 40 80 00       	add    $0x804060,%eax
  802c36:	8b 10                	mov    (%eax),%edx
  802c38:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c3b:	89 50 02             	mov    %edx,0x2(%eax)
  802c3e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c41:	8b 40 02             	mov    0x2(%eax),%eax
  802c44:	85 c0                	test   %eax,%eax
  802c46:	74 16                	je     802c5e <alloc_block+0x2f7>
  802c48:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c4b:	48                   	dec    %eax
  802c4c:	c1 e0 04             	shl    $0x4,%eax
  802c4f:	05 60 40 80 00       	add    $0x804060,%eax
  802c54:	8b 00                	mov    (%eax),%eax
  802c56:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802c59:	89 50 06             	mov    %edx,0x6(%eax)
  802c5c:	eb 12                	jmp    802c70 <alloc_block+0x309>
  802c5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c61:	48                   	dec    %eax
  802c62:	c1 e0 04             	shl    $0x4,%eax
  802c65:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802c6b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c6e:	89 02                	mov    %eax,(%edx)
  802c70:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c73:	48                   	dec    %eax
  802c74:	c1 e0 04             	shl    $0x4,%eax
  802c77:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802c7d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c80:	89 02                	mov    %eax,(%edx)
  802c82:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c85:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c8c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c8f:	48                   	dec    %eax
  802c90:	89 c2                	mov    %eax,%edx
  802c92:	c1 e2 04             	shl    $0x4,%edx
  802c95:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802c9b:	8b 12                	mov    (%edx),%edx
  802c9d:	42                   	inc    %edx
  802c9e:	c1 e0 04             	shl    $0x4,%eax
  802ca1:	05 6c 40 80 00       	add    $0x80406c,%eax
  802ca6:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802ca8:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802cac:	75 14                	jne    802cc2 <alloc_block+0x35b>
  802cae:	83 ec 04             	sub    $0x4,%esp
  802cb1:	68 48 3f 80 00       	push   $0x803f48
  802cb6:	6a 6a                	push   $0x6a
  802cb8:	68 6b 3f 80 00       	push   $0x803f6b
  802cbd:	e8 ec dc ff ff       	call   8009ae <_panic>
  802cc2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cc5:	48                   	dec    %eax
  802cc6:	c1 e0 04             	shl    $0x4,%eax
  802cc9:	05 60 40 80 00       	add    $0x804060,%eax
  802cce:	8b 10                	mov    (%eax),%edx
  802cd0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cd3:	89 50 02             	mov    %edx,0x2(%eax)
  802cd6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cd9:	8b 40 02             	mov    0x2(%eax),%eax
  802cdc:	85 c0                	test   %eax,%eax
  802cde:	74 16                	je     802cf6 <alloc_block+0x38f>
  802ce0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ce3:	48                   	dec    %eax
  802ce4:	c1 e0 04             	shl    $0x4,%eax
  802ce7:	05 60 40 80 00       	add    $0x804060,%eax
  802cec:	8b 00                	mov    (%eax),%eax
  802cee:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802cf1:	89 50 06             	mov    %edx,0x6(%eax)
  802cf4:	eb 12                	jmp    802d08 <alloc_block+0x3a1>
  802cf6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cf9:	48                   	dec    %eax
  802cfa:	c1 e0 04             	shl    $0x4,%eax
  802cfd:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802d03:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d06:	89 02                	mov    %eax,(%edx)
  802d08:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d0b:	48                   	dec    %eax
  802d0c:	c1 e0 04             	shl    $0x4,%eax
  802d0f:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  802d15:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d18:	89 02                	mov    %eax,(%edx)
  802d1a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d1d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d24:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d27:	48                   	dec    %eax
  802d28:	89 c2                	mov    %eax,%edx
  802d2a:	c1 e2 04             	shl    $0x4,%edx
  802d2d:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802d33:	8b 12                	mov    (%edx),%edx
  802d35:	42                   	inc    %edx
  802d36:	c1 e0 04             	shl    $0x4,%eax
  802d39:	05 6c 40 80 00       	add    $0x80406c,%eax
  802d3e:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802d40:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802d43:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d46:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d49:	0f 87 c5 fd ff ff    	ja     802b14 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802d4f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d52:	c1 e0 04             	shl    $0x4,%eax
  802d55:	05 60 40 80 00       	add    $0x804060,%eax
  802d5a:	8b 00                	mov    (%eax),%eax
  802d5c:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802d5f:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802d63:	75 14                	jne    802d79 <alloc_block+0x412>
  802d65:	83 ec 04             	sub    $0x4,%esp
  802d68:	68 83 3f 80 00       	push   $0x803f83
  802d6d:	6a 6e                	push   $0x6e
  802d6f:	68 6b 3f 80 00       	push   $0x803f6b
  802d74:	e8 35 dc ff ff       	call   8009ae <_panic>
  802d79:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d7c:	8b 40 02             	mov    0x2(%eax),%eax
  802d7f:	85 c0                	test   %eax,%eax
  802d81:	74 11                	je     802d94 <alloc_block+0x42d>
  802d83:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d86:	8b 40 02             	mov    0x2(%eax),%eax
  802d89:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802d8c:	8b 52 06             	mov    0x6(%edx),%edx
  802d8f:	89 50 06             	mov    %edx,0x6(%eax)
  802d92:	eb 14                	jmp    802da8 <alloc_block+0x441>
  802d94:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d97:	8b 40 06             	mov    0x6(%eax),%eax
  802d9a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802d9d:	c1 e2 04             	shl    $0x4,%edx
  802da0:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802da6:	89 02                	mov    %eax,(%edx)
  802da8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dab:	8b 40 06             	mov    0x6(%eax),%eax
  802dae:	85 c0                	test   %eax,%eax
  802db0:	74 11                	je     802dc3 <alloc_block+0x45c>
  802db2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802db5:	8b 40 06             	mov    0x6(%eax),%eax
  802db8:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802dbb:	8b 52 02             	mov    0x2(%edx),%edx
  802dbe:	89 50 02             	mov    %edx,0x2(%eax)
  802dc1:	eb 14                	jmp    802dd7 <alloc_block+0x470>
  802dc3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dc6:	8b 40 02             	mov    0x2(%eax),%eax
  802dc9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802dcc:	c1 e2 04             	shl    $0x4,%edx
  802dcf:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802dd5:	89 02                	mov    %eax,(%edx)
  802dd7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dda:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802de1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802de4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802deb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dee:	c1 e0 04             	shl    $0x4,%eax
  802df1:	05 6c 40 80 00       	add    $0x80406c,%eax
  802df6:	8b 00                	mov    (%eax),%eax
  802df8:	8d 50 ff             	lea    -0x1(%eax),%edx
  802dfb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dfe:	c1 e0 04             	shl    $0x4,%eax
  802e01:	05 6c 40 80 00       	add    $0x80406c,%eax
  802e06:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802e08:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e0b:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802e0f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e12:	83 c0 0a             	add    $0xa,%eax
  802e15:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802e18:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802e1b:	c9                   	leave  
  802e1c:	c3                   	ret    

00802e1d <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802e1d:	55                   	push   %ebp
  802e1e:	89 e5                	mov    %esp,%ebp
  802e20:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802e23:	8b 45 08             	mov    0x8(%ebp),%eax
  802e26:	83 e8 0a             	sub    $0xa,%eax
  802e29:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802e2c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e2f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802e32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e35:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802e39:	e9 1a 01 00 00       	jmp    802f58 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802e3e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e41:	83 c0 0a             	add    $0xa,%eax
  802e44:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802e47:	ff 75 ec             	pushl  -0x14(%ebp)
  802e4a:	e8 e8 fa ff ff       	call   802937 <get_block_size>
  802e4f:	83 c4 04             	add    $0x4,%esp
  802e52:	33 45 f4             	xor    -0xc(%ebp),%eax
  802e55:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802e58:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e5b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802e5e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e61:	8a 40 01             	mov    0x1(%eax),%al
  802e64:	3c 01                	cmp    $0x1,%al
  802e66:	0f 85 f9 00 00 00    	jne    802f65 <free_block+0x148>
  802e6c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e6f:	8a 10                	mov    (%eax),%dl
  802e71:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e74:	8a 00                	mov    (%eax),%al
  802e76:	38 c2                	cmp    %al,%dl
  802e78:	0f 85 e7 00 00 00    	jne    802f65 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802e7e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e81:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e84:	73 06                	jae    802e8c <free_block+0x6f>
  802e86:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e89:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802e8c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802e90:	75 17                	jne    802ea9 <free_block+0x8c>
  802e92:	83 ec 04             	sub    $0x4,%esp
  802e95:	68 83 3f 80 00       	push   $0x803f83
  802e9a:	68 83 00 00 00       	push   $0x83
  802e9f:	68 6b 3f 80 00       	push   $0x803f6b
  802ea4:	e8 05 db ff ff       	call   8009ae <_panic>
  802ea9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eac:	8b 40 02             	mov    0x2(%eax),%eax
  802eaf:	85 c0                	test   %eax,%eax
  802eb1:	74 11                	je     802ec4 <free_block+0xa7>
  802eb3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eb6:	8b 40 02             	mov    0x2(%eax),%eax
  802eb9:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802ebc:	8b 52 06             	mov    0x6(%edx),%edx
  802ebf:	89 50 06             	mov    %edx,0x6(%eax)
  802ec2:	eb 19                	jmp    802edd <free_block+0xc0>
  802ec4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ec7:	8a 00                	mov    (%eax),%al
  802ec9:	0f b6 d0             	movzbl %al,%edx
  802ecc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ecf:	8b 40 06             	mov    0x6(%eax),%eax
  802ed2:	c1 e2 04             	shl    $0x4,%edx
  802ed5:	81 c2 64 40 80 00    	add    $0x804064,%edx
  802edb:	89 02                	mov    %eax,(%edx)
  802edd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ee0:	8b 40 06             	mov    0x6(%eax),%eax
  802ee3:	85 c0                	test   %eax,%eax
  802ee5:	74 11                	je     802ef8 <free_block+0xdb>
  802ee7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eea:	8b 40 06             	mov    0x6(%eax),%eax
  802eed:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802ef0:	8b 52 02             	mov    0x2(%edx),%edx
  802ef3:	89 50 02             	mov    %edx,0x2(%eax)
  802ef6:	eb 19                	jmp    802f11 <free_block+0xf4>
  802ef8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802efb:	8a 00                	mov    (%eax),%al
  802efd:	0f b6 d0             	movzbl %al,%edx
  802f00:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f03:	8b 40 02             	mov    0x2(%eax),%eax
  802f06:	c1 e2 04             	shl    $0x4,%edx
  802f09:	81 c2 60 40 80 00    	add    $0x804060,%edx
  802f0f:	89 02                	mov    %eax,(%edx)
  802f11:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f14:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f1b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f1e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f25:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f28:	8a 00                	mov    (%eax),%al
  802f2a:	0f b6 c0             	movzbl %al,%eax
  802f2d:	89 c2                	mov    %eax,%edx
  802f2f:	c1 e2 04             	shl    $0x4,%edx
  802f32:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  802f38:	8b 12                	mov    (%edx),%edx
  802f3a:	4a                   	dec    %edx
  802f3b:	c1 e0 04             	shl    $0x4,%eax
  802f3e:	05 6c 40 80 00       	add    $0x80406c,%eax
  802f43:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802f45:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f48:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802f4b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f4e:	8a 00                	mov    (%eax),%al
  802f50:	8d 50 01             	lea    0x1(%eax),%edx
  802f53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f56:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f58:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f5b:	8a 00                	mov    (%eax),%al
  802f5d:	3c 0b                	cmp    $0xb,%al
  802f5f:	0f 86 d9 fe ff ff    	jbe    802e3e <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802f65:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f68:	8a 00                	mov    (%eax),%al
  802f6a:	3c 0b                	cmp    $0xb,%al
  802f6c:	76 1c                	jbe    802f8a <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802f6e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f71:	83 c0 0a             	add    $0xa,%eax
  802f74:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802f77:	83 ec 0c             	sub    $0xc,%esp
  802f7a:	ff 75 e0             	pushl  -0x20(%ebp)
  802f7d:	e8 b9 ed ff ff       	call   801d3b <delete_buddy_space>
  802f82:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802f85:	e9 af 00 00 00       	jmp    803039 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802f8a:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802f8e:	75 17                	jne    802fa7 <free_block+0x18a>
  802f90:	83 ec 04             	sub    $0x4,%esp
  802f93:	68 48 3f 80 00       	push   $0x803f48
  802f98:	68 8d 00 00 00       	push   $0x8d
  802f9d:	68 6b 3f 80 00       	push   $0x803f6b
  802fa2:	e8 07 da ff ff       	call   8009ae <_panic>
  802fa7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802faa:	8a 00                	mov    (%eax),%al
  802fac:	0f b6 c0             	movzbl %al,%eax
  802faf:	c1 e0 04             	shl    $0x4,%eax
  802fb2:	05 60 40 80 00       	add    $0x804060,%eax
  802fb7:	8b 10                	mov    (%eax),%edx
  802fb9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fbc:	89 50 02             	mov    %edx,0x2(%eax)
  802fbf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fc2:	8b 40 02             	mov    0x2(%eax),%eax
  802fc5:	85 c0                	test   %eax,%eax
  802fc7:	74 1a                	je     802fe3 <free_block+0x1c6>
  802fc9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fcc:	8a 00                	mov    (%eax),%al
  802fce:	0f b6 c0             	movzbl %al,%eax
  802fd1:	c1 e0 04             	shl    $0x4,%eax
  802fd4:	05 60 40 80 00       	add    $0x804060,%eax
  802fd9:	8b 00                	mov    (%eax),%eax
  802fdb:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802fde:	89 50 06             	mov    %edx,0x6(%eax)
  802fe1:	eb 16                	jmp    802ff9 <free_block+0x1dc>
  802fe3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe6:	8a 00                	mov    (%eax),%al
  802fe8:	0f b6 c0             	movzbl %al,%eax
  802feb:	c1 e0 04             	shl    $0x4,%eax
  802fee:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  802ff4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ff7:	89 02                	mov    %eax,(%edx)
  802ff9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ffc:	8a 00                	mov    (%eax),%al
  802ffe:	0f b6 c0             	movzbl %al,%eax
  803001:	c1 e0 04             	shl    $0x4,%eax
  803004:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80300a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80300d:	89 02                	mov    %eax,(%edx)
  80300f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803012:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803019:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80301c:	8a 00                	mov    (%eax),%al
  80301e:	0f b6 c0             	movzbl %al,%eax
  803021:	89 c2                	mov    %eax,%edx
  803023:	c1 e2 04             	shl    $0x4,%edx
  803026:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80302c:	8b 12                	mov    (%edx),%edx
  80302e:	42                   	inc    %edx
  80302f:	c1 e0 04             	shl    $0x4,%eax
  803032:	05 6c 40 80 00       	add    $0x80406c,%eax
  803037:	89 10                	mov    %edx,(%eax)
}
  803039:	90                   	nop
  80303a:	c9                   	leave  
  80303b:	c3                   	ret    

0080303c <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80303c:	55                   	push   %ebp
  80303d:	89 e5                	mov    %esp,%ebp
  80303f:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
  803042:	8b 45 08             	mov    0x8(%ebp),%eax
  803045:	83 e8 0a             	sub    $0xa,%eax
  803048:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80304b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80304e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803051:	8b 45 0c             	mov    0xc(%ebp),%eax
  803054:	83 c0 0a             	add    $0xa,%eax
  803057:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  80305a:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803061:	eb 1e                	jmp    803081 <realloc_block+0x45>
		if(BLOCK_SIZE(i)>=real_size){
  803063:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803066:	ba 01 00 00 00       	mov    $0x1,%edx
  80306b:	88 c1                	mov    %al,%cl
  80306d:	d3 e2                	shl    %cl,%edx
  80306f:	89 d0                	mov    %edx,%eax
  803071:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803074:	72 08                	jb     80307e <realloc_block+0x42>
			needed_level=i;
  803076:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803079:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80307c:	eb 09                	jmp    803087 <realloc_block+0x4b>
	//panic("realloc_block() Not implemented yet");
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  80307e:	ff 45 f0             	incl   -0x10(%ebp)
  803081:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803085:	7e dc                	jle    803063 <realloc_block+0x27>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
  803087:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80308a:	8a 00                	mov    (%eax),%al
  80308c:	0f b6 c0             	movzbl %al,%eax
  80308f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803092:	0f 8c 0b 01 00 00    	jl     8031a3 <realloc_block+0x167>
		while(cur->level>needed_level){
  803098:	e9 ed 00 00 00       	jmp    80318a <realloc_block+0x14e>
			uint32 baddress= (address^BLOCK_SIZE(((cur->level)-1)));
  80309d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030a0:	8a 00                	mov    (%eax),%al
  8030a2:	0f b6 c0             	movzbl %al,%eax
  8030a5:	48                   	dec    %eax
  8030a6:	ba 01 00 00 00       	mov    $0x1,%edx
  8030ab:	88 c1                	mov    %al,%cl
  8030ad:	d3 e2                	shl    %cl,%edx
  8030af:	89 d0                	mov    %edx,%eax
  8030b1:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8030b4:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8030b7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8030ba:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8030bd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030c0:	8a 00                	mov    (%eax),%al
  8030c2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8030c5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030c8:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8030ca:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8030cd:	8a 10                	mov    (%eax),%dl
  8030cf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030d2:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8030d4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030d7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8030db:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8030df:	75 17                	jne    8030f8 <realloc_block+0xbc>
  8030e1:	83 ec 04             	sub    $0x4,%esp
  8030e4:	68 48 3f 80 00       	push   $0x803f48
  8030e9:	68 ae 00 00 00       	push   $0xae
  8030ee:	68 6b 3f 80 00       	push   $0x803f6b
  8030f3:	e8 b6 d8 ff ff       	call   8009ae <_panic>
  8030f8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8030fb:	8a 00                	mov    (%eax),%al
  8030fd:	0f b6 c0             	movzbl %al,%eax
  803100:	c1 e0 04             	shl    $0x4,%eax
  803103:	05 60 40 80 00       	add    $0x804060,%eax
  803108:	8b 10                	mov    (%eax),%edx
  80310a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80310d:	89 50 02             	mov    %edx,0x2(%eax)
  803110:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803113:	8b 40 02             	mov    0x2(%eax),%eax
  803116:	85 c0                	test   %eax,%eax
  803118:	74 1a                	je     803134 <realloc_block+0xf8>
  80311a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80311d:	8a 00                	mov    (%eax),%al
  80311f:	0f b6 c0             	movzbl %al,%eax
  803122:	c1 e0 04             	shl    $0x4,%eax
  803125:	05 60 40 80 00       	add    $0x804060,%eax
  80312a:	8b 00                	mov    (%eax),%eax
  80312c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80312f:	89 50 06             	mov    %edx,0x6(%eax)
  803132:	eb 16                	jmp    80314a <realloc_block+0x10e>
  803134:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803137:	8a 00                	mov    (%eax),%al
  803139:	0f b6 c0             	movzbl %al,%eax
  80313c:	c1 e0 04             	shl    $0x4,%eax
  80313f:	8d 90 64 40 80 00    	lea    0x804064(%eax),%edx
  803145:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803148:	89 02                	mov    %eax,(%edx)
  80314a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80314d:	8a 00                	mov    (%eax),%al
  80314f:	0f b6 c0             	movzbl %al,%eax
  803152:	c1 e0 04             	shl    $0x4,%eax
  803155:	8d 90 60 40 80 00    	lea    0x804060(%eax),%edx
  80315b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80315e:	89 02                	mov    %eax,(%edx)
  803160:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803163:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  80316a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80316d:	8a 00                	mov    (%eax),%al
  80316f:	0f b6 c0             	movzbl %al,%eax
  803172:	89 c2                	mov    %eax,%edx
  803174:	c1 e2 04             	shl    $0x4,%edx
  803177:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  80317d:	8b 12                	mov    (%edx),%edx
  80317f:	42                   	inc    %edx
  803180:	c1 e0 04             	shl    $0x4,%eax
  803183:	05 6c 40 80 00       	add    $0x80406c,%eax
  803188:	89 10                	mov    %edx,(%eax)
			needed_level=i;
			break;
		}
	}
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  80318a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80318d:	8a 00                	mov    (%eax),%al
  80318f:	0f b6 c0             	movzbl %al,%eax
  803192:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803195:	0f 8f 02 ff ff ff    	jg     80309d <realloc_block+0x61>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  80319b:	8b 45 08             	mov    0x8(%ebp),%eax
  80319e:	e9 11 02 00 00       	jmp    8033b4 <realloc_block+0x378>
	}
	uint32 check_address=address;
  8031a3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8031a6:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8031a9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031ac:	8a 00                	mov    (%eax),%al
  8031ae:	0f b6 c0             	movzbl %al,%eax
  8031b1:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8031b4:	eb 42                	jmp    8031f8 <realloc_block+0x1bc>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8031b6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031b9:	ba 01 00 00 00       	mov    $0x1,%edx
  8031be:	88 c1                	mov    %al,%cl
  8031c0:	d3 e2                	shl    %cl,%edx
  8031c2:	89 d0                	mov    %edx,%eax
  8031c4:	33 45 ec             	xor    -0x14(%ebp),%eax
  8031c7:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8031ca:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8031cd:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8031d0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8031d3:	8a 40 01             	mov    0x1(%eax),%al
  8031d6:	3c 01                	cmp    $0x1,%al
  8031d8:	75 26                	jne    803200 <realloc_block+0x1c4>
  8031da:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8031dd:	8a 00                	mov    (%eax),%al
  8031df:	0f b6 c0             	movzbl %al,%eax
  8031e2:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8031e5:	75 19                	jne    803200 <realloc_block+0x1c4>
			if(buddy_address<check_address) check_address=buddy_address;
  8031e7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8031ea:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8031ed:	73 06                	jae    8031f5 <realloc_block+0x1b9>
  8031ef:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8031f2:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8031f5:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  8031f8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8031fb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8031fe:	7c b6                	jl     8031b6 <realloc_block+0x17a>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  803200:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803203:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803206:	0f 85 56 01 00 00    	jne    803362 <realloc_block+0x326>
		check_address=address;
  80320c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80320f:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  803212:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803215:	8a 00                	mov    (%eax),%al
  803217:	0f b6 c0             	movzbl %al,%eax
  80321a:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  80321d:	e9 e4 00 00 00       	jmp    803306 <realloc_block+0x2ca>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  803222:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803225:	ba 01 00 00 00       	mov    $0x1,%edx
  80322a:	88 c1                	mov    %al,%cl
  80322c:	d3 e2                	shl    %cl,%edx
  80322e:	89 d0                	mov    %edx,%eax
  803230:	33 45 ec             	xor    -0x14(%ebp),%eax
  803233:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803236:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803239:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80323c:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803240:	75 17                	jne    803259 <realloc_block+0x21d>
  803242:	83 ec 04             	sub    $0x4,%esp
  803245:	68 83 3f 80 00       	push   $0x803f83
  80324a:	68 c4 00 00 00       	push   $0xc4
  80324f:	68 6b 3f 80 00       	push   $0x803f6b
  803254:	e8 55 d7 ff ff       	call   8009ae <_panic>
  803259:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80325c:	8b 40 02             	mov    0x2(%eax),%eax
  80325f:	85 c0                	test   %eax,%eax
  803261:	74 11                	je     803274 <realloc_block+0x238>
  803263:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803266:	8b 40 02             	mov    0x2(%eax),%eax
  803269:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80326c:	8b 52 06             	mov    0x6(%edx),%edx
  80326f:	89 50 06             	mov    %edx,0x6(%eax)
  803272:	eb 19                	jmp    80328d <realloc_block+0x251>
  803274:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803277:	8a 00                	mov    (%eax),%al
  803279:	0f b6 d0             	movzbl %al,%edx
  80327c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80327f:	8b 40 06             	mov    0x6(%eax),%eax
  803282:	c1 e2 04             	shl    $0x4,%edx
  803285:	81 c2 64 40 80 00    	add    $0x804064,%edx
  80328b:	89 02                	mov    %eax,(%edx)
  80328d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803290:	8b 40 06             	mov    0x6(%eax),%eax
  803293:	85 c0                	test   %eax,%eax
  803295:	74 11                	je     8032a8 <realloc_block+0x26c>
  803297:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80329a:	8b 40 06             	mov    0x6(%eax),%eax
  80329d:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8032a0:	8b 52 02             	mov    0x2(%edx),%edx
  8032a3:	89 50 02             	mov    %edx,0x2(%eax)
  8032a6:	eb 19                	jmp    8032c1 <realloc_block+0x285>
  8032a8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032ab:	8a 00                	mov    (%eax),%al
  8032ad:	0f b6 d0             	movzbl %al,%edx
  8032b0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032b3:	8b 40 02             	mov    0x2(%eax),%eax
  8032b6:	c1 e2 04             	shl    $0x4,%edx
  8032b9:	81 c2 60 40 80 00    	add    $0x804060,%edx
  8032bf:	89 02                	mov    %eax,(%edx)
  8032c1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032c4:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8032cb:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032ce:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8032d5:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8032d8:	8a 00                	mov    (%eax),%al
  8032da:	0f b6 c0             	movzbl %al,%eax
  8032dd:	89 c2                	mov    %eax,%edx
  8032df:	c1 e2 04             	shl    $0x4,%edx
  8032e2:	81 c2 6c 40 80 00    	add    $0x80406c,%edx
  8032e8:	8b 12                	mov    (%edx),%edx
  8032ea:	4a                   	dec    %edx
  8032eb:	c1 e0 04             	shl    $0x4,%eax
  8032ee:	05 6c 40 80 00       	add    $0x80406c,%eax
  8032f3:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8032f5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8032f8:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8032fb:	73 06                	jae    803303 <realloc_block+0x2c7>
  8032fd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803300:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  803303:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  803306:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803309:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80330c:	0f 8c 10 ff ff ff    	jl     803222 <realloc_block+0x1e6>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  803312:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803315:	83 c0 0a             	add    $0xa,%eax
  803318:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  80331b:	8b 45 08             	mov    0x8(%ebp),%eax
  80331e:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  803321:	74 23                	je     803346 <realloc_block+0x30a>
  803323:	83 ec 0c             	sub    $0xc,%esp
  803326:	ff 75 08             	pushl  0x8(%ebp)
  803329:	e8 09 f6 ff ff       	call   802937 <get_block_size>
  80332e:	83 c4 10             	add    $0x10,%esp
  803331:	83 e8 0a             	sub    $0xa,%eax
  803334:	83 ec 04             	sub    $0x4,%esp
  803337:	50                   	push   %eax
  803338:	ff 75 08             	pushl  0x8(%ebp)
  80333b:	ff 75 c0             	pushl  -0x40(%ebp)
  80333e:	e8 1b e3 ff ff       	call   80165e <memmove>
  803343:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  803346:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803349:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  80334c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80334f:	88 c2                	mov    %al,%dl
  803351:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803354:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  803356:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803359:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  80335d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803360:	eb 52                	jmp    8033b4 <realloc_block+0x378>
	}
	void *ret_address=alloc_block(newSize);
  803362:	83 ec 0c             	sub    $0xc,%esp
  803365:	ff 75 0c             	pushl  0xc(%ebp)
  803368:	e8 fa f5 ff ff       	call   802967 <alloc_block>
  80336d:	83 c4 10             	add    $0x10,%esp
  803370:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  803373:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  803377:	74 36                	je     8033af <realloc_block+0x373>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803379:	83 ec 0c             	sub    $0xc,%esp
  80337c:	ff 75 08             	pushl  0x8(%ebp)
  80337f:	e8 b3 f5 ff ff       	call   802937 <get_block_size>
  803384:	83 c4 10             	add    $0x10,%esp
  803387:	83 e8 0a             	sub    $0xa,%eax
  80338a:	83 ec 04             	sub    $0x4,%esp
  80338d:	50                   	push   %eax
  80338e:	ff 75 08             	pushl  0x8(%ebp)
  803391:	ff 75 b8             	pushl  -0x48(%ebp)
  803394:	e8 4d e2 ff ff       	call   8015e6 <memcpy>
  803399:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  80339c:	83 ec 0c             	sub    $0xc,%esp
  80339f:	ff 75 08             	pushl  0x8(%ebp)
  8033a2:	e8 76 fa ff ff       	call   802e1d <free_block>
  8033a7:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8033aa:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8033ad:	eb 05                	jmp    8033b4 <realloc_block+0x378>
	}
	return NULL;
  8033af:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8033b4:	c9                   	leave  
  8033b5:	c3                   	ret    
  8033b6:	66 90                	xchg   %ax,%ax

008033b8 <__udivdi3>:
  8033b8:	55                   	push   %ebp
  8033b9:	57                   	push   %edi
  8033ba:	56                   	push   %esi
  8033bb:	53                   	push   %ebx
  8033bc:	83 ec 1c             	sub    $0x1c,%esp
  8033bf:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8033c3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8033c7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8033cb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8033cf:	89 ca                	mov    %ecx,%edx
  8033d1:	89 f8                	mov    %edi,%eax
  8033d3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8033d7:	85 f6                	test   %esi,%esi
  8033d9:	75 2d                	jne    803408 <__udivdi3+0x50>
  8033db:	39 cf                	cmp    %ecx,%edi
  8033dd:	77 65                	ja     803444 <__udivdi3+0x8c>
  8033df:	89 fd                	mov    %edi,%ebp
  8033e1:	85 ff                	test   %edi,%edi
  8033e3:	75 0b                	jne    8033f0 <__udivdi3+0x38>
  8033e5:	b8 01 00 00 00       	mov    $0x1,%eax
  8033ea:	31 d2                	xor    %edx,%edx
  8033ec:	f7 f7                	div    %edi
  8033ee:	89 c5                	mov    %eax,%ebp
  8033f0:	31 d2                	xor    %edx,%edx
  8033f2:	89 c8                	mov    %ecx,%eax
  8033f4:	f7 f5                	div    %ebp
  8033f6:	89 c1                	mov    %eax,%ecx
  8033f8:	89 d8                	mov    %ebx,%eax
  8033fa:	f7 f5                	div    %ebp
  8033fc:	89 cf                	mov    %ecx,%edi
  8033fe:	89 fa                	mov    %edi,%edx
  803400:	83 c4 1c             	add    $0x1c,%esp
  803403:	5b                   	pop    %ebx
  803404:	5e                   	pop    %esi
  803405:	5f                   	pop    %edi
  803406:	5d                   	pop    %ebp
  803407:	c3                   	ret    
  803408:	39 ce                	cmp    %ecx,%esi
  80340a:	77 28                	ja     803434 <__udivdi3+0x7c>
  80340c:	0f bd fe             	bsr    %esi,%edi
  80340f:	83 f7 1f             	xor    $0x1f,%edi
  803412:	75 40                	jne    803454 <__udivdi3+0x9c>
  803414:	39 ce                	cmp    %ecx,%esi
  803416:	72 0a                	jb     803422 <__udivdi3+0x6a>
  803418:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80341c:	0f 87 9e 00 00 00    	ja     8034c0 <__udivdi3+0x108>
  803422:	b8 01 00 00 00       	mov    $0x1,%eax
  803427:	89 fa                	mov    %edi,%edx
  803429:	83 c4 1c             	add    $0x1c,%esp
  80342c:	5b                   	pop    %ebx
  80342d:	5e                   	pop    %esi
  80342e:	5f                   	pop    %edi
  80342f:	5d                   	pop    %ebp
  803430:	c3                   	ret    
  803431:	8d 76 00             	lea    0x0(%esi),%esi
  803434:	31 ff                	xor    %edi,%edi
  803436:	31 c0                	xor    %eax,%eax
  803438:	89 fa                	mov    %edi,%edx
  80343a:	83 c4 1c             	add    $0x1c,%esp
  80343d:	5b                   	pop    %ebx
  80343e:	5e                   	pop    %esi
  80343f:	5f                   	pop    %edi
  803440:	5d                   	pop    %ebp
  803441:	c3                   	ret    
  803442:	66 90                	xchg   %ax,%ax
  803444:	89 d8                	mov    %ebx,%eax
  803446:	f7 f7                	div    %edi
  803448:	31 ff                	xor    %edi,%edi
  80344a:	89 fa                	mov    %edi,%edx
  80344c:	83 c4 1c             	add    $0x1c,%esp
  80344f:	5b                   	pop    %ebx
  803450:	5e                   	pop    %esi
  803451:	5f                   	pop    %edi
  803452:	5d                   	pop    %ebp
  803453:	c3                   	ret    
  803454:	bd 20 00 00 00       	mov    $0x20,%ebp
  803459:	89 eb                	mov    %ebp,%ebx
  80345b:	29 fb                	sub    %edi,%ebx
  80345d:	89 f9                	mov    %edi,%ecx
  80345f:	d3 e6                	shl    %cl,%esi
  803461:	89 c5                	mov    %eax,%ebp
  803463:	88 d9                	mov    %bl,%cl
  803465:	d3 ed                	shr    %cl,%ebp
  803467:	89 e9                	mov    %ebp,%ecx
  803469:	09 f1                	or     %esi,%ecx
  80346b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80346f:	89 f9                	mov    %edi,%ecx
  803471:	d3 e0                	shl    %cl,%eax
  803473:	89 c5                	mov    %eax,%ebp
  803475:	89 d6                	mov    %edx,%esi
  803477:	88 d9                	mov    %bl,%cl
  803479:	d3 ee                	shr    %cl,%esi
  80347b:	89 f9                	mov    %edi,%ecx
  80347d:	d3 e2                	shl    %cl,%edx
  80347f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803483:	88 d9                	mov    %bl,%cl
  803485:	d3 e8                	shr    %cl,%eax
  803487:	09 c2                	or     %eax,%edx
  803489:	89 d0                	mov    %edx,%eax
  80348b:	89 f2                	mov    %esi,%edx
  80348d:	f7 74 24 0c          	divl   0xc(%esp)
  803491:	89 d6                	mov    %edx,%esi
  803493:	89 c3                	mov    %eax,%ebx
  803495:	f7 e5                	mul    %ebp
  803497:	39 d6                	cmp    %edx,%esi
  803499:	72 19                	jb     8034b4 <__udivdi3+0xfc>
  80349b:	74 0b                	je     8034a8 <__udivdi3+0xf0>
  80349d:	89 d8                	mov    %ebx,%eax
  80349f:	31 ff                	xor    %edi,%edi
  8034a1:	e9 58 ff ff ff       	jmp    8033fe <__udivdi3+0x46>
  8034a6:	66 90                	xchg   %ax,%ax
  8034a8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8034ac:	89 f9                	mov    %edi,%ecx
  8034ae:	d3 e2                	shl    %cl,%edx
  8034b0:	39 c2                	cmp    %eax,%edx
  8034b2:	73 e9                	jae    80349d <__udivdi3+0xe5>
  8034b4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8034b7:	31 ff                	xor    %edi,%edi
  8034b9:	e9 40 ff ff ff       	jmp    8033fe <__udivdi3+0x46>
  8034be:	66 90                	xchg   %ax,%ax
  8034c0:	31 c0                	xor    %eax,%eax
  8034c2:	e9 37 ff ff ff       	jmp    8033fe <__udivdi3+0x46>
  8034c7:	90                   	nop

008034c8 <__umoddi3>:
  8034c8:	55                   	push   %ebp
  8034c9:	57                   	push   %edi
  8034ca:	56                   	push   %esi
  8034cb:	53                   	push   %ebx
  8034cc:	83 ec 1c             	sub    $0x1c,%esp
  8034cf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8034d3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8034d7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8034db:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8034df:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8034e3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8034e7:	89 f3                	mov    %esi,%ebx
  8034e9:	89 fa                	mov    %edi,%edx
  8034eb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8034ef:	89 34 24             	mov    %esi,(%esp)
  8034f2:	85 c0                	test   %eax,%eax
  8034f4:	75 1a                	jne    803510 <__umoddi3+0x48>
  8034f6:	39 f7                	cmp    %esi,%edi
  8034f8:	0f 86 a2 00 00 00    	jbe    8035a0 <__umoddi3+0xd8>
  8034fe:	89 c8                	mov    %ecx,%eax
  803500:	89 f2                	mov    %esi,%edx
  803502:	f7 f7                	div    %edi
  803504:	89 d0                	mov    %edx,%eax
  803506:	31 d2                	xor    %edx,%edx
  803508:	83 c4 1c             	add    $0x1c,%esp
  80350b:	5b                   	pop    %ebx
  80350c:	5e                   	pop    %esi
  80350d:	5f                   	pop    %edi
  80350e:	5d                   	pop    %ebp
  80350f:	c3                   	ret    
  803510:	39 f0                	cmp    %esi,%eax
  803512:	0f 87 ac 00 00 00    	ja     8035c4 <__umoddi3+0xfc>
  803518:	0f bd e8             	bsr    %eax,%ebp
  80351b:	83 f5 1f             	xor    $0x1f,%ebp
  80351e:	0f 84 ac 00 00 00    	je     8035d0 <__umoddi3+0x108>
  803524:	bf 20 00 00 00       	mov    $0x20,%edi
  803529:	29 ef                	sub    %ebp,%edi
  80352b:	89 fe                	mov    %edi,%esi
  80352d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803531:	89 e9                	mov    %ebp,%ecx
  803533:	d3 e0                	shl    %cl,%eax
  803535:	89 d7                	mov    %edx,%edi
  803537:	89 f1                	mov    %esi,%ecx
  803539:	d3 ef                	shr    %cl,%edi
  80353b:	09 c7                	or     %eax,%edi
  80353d:	89 e9                	mov    %ebp,%ecx
  80353f:	d3 e2                	shl    %cl,%edx
  803541:	89 14 24             	mov    %edx,(%esp)
  803544:	89 d8                	mov    %ebx,%eax
  803546:	d3 e0                	shl    %cl,%eax
  803548:	89 c2                	mov    %eax,%edx
  80354a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80354e:	d3 e0                	shl    %cl,%eax
  803550:	89 44 24 04          	mov    %eax,0x4(%esp)
  803554:	8b 44 24 08          	mov    0x8(%esp),%eax
  803558:	89 f1                	mov    %esi,%ecx
  80355a:	d3 e8                	shr    %cl,%eax
  80355c:	09 d0                	or     %edx,%eax
  80355e:	d3 eb                	shr    %cl,%ebx
  803560:	89 da                	mov    %ebx,%edx
  803562:	f7 f7                	div    %edi
  803564:	89 d3                	mov    %edx,%ebx
  803566:	f7 24 24             	mull   (%esp)
  803569:	89 c6                	mov    %eax,%esi
  80356b:	89 d1                	mov    %edx,%ecx
  80356d:	39 d3                	cmp    %edx,%ebx
  80356f:	0f 82 87 00 00 00    	jb     8035fc <__umoddi3+0x134>
  803575:	0f 84 91 00 00 00    	je     80360c <__umoddi3+0x144>
  80357b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80357f:	29 f2                	sub    %esi,%edx
  803581:	19 cb                	sbb    %ecx,%ebx
  803583:	89 d8                	mov    %ebx,%eax
  803585:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803589:	d3 e0                	shl    %cl,%eax
  80358b:	89 e9                	mov    %ebp,%ecx
  80358d:	d3 ea                	shr    %cl,%edx
  80358f:	09 d0                	or     %edx,%eax
  803591:	89 e9                	mov    %ebp,%ecx
  803593:	d3 eb                	shr    %cl,%ebx
  803595:	89 da                	mov    %ebx,%edx
  803597:	83 c4 1c             	add    $0x1c,%esp
  80359a:	5b                   	pop    %ebx
  80359b:	5e                   	pop    %esi
  80359c:	5f                   	pop    %edi
  80359d:	5d                   	pop    %ebp
  80359e:	c3                   	ret    
  80359f:	90                   	nop
  8035a0:	89 fd                	mov    %edi,%ebp
  8035a2:	85 ff                	test   %edi,%edi
  8035a4:	75 0b                	jne    8035b1 <__umoddi3+0xe9>
  8035a6:	b8 01 00 00 00       	mov    $0x1,%eax
  8035ab:	31 d2                	xor    %edx,%edx
  8035ad:	f7 f7                	div    %edi
  8035af:	89 c5                	mov    %eax,%ebp
  8035b1:	89 f0                	mov    %esi,%eax
  8035b3:	31 d2                	xor    %edx,%edx
  8035b5:	f7 f5                	div    %ebp
  8035b7:	89 c8                	mov    %ecx,%eax
  8035b9:	f7 f5                	div    %ebp
  8035bb:	89 d0                	mov    %edx,%eax
  8035bd:	e9 44 ff ff ff       	jmp    803506 <__umoddi3+0x3e>
  8035c2:	66 90                	xchg   %ax,%ax
  8035c4:	89 c8                	mov    %ecx,%eax
  8035c6:	89 f2                	mov    %esi,%edx
  8035c8:	83 c4 1c             	add    $0x1c,%esp
  8035cb:	5b                   	pop    %ebx
  8035cc:	5e                   	pop    %esi
  8035cd:	5f                   	pop    %edi
  8035ce:	5d                   	pop    %ebp
  8035cf:	c3                   	ret    
  8035d0:	3b 04 24             	cmp    (%esp),%eax
  8035d3:	72 06                	jb     8035db <__umoddi3+0x113>
  8035d5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8035d9:	77 0f                	ja     8035ea <__umoddi3+0x122>
  8035db:	89 f2                	mov    %esi,%edx
  8035dd:	29 f9                	sub    %edi,%ecx
  8035df:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8035e3:	89 14 24             	mov    %edx,(%esp)
  8035e6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8035ea:	8b 44 24 04          	mov    0x4(%esp),%eax
  8035ee:	8b 14 24             	mov    (%esp),%edx
  8035f1:	83 c4 1c             	add    $0x1c,%esp
  8035f4:	5b                   	pop    %ebx
  8035f5:	5e                   	pop    %esi
  8035f6:	5f                   	pop    %edi
  8035f7:	5d                   	pop    %ebp
  8035f8:	c3                   	ret    
  8035f9:	8d 76 00             	lea    0x0(%esi),%esi
  8035fc:	2b 04 24             	sub    (%esp),%eax
  8035ff:	19 fa                	sbb    %edi,%edx
  803601:	89 d1                	mov    %edx,%ecx
  803603:	89 c6                	mov    %eax,%esi
  803605:	e9 71 ff ff ff       	jmp    80357b <__umoddi3+0xb3>
  80360a:	66 90                	xchg   %ax,%ax
  80360c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803610:	72 ea                	jb     8035fc <__umoddi3+0x134>
  803612:	89 d9                	mov    %ebx,%ecx
  803614:	e9 62 ff ff ff       	jmp    80357b <__umoddi3+0xb3>
