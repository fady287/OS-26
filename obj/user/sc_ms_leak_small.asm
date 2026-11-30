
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
  80004b:	e8 3c 23 00 00       	call   80238c <sys_lock_cons>
		{
			cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 a0 32 80 00       	push   $0x8032a0
  800058:	e8 02 0c 00 00       	call   800c5f <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 a2 32 80 00       	push   $0x8032a2
  800068:	e8 f2 0b 00 00       	call   800c5f <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 b8 32 80 00       	push   $0x8032b8
  800078:	e8 e2 0b 00 00       	call   800c5f <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 a2 32 80 00       	push   $0x8032a2
  800088:	e8 d2 0b 00 00       	call   800c5f <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 a0 32 80 00       	push   $0x8032a0
  800098:	e8 c2 0b 00 00       	call   800c5f <cprintf>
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
  8000c2:	68 d0 32 80 00       	push   $0x8032d0
  8000c7:	e8 93 0b 00 00       	call   800c5f <cprintf>
  8000cc:	83 c4 10             	add    $0x10,%esp
			//		cprintf("a) Ascending\n") ;
			//		cprintf("b) Descending\n") ;
			//		cprintf("c) Semi random\n");
			do
			{
				cprintf("Select: ") ;
  8000cf:	83 ec 0c             	sub    $0xc,%esp
  8000d2:	68 f2 32 80 00       	push   $0x8032f2
  8000d7:	e8 83 0b 00 00       	call   800c5f <cprintf>
  8000dc:	83 c4 10             	add    $0x10,%esp
				if (numOfRep == 1)
  8000df:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  8000e3:	75 16                	jne    8000fb <_main+0xc3>
				{
					Chose = 'a' ;
  8000e5:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
					cprintf("a) Ascending\n");
  8000e9:	83 ec 0c             	sub    $0xc,%esp
  8000ec:	68 fb 32 80 00       	push   $0x8032fb
  8000f1:	e8 69 0b 00 00       	call   800c5f <cprintf>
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
  800108:	68 09 33 80 00       	push   $0x803309
  80010d:	e8 4d 0b 00 00       	call   800c5f <cprintf>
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
  800127:	e8 7a 22 00 00       	call   8023a6 <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  80012c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80012f:	c1 e0 02             	shl    $0x2,%eax
  800132:	83 ec 0c             	sub    $0xc,%esp
  800135:	50                   	push   %eax
  800136:	e8 16 1c 00 00       	call   801d51 <malloc>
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
  8001b1:	e8 d6 21 00 00       	call   80238c <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001b6:	83 ec 0c             	sub    $0xc,%esp
  8001b9:	68 1c 33 80 00       	push   $0x80331c
  8001be:	e8 9c 0a 00 00       	call   800c5f <cprintf>
  8001c3:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8001c6:	e8 db 21 00 00       	call   8023a6 <sys_unlock_cons>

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
  8001e8:	68 50 33 80 00       	push   $0x803350
  8001ed:	6a 5c                	push   $0x5c
  8001ef:	68 72 33 80 00       	push   $0x803372
  8001f4:	e8 98 07 00 00       	call   800991 <_panic>
		else
		{
			sys_lock_cons();
  8001f9:	e8 8e 21 00 00       	call   80238c <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  8001fe:	83 ec 0c             	sub    $0xc,%esp
  800201:	68 8c 33 80 00       	push   $0x80338c
  800206:	e8 54 0a 00 00       	call   800c5f <cprintf>
  80020b:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  80020e:	83 ec 0c             	sub    $0xc,%esp
  800211:	68 c0 33 80 00       	push   $0x8033c0
  800216:	e8 44 0a 00 00       	call   800c5f <cprintf>
  80021b:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  80021e:	83 ec 0c             	sub    $0xc,%esp
  800221:	68 f4 33 80 00       	push   $0x8033f4
  800226:	e8 34 0a 00 00       	call   800c5f <cprintf>
  80022b:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  80022e:	e8 73 21 00 00       	call   8023a6 <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800233:	e8 54 21 00 00       	call   80238c <sys_lock_cons>
		{
			Chose = 0 ;
  800238:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  80023c:	eb 4a                	jmp    800288 <_main+0x250>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  80023e:	83 ec 0c             	sub    $0xc,%esp
  800241:	68 26 34 80 00       	push   $0x803426
  800246:	e8 14 0a 00 00       	call   800c5f <cprintf>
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
  800294:	e8 0d 21 00 00       	call   8023a6 <sys_unlock_cons>

	} while (Chose == 'y');
  800299:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  80029d:	0f 84 a5 fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002a3:	e8 64 24 00 00       	call   80270c <inctst>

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
  80043a:	68 a0 32 80 00       	push   $0x8032a0
  80043f:	e8 1b 08 00 00       	call   800c5f <cprintf>
  800444:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800447:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80044a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800451:	8b 45 08             	mov    0x8(%ebp),%eax
  800454:	01 d0                	add    %edx,%eax
  800456:	8b 00                	mov    (%eax),%eax
  800458:	83 ec 08             	sub    $0x8,%esp
  80045b:	50                   	push   %eax
  80045c:	68 44 34 80 00       	push   $0x803444
  800461:	e8 f9 07 00 00       	call   800c5f <cprintf>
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
  80048a:	68 49 34 80 00       	push   $0x803449
  80048f:	e8 cb 07 00 00       	call   800c5f <cprintf>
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
  800530:	e8 1c 18 00 00       	call   801d51 <malloc>
  800535:	83 c4 10             	add    $0x10,%esp
  800538:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  80053b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80053e:	c1 e0 02             	shl    $0x2,%eax
  800541:	83 ec 0c             	sub    $0xc,%esp
  800544:	50                   	push   %eax
  800545:	e8 07 18 00 00       	call   801d51 <malloc>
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
  800703:	e8 cc 1d 00 00       	call   8024d4 <sys_cputc>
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
  800714:	e8 5a 1c 00 00       	call   802373 <sys_cgetc>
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
  80073d:	e8 c2 1e 00 00       	call   802604 <sys_getenvindex>
  800742:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800745:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800748:	89 d0                	mov    %edx,%eax
  80074a:	c1 e0 03             	shl    $0x3,%eax
  80074d:	01 d0                	add    %edx,%eax
  80074f:	c1 e0 07             	shl    $0x7,%eax
  800752:	29 d0                	sub    %edx,%eax
  800754:	c1 e0 02             	shl    $0x2,%eax
  800757:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80075c:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800761:	a1 24 40 80 00       	mov    0x804024,%eax
  800766:	8a 40 10             	mov    0x10(%eax),%al
  800769:	84 c0                	test   %al,%al
  80076b:	74 0d                	je     80077a <libmain+0x49>
		binaryname = myEnv->prog_name;
  80076d:	a1 24 40 80 00       	mov    0x804024,%eax
  800772:	83 c0 10             	add    $0x10,%eax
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
  8007a2:	0f 84 b7 01 00 00    	je     80095f <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007a8:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007ae:	bb 8c 35 80 00       	mov    $0x80358c,%ebx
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
  8007e6:	e8 19 20 00 00       	call   802804 <sys_utilities>
  8007eb:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007ee:	e8 99 1b 00 00       	call   80238c <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007f3:	83 ec 0c             	sub    $0xc,%esp
  8007f6:	68 68 34 80 00       	push   $0x803468
  8007fb:	e8 5f 04 00 00       	call   800c5f <cprintf>
  800800:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800803:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800806:	85 c0                	test   %eax,%eax
  800808:	74 58                	je     800862 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80080a:	e8 13 20 00 00       	call   802822 <sys_get_optimal_num_faults>
  80080f:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800812:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800818:	bb f0 35 80 00       	mov    $0x8035f0,%ebx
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
  800845:	e8 ba 1f 00 00       	call   802804 <sys_utilities>
  80084a:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80084d:	83 ec 08             	sub    $0x8,%esp
  800850:	ff 75 dc             	pushl  -0x24(%ebp)
  800853:	68 90 34 80 00       	push   $0x803490
  800858:	e8 02 04 00 00       	call   800c5f <cprintf>
  80085d:	83 c4 10             	add    $0x10,%esp
  800860:	eb 59                	jmp    8008bb <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800862:	a1 24 40 80 00       	mov    0x804024,%eax
  800867:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  80086d:	a1 24 40 80 00       	mov    0x804024,%eax
  800872:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  800878:	83 ec 04             	sub    $0x4,%esp
  80087b:	52                   	push   %edx
  80087c:	50                   	push   %eax
  80087d:	68 b4 34 80 00       	push   $0x8034b4
  800882:	e8 d8 03 00 00       	call   800c5f <cprintf>
  800887:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80088a:	a1 24 40 80 00       	mov    0x804024,%eax
  80088f:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  800895:	a1 24 40 80 00       	mov    0x804024,%eax
  80089a:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  8008a0:	a1 24 40 80 00       	mov    0x804024,%eax
  8008a5:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8008ab:	51                   	push   %ecx
  8008ac:	52                   	push   %edx
  8008ad:	50                   	push   %eax
  8008ae:	68 dc 34 80 00       	push   $0x8034dc
  8008b3:	e8 a7 03 00 00       	call   800c5f <cprintf>
  8008b8:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8008bb:	a1 24 40 80 00       	mov    0x804024,%eax
  8008c0:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8008c6:	83 ec 08             	sub    $0x8,%esp
  8008c9:	50                   	push   %eax
  8008ca:	68 34 35 80 00       	push   $0x803534
  8008cf:	e8 8b 03 00 00       	call   800c5f <cprintf>
  8008d4:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8008d7:	83 ec 0c             	sub    $0xc,%esp
  8008da:	68 48 35 80 00       	push   $0x803548
  8008df:	e8 7b 03 00 00       	call   800c5f <cprintf>
  8008e4:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008e7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8008ee:	eb 28                	jmp    800918 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8008f0:	a1 24 40 80 00       	mov    0x804024,%eax
  8008f5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8008f8:	81 c2 74 04 00 00    	add    $0x474,%edx
  8008fe:	8b 04 90             	mov    (%eax,%edx,4),%eax
  800901:	83 ec 04             	sub    $0x4,%esp
  800904:	50                   	push   %eax
  800905:	ff 75 e4             	pushl  -0x1c(%ebp)
  800908:	68 5f 35 80 00       	push   $0x80355f
  80090d:	e8 4d 03 00 00       	call   800c5f <cprintf>
  800912:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800915:	ff 45 e4             	incl   -0x1c(%ebp)
  800918:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80091c:	7e d2                	jle    8008f0 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80091e:	83 ec 0c             	sub    $0xc,%esp
  800921:	68 6e 35 80 00       	push   $0x80356e
  800926:	e8 34 03 00 00       	call   800c5f <cprintf>
  80092b:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  80092e:	a1 24 40 80 00       	mov    0x804024,%eax
  800933:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800939:	83 ec 08             	sub    $0x8,%esp
  80093c:	50                   	push   %eax
  80093d:	68 72 35 80 00       	push   $0x803572
  800942:	e8 18 03 00 00       	call   800c5f <cprintf>
  800947:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80094a:	83 ec 0c             	sub    $0xc,%esp
  80094d:	68 68 34 80 00       	push   $0x803468
  800952:	e8 08 03 00 00       	call   800c5f <cprintf>
  800957:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80095a:	e8 47 1a 00 00       	call   8023a6 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80095f:	e8 1f 00 00 00       	call   800983 <exit>
}
  800964:	90                   	nop
  800965:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800968:	5b                   	pop    %ebx
  800969:	5e                   	pop    %esi
  80096a:	5f                   	pop    %edi
  80096b:	5d                   	pop    %ebp
  80096c:	c3                   	ret    

0080096d <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80096d:	55                   	push   %ebp
  80096e:	89 e5                	mov    %esp,%ebp
  800970:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800973:	83 ec 0c             	sub    $0xc,%esp
  800976:	6a 00                	push   $0x0
  800978:	e8 53 1c 00 00       	call   8025d0 <sys_destroy_env>
  80097d:	83 c4 10             	add    $0x10,%esp
}
  800980:	90                   	nop
  800981:	c9                   	leave  
  800982:	c3                   	ret    

00800983 <exit>:

void
exit(void)
{
  800983:	55                   	push   %ebp
  800984:	89 e5                	mov    %esp,%ebp
  800986:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800989:	e8 a8 1c 00 00       	call   802636 <sys_exit_env>
}
  80098e:	90                   	nop
  80098f:	c9                   	leave  
  800990:	c3                   	ret    

00800991 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800991:	55                   	push   %ebp
  800992:	89 e5                	mov    %esp,%ebp
  800994:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800997:	8d 45 10             	lea    0x10(%ebp),%eax
  80099a:	83 c0 04             	add    $0x4,%eax
  80099d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009a0:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8009a5:	85 c0                	test   %eax,%eax
  8009a7:	74 16                	je     8009bf <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009a9:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8009ae:	83 ec 08             	sub    $0x8,%esp
  8009b1:	50                   	push   %eax
  8009b2:	68 54 36 80 00       	push   $0x803654
  8009b7:	e8 a3 02 00 00       	call   800c5f <cprintf>
  8009bc:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009bf:	a1 04 40 80 00       	mov    0x804004,%eax
  8009c4:	83 ec 0c             	sub    $0xc,%esp
  8009c7:	ff 75 0c             	pushl  0xc(%ebp)
  8009ca:	ff 75 08             	pushl  0x8(%ebp)
  8009cd:	50                   	push   %eax
  8009ce:	68 5c 36 80 00       	push   $0x80365c
  8009d3:	6a 74                	push   $0x74
  8009d5:	e8 b2 02 00 00       	call   800c8c <cprintf_colored>
  8009da:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8009dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8009e0:	83 ec 08             	sub    $0x8,%esp
  8009e3:	ff 75 f4             	pushl  -0xc(%ebp)
  8009e6:	50                   	push   %eax
  8009e7:	e8 04 02 00 00       	call   800bf0 <vcprintf>
  8009ec:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8009ef:	83 ec 08             	sub    $0x8,%esp
  8009f2:	6a 00                	push   $0x0
  8009f4:	68 84 36 80 00       	push   $0x803684
  8009f9:	e8 f2 01 00 00       	call   800bf0 <vcprintf>
  8009fe:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a01:	e8 7d ff ff ff       	call   800983 <exit>

	// should not return here
	while (1) ;
  800a06:	eb fe                	jmp    800a06 <_panic+0x75>

00800a08 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a08:	55                   	push   %ebp
  800a09:	89 e5                	mov    %esp,%ebp
  800a0b:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a0e:	a1 24 40 80 00       	mov    0x804024,%eax
  800a13:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a19:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a1c:	39 c2                	cmp    %eax,%edx
  800a1e:	74 14                	je     800a34 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a20:	83 ec 04             	sub    $0x4,%esp
  800a23:	68 88 36 80 00       	push   $0x803688
  800a28:	6a 26                	push   $0x26
  800a2a:	68 d4 36 80 00       	push   $0x8036d4
  800a2f:	e8 5d ff ff ff       	call   800991 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a34:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a3b:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a42:	e9 c5 00 00 00       	jmp    800b0c <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a47:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a4a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a51:	8b 45 08             	mov    0x8(%ebp),%eax
  800a54:	01 d0                	add    %edx,%eax
  800a56:	8b 00                	mov    (%eax),%eax
  800a58:	85 c0                	test   %eax,%eax
  800a5a:	75 08                	jne    800a64 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a5c:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a5f:	e9 a5 00 00 00       	jmp    800b09 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a64:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a6b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a72:	eb 69                	jmp    800add <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a74:	a1 24 40 80 00       	mov    0x804024,%eax
  800a79:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800a7f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800a82:	89 d0                	mov    %edx,%eax
  800a84:	01 c0                	add    %eax,%eax
  800a86:	01 d0                	add    %edx,%eax
  800a88:	c1 e0 03             	shl    $0x3,%eax
  800a8b:	01 c8                	add    %ecx,%eax
  800a8d:	8a 40 04             	mov    0x4(%eax),%al
  800a90:	84 c0                	test   %al,%al
  800a92:	75 46                	jne    800ada <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800a94:	a1 24 40 80 00       	mov    0x804024,%eax
  800a99:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800a9f:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800aa2:	89 d0                	mov    %edx,%eax
  800aa4:	01 c0                	add    %eax,%eax
  800aa6:	01 d0                	add    %edx,%eax
  800aa8:	c1 e0 03             	shl    $0x3,%eax
  800aab:	01 c8                	add    %ecx,%eax
  800aad:	8b 00                	mov    (%eax),%eax
  800aaf:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800ab2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800ab5:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800aba:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800abc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800abf:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800ac6:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac9:	01 c8                	add    %ecx,%eax
  800acb:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800acd:	39 c2                	cmp    %eax,%edx
  800acf:	75 09                	jne    800ada <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800ad1:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800ad8:	eb 15                	jmp    800aef <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ada:	ff 45 e8             	incl   -0x18(%ebp)
  800add:	a1 24 40 80 00       	mov    0x804024,%eax
  800ae2:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800ae8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800aeb:	39 c2                	cmp    %eax,%edx
  800aed:	77 85                	ja     800a74 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800aef:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800af3:	75 14                	jne    800b09 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800af5:	83 ec 04             	sub    $0x4,%esp
  800af8:	68 e0 36 80 00       	push   $0x8036e0
  800afd:	6a 3a                	push   $0x3a
  800aff:	68 d4 36 80 00       	push   $0x8036d4
  800b04:	e8 88 fe ff ff       	call   800991 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b09:	ff 45 f0             	incl   -0x10(%ebp)
  800b0c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b0f:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b12:	0f 8c 2f ff ff ff    	jl     800a47 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b18:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b1f:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b26:	eb 26                	jmp    800b4e <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b28:	a1 24 40 80 00       	mov    0x804024,%eax
  800b2d:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b33:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b36:	89 d0                	mov    %edx,%eax
  800b38:	01 c0                	add    %eax,%eax
  800b3a:	01 d0                	add    %edx,%eax
  800b3c:	c1 e0 03             	shl    $0x3,%eax
  800b3f:	01 c8                	add    %ecx,%eax
  800b41:	8a 40 04             	mov    0x4(%eax),%al
  800b44:	3c 01                	cmp    $0x1,%al
  800b46:	75 03                	jne    800b4b <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b48:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b4b:	ff 45 e0             	incl   -0x20(%ebp)
  800b4e:	a1 24 40 80 00       	mov    0x804024,%eax
  800b53:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b59:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b5c:	39 c2                	cmp    %eax,%edx
  800b5e:	77 c8                	ja     800b28 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b60:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b63:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b66:	74 14                	je     800b7c <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b68:	83 ec 04             	sub    $0x4,%esp
  800b6b:	68 34 37 80 00       	push   $0x803734
  800b70:	6a 44                	push   $0x44
  800b72:	68 d4 36 80 00       	push   $0x8036d4
  800b77:	e8 15 fe ff ff       	call   800991 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800b7c:	90                   	nop
  800b7d:	c9                   	leave  
  800b7e:	c3                   	ret    

00800b7f <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800b7f:	55                   	push   %ebp
  800b80:	89 e5                	mov    %esp,%ebp
  800b82:	53                   	push   %ebx
  800b83:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800b86:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b89:	8b 00                	mov    (%eax),%eax
  800b8b:	8d 48 01             	lea    0x1(%eax),%ecx
  800b8e:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b91:	89 0a                	mov    %ecx,(%edx)
  800b93:	8b 55 08             	mov    0x8(%ebp),%edx
  800b96:	88 d1                	mov    %dl,%cl
  800b98:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b9b:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800b9f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba2:	8b 00                	mov    (%eax),%eax
  800ba4:	3d ff 00 00 00       	cmp    $0xff,%eax
  800ba9:	75 30                	jne    800bdb <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bab:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800bb1:	a0 40 40 80 00       	mov    0x804040,%al
  800bb6:	0f b6 c0             	movzbl %al,%eax
  800bb9:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bbc:	8b 09                	mov    (%ecx),%ecx
  800bbe:	89 cb                	mov    %ecx,%ebx
  800bc0:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bc3:	83 c1 08             	add    $0x8,%ecx
  800bc6:	52                   	push   %edx
  800bc7:	50                   	push   %eax
  800bc8:	53                   	push   %ebx
  800bc9:	51                   	push   %ecx
  800bca:	e8 79 17 00 00       	call   802348 <sys_cputs>
  800bcf:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bd2:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bd5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800bdb:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bde:	8b 40 04             	mov    0x4(%eax),%eax
  800be1:	8d 50 01             	lea    0x1(%eax),%edx
  800be4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be7:	89 50 04             	mov    %edx,0x4(%eax)
}
  800bea:	90                   	nop
  800beb:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800bee:	c9                   	leave  
  800bef:	c3                   	ret    

00800bf0 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800bf0:	55                   	push   %ebp
  800bf1:	89 e5                	mov    %esp,%ebp
  800bf3:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800bf9:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c00:	00 00 00 
	b.cnt = 0;
  800c03:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c0a:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c0d:	ff 75 0c             	pushl  0xc(%ebp)
  800c10:	ff 75 08             	pushl  0x8(%ebp)
  800c13:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c19:	50                   	push   %eax
  800c1a:	68 7f 0b 80 00       	push   $0x800b7f
  800c1f:	e8 5a 02 00 00       	call   800e7e <vprintfmt>
  800c24:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c27:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800c2d:	a0 40 40 80 00       	mov    0x804040,%al
  800c32:	0f b6 c0             	movzbl %al,%eax
  800c35:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c3b:	52                   	push   %edx
  800c3c:	50                   	push   %eax
  800c3d:	51                   	push   %ecx
  800c3e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c44:	83 c0 08             	add    $0x8,%eax
  800c47:	50                   	push   %eax
  800c48:	e8 fb 16 00 00       	call   802348 <sys_cputs>
  800c4d:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c50:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800c57:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c5d:	c9                   	leave  
  800c5e:	c3                   	ret    

00800c5f <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c5f:	55                   	push   %ebp
  800c60:	89 e5                	mov    %esp,%ebp
  800c62:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c65:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800c6c:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c6f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c72:	8b 45 08             	mov    0x8(%ebp),%eax
  800c75:	83 ec 08             	sub    $0x8,%esp
  800c78:	ff 75 f4             	pushl  -0xc(%ebp)
  800c7b:	50                   	push   %eax
  800c7c:	e8 6f ff ff ff       	call   800bf0 <vcprintf>
  800c81:	83 c4 10             	add    $0x10,%esp
  800c84:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800c87:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800c8a:	c9                   	leave  
  800c8b:	c3                   	ret    

00800c8c <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800c8c:	55                   	push   %ebp
  800c8d:	89 e5                	mov    %esp,%ebp
  800c8f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c92:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800c99:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9c:	c1 e0 08             	shl    $0x8,%eax
  800c9f:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800ca4:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ca7:	83 c0 04             	add    $0x4,%eax
  800caa:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cad:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb0:	83 ec 08             	sub    $0x8,%esp
  800cb3:	ff 75 f4             	pushl  -0xc(%ebp)
  800cb6:	50                   	push   %eax
  800cb7:	e8 34 ff ff ff       	call   800bf0 <vcprintf>
  800cbc:	83 c4 10             	add    $0x10,%esp
  800cbf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800cc2:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800cc9:	07 00 00 

	return cnt;
  800ccc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ccf:	c9                   	leave  
  800cd0:	c3                   	ret    

00800cd1 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800cd1:	55                   	push   %ebp
  800cd2:	89 e5                	mov    %esp,%ebp
  800cd4:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800cd7:	e8 b0 16 00 00       	call   80238c <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800cdc:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cdf:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800ce2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce5:	83 ec 08             	sub    $0x8,%esp
  800ce8:	ff 75 f4             	pushl  -0xc(%ebp)
  800ceb:	50                   	push   %eax
  800cec:	e8 ff fe ff ff       	call   800bf0 <vcprintf>
  800cf1:	83 c4 10             	add    $0x10,%esp
  800cf4:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800cf7:	e8 aa 16 00 00       	call   8023a6 <sys_unlock_cons>
	return cnt;
  800cfc:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cff:	c9                   	leave  
  800d00:	c3                   	ret    

00800d01 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d01:	55                   	push   %ebp
  800d02:	89 e5                	mov    %esp,%ebp
  800d04:	53                   	push   %ebx
  800d05:	83 ec 14             	sub    $0x14,%esp
  800d08:	8b 45 10             	mov    0x10(%ebp),%eax
  800d0b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d0e:	8b 45 14             	mov    0x14(%ebp),%eax
  800d11:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d14:	8b 45 18             	mov    0x18(%ebp),%eax
  800d17:	ba 00 00 00 00       	mov    $0x0,%edx
  800d1c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d1f:	77 55                	ja     800d76 <printnum+0x75>
  800d21:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d24:	72 05                	jb     800d2b <printnum+0x2a>
  800d26:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d29:	77 4b                	ja     800d76 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d2b:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d2e:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d31:	8b 45 18             	mov    0x18(%ebp),%eax
  800d34:	ba 00 00 00 00       	mov    $0x0,%edx
  800d39:	52                   	push   %edx
  800d3a:	50                   	push   %eax
  800d3b:	ff 75 f4             	pushl  -0xc(%ebp)
  800d3e:	ff 75 f0             	pushl  -0x10(%ebp)
  800d41:	e8 f6 22 00 00       	call   80303c <__udivdi3>
  800d46:	83 c4 10             	add    $0x10,%esp
  800d49:	83 ec 04             	sub    $0x4,%esp
  800d4c:	ff 75 20             	pushl  0x20(%ebp)
  800d4f:	53                   	push   %ebx
  800d50:	ff 75 18             	pushl  0x18(%ebp)
  800d53:	52                   	push   %edx
  800d54:	50                   	push   %eax
  800d55:	ff 75 0c             	pushl  0xc(%ebp)
  800d58:	ff 75 08             	pushl  0x8(%ebp)
  800d5b:	e8 a1 ff ff ff       	call   800d01 <printnum>
  800d60:	83 c4 20             	add    $0x20,%esp
  800d63:	eb 1a                	jmp    800d7f <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d65:	83 ec 08             	sub    $0x8,%esp
  800d68:	ff 75 0c             	pushl  0xc(%ebp)
  800d6b:	ff 75 20             	pushl  0x20(%ebp)
  800d6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d71:	ff d0                	call   *%eax
  800d73:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800d76:	ff 4d 1c             	decl   0x1c(%ebp)
  800d79:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800d7d:	7f e6                	jg     800d65 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800d7f:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800d82:	bb 00 00 00 00       	mov    $0x0,%ebx
  800d87:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d8a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d8d:	53                   	push   %ebx
  800d8e:	51                   	push   %ecx
  800d8f:	52                   	push   %edx
  800d90:	50                   	push   %eax
  800d91:	e8 b6 23 00 00       	call   80314c <__umoddi3>
  800d96:	83 c4 10             	add    $0x10,%esp
  800d99:	05 94 39 80 00       	add    $0x803994,%eax
  800d9e:	8a 00                	mov    (%eax),%al
  800da0:	0f be c0             	movsbl %al,%eax
  800da3:	83 ec 08             	sub    $0x8,%esp
  800da6:	ff 75 0c             	pushl  0xc(%ebp)
  800da9:	50                   	push   %eax
  800daa:	8b 45 08             	mov    0x8(%ebp),%eax
  800dad:	ff d0                	call   *%eax
  800daf:	83 c4 10             	add    $0x10,%esp
}
  800db2:	90                   	nop
  800db3:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800db6:	c9                   	leave  
  800db7:	c3                   	ret    

00800db8 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800db8:	55                   	push   %ebp
  800db9:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800dbb:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800dbf:	7e 1c                	jle    800ddd <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800dc1:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc4:	8b 00                	mov    (%eax),%eax
  800dc6:	8d 50 08             	lea    0x8(%eax),%edx
  800dc9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcc:	89 10                	mov    %edx,(%eax)
  800dce:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd1:	8b 00                	mov    (%eax),%eax
  800dd3:	83 e8 08             	sub    $0x8,%eax
  800dd6:	8b 50 04             	mov    0x4(%eax),%edx
  800dd9:	8b 00                	mov    (%eax),%eax
  800ddb:	eb 40                	jmp    800e1d <getuint+0x65>
	else if (lflag)
  800ddd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800de1:	74 1e                	je     800e01 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800de3:	8b 45 08             	mov    0x8(%ebp),%eax
  800de6:	8b 00                	mov    (%eax),%eax
  800de8:	8d 50 04             	lea    0x4(%eax),%edx
  800deb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dee:	89 10                	mov    %edx,(%eax)
  800df0:	8b 45 08             	mov    0x8(%ebp),%eax
  800df3:	8b 00                	mov    (%eax),%eax
  800df5:	83 e8 04             	sub    $0x4,%eax
  800df8:	8b 00                	mov    (%eax),%eax
  800dfa:	ba 00 00 00 00       	mov    $0x0,%edx
  800dff:	eb 1c                	jmp    800e1d <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e01:	8b 45 08             	mov    0x8(%ebp),%eax
  800e04:	8b 00                	mov    (%eax),%eax
  800e06:	8d 50 04             	lea    0x4(%eax),%edx
  800e09:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0c:	89 10                	mov    %edx,(%eax)
  800e0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e11:	8b 00                	mov    (%eax),%eax
  800e13:	83 e8 04             	sub    $0x4,%eax
  800e16:	8b 00                	mov    (%eax),%eax
  800e18:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e1d:	5d                   	pop    %ebp
  800e1e:	c3                   	ret    

00800e1f <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e1f:	55                   	push   %ebp
  800e20:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e22:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e26:	7e 1c                	jle    800e44 <getint+0x25>
		return va_arg(*ap, long long);
  800e28:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2b:	8b 00                	mov    (%eax),%eax
  800e2d:	8d 50 08             	lea    0x8(%eax),%edx
  800e30:	8b 45 08             	mov    0x8(%ebp),%eax
  800e33:	89 10                	mov    %edx,(%eax)
  800e35:	8b 45 08             	mov    0x8(%ebp),%eax
  800e38:	8b 00                	mov    (%eax),%eax
  800e3a:	83 e8 08             	sub    $0x8,%eax
  800e3d:	8b 50 04             	mov    0x4(%eax),%edx
  800e40:	8b 00                	mov    (%eax),%eax
  800e42:	eb 38                	jmp    800e7c <getint+0x5d>
	else if (lflag)
  800e44:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e48:	74 1a                	je     800e64 <getint+0x45>
		return va_arg(*ap, long);
  800e4a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4d:	8b 00                	mov    (%eax),%eax
  800e4f:	8d 50 04             	lea    0x4(%eax),%edx
  800e52:	8b 45 08             	mov    0x8(%ebp),%eax
  800e55:	89 10                	mov    %edx,(%eax)
  800e57:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5a:	8b 00                	mov    (%eax),%eax
  800e5c:	83 e8 04             	sub    $0x4,%eax
  800e5f:	8b 00                	mov    (%eax),%eax
  800e61:	99                   	cltd   
  800e62:	eb 18                	jmp    800e7c <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e64:	8b 45 08             	mov    0x8(%ebp),%eax
  800e67:	8b 00                	mov    (%eax),%eax
  800e69:	8d 50 04             	lea    0x4(%eax),%edx
  800e6c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6f:	89 10                	mov    %edx,(%eax)
  800e71:	8b 45 08             	mov    0x8(%ebp),%eax
  800e74:	8b 00                	mov    (%eax),%eax
  800e76:	83 e8 04             	sub    $0x4,%eax
  800e79:	8b 00                	mov    (%eax),%eax
  800e7b:	99                   	cltd   
}
  800e7c:	5d                   	pop    %ebp
  800e7d:	c3                   	ret    

00800e7e <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800e7e:	55                   	push   %ebp
  800e7f:	89 e5                	mov    %esp,%ebp
  800e81:	56                   	push   %esi
  800e82:	53                   	push   %ebx
  800e83:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800e86:	eb 17                	jmp    800e9f <vprintfmt+0x21>
			if (ch == '\0')
  800e88:	85 db                	test   %ebx,%ebx
  800e8a:	0f 84 c1 03 00 00    	je     801251 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800e90:	83 ec 08             	sub    $0x8,%esp
  800e93:	ff 75 0c             	pushl  0xc(%ebp)
  800e96:	53                   	push   %ebx
  800e97:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9a:	ff d0                	call   *%eax
  800e9c:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800e9f:	8b 45 10             	mov    0x10(%ebp),%eax
  800ea2:	8d 50 01             	lea    0x1(%eax),%edx
  800ea5:	89 55 10             	mov    %edx,0x10(%ebp)
  800ea8:	8a 00                	mov    (%eax),%al
  800eaa:	0f b6 d8             	movzbl %al,%ebx
  800ead:	83 fb 25             	cmp    $0x25,%ebx
  800eb0:	75 d6                	jne    800e88 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800eb2:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800eb6:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800ebd:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800ec4:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ecb:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800ed2:	8b 45 10             	mov    0x10(%ebp),%eax
  800ed5:	8d 50 01             	lea    0x1(%eax),%edx
  800ed8:	89 55 10             	mov    %edx,0x10(%ebp)
  800edb:	8a 00                	mov    (%eax),%al
  800edd:	0f b6 d8             	movzbl %al,%ebx
  800ee0:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800ee3:	83 f8 5b             	cmp    $0x5b,%eax
  800ee6:	0f 87 3d 03 00 00    	ja     801229 <vprintfmt+0x3ab>
  800eec:	8b 04 85 b8 39 80 00 	mov    0x8039b8(,%eax,4),%eax
  800ef3:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800ef5:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800ef9:	eb d7                	jmp    800ed2 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800efb:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800eff:	eb d1                	jmp    800ed2 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f01:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f08:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f0b:	89 d0                	mov    %edx,%eax
  800f0d:	c1 e0 02             	shl    $0x2,%eax
  800f10:	01 d0                	add    %edx,%eax
  800f12:	01 c0                	add    %eax,%eax
  800f14:	01 d8                	add    %ebx,%eax
  800f16:	83 e8 30             	sub    $0x30,%eax
  800f19:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f1c:	8b 45 10             	mov    0x10(%ebp),%eax
  800f1f:	8a 00                	mov    (%eax),%al
  800f21:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f24:	83 fb 2f             	cmp    $0x2f,%ebx
  800f27:	7e 3e                	jle    800f67 <vprintfmt+0xe9>
  800f29:	83 fb 39             	cmp    $0x39,%ebx
  800f2c:	7f 39                	jg     800f67 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f2e:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f31:	eb d5                	jmp    800f08 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f33:	8b 45 14             	mov    0x14(%ebp),%eax
  800f36:	83 c0 04             	add    $0x4,%eax
  800f39:	89 45 14             	mov    %eax,0x14(%ebp)
  800f3c:	8b 45 14             	mov    0x14(%ebp),%eax
  800f3f:	83 e8 04             	sub    $0x4,%eax
  800f42:	8b 00                	mov    (%eax),%eax
  800f44:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f47:	eb 1f                	jmp    800f68 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f49:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f4d:	79 83                	jns    800ed2 <vprintfmt+0x54>
				width = 0;
  800f4f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f56:	e9 77 ff ff ff       	jmp    800ed2 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f5b:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f62:	e9 6b ff ff ff       	jmp    800ed2 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f67:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f68:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f6c:	0f 89 60 ff ff ff    	jns    800ed2 <vprintfmt+0x54>
				width = precision, precision = -1;
  800f72:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f75:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800f78:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800f7f:	e9 4e ff ff ff       	jmp    800ed2 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800f84:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800f87:	e9 46 ff ff ff       	jmp    800ed2 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800f8c:	8b 45 14             	mov    0x14(%ebp),%eax
  800f8f:	83 c0 04             	add    $0x4,%eax
  800f92:	89 45 14             	mov    %eax,0x14(%ebp)
  800f95:	8b 45 14             	mov    0x14(%ebp),%eax
  800f98:	83 e8 04             	sub    $0x4,%eax
  800f9b:	8b 00                	mov    (%eax),%eax
  800f9d:	83 ec 08             	sub    $0x8,%esp
  800fa0:	ff 75 0c             	pushl  0xc(%ebp)
  800fa3:	50                   	push   %eax
  800fa4:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa7:	ff d0                	call   *%eax
  800fa9:	83 c4 10             	add    $0x10,%esp
			break;
  800fac:	e9 9b 02 00 00       	jmp    80124c <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fb1:	8b 45 14             	mov    0x14(%ebp),%eax
  800fb4:	83 c0 04             	add    $0x4,%eax
  800fb7:	89 45 14             	mov    %eax,0x14(%ebp)
  800fba:	8b 45 14             	mov    0x14(%ebp),%eax
  800fbd:	83 e8 04             	sub    $0x4,%eax
  800fc0:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800fc2:	85 db                	test   %ebx,%ebx
  800fc4:	79 02                	jns    800fc8 <vprintfmt+0x14a>
				err = -err;
  800fc6:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800fc8:	83 fb 64             	cmp    $0x64,%ebx
  800fcb:	7f 0b                	jg     800fd8 <vprintfmt+0x15a>
  800fcd:	8b 34 9d 00 38 80 00 	mov    0x803800(,%ebx,4),%esi
  800fd4:	85 f6                	test   %esi,%esi
  800fd6:	75 19                	jne    800ff1 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800fd8:	53                   	push   %ebx
  800fd9:	68 a5 39 80 00       	push   $0x8039a5
  800fde:	ff 75 0c             	pushl  0xc(%ebp)
  800fe1:	ff 75 08             	pushl  0x8(%ebp)
  800fe4:	e8 70 02 00 00       	call   801259 <printfmt>
  800fe9:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800fec:	e9 5b 02 00 00       	jmp    80124c <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ff1:	56                   	push   %esi
  800ff2:	68 ae 39 80 00       	push   $0x8039ae
  800ff7:	ff 75 0c             	pushl  0xc(%ebp)
  800ffa:	ff 75 08             	pushl  0x8(%ebp)
  800ffd:	e8 57 02 00 00       	call   801259 <printfmt>
  801002:	83 c4 10             	add    $0x10,%esp
			break;
  801005:	e9 42 02 00 00       	jmp    80124c <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80100a:	8b 45 14             	mov    0x14(%ebp),%eax
  80100d:	83 c0 04             	add    $0x4,%eax
  801010:	89 45 14             	mov    %eax,0x14(%ebp)
  801013:	8b 45 14             	mov    0x14(%ebp),%eax
  801016:	83 e8 04             	sub    $0x4,%eax
  801019:	8b 30                	mov    (%eax),%esi
  80101b:	85 f6                	test   %esi,%esi
  80101d:	75 05                	jne    801024 <vprintfmt+0x1a6>
				p = "(null)";
  80101f:	be b1 39 80 00       	mov    $0x8039b1,%esi
			if (width > 0 && padc != '-')
  801024:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801028:	7e 6d                	jle    801097 <vprintfmt+0x219>
  80102a:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80102e:	74 67                	je     801097 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801030:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801033:	83 ec 08             	sub    $0x8,%esp
  801036:	50                   	push   %eax
  801037:	56                   	push   %esi
  801038:	e8 1e 03 00 00       	call   80135b <strnlen>
  80103d:	83 c4 10             	add    $0x10,%esp
  801040:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801043:	eb 16                	jmp    80105b <vprintfmt+0x1dd>
					putch(padc, putdat);
  801045:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801049:	83 ec 08             	sub    $0x8,%esp
  80104c:	ff 75 0c             	pushl  0xc(%ebp)
  80104f:	50                   	push   %eax
  801050:	8b 45 08             	mov    0x8(%ebp),%eax
  801053:	ff d0                	call   *%eax
  801055:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801058:	ff 4d e4             	decl   -0x1c(%ebp)
  80105b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80105f:	7f e4                	jg     801045 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801061:	eb 34                	jmp    801097 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  801063:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801067:	74 1c                	je     801085 <vprintfmt+0x207>
  801069:	83 fb 1f             	cmp    $0x1f,%ebx
  80106c:	7e 05                	jle    801073 <vprintfmt+0x1f5>
  80106e:	83 fb 7e             	cmp    $0x7e,%ebx
  801071:	7e 12                	jle    801085 <vprintfmt+0x207>
					putch('?', putdat);
  801073:	83 ec 08             	sub    $0x8,%esp
  801076:	ff 75 0c             	pushl  0xc(%ebp)
  801079:	6a 3f                	push   $0x3f
  80107b:	8b 45 08             	mov    0x8(%ebp),%eax
  80107e:	ff d0                	call   *%eax
  801080:	83 c4 10             	add    $0x10,%esp
  801083:	eb 0f                	jmp    801094 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  801085:	83 ec 08             	sub    $0x8,%esp
  801088:	ff 75 0c             	pushl  0xc(%ebp)
  80108b:	53                   	push   %ebx
  80108c:	8b 45 08             	mov    0x8(%ebp),%eax
  80108f:	ff d0                	call   *%eax
  801091:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801094:	ff 4d e4             	decl   -0x1c(%ebp)
  801097:	89 f0                	mov    %esi,%eax
  801099:	8d 70 01             	lea    0x1(%eax),%esi
  80109c:	8a 00                	mov    (%eax),%al
  80109e:	0f be d8             	movsbl %al,%ebx
  8010a1:	85 db                	test   %ebx,%ebx
  8010a3:	74 24                	je     8010c9 <vprintfmt+0x24b>
  8010a5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010a9:	78 b8                	js     801063 <vprintfmt+0x1e5>
  8010ab:	ff 4d e0             	decl   -0x20(%ebp)
  8010ae:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010b2:	79 af                	jns    801063 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010b4:	eb 13                	jmp    8010c9 <vprintfmt+0x24b>
				putch(' ', putdat);
  8010b6:	83 ec 08             	sub    $0x8,%esp
  8010b9:	ff 75 0c             	pushl  0xc(%ebp)
  8010bc:	6a 20                	push   $0x20
  8010be:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c1:	ff d0                	call   *%eax
  8010c3:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010c6:	ff 4d e4             	decl   -0x1c(%ebp)
  8010c9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010cd:	7f e7                	jg     8010b6 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010cf:	e9 78 01 00 00       	jmp    80124c <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010d4:	83 ec 08             	sub    $0x8,%esp
  8010d7:	ff 75 e8             	pushl  -0x18(%ebp)
  8010da:	8d 45 14             	lea    0x14(%ebp),%eax
  8010dd:	50                   	push   %eax
  8010de:	e8 3c fd ff ff       	call   800e1f <getint>
  8010e3:	83 c4 10             	add    $0x10,%esp
  8010e6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010e9:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8010ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010ef:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010f2:	85 d2                	test   %edx,%edx
  8010f4:	79 23                	jns    801119 <vprintfmt+0x29b>
				putch('-', putdat);
  8010f6:	83 ec 08             	sub    $0x8,%esp
  8010f9:	ff 75 0c             	pushl  0xc(%ebp)
  8010fc:	6a 2d                	push   $0x2d
  8010fe:	8b 45 08             	mov    0x8(%ebp),%eax
  801101:	ff d0                	call   *%eax
  801103:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801106:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801109:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80110c:	f7 d8                	neg    %eax
  80110e:	83 d2 00             	adc    $0x0,%edx
  801111:	f7 da                	neg    %edx
  801113:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801116:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801119:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801120:	e9 bc 00 00 00       	jmp    8011e1 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801125:	83 ec 08             	sub    $0x8,%esp
  801128:	ff 75 e8             	pushl  -0x18(%ebp)
  80112b:	8d 45 14             	lea    0x14(%ebp),%eax
  80112e:	50                   	push   %eax
  80112f:	e8 84 fc ff ff       	call   800db8 <getuint>
  801134:	83 c4 10             	add    $0x10,%esp
  801137:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80113a:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80113d:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801144:	e9 98 00 00 00       	jmp    8011e1 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801149:	83 ec 08             	sub    $0x8,%esp
  80114c:	ff 75 0c             	pushl  0xc(%ebp)
  80114f:	6a 58                	push   $0x58
  801151:	8b 45 08             	mov    0x8(%ebp),%eax
  801154:	ff d0                	call   *%eax
  801156:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801159:	83 ec 08             	sub    $0x8,%esp
  80115c:	ff 75 0c             	pushl  0xc(%ebp)
  80115f:	6a 58                	push   $0x58
  801161:	8b 45 08             	mov    0x8(%ebp),%eax
  801164:	ff d0                	call   *%eax
  801166:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801169:	83 ec 08             	sub    $0x8,%esp
  80116c:	ff 75 0c             	pushl  0xc(%ebp)
  80116f:	6a 58                	push   $0x58
  801171:	8b 45 08             	mov    0x8(%ebp),%eax
  801174:	ff d0                	call   *%eax
  801176:	83 c4 10             	add    $0x10,%esp
			break;
  801179:	e9 ce 00 00 00       	jmp    80124c <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80117e:	83 ec 08             	sub    $0x8,%esp
  801181:	ff 75 0c             	pushl  0xc(%ebp)
  801184:	6a 30                	push   $0x30
  801186:	8b 45 08             	mov    0x8(%ebp),%eax
  801189:	ff d0                	call   *%eax
  80118b:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80118e:	83 ec 08             	sub    $0x8,%esp
  801191:	ff 75 0c             	pushl  0xc(%ebp)
  801194:	6a 78                	push   $0x78
  801196:	8b 45 08             	mov    0x8(%ebp),%eax
  801199:	ff d0                	call   *%eax
  80119b:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80119e:	8b 45 14             	mov    0x14(%ebp),%eax
  8011a1:	83 c0 04             	add    $0x4,%eax
  8011a4:	89 45 14             	mov    %eax,0x14(%ebp)
  8011a7:	8b 45 14             	mov    0x14(%ebp),%eax
  8011aa:	83 e8 04             	sub    $0x4,%eax
  8011ad:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011af:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011b2:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011b9:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011c0:	eb 1f                	jmp    8011e1 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011c2:	83 ec 08             	sub    $0x8,%esp
  8011c5:	ff 75 e8             	pushl  -0x18(%ebp)
  8011c8:	8d 45 14             	lea    0x14(%ebp),%eax
  8011cb:	50                   	push   %eax
  8011cc:	e8 e7 fb ff ff       	call   800db8 <getuint>
  8011d1:	83 c4 10             	add    $0x10,%esp
  8011d4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011d7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8011da:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8011e1:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8011e5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011e8:	83 ec 04             	sub    $0x4,%esp
  8011eb:	52                   	push   %edx
  8011ec:	ff 75 e4             	pushl  -0x1c(%ebp)
  8011ef:	50                   	push   %eax
  8011f0:	ff 75 f4             	pushl  -0xc(%ebp)
  8011f3:	ff 75 f0             	pushl  -0x10(%ebp)
  8011f6:	ff 75 0c             	pushl  0xc(%ebp)
  8011f9:	ff 75 08             	pushl  0x8(%ebp)
  8011fc:	e8 00 fb ff ff       	call   800d01 <printnum>
  801201:	83 c4 20             	add    $0x20,%esp
			break;
  801204:	eb 46                	jmp    80124c <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801206:	83 ec 08             	sub    $0x8,%esp
  801209:	ff 75 0c             	pushl  0xc(%ebp)
  80120c:	53                   	push   %ebx
  80120d:	8b 45 08             	mov    0x8(%ebp),%eax
  801210:	ff d0                	call   *%eax
  801212:	83 c4 10             	add    $0x10,%esp
			break;
  801215:	eb 35                	jmp    80124c <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801217:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  80121e:	eb 2c                	jmp    80124c <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801220:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801227:	eb 23                	jmp    80124c <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801229:	83 ec 08             	sub    $0x8,%esp
  80122c:	ff 75 0c             	pushl  0xc(%ebp)
  80122f:	6a 25                	push   $0x25
  801231:	8b 45 08             	mov    0x8(%ebp),%eax
  801234:	ff d0                	call   *%eax
  801236:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801239:	ff 4d 10             	decl   0x10(%ebp)
  80123c:	eb 03                	jmp    801241 <vprintfmt+0x3c3>
  80123e:	ff 4d 10             	decl   0x10(%ebp)
  801241:	8b 45 10             	mov    0x10(%ebp),%eax
  801244:	48                   	dec    %eax
  801245:	8a 00                	mov    (%eax),%al
  801247:	3c 25                	cmp    $0x25,%al
  801249:	75 f3                	jne    80123e <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80124b:	90                   	nop
		}
	}
  80124c:	e9 35 fc ff ff       	jmp    800e86 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801251:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801252:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801255:	5b                   	pop    %ebx
  801256:	5e                   	pop    %esi
  801257:	5d                   	pop    %ebp
  801258:	c3                   	ret    

00801259 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801259:	55                   	push   %ebp
  80125a:	89 e5                	mov    %esp,%ebp
  80125c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80125f:	8d 45 10             	lea    0x10(%ebp),%eax
  801262:	83 c0 04             	add    $0x4,%eax
  801265:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801268:	8b 45 10             	mov    0x10(%ebp),%eax
  80126b:	ff 75 f4             	pushl  -0xc(%ebp)
  80126e:	50                   	push   %eax
  80126f:	ff 75 0c             	pushl  0xc(%ebp)
  801272:	ff 75 08             	pushl  0x8(%ebp)
  801275:	e8 04 fc ff ff       	call   800e7e <vprintfmt>
  80127a:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80127d:	90                   	nop
  80127e:	c9                   	leave  
  80127f:	c3                   	ret    

00801280 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801280:	55                   	push   %ebp
  801281:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801283:	8b 45 0c             	mov    0xc(%ebp),%eax
  801286:	8b 40 08             	mov    0x8(%eax),%eax
  801289:	8d 50 01             	lea    0x1(%eax),%edx
  80128c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80128f:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801292:	8b 45 0c             	mov    0xc(%ebp),%eax
  801295:	8b 10                	mov    (%eax),%edx
  801297:	8b 45 0c             	mov    0xc(%ebp),%eax
  80129a:	8b 40 04             	mov    0x4(%eax),%eax
  80129d:	39 c2                	cmp    %eax,%edx
  80129f:	73 12                	jae    8012b3 <sprintputch+0x33>
		*b->buf++ = ch;
  8012a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a4:	8b 00                	mov    (%eax),%eax
  8012a6:	8d 48 01             	lea    0x1(%eax),%ecx
  8012a9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012ac:	89 0a                	mov    %ecx,(%edx)
  8012ae:	8b 55 08             	mov    0x8(%ebp),%edx
  8012b1:	88 10                	mov    %dl,(%eax)
}
  8012b3:	90                   	nop
  8012b4:	5d                   	pop    %ebp
  8012b5:	c3                   	ret    

008012b6 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012b6:	55                   	push   %ebp
  8012b7:	89 e5                	mov    %esp,%ebp
  8012b9:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bf:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cb:	01 d0                	add    %edx,%eax
  8012cd:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012d0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8012d7:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012db:	74 06                	je     8012e3 <vsnprintf+0x2d>
  8012dd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012e1:	7f 07                	jg     8012ea <vsnprintf+0x34>
		return -E_INVAL;
  8012e3:	b8 03 00 00 00       	mov    $0x3,%eax
  8012e8:	eb 20                	jmp    80130a <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8012ea:	ff 75 14             	pushl  0x14(%ebp)
  8012ed:	ff 75 10             	pushl  0x10(%ebp)
  8012f0:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8012f3:	50                   	push   %eax
  8012f4:	68 80 12 80 00       	push   $0x801280
  8012f9:	e8 80 fb ff ff       	call   800e7e <vprintfmt>
  8012fe:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801301:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801304:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801307:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80130a:	c9                   	leave  
  80130b:	c3                   	ret    

0080130c <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80130c:	55                   	push   %ebp
  80130d:	89 e5                	mov    %esp,%ebp
  80130f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801312:	8d 45 10             	lea    0x10(%ebp),%eax
  801315:	83 c0 04             	add    $0x4,%eax
  801318:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80131b:	8b 45 10             	mov    0x10(%ebp),%eax
  80131e:	ff 75 f4             	pushl  -0xc(%ebp)
  801321:	50                   	push   %eax
  801322:	ff 75 0c             	pushl  0xc(%ebp)
  801325:	ff 75 08             	pushl  0x8(%ebp)
  801328:	e8 89 ff ff ff       	call   8012b6 <vsnprintf>
  80132d:	83 c4 10             	add    $0x10,%esp
  801330:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801333:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801336:	c9                   	leave  
  801337:	c3                   	ret    

00801338 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801338:	55                   	push   %ebp
  801339:	89 e5                	mov    %esp,%ebp
  80133b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80133e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801345:	eb 06                	jmp    80134d <strlen+0x15>
		n++;
  801347:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80134a:	ff 45 08             	incl   0x8(%ebp)
  80134d:	8b 45 08             	mov    0x8(%ebp),%eax
  801350:	8a 00                	mov    (%eax),%al
  801352:	84 c0                	test   %al,%al
  801354:	75 f1                	jne    801347 <strlen+0xf>
		n++;
	return n;
  801356:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801359:	c9                   	leave  
  80135a:	c3                   	ret    

0080135b <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80135b:	55                   	push   %ebp
  80135c:	89 e5                	mov    %esp,%ebp
  80135e:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801361:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801368:	eb 09                	jmp    801373 <strnlen+0x18>
		n++;
  80136a:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80136d:	ff 45 08             	incl   0x8(%ebp)
  801370:	ff 4d 0c             	decl   0xc(%ebp)
  801373:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801377:	74 09                	je     801382 <strnlen+0x27>
  801379:	8b 45 08             	mov    0x8(%ebp),%eax
  80137c:	8a 00                	mov    (%eax),%al
  80137e:	84 c0                	test   %al,%al
  801380:	75 e8                	jne    80136a <strnlen+0xf>
		n++;
	return n;
  801382:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801385:	c9                   	leave  
  801386:	c3                   	ret    

00801387 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801387:	55                   	push   %ebp
  801388:	89 e5                	mov    %esp,%ebp
  80138a:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  80138d:	8b 45 08             	mov    0x8(%ebp),%eax
  801390:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801393:	90                   	nop
  801394:	8b 45 08             	mov    0x8(%ebp),%eax
  801397:	8d 50 01             	lea    0x1(%eax),%edx
  80139a:	89 55 08             	mov    %edx,0x8(%ebp)
  80139d:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013a0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013a3:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013a6:	8a 12                	mov    (%edx),%dl
  8013a8:	88 10                	mov    %dl,(%eax)
  8013aa:	8a 00                	mov    (%eax),%al
  8013ac:	84 c0                	test   %al,%al
  8013ae:	75 e4                	jne    801394 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8013b0:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013b3:	c9                   	leave  
  8013b4:	c3                   	ret    

008013b5 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8013b5:	55                   	push   %ebp
  8013b6:	89 e5                	mov    %esp,%ebp
  8013b8:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8013bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013be:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8013c1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013c8:	eb 1f                	jmp    8013e9 <strncpy+0x34>
		*dst++ = *src;
  8013ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cd:	8d 50 01             	lea    0x1(%eax),%edx
  8013d0:	89 55 08             	mov    %edx,0x8(%ebp)
  8013d3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013d6:	8a 12                	mov    (%edx),%dl
  8013d8:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8013da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013dd:	8a 00                	mov    (%eax),%al
  8013df:	84 c0                	test   %al,%al
  8013e1:	74 03                	je     8013e6 <strncpy+0x31>
			src++;
  8013e3:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8013e6:	ff 45 fc             	incl   -0x4(%ebp)
  8013e9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013ec:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013ef:	72 d9                	jb     8013ca <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8013f1:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013f4:	c9                   	leave  
  8013f5:	c3                   	ret    

008013f6 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8013f6:	55                   	push   %ebp
  8013f7:	89 e5                	mov    %esp,%ebp
  8013f9:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8013fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ff:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801402:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801406:	74 30                	je     801438 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801408:	eb 16                	jmp    801420 <strlcpy+0x2a>
			*dst++ = *src++;
  80140a:	8b 45 08             	mov    0x8(%ebp),%eax
  80140d:	8d 50 01             	lea    0x1(%eax),%edx
  801410:	89 55 08             	mov    %edx,0x8(%ebp)
  801413:	8b 55 0c             	mov    0xc(%ebp),%edx
  801416:	8d 4a 01             	lea    0x1(%edx),%ecx
  801419:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80141c:	8a 12                	mov    (%edx),%dl
  80141e:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801420:	ff 4d 10             	decl   0x10(%ebp)
  801423:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801427:	74 09                	je     801432 <strlcpy+0x3c>
  801429:	8b 45 0c             	mov    0xc(%ebp),%eax
  80142c:	8a 00                	mov    (%eax),%al
  80142e:	84 c0                	test   %al,%al
  801430:	75 d8                	jne    80140a <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801432:	8b 45 08             	mov    0x8(%ebp),%eax
  801435:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801438:	8b 55 08             	mov    0x8(%ebp),%edx
  80143b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80143e:	29 c2                	sub    %eax,%edx
  801440:	89 d0                	mov    %edx,%eax
}
  801442:	c9                   	leave  
  801443:	c3                   	ret    

00801444 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801444:	55                   	push   %ebp
  801445:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801447:	eb 06                	jmp    80144f <strcmp+0xb>
		p++, q++;
  801449:	ff 45 08             	incl   0x8(%ebp)
  80144c:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80144f:	8b 45 08             	mov    0x8(%ebp),%eax
  801452:	8a 00                	mov    (%eax),%al
  801454:	84 c0                	test   %al,%al
  801456:	74 0e                	je     801466 <strcmp+0x22>
  801458:	8b 45 08             	mov    0x8(%ebp),%eax
  80145b:	8a 10                	mov    (%eax),%dl
  80145d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801460:	8a 00                	mov    (%eax),%al
  801462:	38 c2                	cmp    %al,%dl
  801464:	74 e3                	je     801449 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801466:	8b 45 08             	mov    0x8(%ebp),%eax
  801469:	8a 00                	mov    (%eax),%al
  80146b:	0f b6 d0             	movzbl %al,%edx
  80146e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801471:	8a 00                	mov    (%eax),%al
  801473:	0f b6 c0             	movzbl %al,%eax
  801476:	29 c2                	sub    %eax,%edx
  801478:	89 d0                	mov    %edx,%eax
}
  80147a:	5d                   	pop    %ebp
  80147b:	c3                   	ret    

0080147c <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80147c:	55                   	push   %ebp
  80147d:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80147f:	eb 09                	jmp    80148a <strncmp+0xe>
		n--, p++, q++;
  801481:	ff 4d 10             	decl   0x10(%ebp)
  801484:	ff 45 08             	incl   0x8(%ebp)
  801487:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80148a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80148e:	74 17                	je     8014a7 <strncmp+0x2b>
  801490:	8b 45 08             	mov    0x8(%ebp),%eax
  801493:	8a 00                	mov    (%eax),%al
  801495:	84 c0                	test   %al,%al
  801497:	74 0e                	je     8014a7 <strncmp+0x2b>
  801499:	8b 45 08             	mov    0x8(%ebp),%eax
  80149c:	8a 10                	mov    (%eax),%dl
  80149e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a1:	8a 00                	mov    (%eax),%al
  8014a3:	38 c2                	cmp    %al,%dl
  8014a5:	74 da                	je     801481 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014a7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014ab:	75 07                	jne    8014b4 <strncmp+0x38>
		return 0;
  8014ad:	b8 00 00 00 00       	mov    $0x0,%eax
  8014b2:	eb 14                	jmp    8014c8 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8014b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b7:	8a 00                	mov    (%eax),%al
  8014b9:	0f b6 d0             	movzbl %al,%edx
  8014bc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014bf:	8a 00                	mov    (%eax),%al
  8014c1:	0f b6 c0             	movzbl %al,%eax
  8014c4:	29 c2                	sub    %eax,%edx
  8014c6:	89 d0                	mov    %edx,%eax
}
  8014c8:	5d                   	pop    %ebp
  8014c9:	c3                   	ret    

008014ca <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8014ca:	55                   	push   %ebp
  8014cb:	89 e5                	mov    %esp,%ebp
  8014cd:	83 ec 04             	sub    $0x4,%esp
  8014d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d3:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8014d6:	eb 12                	jmp    8014ea <strchr+0x20>
		if (*s == c)
  8014d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014db:	8a 00                	mov    (%eax),%al
  8014dd:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8014e0:	75 05                	jne    8014e7 <strchr+0x1d>
			return (char *) s;
  8014e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e5:	eb 11                	jmp    8014f8 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8014e7:	ff 45 08             	incl   0x8(%ebp)
  8014ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ed:	8a 00                	mov    (%eax),%al
  8014ef:	84 c0                	test   %al,%al
  8014f1:	75 e5                	jne    8014d8 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8014f3:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8014f8:	c9                   	leave  
  8014f9:	c3                   	ret    

008014fa <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8014fa:	55                   	push   %ebp
  8014fb:	89 e5                	mov    %esp,%ebp
  8014fd:	83 ec 04             	sub    $0x4,%esp
  801500:	8b 45 0c             	mov    0xc(%ebp),%eax
  801503:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801506:	eb 0d                	jmp    801515 <strfind+0x1b>
		if (*s == c)
  801508:	8b 45 08             	mov    0x8(%ebp),%eax
  80150b:	8a 00                	mov    (%eax),%al
  80150d:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801510:	74 0e                	je     801520 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801512:	ff 45 08             	incl   0x8(%ebp)
  801515:	8b 45 08             	mov    0x8(%ebp),%eax
  801518:	8a 00                	mov    (%eax),%al
  80151a:	84 c0                	test   %al,%al
  80151c:	75 ea                	jne    801508 <strfind+0xe>
  80151e:	eb 01                	jmp    801521 <strfind+0x27>
		if (*s == c)
			break;
  801520:	90                   	nop
	return (char *) s;
  801521:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801524:	c9                   	leave  
  801525:	c3                   	ret    

00801526 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801526:	55                   	push   %ebp
  801527:	89 e5                	mov    %esp,%ebp
  801529:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80152c:	8b 45 08             	mov    0x8(%ebp),%eax
  80152f:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801532:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801536:	76 63                	jbe    80159b <memset+0x75>
		uint64 data_block = c;
  801538:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153b:	99                   	cltd   
  80153c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80153f:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801542:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801545:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801548:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80154c:	c1 e0 08             	shl    $0x8,%eax
  80154f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801552:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801555:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801558:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80155b:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80155f:	c1 e0 10             	shl    $0x10,%eax
  801562:	09 45 f0             	or     %eax,-0x10(%ebp)
  801565:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801568:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80156b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80156e:	89 c2                	mov    %eax,%edx
  801570:	b8 00 00 00 00       	mov    $0x0,%eax
  801575:	09 45 f0             	or     %eax,-0x10(%ebp)
  801578:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80157b:	eb 18                	jmp    801595 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80157d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801580:	8d 41 08             	lea    0x8(%ecx),%eax
  801583:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801586:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801589:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80158c:	89 01                	mov    %eax,(%ecx)
  80158e:	89 51 04             	mov    %edx,0x4(%ecx)
  801591:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801595:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801599:	77 e2                	ja     80157d <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80159b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80159f:	74 23                	je     8015c4 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015a1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015a4:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015a7:	eb 0e                	jmp    8015b7 <memset+0x91>
			*p8++ = (uint8)c;
  8015a9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015ac:	8d 50 01             	lea    0x1(%eax),%edx
  8015af:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8015b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015b5:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8015b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8015ba:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015bd:	89 55 10             	mov    %edx,0x10(%ebp)
  8015c0:	85 c0                	test   %eax,%eax
  8015c2:	75 e5                	jne    8015a9 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8015c4:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015c7:	c9                   	leave  
  8015c8:	c3                   	ret    

008015c9 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8015c9:	55                   	push   %ebp
  8015ca:	89 e5                	mov    %esp,%ebp
  8015cc:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8015cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015d2:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8015d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8015db:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015df:	76 24                	jbe    801605 <memcpy+0x3c>
		while(n >= 8){
  8015e1:	eb 1c                	jmp    8015ff <memcpy+0x36>
			*d64 = *s64;
  8015e3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015e6:	8b 50 04             	mov    0x4(%eax),%edx
  8015e9:	8b 00                	mov    (%eax),%eax
  8015eb:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8015ee:	89 01                	mov    %eax,(%ecx)
  8015f0:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8015f3:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8015f7:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8015fb:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8015ff:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801603:	77 de                	ja     8015e3 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801605:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801609:	74 31                	je     80163c <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80160b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80160e:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801611:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801614:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801617:	eb 16                	jmp    80162f <memcpy+0x66>
			*d8++ = *s8++;
  801619:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80161c:	8d 50 01             	lea    0x1(%eax),%edx
  80161f:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801622:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801625:	8d 4a 01             	lea    0x1(%edx),%ecx
  801628:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80162b:	8a 12                	mov    (%edx),%dl
  80162d:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80162f:	8b 45 10             	mov    0x10(%ebp),%eax
  801632:	8d 50 ff             	lea    -0x1(%eax),%edx
  801635:	89 55 10             	mov    %edx,0x10(%ebp)
  801638:	85 c0                	test   %eax,%eax
  80163a:	75 dd                	jne    801619 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80163c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80163f:	c9                   	leave  
  801640:	c3                   	ret    

00801641 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801641:	55                   	push   %ebp
  801642:	89 e5                	mov    %esp,%ebp
  801644:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801647:	8b 45 0c             	mov    0xc(%ebp),%eax
  80164a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80164d:	8b 45 08             	mov    0x8(%ebp),%eax
  801650:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801653:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801656:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801659:	73 50                	jae    8016ab <memmove+0x6a>
  80165b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80165e:	8b 45 10             	mov    0x10(%ebp),%eax
  801661:	01 d0                	add    %edx,%eax
  801663:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801666:	76 43                	jbe    8016ab <memmove+0x6a>
		s += n;
  801668:	8b 45 10             	mov    0x10(%ebp),%eax
  80166b:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80166e:	8b 45 10             	mov    0x10(%ebp),%eax
  801671:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801674:	eb 10                	jmp    801686 <memmove+0x45>
			*--d = *--s;
  801676:	ff 4d f8             	decl   -0x8(%ebp)
  801679:	ff 4d fc             	decl   -0x4(%ebp)
  80167c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80167f:	8a 10                	mov    (%eax),%dl
  801681:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801684:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801686:	8b 45 10             	mov    0x10(%ebp),%eax
  801689:	8d 50 ff             	lea    -0x1(%eax),%edx
  80168c:	89 55 10             	mov    %edx,0x10(%ebp)
  80168f:	85 c0                	test   %eax,%eax
  801691:	75 e3                	jne    801676 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801693:	eb 23                	jmp    8016b8 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801695:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801698:	8d 50 01             	lea    0x1(%eax),%edx
  80169b:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80169e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016a1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016a4:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016a7:	8a 12                	mov    (%edx),%dl
  8016a9:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016ab:	8b 45 10             	mov    0x10(%ebp),%eax
  8016ae:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016b1:	89 55 10             	mov    %edx,0x10(%ebp)
  8016b4:	85 c0                	test   %eax,%eax
  8016b6:	75 dd                	jne    801695 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8016b8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016bb:	c9                   	leave  
  8016bc:	c3                   	ret    

008016bd <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8016bd:	55                   	push   %ebp
  8016be:	89 e5                	mov    %esp,%ebp
  8016c0:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8016c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8016c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016cc:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8016cf:	eb 2a                	jmp    8016fb <memcmp+0x3e>
		if (*s1 != *s2)
  8016d1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016d4:	8a 10                	mov    (%eax),%dl
  8016d6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016d9:	8a 00                	mov    (%eax),%al
  8016db:	38 c2                	cmp    %al,%dl
  8016dd:	74 16                	je     8016f5 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8016df:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016e2:	8a 00                	mov    (%eax),%al
  8016e4:	0f b6 d0             	movzbl %al,%edx
  8016e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016ea:	8a 00                	mov    (%eax),%al
  8016ec:	0f b6 c0             	movzbl %al,%eax
  8016ef:	29 c2                	sub    %eax,%edx
  8016f1:	89 d0                	mov    %edx,%eax
  8016f3:	eb 18                	jmp    80170d <memcmp+0x50>
		s1++, s2++;
  8016f5:	ff 45 fc             	incl   -0x4(%ebp)
  8016f8:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8016fb:	8b 45 10             	mov    0x10(%ebp),%eax
  8016fe:	8d 50 ff             	lea    -0x1(%eax),%edx
  801701:	89 55 10             	mov    %edx,0x10(%ebp)
  801704:	85 c0                	test   %eax,%eax
  801706:	75 c9                	jne    8016d1 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801708:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80170d:	c9                   	leave  
  80170e:	c3                   	ret    

0080170f <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80170f:	55                   	push   %ebp
  801710:	89 e5                	mov    %esp,%ebp
  801712:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801715:	8b 55 08             	mov    0x8(%ebp),%edx
  801718:	8b 45 10             	mov    0x10(%ebp),%eax
  80171b:	01 d0                	add    %edx,%eax
  80171d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801720:	eb 15                	jmp    801737 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801722:	8b 45 08             	mov    0x8(%ebp),%eax
  801725:	8a 00                	mov    (%eax),%al
  801727:	0f b6 d0             	movzbl %al,%edx
  80172a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80172d:	0f b6 c0             	movzbl %al,%eax
  801730:	39 c2                	cmp    %eax,%edx
  801732:	74 0d                	je     801741 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801734:	ff 45 08             	incl   0x8(%ebp)
  801737:	8b 45 08             	mov    0x8(%ebp),%eax
  80173a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80173d:	72 e3                	jb     801722 <memfind+0x13>
  80173f:	eb 01                	jmp    801742 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801741:	90                   	nop
	return (void *) s;
  801742:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801745:	c9                   	leave  
  801746:	c3                   	ret    

00801747 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801747:	55                   	push   %ebp
  801748:	89 e5                	mov    %esp,%ebp
  80174a:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80174d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801754:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80175b:	eb 03                	jmp    801760 <strtol+0x19>
		s++;
  80175d:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801760:	8b 45 08             	mov    0x8(%ebp),%eax
  801763:	8a 00                	mov    (%eax),%al
  801765:	3c 20                	cmp    $0x20,%al
  801767:	74 f4                	je     80175d <strtol+0x16>
  801769:	8b 45 08             	mov    0x8(%ebp),%eax
  80176c:	8a 00                	mov    (%eax),%al
  80176e:	3c 09                	cmp    $0x9,%al
  801770:	74 eb                	je     80175d <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801772:	8b 45 08             	mov    0x8(%ebp),%eax
  801775:	8a 00                	mov    (%eax),%al
  801777:	3c 2b                	cmp    $0x2b,%al
  801779:	75 05                	jne    801780 <strtol+0x39>
		s++;
  80177b:	ff 45 08             	incl   0x8(%ebp)
  80177e:	eb 13                	jmp    801793 <strtol+0x4c>
	else if (*s == '-')
  801780:	8b 45 08             	mov    0x8(%ebp),%eax
  801783:	8a 00                	mov    (%eax),%al
  801785:	3c 2d                	cmp    $0x2d,%al
  801787:	75 0a                	jne    801793 <strtol+0x4c>
		s++, neg = 1;
  801789:	ff 45 08             	incl   0x8(%ebp)
  80178c:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801793:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801797:	74 06                	je     80179f <strtol+0x58>
  801799:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80179d:	75 20                	jne    8017bf <strtol+0x78>
  80179f:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a2:	8a 00                	mov    (%eax),%al
  8017a4:	3c 30                	cmp    $0x30,%al
  8017a6:	75 17                	jne    8017bf <strtol+0x78>
  8017a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ab:	40                   	inc    %eax
  8017ac:	8a 00                	mov    (%eax),%al
  8017ae:	3c 78                	cmp    $0x78,%al
  8017b0:	75 0d                	jne    8017bf <strtol+0x78>
		s += 2, base = 16;
  8017b2:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8017b6:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8017bd:	eb 28                	jmp    8017e7 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8017bf:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017c3:	75 15                	jne    8017da <strtol+0x93>
  8017c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c8:	8a 00                	mov    (%eax),%al
  8017ca:	3c 30                	cmp    $0x30,%al
  8017cc:	75 0c                	jne    8017da <strtol+0x93>
		s++, base = 8;
  8017ce:	ff 45 08             	incl   0x8(%ebp)
  8017d1:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8017d8:	eb 0d                	jmp    8017e7 <strtol+0xa0>
	else if (base == 0)
  8017da:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017de:	75 07                	jne    8017e7 <strtol+0xa0>
		base = 10;
  8017e0:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8017e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ea:	8a 00                	mov    (%eax),%al
  8017ec:	3c 2f                	cmp    $0x2f,%al
  8017ee:	7e 19                	jle    801809 <strtol+0xc2>
  8017f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f3:	8a 00                	mov    (%eax),%al
  8017f5:	3c 39                	cmp    $0x39,%al
  8017f7:	7f 10                	jg     801809 <strtol+0xc2>
			dig = *s - '0';
  8017f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017fc:	8a 00                	mov    (%eax),%al
  8017fe:	0f be c0             	movsbl %al,%eax
  801801:	83 e8 30             	sub    $0x30,%eax
  801804:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801807:	eb 42                	jmp    80184b <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801809:	8b 45 08             	mov    0x8(%ebp),%eax
  80180c:	8a 00                	mov    (%eax),%al
  80180e:	3c 60                	cmp    $0x60,%al
  801810:	7e 19                	jle    80182b <strtol+0xe4>
  801812:	8b 45 08             	mov    0x8(%ebp),%eax
  801815:	8a 00                	mov    (%eax),%al
  801817:	3c 7a                	cmp    $0x7a,%al
  801819:	7f 10                	jg     80182b <strtol+0xe4>
			dig = *s - 'a' + 10;
  80181b:	8b 45 08             	mov    0x8(%ebp),%eax
  80181e:	8a 00                	mov    (%eax),%al
  801820:	0f be c0             	movsbl %al,%eax
  801823:	83 e8 57             	sub    $0x57,%eax
  801826:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801829:	eb 20                	jmp    80184b <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80182b:	8b 45 08             	mov    0x8(%ebp),%eax
  80182e:	8a 00                	mov    (%eax),%al
  801830:	3c 40                	cmp    $0x40,%al
  801832:	7e 39                	jle    80186d <strtol+0x126>
  801834:	8b 45 08             	mov    0x8(%ebp),%eax
  801837:	8a 00                	mov    (%eax),%al
  801839:	3c 5a                	cmp    $0x5a,%al
  80183b:	7f 30                	jg     80186d <strtol+0x126>
			dig = *s - 'A' + 10;
  80183d:	8b 45 08             	mov    0x8(%ebp),%eax
  801840:	8a 00                	mov    (%eax),%al
  801842:	0f be c0             	movsbl %al,%eax
  801845:	83 e8 37             	sub    $0x37,%eax
  801848:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80184b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80184e:	3b 45 10             	cmp    0x10(%ebp),%eax
  801851:	7d 19                	jge    80186c <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801853:	ff 45 08             	incl   0x8(%ebp)
  801856:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801859:	0f af 45 10          	imul   0x10(%ebp),%eax
  80185d:	89 c2                	mov    %eax,%edx
  80185f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801862:	01 d0                	add    %edx,%eax
  801864:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801867:	e9 7b ff ff ff       	jmp    8017e7 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80186c:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80186d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801871:	74 08                	je     80187b <strtol+0x134>
		*endptr = (char *) s;
  801873:	8b 45 0c             	mov    0xc(%ebp),%eax
  801876:	8b 55 08             	mov    0x8(%ebp),%edx
  801879:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80187b:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80187f:	74 07                	je     801888 <strtol+0x141>
  801881:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801884:	f7 d8                	neg    %eax
  801886:	eb 03                	jmp    80188b <strtol+0x144>
  801888:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80188b:	c9                   	leave  
  80188c:	c3                   	ret    

0080188d <ltostr>:

void
ltostr(long value, char *str)
{
  80188d:	55                   	push   %ebp
  80188e:	89 e5                	mov    %esp,%ebp
  801890:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801893:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80189a:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018a1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018a5:	79 13                	jns    8018ba <ltostr+0x2d>
	{
		neg = 1;
  8018a7:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8018ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018b1:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8018b4:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8018b7:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8018ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8018bd:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8018c2:	99                   	cltd   
  8018c3:	f7 f9                	idiv   %ecx
  8018c5:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8018c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018cb:	8d 50 01             	lea    0x1(%eax),%edx
  8018ce:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018d1:	89 c2                	mov    %eax,%edx
  8018d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018d6:	01 d0                	add    %edx,%eax
  8018d8:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8018db:	83 c2 30             	add    $0x30,%edx
  8018de:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8018e0:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8018e3:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8018e8:	f7 e9                	imul   %ecx
  8018ea:	c1 fa 02             	sar    $0x2,%edx
  8018ed:	89 c8                	mov    %ecx,%eax
  8018ef:	c1 f8 1f             	sar    $0x1f,%eax
  8018f2:	29 c2                	sub    %eax,%edx
  8018f4:	89 d0                	mov    %edx,%eax
  8018f6:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8018f9:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018fd:	75 bb                	jne    8018ba <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8018ff:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801906:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801909:	48                   	dec    %eax
  80190a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80190d:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801911:	74 3d                	je     801950 <ltostr+0xc3>
		start = 1 ;
  801913:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80191a:	eb 34                	jmp    801950 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80191c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80191f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801922:	01 d0                	add    %edx,%eax
  801924:	8a 00                	mov    (%eax),%al
  801926:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801929:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80192c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80192f:	01 c2                	add    %eax,%edx
  801931:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801934:	8b 45 0c             	mov    0xc(%ebp),%eax
  801937:	01 c8                	add    %ecx,%eax
  801939:	8a 00                	mov    (%eax),%al
  80193b:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80193d:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801940:	8b 45 0c             	mov    0xc(%ebp),%eax
  801943:	01 c2                	add    %eax,%edx
  801945:	8a 45 eb             	mov    -0x15(%ebp),%al
  801948:	88 02                	mov    %al,(%edx)
		start++ ;
  80194a:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80194d:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801950:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801953:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801956:	7c c4                	jl     80191c <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801958:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80195b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80195e:	01 d0                	add    %edx,%eax
  801960:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801963:	90                   	nop
  801964:	c9                   	leave  
  801965:	c3                   	ret    

00801966 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801966:	55                   	push   %ebp
  801967:	89 e5                	mov    %esp,%ebp
  801969:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80196c:	ff 75 08             	pushl  0x8(%ebp)
  80196f:	e8 c4 f9 ff ff       	call   801338 <strlen>
  801974:	83 c4 04             	add    $0x4,%esp
  801977:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80197a:	ff 75 0c             	pushl  0xc(%ebp)
  80197d:	e8 b6 f9 ff ff       	call   801338 <strlen>
  801982:	83 c4 04             	add    $0x4,%esp
  801985:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801988:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80198f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801996:	eb 17                	jmp    8019af <strcconcat+0x49>
		final[s] = str1[s] ;
  801998:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80199b:	8b 45 10             	mov    0x10(%ebp),%eax
  80199e:	01 c2                	add    %eax,%edx
  8019a0:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a6:	01 c8                	add    %ecx,%eax
  8019a8:	8a 00                	mov    (%eax),%al
  8019aa:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019ac:	ff 45 fc             	incl   -0x4(%ebp)
  8019af:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019b2:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019b5:	7c e1                	jl     801998 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8019b7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8019be:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8019c5:	eb 1f                	jmp    8019e6 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8019c7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019ca:	8d 50 01             	lea    0x1(%eax),%edx
  8019cd:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8019d0:	89 c2                	mov    %eax,%edx
  8019d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8019d5:	01 c2                	add    %eax,%edx
  8019d7:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8019da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019dd:	01 c8                	add    %ecx,%eax
  8019df:	8a 00                	mov    (%eax),%al
  8019e1:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8019e3:	ff 45 f8             	incl   -0x8(%ebp)
  8019e6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019e9:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8019ec:	7c d9                	jl     8019c7 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8019ee:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019f1:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f4:	01 d0                	add    %edx,%eax
  8019f6:	c6 00 00             	movb   $0x0,(%eax)
}
  8019f9:	90                   	nop
  8019fa:	c9                   	leave  
  8019fb:	c3                   	ret    

008019fc <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8019fc:	55                   	push   %ebp
  8019fd:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8019ff:	8b 45 14             	mov    0x14(%ebp),%eax
  801a02:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a08:	8b 45 14             	mov    0x14(%ebp),%eax
  801a0b:	8b 00                	mov    (%eax),%eax
  801a0d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a14:	8b 45 10             	mov    0x10(%ebp),%eax
  801a17:	01 d0                	add    %edx,%eax
  801a19:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a1f:	eb 0c                	jmp    801a2d <strsplit+0x31>
			*string++ = 0;
  801a21:	8b 45 08             	mov    0x8(%ebp),%eax
  801a24:	8d 50 01             	lea    0x1(%eax),%edx
  801a27:	89 55 08             	mov    %edx,0x8(%ebp)
  801a2a:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a2d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a30:	8a 00                	mov    (%eax),%al
  801a32:	84 c0                	test   %al,%al
  801a34:	74 18                	je     801a4e <strsplit+0x52>
  801a36:	8b 45 08             	mov    0x8(%ebp),%eax
  801a39:	8a 00                	mov    (%eax),%al
  801a3b:	0f be c0             	movsbl %al,%eax
  801a3e:	50                   	push   %eax
  801a3f:	ff 75 0c             	pushl  0xc(%ebp)
  801a42:	e8 83 fa ff ff       	call   8014ca <strchr>
  801a47:	83 c4 08             	add    $0x8,%esp
  801a4a:	85 c0                	test   %eax,%eax
  801a4c:	75 d3                	jne    801a21 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a4e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a51:	8a 00                	mov    (%eax),%al
  801a53:	84 c0                	test   %al,%al
  801a55:	74 5a                	je     801ab1 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a57:	8b 45 14             	mov    0x14(%ebp),%eax
  801a5a:	8b 00                	mov    (%eax),%eax
  801a5c:	83 f8 0f             	cmp    $0xf,%eax
  801a5f:	75 07                	jne    801a68 <strsplit+0x6c>
		{
			return 0;
  801a61:	b8 00 00 00 00       	mov    $0x0,%eax
  801a66:	eb 66                	jmp    801ace <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801a68:	8b 45 14             	mov    0x14(%ebp),%eax
  801a6b:	8b 00                	mov    (%eax),%eax
  801a6d:	8d 48 01             	lea    0x1(%eax),%ecx
  801a70:	8b 55 14             	mov    0x14(%ebp),%edx
  801a73:	89 0a                	mov    %ecx,(%edx)
  801a75:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a7c:	8b 45 10             	mov    0x10(%ebp),%eax
  801a7f:	01 c2                	add    %eax,%edx
  801a81:	8b 45 08             	mov    0x8(%ebp),%eax
  801a84:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801a86:	eb 03                	jmp    801a8b <strsplit+0x8f>
			string++;
  801a88:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801a8b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8e:	8a 00                	mov    (%eax),%al
  801a90:	84 c0                	test   %al,%al
  801a92:	74 8b                	je     801a1f <strsplit+0x23>
  801a94:	8b 45 08             	mov    0x8(%ebp),%eax
  801a97:	8a 00                	mov    (%eax),%al
  801a99:	0f be c0             	movsbl %al,%eax
  801a9c:	50                   	push   %eax
  801a9d:	ff 75 0c             	pushl  0xc(%ebp)
  801aa0:	e8 25 fa ff ff       	call   8014ca <strchr>
  801aa5:	83 c4 08             	add    $0x8,%esp
  801aa8:	85 c0                	test   %eax,%eax
  801aaa:	74 dc                	je     801a88 <strsplit+0x8c>
			string++;
	}
  801aac:	e9 6e ff ff ff       	jmp    801a1f <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801ab1:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801ab2:	8b 45 14             	mov    0x14(%ebp),%eax
  801ab5:	8b 00                	mov    (%eax),%eax
  801ab7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801abe:	8b 45 10             	mov    0x10(%ebp),%eax
  801ac1:	01 d0                	add    %edx,%eax
  801ac3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801ac9:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801ace:	c9                   	leave  
  801acf:	c3                   	ret    

00801ad0 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801ad0:	55                   	push   %ebp
  801ad1:	89 e5                	mov    %esp,%ebp
  801ad3:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801ad6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801adc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801ae3:	eb 4a                	jmp    801b2f <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801ae5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ae8:	8b 45 08             	mov    0x8(%ebp),%eax
  801aeb:	01 c2                	add    %eax,%edx
  801aed:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801af0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801af3:	01 c8                	add    %ecx,%eax
  801af5:	8a 00                	mov    (%eax),%al
  801af7:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801af9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801afc:	8b 45 0c             	mov    0xc(%ebp),%eax
  801aff:	01 d0                	add    %edx,%eax
  801b01:	8a 00                	mov    (%eax),%al
  801b03:	3c 40                	cmp    $0x40,%al
  801b05:	7e 25                	jle    801b2c <str2lower+0x5c>
  801b07:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b0a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b0d:	01 d0                	add    %edx,%eax
  801b0f:	8a 00                	mov    (%eax),%al
  801b11:	3c 5a                	cmp    $0x5a,%al
  801b13:	7f 17                	jg     801b2c <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b15:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b18:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1b:	01 d0                	add    %edx,%eax
  801b1d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b20:	8b 55 08             	mov    0x8(%ebp),%edx
  801b23:	01 ca                	add    %ecx,%edx
  801b25:	8a 12                	mov    (%edx),%dl
  801b27:	83 c2 20             	add    $0x20,%edx
  801b2a:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b2c:	ff 45 fc             	incl   -0x4(%ebp)
  801b2f:	ff 75 0c             	pushl  0xc(%ebp)
  801b32:	e8 01 f8 ff ff       	call   801338 <strlen>
  801b37:	83 c4 04             	add    $0x4,%esp
  801b3a:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b3d:	7f a6                	jg     801ae5 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b3f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b42:	c9                   	leave  
  801b43:	c3                   	ret    

00801b44 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b44:	55                   	push   %ebp
  801b45:	89 e5                	mov    %esp,%ebp
  801b47:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801b4a:	a1 10 40 80 00       	mov    0x804010,%eax
  801b4f:	85 c0                	test   %eax,%eax
  801b51:	74 2d                	je     801b80 <uheap_init+0x3c>
	{
		buddy_init();
  801b53:	e8 38 0d 00 00       	call   802890 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b58:	e8 e2 0b 00 00       	call   80273f <sys_get_uheap_strategy>
  801b5d:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801b62:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801b69:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801b6c:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801b73:	00 00 80 
		__firstTimeFlag = 0;
  801b76:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801b7d:	00 00 00 
	}
}
  801b80:	90                   	nop
  801b81:	c9                   	leave  
  801b82:	c3                   	ret    

00801b83 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801b83:	55                   	push   %ebp
  801b84:	89 e5                	mov    %esp,%ebp
  801b86:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801b89:	8b 45 08             	mov    0x8(%ebp),%eax
  801b8c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801b8f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b92:	05 00 00 00 80       	add    $0x80000000,%eax
  801b97:	c1 e8 0c             	shr    $0xc,%eax
  801b9a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801b9d:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801ba0:	c9                   	leave  
  801ba1:	c3                   	ret    

00801ba2 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801ba2:	55                   	push   %ebp
  801ba3:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801ba5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ba8:	05 00 00 08 00       	add    $0x80000,%eax
  801bad:	c1 e0 0c             	shl    $0xc,%eax
}
  801bb0:	5d                   	pop    %ebp
  801bb1:	c3                   	ret    

00801bb2 <uremgap>:

void uremgap(uint32 curgap)
{
  801bb2:	55                   	push   %ebp
  801bb3:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801bb5:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb8:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801bbf:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801bc4:	74 1d                	je     801be3 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801bc6:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc9:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801bd0:	8b 55 08             	mov    0x8(%ebp),%edx
  801bd3:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801bda:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801be1:	eb 0f                	jmp    801bf2 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801be3:	8b 45 08             	mov    0x8(%ebp),%eax
  801be6:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801bed:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801bf2:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf5:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801bfc:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c01:	74 1d                	je     801c20 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801c03:	8b 45 08             	mov    0x8(%ebp),%eax
  801c06:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c0d:	8b 55 08             	mov    0x8(%ebp),%edx
  801c10:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801c17:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801c1e:	eb 0f                	jmp    801c2f <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801c20:	8b 45 08             	mov    0x8(%ebp),%eax
  801c23:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801c2a:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801c2f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c32:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801c39:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801c3d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c40:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801c47:	00 00 00 a0 
}
  801c4b:	90                   	nop
  801c4c:	5d                   	pop    %ebp
  801c4d:	c3                   	ret    

00801c4e <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801c4e:	55                   	push   %ebp
  801c4f:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801c51:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c54:	8b 55 08             	mov    0x8(%ebp),%edx
  801c57:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801c5e:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801c65:	75 1a                	jne    801c81 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801c67:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801c6d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c70:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801c77:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c7a:	a3 08 40 80 00       	mov    %eax,0x804008
  801c7f:	eb 21                	jmp    801ca2 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801c81:	8b 45 08             	mov    0x8(%ebp),%eax
  801c84:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801c8b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c8e:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801c95:	8b 45 08             	mov    0x8(%ebp),%eax
  801c98:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c9b:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801ca2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ca5:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cac:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cb1:	74 16                	je     801cc9 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801cb3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cb6:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cbd:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cc0:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801cc7:	eb 08                	jmp    801cd1 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801cc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ccc:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801cd1:	90                   	nop
  801cd2:	5d                   	pop    %ebp
  801cd3:	c3                   	ret    

00801cd4 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801cd4:	55                   	push   %ebp
  801cd5:	89 e5                	mov    %esp,%ebp
  801cd7:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801cda:	83 ec 0c             	sub    $0xc,%esp
  801cdd:	68 00 10 00 00       	push   $0x1000
  801ce2:	e8 6a 00 00 00       	call   801d51 <malloc>
  801ce7:	83 c4 10             	add    $0x10,%esp
  801cea:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801ced:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801cf1:	75 07                	jne    801cfa <create_buddy_space+0x26>
  801cf3:	b8 00 00 00 00       	mov    $0x0,%eax
  801cf8:	eb 22                	jmp    801d1c <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801cfa:	83 ec 0c             	sub    $0xc,%esp
  801cfd:	ff 75 f4             	pushl  -0xc(%ebp)
  801d00:	e8 7e fe ff ff       	call   801b83 <ugetindex>
  801d05:	83 c4 10             	add    $0x10,%esp
  801d08:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801d0b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d0e:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801d15:	01 00 00 00 
	return va;
  801d19:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d1c:	c9                   	leave  
  801d1d:	c3                   	ret    

00801d1e <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801d1e:	55                   	push   %ebp
  801d1f:	89 e5                	mov    %esp,%ebp
  801d21:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801d24:	ff 75 08             	pushl  0x8(%ebp)
  801d27:	e8 57 fe ff ff       	call   801b83 <ugetindex>
  801d2c:	83 c4 04             	add    $0x4,%esp
  801d2f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801d32:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d35:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801d3c:	00 00 00 00 
	free(va);
  801d40:	83 ec 0c             	sub    $0xc,%esp
  801d43:	ff 75 08             	pushl  0x8(%ebp)
  801d46:	e8 4c 02 00 00       	call   801f97 <free>
  801d4b:	83 c4 10             	add    $0x10,%esp
}
  801d4e:	90                   	nop
  801d4f:	c9                   	leave  
  801d50:	c3                   	ret    

00801d51 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801d51:	55                   	push   %ebp
  801d52:	89 e5                	mov    %esp,%ebp
  801d54:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d57:	e8 e8 fd ff ff       	call   801b44 <uheap_init>
	if (size == 0) return NULL ;
  801d5c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d60:	75 0a                	jne    801d6c <malloc+0x1b>
  801d62:	b8 00 00 00 00       	mov    $0x0,%eax
  801d67:	e9 29 02 00 00       	jmp    801f95 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801d6c:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801d73:	77 13                	ja     801d88 <malloc+0x37>
  801d75:	83 ec 0c             	sub    $0xc,%esp
  801d78:	ff 75 08             	pushl  0x8(%ebp)
  801d7b:	e8 ca 0b 00 00       	call   80294a <alloc_block>
  801d80:	83 c4 10             	add    $0x10,%esp
  801d83:	e9 0d 02 00 00       	jmp    801f95 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801d88:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801d8f:	76 0a                	jbe    801d9b <malloc+0x4a>
  801d91:	b8 00 00 00 00       	mov    $0x0,%eax
  801d96:	e9 fa 01 00 00       	jmp    801f95 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801d9b:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801da2:	8b 55 08             	mov    0x8(%ebp),%edx
  801da5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801da8:	01 d0                	add    %edx,%eax
  801daa:	48                   	dec    %eax
  801dab:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801dae:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801db1:	ba 00 00 00 00       	mov    $0x0,%edx
  801db6:	f7 75 ec             	divl   -0x14(%ebp)
  801db9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dbc:	29 d0                	sub    %edx,%eax
  801dbe:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801dc1:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801dc8:	a1 08 40 80 00       	mov    0x804008,%eax
  801dcd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801dd0:	eb 4b                	jmp    801e1d <malloc+0xcc>
	{
		if(usz[cur] == size){
  801dd2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dd5:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ddc:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ddf:	75 08                	jne    801de9 <malloc+0x98>
			mx = cur;
  801de1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801de4:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801de7:	eb 3d                	jmp    801e26 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801de9:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801df0:	74 18                	je     801e0a <malloc+0xb9>
  801df2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801df5:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801dfc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dff:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e06:	39 c2                	cmp    %eax,%edx
  801e08:	73 06                	jae    801e10 <malloc+0xbf>
  801e0a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e0d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e10:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e13:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801e1a:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e1d:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801e24:	75 ac                	jne    801dd2 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801e26:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e2d:	0f 84 a3 00 00 00    	je     801ed6 <malloc+0x185>
  801e33:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e36:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e3d:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e40:	0f 86 90 00 00 00    	jbe    801ed6 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801e46:	83 ec 0c             	sub    $0xc,%esp
  801e49:	ff 75 f0             	pushl  -0x10(%ebp)
  801e4c:	e8 51 fd ff ff       	call   801ba2 <ugetaddr>
  801e51:	83 c4 10             	add    $0x10,%esp
  801e54:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801e57:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e5a:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e61:	2b 45 08             	sub    0x8(%ebp),%eax
  801e64:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801e67:	8b 45 08             	mov    0x8(%ebp),%eax
  801e6a:	c1 e8 0c             	shr    $0xc,%eax
  801e6d:	89 c2                	mov    %eax,%edx
  801e6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e72:	01 d0                	add    %edx,%eax
  801e74:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801e77:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e7a:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801e81:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801e84:	83 ec 0c             	sub    $0xc,%esp
  801e87:	ff 75 f0             	pushl  -0x10(%ebp)
  801e8a:	e8 23 fd ff ff       	call   801bb2 <uremgap>
  801e8f:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801e92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e95:	8b 55 08             	mov    0x8(%ebp),%edx
  801e98:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801e9f:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ea2:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ea5:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801eac:	83 ec 08             	sub    $0x8,%esp
  801eaf:	ff 75 dc             	pushl  -0x24(%ebp)
  801eb2:	ff 75 d8             	pushl  -0x28(%ebp)
  801eb5:	e8 94 fd ff ff       	call   801c4e <uaddgap>
  801eba:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801ebd:	83 ec 08             	sub    $0x8,%esp
  801ec0:	ff 75 08             	pushl  0x8(%ebp)
  801ec3:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ec6:	e8 a9 09 00 00       	call   802874 <sys_allocate_user_mem>
  801ecb:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801ece:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801ed1:	e9 bf 00 00 00       	jmp    801f95 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801ed6:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801edd:	74 51                	je     801f30 <malloc+0x1df>
  801edf:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee2:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ee9:	3b 45 08             	cmp    0x8(%ebp),%eax
  801eec:	75 42                	jne    801f30 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801eee:	83 ec 0c             	sub    $0xc,%esp
  801ef1:	ff 75 f0             	pushl  -0x10(%ebp)
  801ef4:	e8 a9 fc ff ff       	call   801ba2 <ugetaddr>
  801ef9:	83 c4 10             	add    $0x10,%esp
  801efc:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801eff:	83 ec 0c             	sub    $0xc,%esp
  801f02:	ff 75 f0             	pushl  -0x10(%ebp)
  801f05:	e8 a8 fc ff ff       	call   801bb2 <uremgap>
  801f0a:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f10:	8b 55 08             	mov    0x8(%ebp),%edx
  801f13:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801f1a:	83 ec 08             	sub    $0x8,%esp
  801f1d:	ff 75 08             	pushl  0x8(%ebp)
  801f20:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f23:	e8 4c 09 00 00       	call   802874 <sys_allocate_user_mem>
  801f28:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f2b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f2e:	eb 65                	jmp    801f95 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801f30:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801f35:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f3a:	29 c2                	sub    %eax,%edx
  801f3c:	89 d0                	mov    %edx,%eax
  801f3e:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f41:	73 07                	jae    801f4a <malloc+0x1f9>
  801f43:	b8 00 00 00 00       	mov    $0x0,%eax
  801f48:	eb 4b                	jmp    801f95 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801f4a:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801f4f:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801f52:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801f55:	83 ec 0c             	sub    $0xc,%esp
  801f58:	50                   	push   %eax
  801f59:	e8 25 fc ff ff       	call   801b83 <ugetindex>
  801f5e:	83 c4 10             	add    $0x10,%esp
  801f61:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801f64:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f67:	8b 55 08             	mov    0x8(%ebp),%edx
  801f6a:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  801f71:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  801f77:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7a:	01 d0                	add    %edx,%eax
  801f7c:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801f81:	83 ec 08             	sub    $0x8,%esp
  801f84:	ff 75 08             	pushl  0x8(%ebp)
  801f87:	ff 75 d0             	pushl  -0x30(%ebp)
  801f8a:	e8 e5 08 00 00       	call   802874 <sys_allocate_user_mem>
  801f8f:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f92:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801f95:	c9                   	leave  
  801f96:	c3                   	ret    

00801f97 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801f97:	55                   	push   %ebp
  801f98:	89 e5                	mov    %esp,%ebp
  801f9a:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801f9d:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa0:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801fa3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fa6:	85 c0                	test   %eax,%eax
  801fa8:	0f 89 fd 01 00 00    	jns    8021ab <free+0x214>
  801fae:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801fb3:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801fb6:	0f 83 ef 01 00 00    	jae    8021ab <free+0x214>
  801fbc:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801fc0:	0f 84 e5 01 00 00    	je     8021ab <free+0x214>
	uint32 index = ugetindex((void*)va);
  801fc6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fc9:	50                   	push   %eax
  801fca:	e8 b4 fb ff ff       	call   801b83 <ugetindex>
  801fcf:	83 c4 04             	add    $0x4,%esp
  801fd2:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801fd5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801fd8:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  801fdf:	85 c0                	test   %eax,%eax
  801fe1:	74 13                	je     801ff6 <free+0x5f>
		free_block(virtual_address);
  801fe3:	83 ec 0c             	sub    $0xc,%esp
  801fe6:	ff 75 08             	pushl  0x8(%ebp)
  801fe9:	e8 12 0e 00 00       	call   802e00 <free_block>
  801fee:	83 c4 10             	add    $0x10,%esp
		return;
  801ff1:	e9 b9 01 00 00       	jmp    8021af <free+0x218>
	}
	uint32 size = usz[index];
  801ff6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ff9:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802000:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802003:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802006:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802009:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802010:	a1 08 40 80 00       	mov    0x804008,%eax
  802015:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802018:	eb 1b                	jmp    802035 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80201a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80201d:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802020:	73 1e                	jae    802040 <free+0xa9>
  802022:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802025:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802028:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80202b:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802032:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802035:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80203c:	75 dc                	jne    80201a <free+0x83>
  80203e:	eb 01                	jmp    802041 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802040:	90                   	nop
	}
	uaddgap(insertidx, cur);
  802041:	83 ec 08             	sub    $0x8,%esp
  802044:	ff 75 e0             	pushl  -0x20(%ebp)
  802047:	ff 75 f0             	pushl  -0x10(%ebp)
  80204a:	e8 ff fb ff ff       	call   801c4e <uaddgap>
  80204f:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  802052:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802055:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80205c:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80205f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802062:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  802069:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  80206c:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  802073:	74 55                	je     8020ca <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802075:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802078:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80207f:	c1 e8 0c             	shr    $0xc,%eax
  802082:	89 c2                	mov    %eax,%edx
  802084:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802087:	01 d0                	add    %edx,%eax
  802089:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80208c:	75 3c                	jne    8020ca <free+0x133>
			usz[cur] += usz[nxt];
  80208e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802091:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802098:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80209b:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020a2:	01 c2                	add    %eax,%edx
  8020a4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020a7:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  8020ae:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020b1:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8020b8:	00 00 00 00 
			uremgap(nxt);
  8020bc:	83 ec 0c             	sub    $0xc,%esp
  8020bf:	ff 75 dc             	pushl  -0x24(%ebp)
  8020c2:	e8 eb fa ff ff       	call   801bb2 <uremgap>
  8020c7:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8020ca:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8020d1:	74 5b                	je     80212e <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8020d3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020d6:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020dd:	c1 e8 0c             	shr    $0xc,%eax
  8020e0:	89 c2                	mov    %eax,%edx
  8020e2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020e5:	01 d0                	add    %edx,%eax
  8020e7:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8020ea:	75 42                	jne    80212e <free+0x197>
			usz[prv] += usz[cur];
  8020ec:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020ef:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8020f6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020f9:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802100:	01 c2                	add    %eax,%edx
  802102:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802105:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  80210c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80210f:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802116:	00 00 00 00 
			uremgap(cur);
  80211a:	83 ec 0c             	sub    $0xc,%esp
  80211d:	ff 75 e0             	pushl  -0x20(%ebp)
  802120:	e8 8d fa ff ff       	call   801bb2 <uremgap>
  802125:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802128:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80212b:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80212e:	83 ec 08             	sub    $0x8,%esp
  802131:	ff 75 e4             	pushl  -0x1c(%ebp)
  802134:	ff 75 ec             	pushl  -0x14(%ebp)
  802137:	e8 1c 07 00 00       	call   802858 <sys_free_user_mem>
  80213c:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80213f:	eb 5c                	jmp    80219d <free+0x206>
		uint32 tmp = ULastGap;
  802141:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802146:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802149:	83 ec 0c             	sub    $0xc,%esp
  80214c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80214f:	e8 4e fa ff ff       	call   801ba2 <ugetaddr>
  802154:	83 c4 10             	add    $0x10,%esp
  802157:	89 c2                	mov    %eax,%edx
  802159:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80215c:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802163:	01 c2                	add    %eax,%edx
  802165:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80216a:	39 c2                	cmp    %eax,%edx
  80216c:	75 40                	jne    8021ae <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  80216e:	83 ec 0c             	sub    $0xc,%esp
  802171:	ff 75 d4             	pushl  -0x2c(%ebp)
  802174:	e8 29 fa ff ff       	call   801ba2 <ugetaddr>
  802179:	83 c4 10             	add    $0x10,%esp
  80217c:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  802181:	83 ec 0c             	sub    $0xc,%esp
  802184:	ff 75 d4             	pushl  -0x2c(%ebp)
  802187:	e8 26 fa ff ff       	call   801bb2 <uremgap>
  80218c:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  80218f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802192:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802199:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  80219d:	a1 0c 40 80 00       	mov    0x80400c,%eax
  8021a2:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8021a7:	75 98                	jne    802141 <free+0x1aa>
  8021a9:	eb 04                	jmp    8021af <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8021ab:	90                   	nop
  8021ac:	eb 01                	jmp    8021af <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8021ae:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8021af:	c9                   	leave  
  8021b0:	c3                   	ret    

008021b1 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8021b1:	55                   	push   %ebp
  8021b2:	89 e5                	mov    %esp,%ebp
  8021b4:	83 ec 38             	sub    $0x38,%esp
  8021b7:	8b 45 10             	mov    0x10(%ebp),%eax
  8021ba:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8021bd:	e8 82 f9 ff ff       	call   801b44 <uheap_init>
	if (size == 0) return NULL ;
  8021c2:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8021c6:	75 0a                	jne    8021d2 <smalloc+0x21>
  8021c8:	b8 00 00 00 00       	mov    $0x0,%eax
  8021cd:	e9 87 00 00 00       	jmp    802259 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8021d2:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8021d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021dc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021df:	01 d0                	add    %edx,%eax
  8021e1:	48                   	dec    %eax
  8021e2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8021e5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021e8:	ba 00 00 00 00       	mov    $0x0,%edx
  8021ed:	f7 75 f4             	divl   -0xc(%ebp)
  8021f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021f3:	29 d0                	sub    %edx,%eax
  8021f5:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8021f8:	83 ec 0c             	sub    $0xc,%esp
  8021fb:	ff 75 ec             	pushl  -0x14(%ebp)
  8021fe:	e8 4e fb ff ff       	call   801d51 <malloc>
  802203:	83 c4 10             	add    $0x10,%esp
  802206:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802209:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80220d:	75 07                	jne    802216 <smalloc+0x65>
  80220f:	b8 00 00 00 00       	mov    $0x0,%eax
  802214:	eb 43                	jmp    802259 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802216:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80221a:	ff 75 e8             	pushl  -0x18(%ebp)
  80221d:	50                   	push   %eax
  80221e:	ff 75 0c             	pushl  0xc(%ebp)
  802221:	ff 75 08             	pushl  0x8(%ebp)
  802224:	e8 eb 02 00 00       	call   802514 <sys_create_shared_object>
  802229:	83 c4 10             	add    $0x10,%esp
  80222c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  80222f:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  802233:	74 0c                	je     802241 <smalloc+0x90>
  802235:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  802239:	74 06                	je     802241 <smalloc+0x90>
  80223b:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  80223f:	75 15                	jne    802256 <smalloc+0xa5>
		free(va);
  802241:	83 ec 0c             	sub    $0xc,%esp
  802244:	ff 75 e8             	pushl  -0x18(%ebp)
  802247:	e8 4b fd ff ff       	call   801f97 <free>
  80224c:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80224f:	b8 00 00 00 00       	mov    $0x0,%eax
  802254:	eb 03                	jmp    802259 <smalloc+0xa8>
	}
	return va;
  802256:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802259:	c9                   	leave  
  80225a:	c3                   	ret    

0080225b <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  80225b:	55                   	push   %ebp
  80225c:	89 e5                	mov    %esp,%ebp
  80225e:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802261:	e8 de f8 ff ff       	call   801b44 <uheap_init>
	//==============================================================
	int size = 0;
  802266:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  80226d:	8b 45 08             	mov    0x8(%ebp),%eax
  802270:	83 ec 04             	sub    $0x4,%esp
  802273:	8d 55 e0             	lea    -0x20(%ebp),%edx
  802276:	52                   	push   %edx
  802277:	ff 75 0c             	pushl  0xc(%ebp)
  80227a:	50                   	push   %eax
  80227b:	e8 be 02 00 00       	call   80253e <sys_get_share_info>
  802280:	83 c4 10             	add    $0x10,%esp
  802283:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  802286:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  80228a:	75 07                	jne    802293 <sget+0x38>
  80228c:	b8 00 00 00 00       	mov    $0x0,%eax
  802291:	eb 6b                	jmp    8022fe <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  802293:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  80229a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80229d:	89 c2                	mov    %eax,%edx
  80229f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022a2:	01 d0                	add    %edx,%eax
  8022a4:	48                   	dec    %eax
  8022a5:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8022a8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022ab:	ba 00 00 00 00       	mov    $0x0,%edx
  8022b0:	f7 75 f0             	divl   -0x10(%ebp)
  8022b3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022b6:	29 d0                	sub    %edx,%eax
  8022b8:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8022bb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022be:	83 ec 0c             	sub    $0xc,%esp
  8022c1:	50                   	push   %eax
  8022c2:	e8 8a fa ff ff       	call   801d51 <malloc>
  8022c7:	83 c4 10             	add    $0x10,%esp
  8022ca:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8022cd:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8022d1:	75 07                	jne    8022da <sget+0x7f>
  8022d3:	b8 00 00 00 00       	mov    $0x0,%eax
  8022d8:	eb 24                	jmp    8022fe <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8022da:	83 ec 08             	sub    $0x8,%esp
  8022dd:	ff 75 e8             	pushl  -0x18(%ebp)
  8022e0:	ff 75 f4             	pushl  -0xc(%ebp)
  8022e3:	e8 74 02 00 00       	call   80255c <sys_get_shared_object>
  8022e8:	83 c4 10             	add    $0x10,%esp
  8022eb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8022ee:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8022f2:	75 05                	jne    8022f9 <sget+0x9e>
  8022f4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022f7:	eb 05                	jmp    8022fe <sget+0xa3>
	else return NULL;
  8022f9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8022fe:	c9                   	leave  
  8022ff:	c3                   	ret    

00802300 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802300:	55                   	push   %ebp
  802301:	89 e5                	mov    %esp,%ebp
  802303:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802306:	83 ec 04             	sub    $0x4,%esp
  802309:	68 28 3b 80 00       	push   $0x803b28
  80230e:	68 0b 01 00 00       	push   $0x10b
  802313:	68 4c 3b 80 00       	push   $0x803b4c
  802318:	e8 74 e6 ff ff       	call   800991 <_panic>

0080231d <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80231d:	55                   	push   %ebp
  80231e:	89 e5                	mov    %esp,%ebp
  802320:	57                   	push   %edi
  802321:	56                   	push   %esi
  802322:	53                   	push   %ebx
  802323:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802326:	8b 45 08             	mov    0x8(%ebp),%eax
  802329:	8b 55 0c             	mov    0xc(%ebp),%edx
  80232c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80232f:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802332:	8b 7d 18             	mov    0x18(%ebp),%edi
  802335:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802338:	cd 30                	int    $0x30
  80233a:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80233d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802340:	83 c4 10             	add    $0x10,%esp
  802343:	5b                   	pop    %ebx
  802344:	5e                   	pop    %esi
  802345:	5f                   	pop    %edi
  802346:	5d                   	pop    %ebp
  802347:	c3                   	ret    

00802348 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802348:	55                   	push   %ebp
  802349:	89 e5                	mov    %esp,%ebp
  80234b:	83 ec 04             	sub    $0x4,%esp
  80234e:	8b 45 10             	mov    0x10(%ebp),%eax
  802351:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802354:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802357:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80235b:	8b 45 08             	mov    0x8(%ebp),%eax
  80235e:	6a 00                	push   $0x0
  802360:	51                   	push   %ecx
  802361:	52                   	push   %edx
  802362:	ff 75 0c             	pushl  0xc(%ebp)
  802365:	50                   	push   %eax
  802366:	6a 00                	push   $0x0
  802368:	e8 b0 ff ff ff       	call   80231d <syscall>
  80236d:	83 c4 18             	add    $0x18,%esp
}
  802370:	90                   	nop
  802371:	c9                   	leave  
  802372:	c3                   	ret    

00802373 <sys_cgetc>:

int
sys_cgetc(void)
{
  802373:	55                   	push   %ebp
  802374:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802376:	6a 00                	push   $0x0
  802378:	6a 00                	push   $0x0
  80237a:	6a 00                	push   $0x0
  80237c:	6a 00                	push   $0x0
  80237e:	6a 00                	push   $0x0
  802380:	6a 02                	push   $0x2
  802382:	e8 96 ff ff ff       	call   80231d <syscall>
  802387:	83 c4 18             	add    $0x18,%esp
}
  80238a:	c9                   	leave  
  80238b:	c3                   	ret    

0080238c <sys_lock_cons>:

void sys_lock_cons(void)
{
  80238c:	55                   	push   %ebp
  80238d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80238f:	6a 00                	push   $0x0
  802391:	6a 00                	push   $0x0
  802393:	6a 00                	push   $0x0
  802395:	6a 00                	push   $0x0
  802397:	6a 00                	push   $0x0
  802399:	6a 03                	push   $0x3
  80239b:	e8 7d ff ff ff       	call   80231d <syscall>
  8023a0:	83 c4 18             	add    $0x18,%esp
}
  8023a3:	90                   	nop
  8023a4:	c9                   	leave  
  8023a5:	c3                   	ret    

008023a6 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8023a6:	55                   	push   %ebp
  8023a7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8023a9:	6a 00                	push   $0x0
  8023ab:	6a 00                	push   $0x0
  8023ad:	6a 00                	push   $0x0
  8023af:	6a 00                	push   $0x0
  8023b1:	6a 00                	push   $0x0
  8023b3:	6a 04                	push   $0x4
  8023b5:	e8 63 ff ff ff       	call   80231d <syscall>
  8023ba:	83 c4 18             	add    $0x18,%esp
}
  8023bd:	90                   	nop
  8023be:	c9                   	leave  
  8023bf:	c3                   	ret    

008023c0 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8023c0:	55                   	push   %ebp
  8023c1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8023c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8023c9:	6a 00                	push   $0x0
  8023cb:	6a 00                	push   $0x0
  8023cd:	6a 00                	push   $0x0
  8023cf:	52                   	push   %edx
  8023d0:	50                   	push   %eax
  8023d1:	6a 08                	push   $0x8
  8023d3:	e8 45 ff ff ff       	call   80231d <syscall>
  8023d8:	83 c4 18             	add    $0x18,%esp
}
  8023db:	c9                   	leave  
  8023dc:	c3                   	ret    

008023dd <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8023dd:	55                   	push   %ebp
  8023de:	89 e5                	mov    %esp,%ebp
  8023e0:	56                   	push   %esi
  8023e1:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8023e2:	8b 75 18             	mov    0x18(%ebp),%esi
  8023e5:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8023e8:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8023eb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f1:	56                   	push   %esi
  8023f2:	53                   	push   %ebx
  8023f3:	51                   	push   %ecx
  8023f4:	52                   	push   %edx
  8023f5:	50                   	push   %eax
  8023f6:	6a 09                	push   $0x9
  8023f8:	e8 20 ff ff ff       	call   80231d <syscall>
  8023fd:	83 c4 18             	add    $0x18,%esp
}
  802400:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802403:	5b                   	pop    %ebx
  802404:	5e                   	pop    %esi
  802405:	5d                   	pop    %ebp
  802406:	c3                   	ret    

00802407 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802407:	55                   	push   %ebp
  802408:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80240a:	6a 00                	push   $0x0
  80240c:	6a 00                	push   $0x0
  80240e:	6a 00                	push   $0x0
  802410:	6a 00                	push   $0x0
  802412:	ff 75 08             	pushl  0x8(%ebp)
  802415:	6a 0a                	push   $0xa
  802417:	e8 01 ff ff ff       	call   80231d <syscall>
  80241c:	83 c4 18             	add    $0x18,%esp
}
  80241f:	c9                   	leave  
  802420:	c3                   	ret    

00802421 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802421:	55                   	push   %ebp
  802422:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802424:	6a 00                	push   $0x0
  802426:	6a 00                	push   $0x0
  802428:	6a 00                	push   $0x0
  80242a:	ff 75 0c             	pushl  0xc(%ebp)
  80242d:	ff 75 08             	pushl  0x8(%ebp)
  802430:	6a 0b                	push   $0xb
  802432:	e8 e6 fe ff ff       	call   80231d <syscall>
  802437:	83 c4 18             	add    $0x18,%esp
}
  80243a:	c9                   	leave  
  80243b:	c3                   	ret    

0080243c <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80243c:	55                   	push   %ebp
  80243d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80243f:	6a 00                	push   $0x0
  802441:	6a 00                	push   $0x0
  802443:	6a 00                	push   $0x0
  802445:	6a 00                	push   $0x0
  802447:	6a 00                	push   $0x0
  802449:	6a 0c                	push   $0xc
  80244b:	e8 cd fe ff ff       	call   80231d <syscall>
  802450:	83 c4 18             	add    $0x18,%esp
}
  802453:	c9                   	leave  
  802454:	c3                   	ret    

00802455 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802455:	55                   	push   %ebp
  802456:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802458:	6a 00                	push   $0x0
  80245a:	6a 00                	push   $0x0
  80245c:	6a 00                	push   $0x0
  80245e:	6a 00                	push   $0x0
  802460:	6a 00                	push   $0x0
  802462:	6a 0d                	push   $0xd
  802464:	e8 b4 fe ff ff       	call   80231d <syscall>
  802469:	83 c4 18             	add    $0x18,%esp
}
  80246c:	c9                   	leave  
  80246d:	c3                   	ret    

0080246e <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80246e:	55                   	push   %ebp
  80246f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802471:	6a 00                	push   $0x0
  802473:	6a 00                	push   $0x0
  802475:	6a 00                	push   $0x0
  802477:	6a 00                	push   $0x0
  802479:	6a 00                	push   $0x0
  80247b:	6a 0e                	push   $0xe
  80247d:	e8 9b fe ff ff       	call   80231d <syscall>
  802482:	83 c4 18             	add    $0x18,%esp
}
  802485:	c9                   	leave  
  802486:	c3                   	ret    

00802487 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802487:	55                   	push   %ebp
  802488:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80248a:	6a 00                	push   $0x0
  80248c:	6a 00                	push   $0x0
  80248e:	6a 00                	push   $0x0
  802490:	6a 00                	push   $0x0
  802492:	6a 00                	push   $0x0
  802494:	6a 0f                	push   $0xf
  802496:	e8 82 fe ff ff       	call   80231d <syscall>
  80249b:	83 c4 18             	add    $0x18,%esp
}
  80249e:	c9                   	leave  
  80249f:	c3                   	ret    

008024a0 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8024a0:	55                   	push   %ebp
  8024a1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8024a3:	6a 00                	push   $0x0
  8024a5:	6a 00                	push   $0x0
  8024a7:	6a 00                	push   $0x0
  8024a9:	6a 00                	push   $0x0
  8024ab:	ff 75 08             	pushl  0x8(%ebp)
  8024ae:	6a 10                	push   $0x10
  8024b0:	e8 68 fe ff ff       	call   80231d <syscall>
  8024b5:	83 c4 18             	add    $0x18,%esp
}
  8024b8:	c9                   	leave  
  8024b9:	c3                   	ret    

008024ba <sys_scarce_memory>:

void sys_scarce_memory()
{
  8024ba:	55                   	push   %ebp
  8024bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8024bd:	6a 00                	push   $0x0
  8024bf:	6a 00                	push   $0x0
  8024c1:	6a 00                	push   $0x0
  8024c3:	6a 00                	push   $0x0
  8024c5:	6a 00                	push   $0x0
  8024c7:	6a 11                	push   $0x11
  8024c9:	e8 4f fe ff ff       	call   80231d <syscall>
  8024ce:	83 c4 18             	add    $0x18,%esp
}
  8024d1:	90                   	nop
  8024d2:	c9                   	leave  
  8024d3:	c3                   	ret    

008024d4 <sys_cputc>:

void
sys_cputc(const char c)
{
  8024d4:	55                   	push   %ebp
  8024d5:	89 e5                	mov    %esp,%ebp
  8024d7:	83 ec 04             	sub    $0x4,%esp
  8024da:	8b 45 08             	mov    0x8(%ebp),%eax
  8024dd:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8024e0:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8024e4:	6a 00                	push   $0x0
  8024e6:	6a 00                	push   $0x0
  8024e8:	6a 00                	push   $0x0
  8024ea:	6a 00                	push   $0x0
  8024ec:	50                   	push   %eax
  8024ed:	6a 01                	push   $0x1
  8024ef:	e8 29 fe ff ff       	call   80231d <syscall>
  8024f4:	83 c4 18             	add    $0x18,%esp
}
  8024f7:	90                   	nop
  8024f8:	c9                   	leave  
  8024f9:	c3                   	ret    

008024fa <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8024fa:	55                   	push   %ebp
  8024fb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8024fd:	6a 00                	push   $0x0
  8024ff:	6a 00                	push   $0x0
  802501:	6a 00                	push   $0x0
  802503:	6a 00                	push   $0x0
  802505:	6a 00                	push   $0x0
  802507:	6a 14                	push   $0x14
  802509:	e8 0f fe ff ff       	call   80231d <syscall>
  80250e:	83 c4 18             	add    $0x18,%esp
}
  802511:	90                   	nop
  802512:	c9                   	leave  
  802513:	c3                   	ret    

00802514 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802514:	55                   	push   %ebp
  802515:	89 e5                	mov    %esp,%ebp
  802517:	83 ec 04             	sub    $0x4,%esp
  80251a:	8b 45 10             	mov    0x10(%ebp),%eax
  80251d:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802520:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802523:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802527:	8b 45 08             	mov    0x8(%ebp),%eax
  80252a:	6a 00                	push   $0x0
  80252c:	51                   	push   %ecx
  80252d:	52                   	push   %edx
  80252e:	ff 75 0c             	pushl  0xc(%ebp)
  802531:	50                   	push   %eax
  802532:	6a 15                	push   $0x15
  802534:	e8 e4 fd ff ff       	call   80231d <syscall>
  802539:	83 c4 18             	add    $0x18,%esp
}
  80253c:	c9                   	leave  
  80253d:	c3                   	ret    

0080253e <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80253e:	55                   	push   %ebp
  80253f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802541:	8b 55 10             	mov    0x10(%ebp),%edx
  802544:	8b 45 0c             	mov    0xc(%ebp),%eax
  802547:	6a 00                	push   $0x0
  802549:	6a 00                	push   $0x0
  80254b:	52                   	push   %edx
  80254c:	50                   	push   %eax
  80254d:	ff 75 08             	pushl  0x8(%ebp)
  802550:	6a 16                	push   $0x16
  802552:	e8 c6 fd ff ff       	call   80231d <syscall>
  802557:	83 c4 18             	add    $0x18,%esp
}
  80255a:	c9                   	leave  
  80255b:	c3                   	ret    

0080255c <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80255c:	55                   	push   %ebp
  80255d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80255f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802562:	8b 45 08             	mov    0x8(%ebp),%eax
  802565:	6a 00                	push   $0x0
  802567:	6a 00                	push   $0x0
  802569:	6a 00                	push   $0x0
  80256b:	52                   	push   %edx
  80256c:	50                   	push   %eax
  80256d:	6a 17                	push   $0x17
  80256f:	e8 a9 fd ff ff       	call   80231d <syscall>
  802574:	83 c4 18             	add    $0x18,%esp
}
  802577:	c9                   	leave  
  802578:	c3                   	ret    

00802579 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802579:	55                   	push   %ebp
  80257a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80257c:	8b 55 0c             	mov    0xc(%ebp),%edx
  80257f:	8b 45 08             	mov    0x8(%ebp),%eax
  802582:	6a 00                	push   $0x0
  802584:	6a 00                	push   $0x0
  802586:	6a 00                	push   $0x0
  802588:	52                   	push   %edx
  802589:	50                   	push   %eax
  80258a:	6a 18                	push   $0x18
  80258c:	e8 8c fd ff ff       	call   80231d <syscall>
  802591:	83 c4 18             	add    $0x18,%esp
}
  802594:	c9                   	leave  
  802595:	c3                   	ret    

00802596 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802596:	55                   	push   %ebp
  802597:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802599:	8b 45 08             	mov    0x8(%ebp),%eax
  80259c:	6a 00                	push   $0x0
  80259e:	ff 75 14             	pushl  0x14(%ebp)
  8025a1:	ff 75 10             	pushl  0x10(%ebp)
  8025a4:	ff 75 0c             	pushl  0xc(%ebp)
  8025a7:	50                   	push   %eax
  8025a8:	6a 19                	push   $0x19
  8025aa:	e8 6e fd ff ff       	call   80231d <syscall>
  8025af:	83 c4 18             	add    $0x18,%esp
}
  8025b2:	c9                   	leave  
  8025b3:	c3                   	ret    

008025b4 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8025b4:	55                   	push   %ebp
  8025b5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8025b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ba:	6a 00                	push   $0x0
  8025bc:	6a 00                	push   $0x0
  8025be:	6a 00                	push   $0x0
  8025c0:	6a 00                	push   $0x0
  8025c2:	50                   	push   %eax
  8025c3:	6a 1a                	push   $0x1a
  8025c5:	e8 53 fd ff ff       	call   80231d <syscall>
  8025ca:	83 c4 18             	add    $0x18,%esp
}
  8025cd:	90                   	nop
  8025ce:	c9                   	leave  
  8025cf:	c3                   	ret    

008025d0 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8025d0:	55                   	push   %ebp
  8025d1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8025d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d6:	6a 00                	push   $0x0
  8025d8:	6a 00                	push   $0x0
  8025da:	6a 00                	push   $0x0
  8025dc:	6a 00                	push   $0x0
  8025de:	50                   	push   %eax
  8025df:	6a 1b                	push   $0x1b
  8025e1:	e8 37 fd ff ff       	call   80231d <syscall>
  8025e6:	83 c4 18             	add    $0x18,%esp
}
  8025e9:	c9                   	leave  
  8025ea:	c3                   	ret    

008025eb <sys_getenvid>:

int32 sys_getenvid(void)
{
  8025eb:	55                   	push   %ebp
  8025ec:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8025ee:	6a 00                	push   $0x0
  8025f0:	6a 00                	push   $0x0
  8025f2:	6a 00                	push   $0x0
  8025f4:	6a 00                	push   $0x0
  8025f6:	6a 00                	push   $0x0
  8025f8:	6a 05                	push   $0x5
  8025fa:	e8 1e fd ff ff       	call   80231d <syscall>
  8025ff:	83 c4 18             	add    $0x18,%esp
}
  802602:	c9                   	leave  
  802603:	c3                   	ret    

00802604 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802604:	55                   	push   %ebp
  802605:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802607:	6a 00                	push   $0x0
  802609:	6a 00                	push   $0x0
  80260b:	6a 00                	push   $0x0
  80260d:	6a 00                	push   $0x0
  80260f:	6a 00                	push   $0x0
  802611:	6a 06                	push   $0x6
  802613:	e8 05 fd ff ff       	call   80231d <syscall>
  802618:	83 c4 18             	add    $0x18,%esp
}
  80261b:	c9                   	leave  
  80261c:	c3                   	ret    

0080261d <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80261d:	55                   	push   %ebp
  80261e:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802620:	6a 00                	push   $0x0
  802622:	6a 00                	push   $0x0
  802624:	6a 00                	push   $0x0
  802626:	6a 00                	push   $0x0
  802628:	6a 00                	push   $0x0
  80262a:	6a 07                	push   $0x7
  80262c:	e8 ec fc ff ff       	call   80231d <syscall>
  802631:	83 c4 18             	add    $0x18,%esp
}
  802634:	c9                   	leave  
  802635:	c3                   	ret    

00802636 <sys_exit_env>:


void sys_exit_env(void)
{
  802636:	55                   	push   %ebp
  802637:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802639:	6a 00                	push   $0x0
  80263b:	6a 00                	push   $0x0
  80263d:	6a 00                	push   $0x0
  80263f:	6a 00                	push   $0x0
  802641:	6a 00                	push   $0x0
  802643:	6a 1c                	push   $0x1c
  802645:	e8 d3 fc ff ff       	call   80231d <syscall>
  80264a:	83 c4 18             	add    $0x18,%esp
}
  80264d:	90                   	nop
  80264e:	c9                   	leave  
  80264f:	c3                   	ret    

00802650 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802650:	55                   	push   %ebp
  802651:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802653:	6a 00                	push   $0x0
  802655:	6a 00                	push   $0x0
  802657:	ff 75 10             	pushl  0x10(%ebp)
  80265a:	ff 75 0c             	pushl  0xc(%ebp)
  80265d:	ff 75 08             	pushl  0x8(%ebp)
  802660:	6a 13                	push   $0x13
  802662:	e8 b6 fc ff ff       	call   80231d <syscall>
  802667:	83 c4 18             	add    $0x18,%esp
	return ;
  80266a:	90                   	nop
}
  80266b:	c9                   	leave  
  80266c:	c3                   	ret    

0080266d <sys_rcr2>:
uint32 sys_rcr2()
{
  80266d:	55                   	push   %ebp
  80266e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802670:	6a 00                	push   $0x0
  802672:	6a 00                	push   $0x0
  802674:	6a 00                	push   $0x0
  802676:	6a 00                	push   $0x0
  802678:	6a 00                	push   $0x0
  80267a:	6a 1e                	push   $0x1e
  80267c:	e8 9c fc ff ff       	call   80231d <syscall>
  802681:	83 c4 18             	add    $0x18,%esp
}
  802684:	c9                   	leave  
  802685:	c3                   	ret    

00802686 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802686:	55                   	push   %ebp
  802687:	89 e5                	mov    %esp,%ebp
  802689:	83 ec 04             	sub    $0x4,%esp
  80268c:	8b 45 08             	mov    0x8(%ebp),%eax
  80268f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802692:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802696:	6a 00                	push   $0x0
  802698:	6a 00                	push   $0x0
  80269a:	6a 00                	push   $0x0
  80269c:	6a 00                	push   $0x0
  80269e:	50                   	push   %eax
  80269f:	6a 1f                	push   $0x1f
  8026a1:	e8 77 fc ff ff       	call   80231d <syscall>
  8026a6:	83 c4 18             	add    $0x18,%esp
	return ;
  8026a9:	90                   	nop
}
  8026aa:	c9                   	leave  
  8026ab:	c3                   	ret    

008026ac <rsttst>:
void rsttst()
{
  8026ac:	55                   	push   %ebp
  8026ad:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8026af:	6a 00                	push   $0x0
  8026b1:	6a 00                	push   $0x0
  8026b3:	6a 00                	push   $0x0
  8026b5:	6a 00                	push   $0x0
  8026b7:	6a 00                	push   $0x0
  8026b9:	6a 21                	push   $0x21
  8026bb:	e8 5d fc ff ff       	call   80231d <syscall>
  8026c0:	83 c4 18             	add    $0x18,%esp
	return ;
  8026c3:	90                   	nop
}
  8026c4:	c9                   	leave  
  8026c5:	c3                   	ret    

008026c6 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8026c6:	55                   	push   %ebp
  8026c7:	89 e5                	mov    %esp,%ebp
  8026c9:	83 ec 04             	sub    $0x4,%esp
  8026cc:	8b 45 14             	mov    0x14(%ebp),%eax
  8026cf:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8026d2:	8b 55 18             	mov    0x18(%ebp),%edx
  8026d5:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8026d9:	52                   	push   %edx
  8026da:	50                   	push   %eax
  8026db:	ff 75 10             	pushl  0x10(%ebp)
  8026de:	ff 75 0c             	pushl  0xc(%ebp)
  8026e1:	ff 75 08             	pushl  0x8(%ebp)
  8026e4:	6a 20                	push   $0x20
  8026e6:	e8 32 fc ff ff       	call   80231d <syscall>
  8026eb:	83 c4 18             	add    $0x18,%esp
	return ;
  8026ee:	90                   	nop
}
  8026ef:	c9                   	leave  
  8026f0:	c3                   	ret    

008026f1 <chktst>:
void chktst(uint32 n)
{
  8026f1:	55                   	push   %ebp
  8026f2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8026f4:	6a 00                	push   $0x0
  8026f6:	6a 00                	push   $0x0
  8026f8:	6a 00                	push   $0x0
  8026fa:	6a 00                	push   $0x0
  8026fc:	ff 75 08             	pushl  0x8(%ebp)
  8026ff:	6a 22                	push   $0x22
  802701:	e8 17 fc ff ff       	call   80231d <syscall>
  802706:	83 c4 18             	add    $0x18,%esp
	return ;
  802709:	90                   	nop
}
  80270a:	c9                   	leave  
  80270b:	c3                   	ret    

0080270c <inctst>:

void inctst()
{
  80270c:	55                   	push   %ebp
  80270d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80270f:	6a 00                	push   $0x0
  802711:	6a 00                	push   $0x0
  802713:	6a 00                	push   $0x0
  802715:	6a 00                	push   $0x0
  802717:	6a 00                	push   $0x0
  802719:	6a 23                	push   $0x23
  80271b:	e8 fd fb ff ff       	call   80231d <syscall>
  802720:	83 c4 18             	add    $0x18,%esp
	return ;
  802723:	90                   	nop
}
  802724:	c9                   	leave  
  802725:	c3                   	ret    

00802726 <gettst>:
uint32 gettst()
{
  802726:	55                   	push   %ebp
  802727:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802729:	6a 00                	push   $0x0
  80272b:	6a 00                	push   $0x0
  80272d:	6a 00                	push   $0x0
  80272f:	6a 00                	push   $0x0
  802731:	6a 00                	push   $0x0
  802733:	6a 24                	push   $0x24
  802735:	e8 e3 fb ff ff       	call   80231d <syscall>
  80273a:	83 c4 18             	add    $0x18,%esp
}
  80273d:	c9                   	leave  
  80273e:	c3                   	ret    

0080273f <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80273f:	55                   	push   %ebp
  802740:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802742:	6a 00                	push   $0x0
  802744:	6a 00                	push   $0x0
  802746:	6a 00                	push   $0x0
  802748:	6a 00                	push   $0x0
  80274a:	6a 00                	push   $0x0
  80274c:	6a 25                	push   $0x25
  80274e:	e8 ca fb ff ff       	call   80231d <syscall>
  802753:	83 c4 18             	add    $0x18,%esp
  802756:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  80275b:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  802760:	c9                   	leave  
  802761:	c3                   	ret    

00802762 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802762:	55                   	push   %ebp
  802763:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802765:	8b 45 08             	mov    0x8(%ebp),%eax
  802768:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80276d:	6a 00                	push   $0x0
  80276f:	6a 00                	push   $0x0
  802771:	6a 00                	push   $0x0
  802773:	6a 00                	push   $0x0
  802775:	ff 75 08             	pushl  0x8(%ebp)
  802778:	6a 26                	push   $0x26
  80277a:	e8 9e fb ff ff       	call   80231d <syscall>
  80277f:	83 c4 18             	add    $0x18,%esp
	return ;
  802782:	90                   	nop
}
  802783:	c9                   	leave  
  802784:	c3                   	ret    

00802785 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802785:	55                   	push   %ebp
  802786:	89 e5                	mov    %esp,%ebp
  802788:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802789:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80278c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80278f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802792:	8b 45 08             	mov    0x8(%ebp),%eax
  802795:	6a 00                	push   $0x0
  802797:	53                   	push   %ebx
  802798:	51                   	push   %ecx
  802799:	52                   	push   %edx
  80279a:	50                   	push   %eax
  80279b:	6a 27                	push   $0x27
  80279d:	e8 7b fb ff ff       	call   80231d <syscall>
  8027a2:	83 c4 18             	add    $0x18,%esp
}
  8027a5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8027a8:	c9                   	leave  
  8027a9:	c3                   	ret    

008027aa <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8027aa:	55                   	push   %ebp
  8027ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8027ad:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b3:	6a 00                	push   $0x0
  8027b5:	6a 00                	push   $0x0
  8027b7:	6a 00                	push   $0x0
  8027b9:	52                   	push   %edx
  8027ba:	50                   	push   %eax
  8027bb:	6a 28                	push   $0x28
  8027bd:	e8 5b fb ff ff       	call   80231d <syscall>
  8027c2:	83 c4 18             	add    $0x18,%esp
}
  8027c5:	c9                   	leave  
  8027c6:	c3                   	ret    

008027c7 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8027c7:	55                   	push   %ebp
  8027c8:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8027ca:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8027cd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8027d3:	6a 00                	push   $0x0
  8027d5:	51                   	push   %ecx
  8027d6:	ff 75 10             	pushl  0x10(%ebp)
  8027d9:	52                   	push   %edx
  8027da:	50                   	push   %eax
  8027db:	6a 29                	push   $0x29
  8027dd:	e8 3b fb ff ff       	call   80231d <syscall>
  8027e2:	83 c4 18             	add    $0x18,%esp
}
  8027e5:	c9                   	leave  
  8027e6:	c3                   	ret    

008027e7 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8027e7:	55                   	push   %ebp
  8027e8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8027ea:	6a 00                	push   $0x0
  8027ec:	6a 00                	push   $0x0
  8027ee:	ff 75 10             	pushl  0x10(%ebp)
  8027f1:	ff 75 0c             	pushl  0xc(%ebp)
  8027f4:	ff 75 08             	pushl  0x8(%ebp)
  8027f7:	6a 12                	push   $0x12
  8027f9:	e8 1f fb ff ff       	call   80231d <syscall>
  8027fe:	83 c4 18             	add    $0x18,%esp
	return ;
  802801:	90                   	nop
}
  802802:	c9                   	leave  
  802803:	c3                   	ret    

00802804 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802804:	55                   	push   %ebp
  802805:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802807:	8b 55 0c             	mov    0xc(%ebp),%edx
  80280a:	8b 45 08             	mov    0x8(%ebp),%eax
  80280d:	6a 00                	push   $0x0
  80280f:	6a 00                	push   $0x0
  802811:	6a 00                	push   $0x0
  802813:	52                   	push   %edx
  802814:	50                   	push   %eax
  802815:	6a 2a                	push   $0x2a
  802817:	e8 01 fb ff ff       	call   80231d <syscall>
  80281c:	83 c4 18             	add    $0x18,%esp
	return;
  80281f:	90                   	nop
}
  802820:	c9                   	leave  
  802821:	c3                   	ret    

00802822 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802822:	55                   	push   %ebp
  802823:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802825:	6a 00                	push   $0x0
  802827:	6a 00                	push   $0x0
  802829:	6a 00                	push   $0x0
  80282b:	6a 00                	push   $0x0
  80282d:	6a 00                	push   $0x0
  80282f:	6a 2b                	push   $0x2b
  802831:	e8 e7 fa ff ff       	call   80231d <syscall>
  802836:	83 c4 18             	add    $0x18,%esp
}
  802839:	c9                   	leave  
  80283a:	c3                   	ret    

0080283b <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80283b:	55                   	push   %ebp
  80283c:	89 e5                	mov    %esp,%ebp
  80283e:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802841:	83 ec 04             	sub    $0x4,%esp
  802844:	68 58 3b 80 00       	push   $0x803b58
  802849:	68 0a 01 00 00       	push   $0x10a
  80284e:	68 68 3b 80 00       	push   $0x803b68
  802853:	e8 39 e1 ff ff       	call   800991 <_panic>

00802858 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802858:	55                   	push   %ebp
  802859:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80285b:	6a 00                	push   $0x0
  80285d:	6a 00                	push   $0x0
  80285f:	6a 00                	push   $0x0
  802861:	ff 75 0c             	pushl  0xc(%ebp)
  802864:	ff 75 08             	pushl  0x8(%ebp)
  802867:	6a 33                	push   $0x33
  802869:	e8 af fa ff ff       	call   80231d <syscall>
  80286e:	83 c4 18             	add    $0x18,%esp
	return;
  802871:	90                   	nop
}
  802872:	c9                   	leave  
  802873:	c3                   	ret    

00802874 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802874:	55                   	push   %ebp
  802875:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802877:	6a 00                	push   $0x0
  802879:	6a 00                	push   $0x0
  80287b:	6a 00                	push   $0x0
  80287d:	ff 75 0c             	pushl  0xc(%ebp)
  802880:	ff 75 08             	pushl  0x8(%ebp)
  802883:	6a 34                	push   $0x34
  802885:	e8 93 fa ff ff       	call   80231d <syscall>
  80288a:	83 c4 18             	add    $0x18,%esp
	return ;
  80288d:	90                   	nop
}
  80288e:	c9                   	leave  
  80288f:	c3                   	ret    

00802890 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802890:	55                   	push   %ebp
  802891:	89 e5                	mov    %esp,%ebp
  802893:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802896:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80289d:	eb 36                	jmp    8028d5 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80289f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028a2:	c1 e0 04             	shl    $0x4,%eax
  8028a5:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8028aa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028b0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028b3:	c1 e0 04             	shl    $0x4,%eax
  8028b6:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  8028bb:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028c1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028c4:	c1 e0 04             	shl    $0x4,%eax
  8028c7:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8028cc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028d2:	ff 45 fc             	incl   -0x4(%ebp)
  8028d5:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8028d9:	7e c4                	jle    80289f <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8028db:	90                   	nop
  8028dc:	c9                   	leave  
  8028dd:	c3                   	ret    

008028de <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8028de:	55                   	push   %ebp
  8028df:	89 e5                	mov    %esp,%ebp
  8028e1:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8028e4:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8028eb:	eb 24                	jmp    802911 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8028ed:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028f0:	c1 e0 04             	shl    $0x4,%eax
  8028f3:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8028f8:	8b 00                	mov    (%eax),%eax
  8028fa:	83 ec 04             	sub    $0x4,%esp
  8028fd:	50                   	push   %eax
  8028fe:	ff 75 f4             	pushl  -0xc(%ebp)
  802901:	68 78 3b 80 00       	push   $0x803b78
  802906:	e8 54 e3 ff ff       	call   800c5f <cprintf>
  80290b:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80290e:	ff 45 f4             	incl   -0xc(%ebp)
  802911:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802915:	7e d6                	jle    8028ed <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802917:	90                   	nop
  802918:	c9                   	leave  
  802919:	c3                   	ret    

0080291a <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80291a:	55                   	push   %ebp
  80291b:	89 e5                	mov    %esp,%ebp
  80291d:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802920:	8b 45 08             	mov    0x8(%ebp),%eax
  802923:	83 e8 0a             	sub    $0xa,%eax
  802926:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802929:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80292c:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80292f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802932:	8a 00                	mov    (%eax),%al
  802934:	0f b6 c0             	movzbl %al,%eax
  802937:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  80293a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80293d:	ba 01 00 00 00       	mov    $0x1,%edx
  802942:	88 c1                	mov    %al,%cl
  802944:	d3 e2                	shl    %cl,%edx
  802946:	89 d0                	mov    %edx,%eax

}
  802948:	c9                   	leave  
  802949:	c3                   	ret    

0080294a <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  80294a:	55                   	push   %ebp
  80294b:	89 e5                	mov    %esp,%ebp
  80294d:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802950:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802954:	75 0a                	jne    802960 <alloc_block+0x16>
  802956:	b8 00 00 00 00       	mov    $0x0,%eax
  80295b:	e9 9e 04 00 00       	jmp    802dfe <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802960:	8b 45 08             	mov    0x8(%ebp),%eax
  802963:	83 c0 0a             	add    $0xa,%eax
  802966:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802969:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802970:	eb 1e                	jmp    802990 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802972:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802975:	ba 01 00 00 00       	mov    $0x1,%edx
  80297a:	88 c1                	mov    %al,%cl
  80297c:	d3 e2                	shl    %cl,%edx
  80297e:	89 d0                	mov    %edx,%eax
  802980:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802983:	72 08                	jb     80298d <alloc_block+0x43>
			level=i;
  802985:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802988:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80298b:	eb 09                	jmp    802996 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80298d:	ff 45 f0             	incl   -0x10(%ebp)
  802990:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802994:	7e dc                	jle    802972 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802996:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80299d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029a0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8029a3:	eb 23                	jmp    8029c8 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8029a5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029a8:	c1 e0 04             	shl    $0x4,%eax
  8029ab:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8029b0:	8b 00                	mov    (%eax),%eax
  8029b2:	85 c0                	test   %eax,%eax
  8029b4:	74 0f                	je     8029c5 <alloc_block+0x7b>
			found = 1;
  8029b6:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8029bd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029c0:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8029c3:	eb 09                	jmp    8029ce <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8029c5:	ff 45 e4             	incl   -0x1c(%ebp)
  8029c8:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8029cc:	7e d7                	jle    8029a5 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8029ce:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8029d2:	0f 85 4e 03 00 00    	jne    802d26 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8029d8:	e8 f7 f2 ff ff       	call   801cd4 <create_buddy_space>
  8029dd:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8029e0:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8029e4:	75 0a                	jne    8029f0 <alloc_block+0xa6>
  8029e6:	b8 00 00 00 00       	mov    $0x0,%eax
  8029eb:	e9 0e 04 00 00       	jmp    802dfe <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8029f0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8029f3:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8029f6:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8029f9:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8029fc:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8029ff:	05 00 08 00 00       	add    $0x800,%eax
  802a04:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802a07:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802a0a:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802a0d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a10:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802a14:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a17:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802a1a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a1d:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802a21:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a24:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802a27:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802a2b:	75 14                	jne    802a41 <alloc_block+0xf7>
  802a2d:	83 ec 04             	sub    $0x4,%esp
  802a30:	68 88 3b 80 00       	push   $0x803b88
  802a35:	6a 5a                	push   $0x5a
  802a37:	68 ab 3b 80 00       	push   $0x803bab
  802a3c:	e8 50 df ff ff       	call   800991 <_panic>
  802a41:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802a47:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a4a:	89 50 02             	mov    %edx,0x2(%eax)
  802a4d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a50:	8b 40 02             	mov    0x2(%eax),%eax
  802a53:	85 c0                	test   %eax,%eax
  802a55:	74 0d                	je     802a64 <alloc_block+0x11a>
  802a57:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802a5c:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802a5f:	89 50 06             	mov    %edx,0x6(%eax)
  802a62:	eb 08                	jmp    802a6c <alloc_block+0x122>
  802a64:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a67:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802a6c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a6f:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802a74:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a77:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a7e:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802a83:	40                   	inc    %eax
  802a84:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802a89:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802a8d:	75 14                	jne    802aa3 <alloc_block+0x159>
  802a8f:	83 ec 04             	sub    $0x4,%esp
  802a92:	68 88 3b 80 00       	push   $0x803b88
  802a97:	6a 5b                	push   $0x5b
  802a99:	68 ab 3b 80 00       	push   $0x803bab
  802a9e:	e8 ee de ff ff       	call   800991 <_panic>
  802aa3:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802aa9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802aac:	89 50 02             	mov    %edx,0x2(%eax)
  802aaf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ab2:	8b 40 02             	mov    0x2(%eax),%eax
  802ab5:	85 c0                	test   %eax,%eax
  802ab7:	74 0d                	je     802ac6 <alloc_block+0x17c>
  802ab9:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802abe:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802ac1:	89 50 06             	mov    %edx,0x6(%eax)
  802ac4:	eb 08                	jmp    802ace <alloc_block+0x184>
  802ac6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ac9:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802ace:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ad1:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802ad6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ad9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ae0:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802ae5:	40                   	inc    %eax
  802ae6:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802aeb:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802af2:	e9 2f 02 00 00       	jmp    802d26 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802af7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802afa:	c1 e0 04             	shl    $0x4,%eax
  802afd:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b02:	8b 00                	mov    (%eax),%eax
  802b04:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802b07:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802b0b:	75 14                	jne    802b21 <alloc_block+0x1d7>
  802b0d:	83 ec 04             	sub    $0x4,%esp
  802b10:	68 c3 3b 80 00       	push   $0x803bc3
  802b15:	6a 62                	push   $0x62
  802b17:	68 ab 3b 80 00       	push   $0x803bab
  802b1c:	e8 70 de ff ff       	call   800991 <_panic>
  802b21:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b24:	8b 40 02             	mov    0x2(%eax),%eax
  802b27:	85 c0                	test   %eax,%eax
  802b29:	74 11                	je     802b3c <alloc_block+0x1f2>
  802b2b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b2e:	8b 40 02             	mov    0x2(%eax),%eax
  802b31:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b34:	8b 52 06             	mov    0x6(%edx),%edx
  802b37:	89 50 06             	mov    %edx,0x6(%eax)
  802b3a:	eb 14                	jmp    802b50 <alloc_block+0x206>
  802b3c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b3f:	8b 40 06             	mov    0x6(%eax),%eax
  802b42:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b45:	c1 e2 04             	shl    $0x4,%edx
  802b48:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802b4e:	89 02                	mov    %eax,(%edx)
  802b50:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b53:	8b 40 06             	mov    0x6(%eax),%eax
  802b56:	85 c0                	test   %eax,%eax
  802b58:	74 11                	je     802b6b <alloc_block+0x221>
  802b5a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b5d:	8b 40 06             	mov    0x6(%eax),%eax
  802b60:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b63:	8b 52 02             	mov    0x2(%edx),%edx
  802b66:	89 50 02             	mov    %edx,0x2(%eax)
  802b69:	eb 14                	jmp    802b7f <alloc_block+0x235>
  802b6b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b6e:	8b 40 02             	mov    0x2(%eax),%eax
  802b71:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b74:	c1 e2 04             	shl    $0x4,%edx
  802b77:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802b7d:	89 02                	mov    %eax,(%edx)
  802b7f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b82:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802b89:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b8c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b93:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b96:	c1 e0 04             	shl    $0x4,%eax
  802b99:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802b9e:	8b 00                	mov    (%eax),%eax
  802ba0:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ba3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ba6:	c1 e0 04             	shl    $0x4,%eax
  802ba9:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802bae:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802bb0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bb3:	48                   	dec    %eax
  802bb4:	ba 01 00 00 00       	mov    $0x1,%edx
  802bb9:	88 c1                	mov    %al,%cl
  802bbb:	d3 e2                	shl    %cl,%edx
  802bbd:	89 d0                	mov    %edx,%eax
  802bbf:	89 c2                	mov    %eax,%edx
  802bc1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bc4:	31 d0                	xor    %edx,%eax
  802bc6:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802bc9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bcc:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802bcf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bd2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bd5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bd8:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802bda:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bdd:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802be1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802be4:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802be8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802beb:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bee:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bf1:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802bf3:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802bf7:	75 14                	jne    802c0d <alloc_block+0x2c3>
  802bf9:	83 ec 04             	sub    $0x4,%esp
  802bfc:	68 88 3b 80 00       	push   $0x803b88
  802c01:	6a 69                	push   $0x69
  802c03:	68 ab 3b 80 00       	push   $0x803bab
  802c08:	e8 84 dd ff ff       	call   800991 <_panic>
  802c0d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c10:	48                   	dec    %eax
  802c11:	c1 e0 04             	shl    $0x4,%eax
  802c14:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c19:	8b 10                	mov    (%eax),%edx
  802c1b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c1e:	89 50 02             	mov    %edx,0x2(%eax)
  802c21:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c24:	8b 40 02             	mov    0x2(%eax),%eax
  802c27:	85 c0                	test   %eax,%eax
  802c29:	74 16                	je     802c41 <alloc_block+0x2f7>
  802c2b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c2e:	48                   	dec    %eax
  802c2f:	c1 e0 04             	shl    $0x4,%eax
  802c32:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c37:	8b 00                	mov    (%eax),%eax
  802c39:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802c3c:	89 50 06             	mov    %edx,0x6(%eax)
  802c3f:	eb 12                	jmp    802c53 <alloc_block+0x309>
  802c41:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c44:	48                   	dec    %eax
  802c45:	c1 e0 04             	shl    $0x4,%eax
  802c48:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802c4e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c51:	89 02                	mov    %eax,(%edx)
  802c53:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c56:	48                   	dec    %eax
  802c57:	c1 e0 04             	shl    $0x4,%eax
  802c5a:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802c60:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c63:	89 02                	mov    %eax,(%edx)
  802c65:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c68:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c6f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c72:	48                   	dec    %eax
  802c73:	89 c2                	mov    %eax,%edx
  802c75:	c1 e2 04             	shl    $0x4,%edx
  802c78:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802c7e:	8b 12                	mov    (%edx),%edx
  802c80:	42                   	inc    %edx
  802c81:	c1 e0 04             	shl    $0x4,%eax
  802c84:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c89:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802c8b:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802c8f:	75 14                	jne    802ca5 <alloc_block+0x35b>
  802c91:	83 ec 04             	sub    $0x4,%esp
  802c94:	68 88 3b 80 00       	push   $0x803b88
  802c99:	6a 6a                	push   $0x6a
  802c9b:	68 ab 3b 80 00       	push   $0x803bab
  802ca0:	e8 ec dc ff ff       	call   800991 <_panic>
  802ca5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ca8:	48                   	dec    %eax
  802ca9:	c1 e0 04             	shl    $0x4,%eax
  802cac:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802cb1:	8b 10                	mov    (%eax),%edx
  802cb3:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cb6:	89 50 02             	mov    %edx,0x2(%eax)
  802cb9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cbc:	8b 40 02             	mov    0x2(%eax),%eax
  802cbf:	85 c0                	test   %eax,%eax
  802cc1:	74 16                	je     802cd9 <alloc_block+0x38f>
  802cc3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cc6:	48                   	dec    %eax
  802cc7:	c1 e0 04             	shl    $0x4,%eax
  802cca:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ccf:	8b 00                	mov    (%eax),%eax
  802cd1:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802cd4:	89 50 06             	mov    %edx,0x6(%eax)
  802cd7:	eb 12                	jmp    802ceb <alloc_block+0x3a1>
  802cd9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cdc:	48                   	dec    %eax
  802cdd:	c1 e0 04             	shl    $0x4,%eax
  802ce0:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802ce6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ce9:	89 02                	mov    %eax,(%edx)
  802ceb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cee:	48                   	dec    %eax
  802cef:	c1 e0 04             	shl    $0x4,%eax
  802cf2:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802cf8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cfb:	89 02                	mov    %eax,(%edx)
  802cfd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d00:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d07:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d0a:	48                   	dec    %eax
  802d0b:	89 c2                	mov    %eax,%edx
  802d0d:	c1 e2 04             	shl    $0x4,%edx
  802d10:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802d16:	8b 12                	mov    (%edx),%edx
  802d18:	42                   	inc    %edx
  802d19:	c1 e0 04             	shl    $0x4,%eax
  802d1c:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802d21:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802d23:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802d26:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d29:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d2c:	0f 87 c5 fd ff ff    	ja     802af7 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802d32:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d35:	c1 e0 04             	shl    $0x4,%eax
  802d38:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d3d:	8b 00                	mov    (%eax),%eax
  802d3f:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802d42:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802d46:	75 14                	jne    802d5c <alloc_block+0x412>
  802d48:	83 ec 04             	sub    $0x4,%esp
  802d4b:	68 c3 3b 80 00       	push   $0x803bc3
  802d50:	6a 6e                	push   $0x6e
  802d52:	68 ab 3b 80 00       	push   $0x803bab
  802d57:	e8 35 dc ff ff       	call   800991 <_panic>
  802d5c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d5f:	8b 40 02             	mov    0x2(%eax),%eax
  802d62:	85 c0                	test   %eax,%eax
  802d64:	74 11                	je     802d77 <alloc_block+0x42d>
  802d66:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d69:	8b 40 02             	mov    0x2(%eax),%eax
  802d6c:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802d6f:	8b 52 06             	mov    0x6(%edx),%edx
  802d72:	89 50 06             	mov    %edx,0x6(%eax)
  802d75:	eb 14                	jmp    802d8b <alloc_block+0x441>
  802d77:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d7a:	8b 40 06             	mov    0x6(%eax),%eax
  802d7d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802d80:	c1 e2 04             	shl    $0x4,%edx
  802d83:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802d89:	89 02                	mov    %eax,(%edx)
  802d8b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d8e:	8b 40 06             	mov    0x6(%eax),%eax
  802d91:	85 c0                	test   %eax,%eax
  802d93:	74 11                	je     802da6 <alloc_block+0x45c>
  802d95:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d98:	8b 40 06             	mov    0x6(%eax),%eax
  802d9b:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802d9e:	8b 52 02             	mov    0x2(%edx),%edx
  802da1:	89 50 02             	mov    %edx,0x2(%eax)
  802da4:	eb 14                	jmp    802dba <alloc_block+0x470>
  802da6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802da9:	8b 40 02             	mov    0x2(%eax),%eax
  802dac:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802daf:	c1 e2 04             	shl    $0x4,%edx
  802db2:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802db8:	89 02                	mov    %eax,(%edx)
  802dba:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dbd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802dc4:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dc7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dd1:	c1 e0 04             	shl    $0x4,%eax
  802dd4:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802dd9:	8b 00                	mov    (%eax),%eax
  802ddb:	8d 50 ff             	lea    -0x1(%eax),%edx
  802dde:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802de1:	c1 e0 04             	shl    $0x4,%eax
  802de4:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802de9:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802deb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dee:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802df2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802df5:	83 c0 0a             	add    $0xa,%eax
  802df8:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802dfb:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802dfe:	c9                   	leave  
  802dff:	c3                   	ret    

00802e00 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802e00:	55                   	push   %ebp
  802e01:	89 e5                	mov    %esp,%ebp
  802e03:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802e06:	8b 45 08             	mov    0x8(%ebp),%eax
  802e09:	83 e8 0a             	sub    $0xa,%eax
  802e0c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802e0f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e12:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802e15:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e18:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802e1c:	e9 1a 01 00 00       	jmp    802f3b <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802e21:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e24:	83 c0 0a             	add    $0xa,%eax
  802e27:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802e2a:	ff 75 ec             	pushl  -0x14(%ebp)
  802e2d:	e8 e8 fa ff ff       	call   80291a <get_block_size>
  802e32:	83 c4 04             	add    $0x4,%esp
  802e35:	33 45 f4             	xor    -0xc(%ebp),%eax
  802e38:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802e3b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e3e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802e41:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e44:	8a 40 01             	mov    0x1(%eax),%al
  802e47:	3c 01                	cmp    $0x1,%al
  802e49:	0f 85 f9 00 00 00    	jne    802f48 <free_block+0x148>
  802e4f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e52:	8a 10                	mov    (%eax),%dl
  802e54:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e57:	8a 00                	mov    (%eax),%al
  802e59:	38 c2                	cmp    %al,%dl
  802e5b:	0f 85 e7 00 00 00    	jne    802f48 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802e61:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e64:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e67:	73 06                	jae    802e6f <free_block+0x6f>
  802e69:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e6c:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802e6f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802e73:	75 17                	jne    802e8c <free_block+0x8c>
  802e75:	83 ec 04             	sub    $0x4,%esp
  802e78:	68 c3 3b 80 00       	push   $0x803bc3
  802e7d:	68 83 00 00 00       	push   $0x83
  802e82:	68 ab 3b 80 00       	push   $0x803bab
  802e87:	e8 05 db ff ff       	call   800991 <_panic>
  802e8c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e8f:	8b 40 02             	mov    0x2(%eax),%eax
  802e92:	85 c0                	test   %eax,%eax
  802e94:	74 11                	je     802ea7 <free_block+0xa7>
  802e96:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e99:	8b 40 02             	mov    0x2(%eax),%eax
  802e9c:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802e9f:	8b 52 06             	mov    0x6(%edx),%edx
  802ea2:	89 50 06             	mov    %edx,0x6(%eax)
  802ea5:	eb 19                	jmp    802ec0 <free_block+0xc0>
  802ea7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eaa:	8a 00                	mov    (%eax),%al
  802eac:	0f b6 d0             	movzbl %al,%edx
  802eaf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eb2:	8b 40 06             	mov    0x6(%eax),%eax
  802eb5:	c1 e2 04             	shl    $0x4,%edx
  802eb8:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802ebe:	89 02                	mov    %eax,(%edx)
  802ec0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ec3:	8b 40 06             	mov    0x6(%eax),%eax
  802ec6:	85 c0                	test   %eax,%eax
  802ec8:	74 11                	je     802edb <free_block+0xdb>
  802eca:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ecd:	8b 40 06             	mov    0x6(%eax),%eax
  802ed0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802ed3:	8b 52 02             	mov    0x2(%edx),%edx
  802ed6:	89 50 02             	mov    %edx,0x2(%eax)
  802ed9:	eb 19                	jmp    802ef4 <free_block+0xf4>
  802edb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ede:	8a 00                	mov    (%eax),%al
  802ee0:	0f b6 d0             	movzbl %al,%edx
  802ee3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ee6:	8b 40 02             	mov    0x2(%eax),%eax
  802ee9:	c1 e2 04             	shl    $0x4,%edx
  802eec:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802ef2:	89 02                	mov    %eax,(%edx)
  802ef4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ef7:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802efe:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f01:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f08:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f0b:	8a 00                	mov    (%eax),%al
  802f0d:	0f b6 c0             	movzbl %al,%eax
  802f10:	89 c2                	mov    %eax,%edx
  802f12:	c1 e2 04             	shl    $0x4,%edx
  802f15:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802f1b:	8b 12                	mov    (%edx),%edx
  802f1d:	4a                   	dec    %edx
  802f1e:	c1 e0 04             	shl    $0x4,%eax
  802f21:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802f26:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802f28:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f2b:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802f2e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f31:	8a 00                	mov    (%eax),%al
  802f33:	8d 50 01             	lea    0x1(%eax),%edx
  802f36:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f39:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f3b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f3e:	8a 00                	mov    (%eax),%al
  802f40:	3c 0b                	cmp    $0xb,%al
  802f42:	0f 86 d9 fe ff ff    	jbe    802e21 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802f48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f4b:	8a 00                	mov    (%eax),%al
  802f4d:	3c 0b                	cmp    $0xb,%al
  802f4f:	76 1c                	jbe    802f6d <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802f51:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f54:	83 c0 0a             	add    $0xa,%eax
  802f57:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802f5a:	83 ec 0c             	sub    $0xc,%esp
  802f5d:	ff 75 e0             	pushl  -0x20(%ebp)
  802f60:	e8 b9 ed ff ff       	call   801d1e <delete_buddy_space>
  802f65:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802f68:	e9 af 00 00 00       	jmp    80301c <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802f6d:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802f71:	75 17                	jne    802f8a <free_block+0x18a>
  802f73:	83 ec 04             	sub    $0x4,%esp
  802f76:	68 88 3b 80 00       	push   $0x803b88
  802f7b:	68 8d 00 00 00       	push   $0x8d
  802f80:	68 ab 3b 80 00       	push   $0x803bab
  802f85:	e8 07 da ff ff       	call   800991 <_panic>
  802f8a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f8d:	8a 00                	mov    (%eax),%al
  802f8f:	0f b6 c0             	movzbl %al,%eax
  802f92:	c1 e0 04             	shl    $0x4,%eax
  802f95:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802f9a:	8b 10                	mov    (%eax),%edx
  802f9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f9f:	89 50 02             	mov    %edx,0x2(%eax)
  802fa2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fa5:	8b 40 02             	mov    0x2(%eax),%eax
  802fa8:	85 c0                	test   %eax,%eax
  802faa:	74 1a                	je     802fc6 <free_block+0x1c6>
  802fac:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802faf:	8a 00                	mov    (%eax),%al
  802fb1:	0f b6 c0             	movzbl %al,%eax
  802fb4:	c1 e0 04             	shl    $0x4,%eax
  802fb7:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802fbc:	8b 00                	mov    (%eax),%eax
  802fbe:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802fc1:	89 50 06             	mov    %edx,0x6(%eax)
  802fc4:	eb 16                	jmp    802fdc <free_block+0x1dc>
  802fc6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fc9:	8a 00                	mov    (%eax),%al
  802fcb:	0f b6 c0             	movzbl %al,%eax
  802fce:	c1 e0 04             	shl    $0x4,%eax
  802fd1:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802fd7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fda:	89 02                	mov    %eax,(%edx)
  802fdc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fdf:	8a 00                	mov    (%eax),%al
  802fe1:	0f b6 c0             	movzbl %al,%eax
  802fe4:	c1 e0 04             	shl    $0x4,%eax
  802fe7:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802fed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ff0:	89 02                	mov    %eax,(%edx)
  802ff2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ff5:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ffc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fff:	8a 00                	mov    (%eax),%al
  803001:	0f b6 c0             	movzbl %al,%eax
  803004:	89 c2                	mov    %eax,%edx
  803006:	c1 e2 04             	shl    $0x4,%edx
  803009:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80300f:	8b 12                	mov    (%edx),%edx
  803011:	42                   	inc    %edx
  803012:	c1 e0 04             	shl    $0x4,%eax
  803015:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80301a:	89 10                	mov    %edx,(%eax)
}
  80301c:	90                   	nop
  80301d:	c9                   	leave  
  80301e:	c3                   	ret    

0080301f <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80301f:	55                   	push   %ebp
  803020:	89 e5                	mov    %esp,%ebp
  803022:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803025:	83 ec 04             	sub    $0x4,%esp
  803028:	68 e4 3b 80 00       	push   $0x803be4
  80302d:	68 9c 00 00 00       	push   $0x9c
  803032:	68 ab 3b 80 00       	push   $0x803bab
  803037:	e8 55 d9 ff ff       	call   800991 <_panic>

0080303c <__udivdi3>:
  80303c:	55                   	push   %ebp
  80303d:	57                   	push   %edi
  80303e:	56                   	push   %esi
  80303f:	53                   	push   %ebx
  803040:	83 ec 1c             	sub    $0x1c,%esp
  803043:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803047:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80304b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80304f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803053:	89 ca                	mov    %ecx,%edx
  803055:	89 f8                	mov    %edi,%eax
  803057:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80305b:	85 f6                	test   %esi,%esi
  80305d:	75 2d                	jne    80308c <__udivdi3+0x50>
  80305f:	39 cf                	cmp    %ecx,%edi
  803061:	77 65                	ja     8030c8 <__udivdi3+0x8c>
  803063:	89 fd                	mov    %edi,%ebp
  803065:	85 ff                	test   %edi,%edi
  803067:	75 0b                	jne    803074 <__udivdi3+0x38>
  803069:	b8 01 00 00 00       	mov    $0x1,%eax
  80306e:	31 d2                	xor    %edx,%edx
  803070:	f7 f7                	div    %edi
  803072:	89 c5                	mov    %eax,%ebp
  803074:	31 d2                	xor    %edx,%edx
  803076:	89 c8                	mov    %ecx,%eax
  803078:	f7 f5                	div    %ebp
  80307a:	89 c1                	mov    %eax,%ecx
  80307c:	89 d8                	mov    %ebx,%eax
  80307e:	f7 f5                	div    %ebp
  803080:	89 cf                	mov    %ecx,%edi
  803082:	89 fa                	mov    %edi,%edx
  803084:	83 c4 1c             	add    $0x1c,%esp
  803087:	5b                   	pop    %ebx
  803088:	5e                   	pop    %esi
  803089:	5f                   	pop    %edi
  80308a:	5d                   	pop    %ebp
  80308b:	c3                   	ret    
  80308c:	39 ce                	cmp    %ecx,%esi
  80308e:	77 28                	ja     8030b8 <__udivdi3+0x7c>
  803090:	0f bd fe             	bsr    %esi,%edi
  803093:	83 f7 1f             	xor    $0x1f,%edi
  803096:	75 40                	jne    8030d8 <__udivdi3+0x9c>
  803098:	39 ce                	cmp    %ecx,%esi
  80309a:	72 0a                	jb     8030a6 <__udivdi3+0x6a>
  80309c:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8030a0:	0f 87 9e 00 00 00    	ja     803144 <__udivdi3+0x108>
  8030a6:	b8 01 00 00 00       	mov    $0x1,%eax
  8030ab:	89 fa                	mov    %edi,%edx
  8030ad:	83 c4 1c             	add    $0x1c,%esp
  8030b0:	5b                   	pop    %ebx
  8030b1:	5e                   	pop    %esi
  8030b2:	5f                   	pop    %edi
  8030b3:	5d                   	pop    %ebp
  8030b4:	c3                   	ret    
  8030b5:	8d 76 00             	lea    0x0(%esi),%esi
  8030b8:	31 ff                	xor    %edi,%edi
  8030ba:	31 c0                	xor    %eax,%eax
  8030bc:	89 fa                	mov    %edi,%edx
  8030be:	83 c4 1c             	add    $0x1c,%esp
  8030c1:	5b                   	pop    %ebx
  8030c2:	5e                   	pop    %esi
  8030c3:	5f                   	pop    %edi
  8030c4:	5d                   	pop    %ebp
  8030c5:	c3                   	ret    
  8030c6:	66 90                	xchg   %ax,%ax
  8030c8:	89 d8                	mov    %ebx,%eax
  8030ca:	f7 f7                	div    %edi
  8030cc:	31 ff                	xor    %edi,%edi
  8030ce:	89 fa                	mov    %edi,%edx
  8030d0:	83 c4 1c             	add    $0x1c,%esp
  8030d3:	5b                   	pop    %ebx
  8030d4:	5e                   	pop    %esi
  8030d5:	5f                   	pop    %edi
  8030d6:	5d                   	pop    %ebp
  8030d7:	c3                   	ret    
  8030d8:	bd 20 00 00 00       	mov    $0x20,%ebp
  8030dd:	89 eb                	mov    %ebp,%ebx
  8030df:	29 fb                	sub    %edi,%ebx
  8030e1:	89 f9                	mov    %edi,%ecx
  8030e3:	d3 e6                	shl    %cl,%esi
  8030e5:	89 c5                	mov    %eax,%ebp
  8030e7:	88 d9                	mov    %bl,%cl
  8030e9:	d3 ed                	shr    %cl,%ebp
  8030eb:	89 e9                	mov    %ebp,%ecx
  8030ed:	09 f1                	or     %esi,%ecx
  8030ef:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8030f3:	89 f9                	mov    %edi,%ecx
  8030f5:	d3 e0                	shl    %cl,%eax
  8030f7:	89 c5                	mov    %eax,%ebp
  8030f9:	89 d6                	mov    %edx,%esi
  8030fb:	88 d9                	mov    %bl,%cl
  8030fd:	d3 ee                	shr    %cl,%esi
  8030ff:	89 f9                	mov    %edi,%ecx
  803101:	d3 e2                	shl    %cl,%edx
  803103:	8b 44 24 08          	mov    0x8(%esp),%eax
  803107:	88 d9                	mov    %bl,%cl
  803109:	d3 e8                	shr    %cl,%eax
  80310b:	09 c2                	or     %eax,%edx
  80310d:	89 d0                	mov    %edx,%eax
  80310f:	89 f2                	mov    %esi,%edx
  803111:	f7 74 24 0c          	divl   0xc(%esp)
  803115:	89 d6                	mov    %edx,%esi
  803117:	89 c3                	mov    %eax,%ebx
  803119:	f7 e5                	mul    %ebp
  80311b:	39 d6                	cmp    %edx,%esi
  80311d:	72 19                	jb     803138 <__udivdi3+0xfc>
  80311f:	74 0b                	je     80312c <__udivdi3+0xf0>
  803121:	89 d8                	mov    %ebx,%eax
  803123:	31 ff                	xor    %edi,%edi
  803125:	e9 58 ff ff ff       	jmp    803082 <__udivdi3+0x46>
  80312a:	66 90                	xchg   %ax,%ax
  80312c:	8b 54 24 08          	mov    0x8(%esp),%edx
  803130:	89 f9                	mov    %edi,%ecx
  803132:	d3 e2                	shl    %cl,%edx
  803134:	39 c2                	cmp    %eax,%edx
  803136:	73 e9                	jae    803121 <__udivdi3+0xe5>
  803138:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80313b:	31 ff                	xor    %edi,%edi
  80313d:	e9 40 ff ff ff       	jmp    803082 <__udivdi3+0x46>
  803142:	66 90                	xchg   %ax,%ax
  803144:	31 c0                	xor    %eax,%eax
  803146:	e9 37 ff ff ff       	jmp    803082 <__udivdi3+0x46>
  80314b:	90                   	nop

0080314c <__umoddi3>:
  80314c:	55                   	push   %ebp
  80314d:	57                   	push   %edi
  80314e:	56                   	push   %esi
  80314f:	53                   	push   %ebx
  803150:	83 ec 1c             	sub    $0x1c,%esp
  803153:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803157:	8b 74 24 34          	mov    0x34(%esp),%esi
  80315b:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80315f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803163:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803167:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80316b:	89 f3                	mov    %esi,%ebx
  80316d:	89 fa                	mov    %edi,%edx
  80316f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803173:	89 34 24             	mov    %esi,(%esp)
  803176:	85 c0                	test   %eax,%eax
  803178:	75 1a                	jne    803194 <__umoddi3+0x48>
  80317a:	39 f7                	cmp    %esi,%edi
  80317c:	0f 86 a2 00 00 00    	jbe    803224 <__umoddi3+0xd8>
  803182:	89 c8                	mov    %ecx,%eax
  803184:	89 f2                	mov    %esi,%edx
  803186:	f7 f7                	div    %edi
  803188:	89 d0                	mov    %edx,%eax
  80318a:	31 d2                	xor    %edx,%edx
  80318c:	83 c4 1c             	add    $0x1c,%esp
  80318f:	5b                   	pop    %ebx
  803190:	5e                   	pop    %esi
  803191:	5f                   	pop    %edi
  803192:	5d                   	pop    %ebp
  803193:	c3                   	ret    
  803194:	39 f0                	cmp    %esi,%eax
  803196:	0f 87 ac 00 00 00    	ja     803248 <__umoddi3+0xfc>
  80319c:	0f bd e8             	bsr    %eax,%ebp
  80319f:	83 f5 1f             	xor    $0x1f,%ebp
  8031a2:	0f 84 ac 00 00 00    	je     803254 <__umoddi3+0x108>
  8031a8:	bf 20 00 00 00       	mov    $0x20,%edi
  8031ad:	29 ef                	sub    %ebp,%edi
  8031af:	89 fe                	mov    %edi,%esi
  8031b1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8031b5:	89 e9                	mov    %ebp,%ecx
  8031b7:	d3 e0                	shl    %cl,%eax
  8031b9:	89 d7                	mov    %edx,%edi
  8031bb:	89 f1                	mov    %esi,%ecx
  8031bd:	d3 ef                	shr    %cl,%edi
  8031bf:	09 c7                	or     %eax,%edi
  8031c1:	89 e9                	mov    %ebp,%ecx
  8031c3:	d3 e2                	shl    %cl,%edx
  8031c5:	89 14 24             	mov    %edx,(%esp)
  8031c8:	89 d8                	mov    %ebx,%eax
  8031ca:	d3 e0                	shl    %cl,%eax
  8031cc:	89 c2                	mov    %eax,%edx
  8031ce:	8b 44 24 08          	mov    0x8(%esp),%eax
  8031d2:	d3 e0                	shl    %cl,%eax
  8031d4:	89 44 24 04          	mov    %eax,0x4(%esp)
  8031d8:	8b 44 24 08          	mov    0x8(%esp),%eax
  8031dc:	89 f1                	mov    %esi,%ecx
  8031de:	d3 e8                	shr    %cl,%eax
  8031e0:	09 d0                	or     %edx,%eax
  8031e2:	d3 eb                	shr    %cl,%ebx
  8031e4:	89 da                	mov    %ebx,%edx
  8031e6:	f7 f7                	div    %edi
  8031e8:	89 d3                	mov    %edx,%ebx
  8031ea:	f7 24 24             	mull   (%esp)
  8031ed:	89 c6                	mov    %eax,%esi
  8031ef:	89 d1                	mov    %edx,%ecx
  8031f1:	39 d3                	cmp    %edx,%ebx
  8031f3:	0f 82 87 00 00 00    	jb     803280 <__umoddi3+0x134>
  8031f9:	0f 84 91 00 00 00    	je     803290 <__umoddi3+0x144>
  8031ff:	8b 54 24 04          	mov    0x4(%esp),%edx
  803203:	29 f2                	sub    %esi,%edx
  803205:	19 cb                	sbb    %ecx,%ebx
  803207:	89 d8                	mov    %ebx,%eax
  803209:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  80320d:	d3 e0                	shl    %cl,%eax
  80320f:	89 e9                	mov    %ebp,%ecx
  803211:	d3 ea                	shr    %cl,%edx
  803213:	09 d0                	or     %edx,%eax
  803215:	89 e9                	mov    %ebp,%ecx
  803217:	d3 eb                	shr    %cl,%ebx
  803219:	89 da                	mov    %ebx,%edx
  80321b:	83 c4 1c             	add    $0x1c,%esp
  80321e:	5b                   	pop    %ebx
  80321f:	5e                   	pop    %esi
  803220:	5f                   	pop    %edi
  803221:	5d                   	pop    %ebp
  803222:	c3                   	ret    
  803223:	90                   	nop
  803224:	89 fd                	mov    %edi,%ebp
  803226:	85 ff                	test   %edi,%edi
  803228:	75 0b                	jne    803235 <__umoddi3+0xe9>
  80322a:	b8 01 00 00 00       	mov    $0x1,%eax
  80322f:	31 d2                	xor    %edx,%edx
  803231:	f7 f7                	div    %edi
  803233:	89 c5                	mov    %eax,%ebp
  803235:	89 f0                	mov    %esi,%eax
  803237:	31 d2                	xor    %edx,%edx
  803239:	f7 f5                	div    %ebp
  80323b:	89 c8                	mov    %ecx,%eax
  80323d:	f7 f5                	div    %ebp
  80323f:	89 d0                	mov    %edx,%eax
  803241:	e9 44 ff ff ff       	jmp    80318a <__umoddi3+0x3e>
  803246:	66 90                	xchg   %ax,%ax
  803248:	89 c8                	mov    %ecx,%eax
  80324a:	89 f2                	mov    %esi,%edx
  80324c:	83 c4 1c             	add    $0x1c,%esp
  80324f:	5b                   	pop    %ebx
  803250:	5e                   	pop    %esi
  803251:	5f                   	pop    %edi
  803252:	5d                   	pop    %ebp
  803253:	c3                   	ret    
  803254:	3b 04 24             	cmp    (%esp),%eax
  803257:	72 06                	jb     80325f <__umoddi3+0x113>
  803259:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  80325d:	77 0f                	ja     80326e <__umoddi3+0x122>
  80325f:	89 f2                	mov    %esi,%edx
  803261:	29 f9                	sub    %edi,%ecx
  803263:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803267:	89 14 24             	mov    %edx,(%esp)
  80326a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80326e:	8b 44 24 04          	mov    0x4(%esp),%eax
  803272:	8b 14 24             	mov    (%esp),%edx
  803275:	83 c4 1c             	add    $0x1c,%esp
  803278:	5b                   	pop    %ebx
  803279:	5e                   	pop    %esi
  80327a:	5f                   	pop    %edi
  80327b:	5d                   	pop    %ebp
  80327c:	c3                   	ret    
  80327d:	8d 76 00             	lea    0x0(%esi),%esi
  803280:	2b 04 24             	sub    (%esp),%eax
  803283:	19 fa                	sbb    %edi,%edx
  803285:	89 d1                	mov    %edx,%ecx
  803287:	89 c6                	mov    %eax,%esi
  803289:	e9 71 ff ff ff       	jmp    8031ff <__umoddi3+0xb3>
  80328e:	66 90                	xchg   %ax,%ax
  803290:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803294:	72 ea                	jb     803280 <__umoddi3+0x134>
  803296:	89 d9                	mov    %ebx,%ecx
  803298:	e9 62 ff ff ff       	jmp    8031ff <__umoddi3+0xb3>
