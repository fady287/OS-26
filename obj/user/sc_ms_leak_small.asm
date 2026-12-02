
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
  80004b:	e8 3d 23 00 00       	call   80238d <sys_lock_cons>
		{
			cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 c0 32 80 00       	push   $0x8032c0
  800058:	e8 03 0c 00 00       	call   800c60 <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 c2 32 80 00       	push   $0x8032c2
  800068:	e8 f3 0b 00 00       	call   800c60 <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 d8 32 80 00       	push   $0x8032d8
  800078:	e8 e3 0b 00 00       	call   800c60 <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 c2 32 80 00       	push   $0x8032c2
  800088:	e8 d3 0b 00 00       	call   800c60 <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 c0 32 80 00       	push   $0x8032c0
  800098:	e8 c3 0b 00 00       	call   800c60 <cprintf>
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
  8000c2:	68 f0 32 80 00       	push   $0x8032f0
  8000c7:	e8 94 0b 00 00       	call   800c60 <cprintf>
  8000cc:	83 c4 10             	add    $0x10,%esp
			//		cprintf("a) Ascending\n") ;
			//		cprintf("b) Descending\n") ;
			//		cprintf("c) Semi random\n");
			do
			{
				cprintf("Select: ") ;
  8000cf:	83 ec 0c             	sub    $0xc,%esp
  8000d2:	68 12 33 80 00       	push   $0x803312
  8000d7:	e8 84 0b 00 00       	call   800c60 <cprintf>
  8000dc:	83 c4 10             	add    $0x10,%esp
				if (numOfRep == 1)
  8000df:	83 7d f0 01          	cmpl   $0x1,-0x10(%ebp)
  8000e3:	75 16                	jne    8000fb <_main+0xc3>
				{
					Chose = 'a' ;
  8000e5:	c6 45 f7 61          	movb   $0x61,-0x9(%ebp)
					cprintf("a) Ascending\n");
  8000e9:	83 ec 0c             	sub    $0xc,%esp
  8000ec:	68 1b 33 80 00       	push   $0x80331b
  8000f1:	e8 6a 0b 00 00       	call   800c60 <cprintf>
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
  800108:	68 29 33 80 00       	push   $0x803329
  80010d:	e8 4e 0b 00 00       	call   800c60 <cprintf>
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
  800127:	e8 7b 22 00 00       	call   8023a7 <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  80012c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80012f:	c1 e0 02             	shl    $0x2,%eax
  800132:	83 ec 0c             	sub    $0xc,%esp
  800135:	50                   	push   %eax
  800136:	e8 17 1c 00 00       	call   801d52 <malloc>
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
  8001b1:	e8 d7 21 00 00       	call   80238d <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001b6:	83 ec 0c             	sub    $0xc,%esp
  8001b9:	68 3c 33 80 00       	push   $0x80333c
  8001be:	e8 9d 0a 00 00       	call   800c60 <cprintf>
  8001c3:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8001c6:	e8 dc 21 00 00       	call   8023a7 <sys_unlock_cons>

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
  8001e8:	68 70 33 80 00       	push   $0x803370
  8001ed:	6a 5c                	push   $0x5c
  8001ef:	68 92 33 80 00       	push   $0x803392
  8001f4:	e8 99 07 00 00       	call   800992 <_panic>
		else
		{
			sys_lock_cons();
  8001f9:	e8 8f 21 00 00       	call   80238d <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  8001fe:	83 ec 0c             	sub    $0xc,%esp
  800201:	68 ac 33 80 00       	push   $0x8033ac
  800206:	e8 55 0a 00 00       	call   800c60 <cprintf>
  80020b:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  80020e:	83 ec 0c             	sub    $0xc,%esp
  800211:	68 e0 33 80 00       	push   $0x8033e0
  800216:	e8 45 0a 00 00       	call   800c60 <cprintf>
  80021b:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  80021e:	83 ec 0c             	sub    $0xc,%esp
  800221:	68 14 34 80 00       	push   $0x803414
  800226:	e8 35 0a 00 00       	call   800c60 <cprintf>
  80022b:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  80022e:	e8 74 21 00 00       	call   8023a7 <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800233:	e8 55 21 00 00       	call   80238d <sys_lock_cons>
		{
			Chose = 0 ;
  800238:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  80023c:	eb 4a                	jmp    800288 <_main+0x250>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  80023e:	83 ec 0c             	sub    $0xc,%esp
  800241:	68 46 34 80 00       	push   $0x803446
  800246:	e8 15 0a 00 00       	call   800c60 <cprintf>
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
  800294:	e8 0e 21 00 00       	call   8023a7 <sys_unlock_cons>

	} while (Chose == 'y');
  800299:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  80029d:	0f 84 a5 fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002a3:	e8 65 24 00 00       	call   80270d <inctst>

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
  80043a:	68 c0 32 80 00       	push   $0x8032c0
  80043f:	e8 1c 08 00 00       	call   800c60 <cprintf>
  800444:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800447:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80044a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800451:	8b 45 08             	mov    0x8(%ebp),%eax
  800454:	01 d0                	add    %edx,%eax
  800456:	8b 00                	mov    (%eax),%eax
  800458:	83 ec 08             	sub    $0x8,%esp
  80045b:	50                   	push   %eax
  80045c:	68 64 34 80 00       	push   $0x803464
  800461:	e8 fa 07 00 00       	call   800c60 <cprintf>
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
  80048a:	68 69 34 80 00       	push   $0x803469
  80048f:	e8 cc 07 00 00       	call   800c60 <cprintf>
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
  800530:	e8 1d 18 00 00       	call   801d52 <malloc>
  800535:	83 c4 10             	add    $0x10,%esp
  800538:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  80053b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80053e:	c1 e0 02             	shl    $0x2,%eax
  800541:	83 ec 0c             	sub    $0xc,%esp
  800544:	50                   	push   %eax
  800545:	e8 08 18 00 00       	call   801d52 <malloc>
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
  800703:	e8 cd 1d 00 00       	call   8024d5 <sys_cputc>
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
  800714:	e8 5b 1c 00 00       	call   802374 <sys_cgetc>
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
  80073d:	e8 c3 1e 00 00       	call   802605 <sys_getenvindex>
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
  8007a2:	0f 84 b8 01 00 00    	je     800960 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007a8:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007ae:	bb ac 35 80 00       	mov    $0x8035ac,%ebx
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
  8007e6:	e8 1a 20 00 00       	call   802805 <sys_utilities>
  8007eb:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007ee:	e8 9a 1b 00 00       	call   80238d <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007f3:	83 ec 0c             	sub    $0xc,%esp
  8007f6:	68 88 34 80 00       	push   $0x803488
  8007fb:	e8 60 04 00 00       	call   800c60 <cprintf>
  800800:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800803:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800806:	85 c0                	test   %eax,%eax
  800808:	74 58                	je     800862 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80080a:	e8 14 20 00 00       	call   802823 <sys_get_optimal_num_faults>
  80080f:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800812:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800818:	bb 10 36 80 00       	mov    $0x803610,%ebx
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
  800845:	e8 bb 1f 00 00       	call   802805 <sys_utilities>
  80084a:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80084d:	83 ec 08             	sub    $0x8,%esp
  800850:	ff 75 dc             	pushl  -0x24(%ebp)
  800853:	68 b0 34 80 00       	push   $0x8034b0
  800858:	e8 03 04 00 00       	call   800c60 <cprintf>
  80085d:	83 c4 10             	add    $0x10,%esp
  800860:	eb 59                	jmp    8008bb <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800862:	a1 24 40 80 00       	mov    0x804024,%eax
  800867:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80086d:	a1 24 40 80 00       	mov    0x804024,%eax
  800872:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800878:	83 ec 04             	sub    $0x4,%esp
  80087b:	52                   	push   %edx
  80087c:	50                   	push   %eax
  80087d:	68 d4 34 80 00       	push   $0x8034d4
  800882:	e8 d9 03 00 00       	call   800c60 <cprintf>
  800887:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80088a:	a1 24 40 80 00       	mov    0x804024,%eax
  80088f:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800895:	a1 24 40 80 00       	mov    0x804024,%eax
  80089a:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8008a0:	a1 24 40 80 00       	mov    0x804024,%eax
  8008a5:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008ab:	51                   	push   %ecx
  8008ac:	52                   	push   %edx
  8008ad:	50                   	push   %eax
  8008ae:	68 fc 34 80 00       	push   $0x8034fc
  8008b3:	e8 a8 03 00 00       	call   800c60 <cprintf>
  8008b8:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8008bb:	a1 24 40 80 00       	mov    0x804024,%eax
  8008c0:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8008c6:	83 ec 08             	sub    $0x8,%esp
  8008c9:	50                   	push   %eax
  8008ca:	68 54 35 80 00       	push   $0x803554
  8008cf:	e8 8c 03 00 00       	call   800c60 <cprintf>
  8008d4:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8008d7:	83 ec 0c             	sub    $0xc,%esp
  8008da:	68 68 35 80 00       	push   $0x803568
  8008df:	e8 7c 03 00 00       	call   800c60 <cprintf>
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
  800909:	68 7f 35 80 00       	push   $0x80357f
  80090e:	e8 4d 03 00 00       	call   800c60 <cprintf>
  800913:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800916:	ff 45 e4             	incl   -0x1c(%ebp)
  800919:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80091d:	7e d1                	jle    8008f0 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  80091f:	83 ec 0c             	sub    $0xc,%esp
  800922:	68 8e 35 80 00       	push   $0x80358e
  800927:	e8 34 03 00 00       	call   800c60 <cprintf>
  80092c:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  80092f:	a1 24 40 80 00       	mov    0x804024,%eax
  800934:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80093a:	83 ec 08             	sub    $0x8,%esp
  80093d:	50                   	push   %eax
  80093e:	68 92 35 80 00       	push   $0x803592
  800943:	e8 18 03 00 00       	call   800c60 <cprintf>
  800948:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80094b:	83 ec 0c             	sub    $0xc,%esp
  80094e:	68 88 34 80 00       	push   $0x803488
  800953:	e8 08 03 00 00       	call   800c60 <cprintf>
  800958:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80095b:	e8 47 1a 00 00       	call   8023a7 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800960:	e8 1f 00 00 00       	call   800984 <exit>
}
  800965:	90                   	nop
  800966:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800969:	5b                   	pop    %ebx
  80096a:	5e                   	pop    %esi
  80096b:	5f                   	pop    %edi
  80096c:	5d                   	pop    %ebp
  80096d:	c3                   	ret    

0080096e <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80096e:	55                   	push   %ebp
  80096f:	89 e5                	mov    %esp,%ebp
  800971:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800974:	83 ec 0c             	sub    $0xc,%esp
  800977:	6a 00                	push   $0x0
  800979:	e8 53 1c 00 00       	call   8025d1 <sys_destroy_env>
  80097e:	83 c4 10             	add    $0x10,%esp
}
  800981:	90                   	nop
  800982:	c9                   	leave  
  800983:	c3                   	ret    

00800984 <exit>:

void
exit(void)
{
  800984:	55                   	push   %ebp
  800985:	89 e5                	mov    %esp,%ebp
  800987:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80098a:	e8 a8 1c 00 00       	call   802637 <sys_exit_env>
}
  80098f:	90                   	nop
  800990:	c9                   	leave  
  800991:	c3                   	ret    

00800992 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800992:	55                   	push   %ebp
  800993:	89 e5                	mov    %esp,%ebp
  800995:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800998:	8d 45 10             	lea    0x10(%ebp),%eax
  80099b:	83 c0 04             	add    $0x4,%eax
  80099e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009a1:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8009a6:	85 c0                	test   %eax,%eax
  8009a8:	74 16                	je     8009c0 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009aa:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8009af:	83 ec 08             	sub    $0x8,%esp
  8009b2:	50                   	push   %eax
  8009b3:	68 74 36 80 00       	push   $0x803674
  8009b8:	e8 a3 02 00 00       	call   800c60 <cprintf>
  8009bd:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009c0:	a1 04 40 80 00       	mov    0x804004,%eax
  8009c5:	83 ec 0c             	sub    $0xc,%esp
  8009c8:	ff 75 0c             	pushl  0xc(%ebp)
  8009cb:	ff 75 08             	pushl  0x8(%ebp)
  8009ce:	50                   	push   %eax
  8009cf:	68 7c 36 80 00       	push   $0x80367c
  8009d4:	6a 74                	push   $0x74
  8009d6:	e8 b2 02 00 00       	call   800c8d <cprintf_colored>
  8009db:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8009de:	8b 45 10             	mov    0x10(%ebp),%eax
  8009e1:	83 ec 08             	sub    $0x8,%esp
  8009e4:	ff 75 f4             	pushl  -0xc(%ebp)
  8009e7:	50                   	push   %eax
  8009e8:	e8 04 02 00 00       	call   800bf1 <vcprintf>
  8009ed:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8009f0:	83 ec 08             	sub    $0x8,%esp
  8009f3:	6a 00                	push   $0x0
  8009f5:	68 a4 36 80 00       	push   $0x8036a4
  8009fa:	e8 f2 01 00 00       	call   800bf1 <vcprintf>
  8009ff:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a02:	e8 7d ff ff ff       	call   800984 <exit>

	// should not return here
	while (1) ;
  800a07:	eb fe                	jmp    800a07 <_panic+0x75>

00800a09 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a09:	55                   	push   %ebp
  800a0a:	89 e5                	mov    %esp,%ebp
  800a0c:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a0f:	a1 24 40 80 00       	mov    0x804024,%eax
  800a14:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a1a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a1d:	39 c2                	cmp    %eax,%edx
  800a1f:	74 14                	je     800a35 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a21:	83 ec 04             	sub    $0x4,%esp
  800a24:	68 a8 36 80 00       	push   $0x8036a8
  800a29:	6a 26                	push   $0x26
  800a2b:	68 f4 36 80 00       	push   $0x8036f4
  800a30:	e8 5d ff ff ff       	call   800992 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a35:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a3c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a43:	e9 c5 00 00 00       	jmp    800b0d <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a48:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a4b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a52:	8b 45 08             	mov    0x8(%ebp),%eax
  800a55:	01 d0                	add    %edx,%eax
  800a57:	8b 00                	mov    (%eax),%eax
  800a59:	85 c0                	test   %eax,%eax
  800a5b:	75 08                	jne    800a65 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a5d:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a60:	e9 a5 00 00 00       	jmp    800b0a <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a65:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a6c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a73:	eb 69                	jmp    800ade <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a75:	a1 24 40 80 00       	mov    0x804024,%eax
  800a7a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800a80:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800a83:	89 d0                	mov    %edx,%eax
  800a85:	01 c0                	add    %eax,%eax
  800a87:	01 d0                	add    %edx,%eax
  800a89:	c1 e0 03             	shl    $0x3,%eax
  800a8c:	01 c8                	add    %ecx,%eax
  800a8e:	8a 40 04             	mov    0x4(%eax),%al
  800a91:	84 c0                	test   %al,%al
  800a93:	75 46                	jne    800adb <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800a95:	a1 24 40 80 00       	mov    0x804024,%eax
  800a9a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800aa0:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800aa3:	89 d0                	mov    %edx,%eax
  800aa5:	01 c0                	add    %eax,%eax
  800aa7:	01 d0                	add    %edx,%eax
  800aa9:	c1 e0 03             	shl    $0x3,%eax
  800aac:	01 c8                	add    %ecx,%eax
  800aae:	8b 00                	mov    (%eax),%eax
  800ab0:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800ab3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800ab6:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800abb:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800abd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ac0:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800ac7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aca:	01 c8                	add    %ecx,%eax
  800acc:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800ace:	39 c2                	cmp    %eax,%edx
  800ad0:	75 09                	jne    800adb <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800ad2:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800ad9:	eb 15                	jmp    800af0 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800adb:	ff 45 e8             	incl   -0x18(%ebp)
  800ade:	a1 24 40 80 00       	mov    0x804024,%eax
  800ae3:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800ae9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800aec:	39 c2                	cmp    %eax,%edx
  800aee:	77 85                	ja     800a75 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800af0:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800af4:	75 14                	jne    800b0a <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800af6:	83 ec 04             	sub    $0x4,%esp
  800af9:	68 00 37 80 00       	push   $0x803700
  800afe:	6a 3a                	push   $0x3a
  800b00:	68 f4 36 80 00       	push   $0x8036f4
  800b05:	e8 88 fe ff ff       	call   800992 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b0a:	ff 45 f0             	incl   -0x10(%ebp)
  800b0d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b10:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b13:	0f 8c 2f ff ff ff    	jl     800a48 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b19:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b20:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b27:	eb 26                	jmp    800b4f <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b29:	a1 24 40 80 00       	mov    0x804024,%eax
  800b2e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b34:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b37:	89 d0                	mov    %edx,%eax
  800b39:	01 c0                	add    %eax,%eax
  800b3b:	01 d0                	add    %edx,%eax
  800b3d:	c1 e0 03             	shl    $0x3,%eax
  800b40:	01 c8                	add    %ecx,%eax
  800b42:	8a 40 04             	mov    0x4(%eax),%al
  800b45:	3c 01                	cmp    $0x1,%al
  800b47:	75 03                	jne    800b4c <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b49:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b4c:	ff 45 e0             	incl   -0x20(%ebp)
  800b4f:	a1 24 40 80 00       	mov    0x804024,%eax
  800b54:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b5a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b5d:	39 c2                	cmp    %eax,%edx
  800b5f:	77 c8                	ja     800b29 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b61:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b64:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b67:	74 14                	je     800b7d <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b69:	83 ec 04             	sub    $0x4,%esp
  800b6c:	68 54 37 80 00       	push   $0x803754
  800b71:	6a 44                	push   $0x44
  800b73:	68 f4 36 80 00       	push   $0x8036f4
  800b78:	e8 15 fe ff ff       	call   800992 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800b7d:	90                   	nop
  800b7e:	c9                   	leave  
  800b7f:	c3                   	ret    

00800b80 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800b80:	55                   	push   %ebp
  800b81:	89 e5                	mov    %esp,%ebp
  800b83:	53                   	push   %ebx
  800b84:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800b87:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b8a:	8b 00                	mov    (%eax),%eax
  800b8c:	8d 48 01             	lea    0x1(%eax),%ecx
  800b8f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b92:	89 0a                	mov    %ecx,(%edx)
  800b94:	8b 55 08             	mov    0x8(%ebp),%edx
  800b97:	88 d1                	mov    %dl,%cl
  800b99:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b9c:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800ba0:	8b 45 0c             	mov    0xc(%ebp),%eax
  800ba3:	8b 00                	mov    (%eax),%eax
  800ba5:	3d ff 00 00 00       	cmp    $0xff,%eax
  800baa:	75 30                	jne    800bdc <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bac:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800bb2:	a0 40 40 80 00       	mov    0x804040,%al
  800bb7:	0f b6 c0             	movzbl %al,%eax
  800bba:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bbd:	8b 09                	mov    (%ecx),%ecx
  800bbf:	89 cb                	mov    %ecx,%ebx
  800bc1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bc4:	83 c1 08             	add    $0x8,%ecx
  800bc7:	52                   	push   %edx
  800bc8:	50                   	push   %eax
  800bc9:	53                   	push   %ebx
  800bca:	51                   	push   %ecx
  800bcb:	e8 79 17 00 00       	call   802349 <sys_cputs>
  800bd0:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bd6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800bdc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bdf:	8b 40 04             	mov    0x4(%eax),%eax
  800be2:	8d 50 01             	lea    0x1(%eax),%edx
  800be5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be8:	89 50 04             	mov    %edx,0x4(%eax)
}
  800beb:	90                   	nop
  800bec:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800bef:	c9                   	leave  
  800bf0:	c3                   	ret    

00800bf1 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800bf1:	55                   	push   %ebp
  800bf2:	89 e5                	mov    %esp,%ebp
  800bf4:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800bfa:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c01:	00 00 00 
	b.cnt = 0;
  800c04:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c0b:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c0e:	ff 75 0c             	pushl  0xc(%ebp)
  800c11:	ff 75 08             	pushl  0x8(%ebp)
  800c14:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c1a:	50                   	push   %eax
  800c1b:	68 80 0b 80 00       	push   $0x800b80
  800c20:	e8 5a 02 00 00       	call   800e7f <vprintfmt>
  800c25:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c28:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800c2e:	a0 40 40 80 00       	mov    0x804040,%al
  800c33:	0f b6 c0             	movzbl %al,%eax
  800c36:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c3c:	52                   	push   %edx
  800c3d:	50                   	push   %eax
  800c3e:	51                   	push   %ecx
  800c3f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c45:	83 c0 08             	add    $0x8,%eax
  800c48:	50                   	push   %eax
  800c49:	e8 fb 16 00 00       	call   802349 <sys_cputs>
  800c4e:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c51:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800c58:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c5e:	c9                   	leave  
  800c5f:	c3                   	ret    

00800c60 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c60:	55                   	push   %ebp
  800c61:	89 e5                	mov    %esp,%ebp
  800c63:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c66:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800c6d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c70:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c73:	8b 45 08             	mov    0x8(%ebp),%eax
  800c76:	83 ec 08             	sub    $0x8,%esp
  800c79:	ff 75 f4             	pushl  -0xc(%ebp)
  800c7c:	50                   	push   %eax
  800c7d:	e8 6f ff ff ff       	call   800bf1 <vcprintf>
  800c82:	83 c4 10             	add    $0x10,%esp
  800c85:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800c88:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800c8b:	c9                   	leave  
  800c8c:	c3                   	ret    

00800c8d <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800c8d:	55                   	push   %ebp
  800c8e:	89 e5                	mov    %esp,%ebp
  800c90:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c93:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800c9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9d:	c1 e0 08             	shl    $0x8,%eax
  800ca0:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800ca5:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ca8:	83 c0 04             	add    $0x4,%eax
  800cab:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cae:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cb1:	83 ec 08             	sub    $0x8,%esp
  800cb4:	ff 75 f4             	pushl  -0xc(%ebp)
  800cb7:	50                   	push   %eax
  800cb8:	e8 34 ff ff ff       	call   800bf1 <vcprintf>
  800cbd:	83 c4 10             	add    $0x10,%esp
  800cc0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800cc3:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800cca:	07 00 00 

	return cnt;
  800ccd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cd0:	c9                   	leave  
  800cd1:	c3                   	ret    

00800cd2 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800cd2:	55                   	push   %ebp
  800cd3:	89 e5                	mov    %esp,%ebp
  800cd5:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800cd8:	e8 b0 16 00 00       	call   80238d <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800cdd:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ce0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800ce3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce6:	83 ec 08             	sub    $0x8,%esp
  800ce9:	ff 75 f4             	pushl  -0xc(%ebp)
  800cec:	50                   	push   %eax
  800ced:	e8 ff fe ff ff       	call   800bf1 <vcprintf>
  800cf2:	83 c4 10             	add    $0x10,%esp
  800cf5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800cf8:	e8 aa 16 00 00       	call   8023a7 <sys_unlock_cons>
	return cnt;
  800cfd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d00:	c9                   	leave  
  800d01:	c3                   	ret    

00800d02 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d02:	55                   	push   %ebp
  800d03:	89 e5                	mov    %esp,%ebp
  800d05:	53                   	push   %ebx
  800d06:	83 ec 14             	sub    $0x14,%esp
  800d09:	8b 45 10             	mov    0x10(%ebp),%eax
  800d0c:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d0f:	8b 45 14             	mov    0x14(%ebp),%eax
  800d12:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d15:	8b 45 18             	mov    0x18(%ebp),%eax
  800d18:	ba 00 00 00 00       	mov    $0x0,%edx
  800d1d:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d20:	77 55                	ja     800d77 <printnum+0x75>
  800d22:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d25:	72 05                	jb     800d2c <printnum+0x2a>
  800d27:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d2a:	77 4b                	ja     800d77 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d2c:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d2f:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d32:	8b 45 18             	mov    0x18(%ebp),%eax
  800d35:	ba 00 00 00 00       	mov    $0x0,%edx
  800d3a:	52                   	push   %edx
  800d3b:	50                   	push   %eax
  800d3c:	ff 75 f4             	pushl  -0xc(%ebp)
  800d3f:	ff 75 f0             	pushl  -0x10(%ebp)
  800d42:	e8 f9 22 00 00       	call   803040 <__udivdi3>
  800d47:	83 c4 10             	add    $0x10,%esp
  800d4a:	83 ec 04             	sub    $0x4,%esp
  800d4d:	ff 75 20             	pushl  0x20(%ebp)
  800d50:	53                   	push   %ebx
  800d51:	ff 75 18             	pushl  0x18(%ebp)
  800d54:	52                   	push   %edx
  800d55:	50                   	push   %eax
  800d56:	ff 75 0c             	pushl  0xc(%ebp)
  800d59:	ff 75 08             	pushl  0x8(%ebp)
  800d5c:	e8 a1 ff ff ff       	call   800d02 <printnum>
  800d61:	83 c4 20             	add    $0x20,%esp
  800d64:	eb 1a                	jmp    800d80 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d66:	83 ec 08             	sub    $0x8,%esp
  800d69:	ff 75 0c             	pushl  0xc(%ebp)
  800d6c:	ff 75 20             	pushl  0x20(%ebp)
  800d6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d72:	ff d0                	call   *%eax
  800d74:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800d77:	ff 4d 1c             	decl   0x1c(%ebp)
  800d7a:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800d7e:	7f e6                	jg     800d66 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800d80:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800d83:	bb 00 00 00 00       	mov    $0x0,%ebx
  800d88:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d8b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d8e:	53                   	push   %ebx
  800d8f:	51                   	push   %ecx
  800d90:	52                   	push   %edx
  800d91:	50                   	push   %eax
  800d92:	e8 b9 23 00 00       	call   803150 <__umoddi3>
  800d97:	83 c4 10             	add    $0x10,%esp
  800d9a:	05 b4 39 80 00       	add    $0x8039b4,%eax
  800d9f:	8a 00                	mov    (%eax),%al
  800da1:	0f be c0             	movsbl %al,%eax
  800da4:	83 ec 08             	sub    $0x8,%esp
  800da7:	ff 75 0c             	pushl  0xc(%ebp)
  800daa:	50                   	push   %eax
  800dab:	8b 45 08             	mov    0x8(%ebp),%eax
  800dae:	ff d0                	call   *%eax
  800db0:	83 c4 10             	add    $0x10,%esp
}
  800db3:	90                   	nop
  800db4:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800db7:	c9                   	leave  
  800db8:	c3                   	ret    

00800db9 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800db9:	55                   	push   %ebp
  800dba:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800dbc:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800dc0:	7e 1c                	jle    800dde <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800dc2:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc5:	8b 00                	mov    (%eax),%eax
  800dc7:	8d 50 08             	lea    0x8(%eax),%edx
  800dca:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcd:	89 10                	mov    %edx,(%eax)
  800dcf:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd2:	8b 00                	mov    (%eax),%eax
  800dd4:	83 e8 08             	sub    $0x8,%eax
  800dd7:	8b 50 04             	mov    0x4(%eax),%edx
  800dda:	8b 00                	mov    (%eax),%eax
  800ddc:	eb 40                	jmp    800e1e <getuint+0x65>
	else if (lflag)
  800dde:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800de2:	74 1e                	je     800e02 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800de4:	8b 45 08             	mov    0x8(%ebp),%eax
  800de7:	8b 00                	mov    (%eax),%eax
  800de9:	8d 50 04             	lea    0x4(%eax),%edx
  800dec:	8b 45 08             	mov    0x8(%ebp),%eax
  800def:	89 10                	mov    %edx,(%eax)
  800df1:	8b 45 08             	mov    0x8(%ebp),%eax
  800df4:	8b 00                	mov    (%eax),%eax
  800df6:	83 e8 04             	sub    $0x4,%eax
  800df9:	8b 00                	mov    (%eax),%eax
  800dfb:	ba 00 00 00 00       	mov    $0x0,%edx
  800e00:	eb 1c                	jmp    800e1e <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e02:	8b 45 08             	mov    0x8(%ebp),%eax
  800e05:	8b 00                	mov    (%eax),%eax
  800e07:	8d 50 04             	lea    0x4(%eax),%edx
  800e0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0d:	89 10                	mov    %edx,(%eax)
  800e0f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e12:	8b 00                	mov    (%eax),%eax
  800e14:	83 e8 04             	sub    $0x4,%eax
  800e17:	8b 00                	mov    (%eax),%eax
  800e19:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e1e:	5d                   	pop    %ebp
  800e1f:	c3                   	ret    

00800e20 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e20:	55                   	push   %ebp
  800e21:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e23:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e27:	7e 1c                	jle    800e45 <getint+0x25>
		return va_arg(*ap, long long);
  800e29:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2c:	8b 00                	mov    (%eax),%eax
  800e2e:	8d 50 08             	lea    0x8(%eax),%edx
  800e31:	8b 45 08             	mov    0x8(%ebp),%eax
  800e34:	89 10                	mov    %edx,(%eax)
  800e36:	8b 45 08             	mov    0x8(%ebp),%eax
  800e39:	8b 00                	mov    (%eax),%eax
  800e3b:	83 e8 08             	sub    $0x8,%eax
  800e3e:	8b 50 04             	mov    0x4(%eax),%edx
  800e41:	8b 00                	mov    (%eax),%eax
  800e43:	eb 38                	jmp    800e7d <getint+0x5d>
	else if (lflag)
  800e45:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e49:	74 1a                	je     800e65 <getint+0x45>
		return va_arg(*ap, long);
  800e4b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4e:	8b 00                	mov    (%eax),%eax
  800e50:	8d 50 04             	lea    0x4(%eax),%edx
  800e53:	8b 45 08             	mov    0x8(%ebp),%eax
  800e56:	89 10                	mov    %edx,(%eax)
  800e58:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5b:	8b 00                	mov    (%eax),%eax
  800e5d:	83 e8 04             	sub    $0x4,%eax
  800e60:	8b 00                	mov    (%eax),%eax
  800e62:	99                   	cltd   
  800e63:	eb 18                	jmp    800e7d <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e65:	8b 45 08             	mov    0x8(%ebp),%eax
  800e68:	8b 00                	mov    (%eax),%eax
  800e6a:	8d 50 04             	lea    0x4(%eax),%edx
  800e6d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e70:	89 10                	mov    %edx,(%eax)
  800e72:	8b 45 08             	mov    0x8(%ebp),%eax
  800e75:	8b 00                	mov    (%eax),%eax
  800e77:	83 e8 04             	sub    $0x4,%eax
  800e7a:	8b 00                	mov    (%eax),%eax
  800e7c:	99                   	cltd   
}
  800e7d:	5d                   	pop    %ebp
  800e7e:	c3                   	ret    

00800e7f <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800e7f:	55                   	push   %ebp
  800e80:	89 e5                	mov    %esp,%ebp
  800e82:	56                   	push   %esi
  800e83:	53                   	push   %ebx
  800e84:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800e87:	eb 17                	jmp    800ea0 <vprintfmt+0x21>
			if (ch == '\0')
  800e89:	85 db                	test   %ebx,%ebx
  800e8b:	0f 84 c1 03 00 00    	je     801252 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800e91:	83 ec 08             	sub    $0x8,%esp
  800e94:	ff 75 0c             	pushl  0xc(%ebp)
  800e97:	53                   	push   %ebx
  800e98:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9b:	ff d0                	call   *%eax
  800e9d:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ea0:	8b 45 10             	mov    0x10(%ebp),%eax
  800ea3:	8d 50 01             	lea    0x1(%eax),%edx
  800ea6:	89 55 10             	mov    %edx,0x10(%ebp)
  800ea9:	8a 00                	mov    (%eax),%al
  800eab:	0f b6 d8             	movzbl %al,%ebx
  800eae:	83 fb 25             	cmp    $0x25,%ebx
  800eb1:	75 d6                	jne    800e89 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800eb3:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800eb7:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800ebe:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800ec5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ecc:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800ed3:	8b 45 10             	mov    0x10(%ebp),%eax
  800ed6:	8d 50 01             	lea    0x1(%eax),%edx
  800ed9:	89 55 10             	mov    %edx,0x10(%ebp)
  800edc:	8a 00                	mov    (%eax),%al
  800ede:	0f b6 d8             	movzbl %al,%ebx
  800ee1:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800ee4:	83 f8 5b             	cmp    $0x5b,%eax
  800ee7:	0f 87 3d 03 00 00    	ja     80122a <vprintfmt+0x3ab>
  800eed:	8b 04 85 d8 39 80 00 	mov    0x8039d8(,%eax,4),%eax
  800ef4:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800ef6:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800efa:	eb d7                	jmp    800ed3 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800efc:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f00:	eb d1                	jmp    800ed3 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f02:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f09:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f0c:	89 d0                	mov    %edx,%eax
  800f0e:	c1 e0 02             	shl    $0x2,%eax
  800f11:	01 d0                	add    %edx,%eax
  800f13:	01 c0                	add    %eax,%eax
  800f15:	01 d8                	add    %ebx,%eax
  800f17:	83 e8 30             	sub    $0x30,%eax
  800f1a:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f1d:	8b 45 10             	mov    0x10(%ebp),%eax
  800f20:	8a 00                	mov    (%eax),%al
  800f22:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f25:	83 fb 2f             	cmp    $0x2f,%ebx
  800f28:	7e 3e                	jle    800f68 <vprintfmt+0xe9>
  800f2a:	83 fb 39             	cmp    $0x39,%ebx
  800f2d:	7f 39                	jg     800f68 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f2f:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f32:	eb d5                	jmp    800f09 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f34:	8b 45 14             	mov    0x14(%ebp),%eax
  800f37:	83 c0 04             	add    $0x4,%eax
  800f3a:	89 45 14             	mov    %eax,0x14(%ebp)
  800f3d:	8b 45 14             	mov    0x14(%ebp),%eax
  800f40:	83 e8 04             	sub    $0x4,%eax
  800f43:	8b 00                	mov    (%eax),%eax
  800f45:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f48:	eb 1f                	jmp    800f69 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f4a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f4e:	79 83                	jns    800ed3 <vprintfmt+0x54>
				width = 0;
  800f50:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f57:	e9 77 ff ff ff       	jmp    800ed3 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f5c:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f63:	e9 6b ff ff ff       	jmp    800ed3 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f68:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f69:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f6d:	0f 89 60 ff ff ff    	jns    800ed3 <vprintfmt+0x54>
				width = precision, precision = -1;
  800f73:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f76:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800f79:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800f80:	e9 4e ff ff ff       	jmp    800ed3 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800f85:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800f88:	e9 46 ff ff ff       	jmp    800ed3 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800f8d:	8b 45 14             	mov    0x14(%ebp),%eax
  800f90:	83 c0 04             	add    $0x4,%eax
  800f93:	89 45 14             	mov    %eax,0x14(%ebp)
  800f96:	8b 45 14             	mov    0x14(%ebp),%eax
  800f99:	83 e8 04             	sub    $0x4,%eax
  800f9c:	8b 00                	mov    (%eax),%eax
  800f9e:	83 ec 08             	sub    $0x8,%esp
  800fa1:	ff 75 0c             	pushl  0xc(%ebp)
  800fa4:	50                   	push   %eax
  800fa5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa8:	ff d0                	call   *%eax
  800faa:	83 c4 10             	add    $0x10,%esp
			break;
  800fad:	e9 9b 02 00 00       	jmp    80124d <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fb2:	8b 45 14             	mov    0x14(%ebp),%eax
  800fb5:	83 c0 04             	add    $0x4,%eax
  800fb8:	89 45 14             	mov    %eax,0x14(%ebp)
  800fbb:	8b 45 14             	mov    0x14(%ebp),%eax
  800fbe:	83 e8 04             	sub    $0x4,%eax
  800fc1:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800fc3:	85 db                	test   %ebx,%ebx
  800fc5:	79 02                	jns    800fc9 <vprintfmt+0x14a>
				err = -err;
  800fc7:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800fc9:	83 fb 64             	cmp    $0x64,%ebx
  800fcc:	7f 0b                	jg     800fd9 <vprintfmt+0x15a>
  800fce:	8b 34 9d 20 38 80 00 	mov    0x803820(,%ebx,4),%esi
  800fd5:	85 f6                	test   %esi,%esi
  800fd7:	75 19                	jne    800ff2 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800fd9:	53                   	push   %ebx
  800fda:	68 c5 39 80 00       	push   $0x8039c5
  800fdf:	ff 75 0c             	pushl  0xc(%ebp)
  800fe2:	ff 75 08             	pushl  0x8(%ebp)
  800fe5:	e8 70 02 00 00       	call   80125a <printfmt>
  800fea:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800fed:	e9 5b 02 00 00       	jmp    80124d <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ff2:	56                   	push   %esi
  800ff3:	68 ce 39 80 00       	push   $0x8039ce
  800ff8:	ff 75 0c             	pushl  0xc(%ebp)
  800ffb:	ff 75 08             	pushl  0x8(%ebp)
  800ffe:	e8 57 02 00 00       	call   80125a <printfmt>
  801003:	83 c4 10             	add    $0x10,%esp
			break;
  801006:	e9 42 02 00 00       	jmp    80124d <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  80100b:	8b 45 14             	mov    0x14(%ebp),%eax
  80100e:	83 c0 04             	add    $0x4,%eax
  801011:	89 45 14             	mov    %eax,0x14(%ebp)
  801014:	8b 45 14             	mov    0x14(%ebp),%eax
  801017:	83 e8 04             	sub    $0x4,%eax
  80101a:	8b 30                	mov    (%eax),%esi
  80101c:	85 f6                	test   %esi,%esi
  80101e:	75 05                	jne    801025 <vprintfmt+0x1a6>
				p = "(null)";
  801020:	be d1 39 80 00       	mov    $0x8039d1,%esi
			if (width > 0 && padc != '-')
  801025:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801029:	7e 6d                	jle    801098 <vprintfmt+0x219>
  80102b:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80102f:	74 67                	je     801098 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801031:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801034:	83 ec 08             	sub    $0x8,%esp
  801037:	50                   	push   %eax
  801038:	56                   	push   %esi
  801039:	e8 1e 03 00 00       	call   80135c <strnlen>
  80103e:	83 c4 10             	add    $0x10,%esp
  801041:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801044:	eb 16                	jmp    80105c <vprintfmt+0x1dd>
					putch(padc, putdat);
  801046:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80104a:	83 ec 08             	sub    $0x8,%esp
  80104d:	ff 75 0c             	pushl  0xc(%ebp)
  801050:	50                   	push   %eax
  801051:	8b 45 08             	mov    0x8(%ebp),%eax
  801054:	ff d0                	call   *%eax
  801056:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801059:	ff 4d e4             	decl   -0x1c(%ebp)
  80105c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801060:	7f e4                	jg     801046 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801062:	eb 34                	jmp    801098 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  801064:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801068:	74 1c                	je     801086 <vprintfmt+0x207>
  80106a:	83 fb 1f             	cmp    $0x1f,%ebx
  80106d:	7e 05                	jle    801074 <vprintfmt+0x1f5>
  80106f:	83 fb 7e             	cmp    $0x7e,%ebx
  801072:	7e 12                	jle    801086 <vprintfmt+0x207>
					putch('?', putdat);
  801074:	83 ec 08             	sub    $0x8,%esp
  801077:	ff 75 0c             	pushl  0xc(%ebp)
  80107a:	6a 3f                	push   $0x3f
  80107c:	8b 45 08             	mov    0x8(%ebp),%eax
  80107f:	ff d0                	call   *%eax
  801081:	83 c4 10             	add    $0x10,%esp
  801084:	eb 0f                	jmp    801095 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  801086:	83 ec 08             	sub    $0x8,%esp
  801089:	ff 75 0c             	pushl  0xc(%ebp)
  80108c:	53                   	push   %ebx
  80108d:	8b 45 08             	mov    0x8(%ebp),%eax
  801090:	ff d0                	call   *%eax
  801092:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801095:	ff 4d e4             	decl   -0x1c(%ebp)
  801098:	89 f0                	mov    %esi,%eax
  80109a:	8d 70 01             	lea    0x1(%eax),%esi
  80109d:	8a 00                	mov    (%eax),%al
  80109f:	0f be d8             	movsbl %al,%ebx
  8010a2:	85 db                	test   %ebx,%ebx
  8010a4:	74 24                	je     8010ca <vprintfmt+0x24b>
  8010a6:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010aa:	78 b8                	js     801064 <vprintfmt+0x1e5>
  8010ac:	ff 4d e0             	decl   -0x20(%ebp)
  8010af:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010b3:	79 af                	jns    801064 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010b5:	eb 13                	jmp    8010ca <vprintfmt+0x24b>
				putch(' ', putdat);
  8010b7:	83 ec 08             	sub    $0x8,%esp
  8010ba:	ff 75 0c             	pushl  0xc(%ebp)
  8010bd:	6a 20                	push   $0x20
  8010bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c2:	ff d0                	call   *%eax
  8010c4:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010c7:	ff 4d e4             	decl   -0x1c(%ebp)
  8010ca:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010ce:	7f e7                	jg     8010b7 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010d0:	e9 78 01 00 00       	jmp    80124d <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010d5:	83 ec 08             	sub    $0x8,%esp
  8010d8:	ff 75 e8             	pushl  -0x18(%ebp)
  8010db:	8d 45 14             	lea    0x14(%ebp),%eax
  8010de:	50                   	push   %eax
  8010df:	e8 3c fd ff ff       	call   800e20 <getint>
  8010e4:	83 c4 10             	add    $0x10,%esp
  8010e7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010ea:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8010ed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010f0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010f3:	85 d2                	test   %edx,%edx
  8010f5:	79 23                	jns    80111a <vprintfmt+0x29b>
				putch('-', putdat);
  8010f7:	83 ec 08             	sub    $0x8,%esp
  8010fa:	ff 75 0c             	pushl  0xc(%ebp)
  8010fd:	6a 2d                	push   $0x2d
  8010ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801102:	ff d0                	call   *%eax
  801104:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801107:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80110a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80110d:	f7 d8                	neg    %eax
  80110f:	83 d2 00             	adc    $0x0,%edx
  801112:	f7 da                	neg    %edx
  801114:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801117:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  80111a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801121:	e9 bc 00 00 00       	jmp    8011e2 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801126:	83 ec 08             	sub    $0x8,%esp
  801129:	ff 75 e8             	pushl  -0x18(%ebp)
  80112c:	8d 45 14             	lea    0x14(%ebp),%eax
  80112f:	50                   	push   %eax
  801130:	e8 84 fc ff ff       	call   800db9 <getuint>
  801135:	83 c4 10             	add    $0x10,%esp
  801138:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80113b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80113e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801145:	e9 98 00 00 00       	jmp    8011e2 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80114a:	83 ec 08             	sub    $0x8,%esp
  80114d:	ff 75 0c             	pushl  0xc(%ebp)
  801150:	6a 58                	push   $0x58
  801152:	8b 45 08             	mov    0x8(%ebp),%eax
  801155:	ff d0                	call   *%eax
  801157:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80115a:	83 ec 08             	sub    $0x8,%esp
  80115d:	ff 75 0c             	pushl  0xc(%ebp)
  801160:	6a 58                	push   $0x58
  801162:	8b 45 08             	mov    0x8(%ebp),%eax
  801165:	ff d0                	call   *%eax
  801167:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80116a:	83 ec 08             	sub    $0x8,%esp
  80116d:	ff 75 0c             	pushl  0xc(%ebp)
  801170:	6a 58                	push   $0x58
  801172:	8b 45 08             	mov    0x8(%ebp),%eax
  801175:	ff d0                	call   *%eax
  801177:	83 c4 10             	add    $0x10,%esp
			break;
  80117a:	e9 ce 00 00 00       	jmp    80124d <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80117f:	83 ec 08             	sub    $0x8,%esp
  801182:	ff 75 0c             	pushl  0xc(%ebp)
  801185:	6a 30                	push   $0x30
  801187:	8b 45 08             	mov    0x8(%ebp),%eax
  80118a:	ff d0                	call   *%eax
  80118c:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80118f:	83 ec 08             	sub    $0x8,%esp
  801192:	ff 75 0c             	pushl  0xc(%ebp)
  801195:	6a 78                	push   $0x78
  801197:	8b 45 08             	mov    0x8(%ebp),%eax
  80119a:	ff d0                	call   *%eax
  80119c:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80119f:	8b 45 14             	mov    0x14(%ebp),%eax
  8011a2:	83 c0 04             	add    $0x4,%eax
  8011a5:	89 45 14             	mov    %eax,0x14(%ebp)
  8011a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8011ab:	83 e8 04             	sub    $0x4,%eax
  8011ae:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011b0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011b3:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011ba:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011c1:	eb 1f                	jmp    8011e2 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011c3:	83 ec 08             	sub    $0x8,%esp
  8011c6:	ff 75 e8             	pushl  -0x18(%ebp)
  8011c9:	8d 45 14             	lea    0x14(%ebp),%eax
  8011cc:	50                   	push   %eax
  8011cd:	e8 e7 fb ff ff       	call   800db9 <getuint>
  8011d2:	83 c4 10             	add    $0x10,%esp
  8011d5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011d8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8011db:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8011e2:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8011e6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011e9:	83 ec 04             	sub    $0x4,%esp
  8011ec:	52                   	push   %edx
  8011ed:	ff 75 e4             	pushl  -0x1c(%ebp)
  8011f0:	50                   	push   %eax
  8011f1:	ff 75 f4             	pushl  -0xc(%ebp)
  8011f4:	ff 75 f0             	pushl  -0x10(%ebp)
  8011f7:	ff 75 0c             	pushl  0xc(%ebp)
  8011fa:	ff 75 08             	pushl  0x8(%ebp)
  8011fd:	e8 00 fb ff ff       	call   800d02 <printnum>
  801202:	83 c4 20             	add    $0x20,%esp
			break;
  801205:	eb 46                	jmp    80124d <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801207:	83 ec 08             	sub    $0x8,%esp
  80120a:	ff 75 0c             	pushl  0xc(%ebp)
  80120d:	53                   	push   %ebx
  80120e:	8b 45 08             	mov    0x8(%ebp),%eax
  801211:	ff d0                	call   *%eax
  801213:	83 c4 10             	add    $0x10,%esp
			break;
  801216:	eb 35                	jmp    80124d <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801218:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  80121f:	eb 2c                	jmp    80124d <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801221:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801228:	eb 23                	jmp    80124d <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80122a:	83 ec 08             	sub    $0x8,%esp
  80122d:	ff 75 0c             	pushl  0xc(%ebp)
  801230:	6a 25                	push   $0x25
  801232:	8b 45 08             	mov    0x8(%ebp),%eax
  801235:	ff d0                	call   *%eax
  801237:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80123a:	ff 4d 10             	decl   0x10(%ebp)
  80123d:	eb 03                	jmp    801242 <vprintfmt+0x3c3>
  80123f:	ff 4d 10             	decl   0x10(%ebp)
  801242:	8b 45 10             	mov    0x10(%ebp),%eax
  801245:	48                   	dec    %eax
  801246:	8a 00                	mov    (%eax),%al
  801248:	3c 25                	cmp    $0x25,%al
  80124a:	75 f3                	jne    80123f <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80124c:	90                   	nop
		}
	}
  80124d:	e9 35 fc ff ff       	jmp    800e87 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801252:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801253:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801256:	5b                   	pop    %ebx
  801257:	5e                   	pop    %esi
  801258:	5d                   	pop    %ebp
  801259:	c3                   	ret    

0080125a <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80125a:	55                   	push   %ebp
  80125b:	89 e5                	mov    %esp,%ebp
  80125d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801260:	8d 45 10             	lea    0x10(%ebp),%eax
  801263:	83 c0 04             	add    $0x4,%eax
  801266:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801269:	8b 45 10             	mov    0x10(%ebp),%eax
  80126c:	ff 75 f4             	pushl  -0xc(%ebp)
  80126f:	50                   	push   %eax
  801270:	ff 75 0c             	pushl  0xc(%ebp)
  801273:	ff 75 08             	pushl  0x8(%ebp)
  801276:	e8 04 fc ff ff       	call   800e7f <vprintfmt>
  80127b:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80127e:	90                   	nop
  80127f:	c9                   	leave  
  801280:	c3                   	ret    

00801281 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801281:	55                   	push   %ebp
  801282:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801284:	8b 45 0c             	mov    0xc(%ebp),%eax
  801287:	8b 40 08             	mov    0x8(%eax),%eax
  80128a:	8d 50 01             	lea    0x1(%eax),%edx
  80128d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801290:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801293:	8b 45 0c             	mov    0xc(%ebp),%eax
  801296:	8b 10                	mov    (%eax),%edx
  801298:	8b 45 0c             	mov    0xc(%ebp),%eax
  80129b:	8b 40 04             	mov    0x4(%eax),%eax
  80129e:	39 c2                	cmp    %eax,%edx
  8012a0:	73 12                	jae    8012b4 <sprintputch+0x33>
		*b->buf++ = ch;
  8012a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a5:	8b 00                	mov    (%eax),%eax
  8012a7:	8d 48 01             	lea    0x1(%eax),%ecx
  8012aa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012ad:	89 0a                	mov    %ecx,(%edx)
  8012af:	8b 55 08             	mov    0x8(%ebp),%edx
  8012b2:	88 10                	mov    %dl,(%eax)
}
  8012b4:	90                   	nop
  8012b5:	5d                   	pop    %ebp
  8012b6:	c3                   	ret    

008012b7 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012b7:	55                   	push   %ebp
  8012b8:	89 e5                	mov    %esp,%ebp
  8012ba:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012c3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012cc:	01 d0                	add    %edx,%eax
  8012ce:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012d1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8012d8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012dc:	74 06                	je     8012e4 <vsnprintf+0x2d>
  8012de:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012e2:	7f 07                	jg     8012eb <vsnprintf+0x34>
		return -E_INVAL;
  8012e4:	b8 03 00 00 00       	mov    $0x3,%eax
  8012e9:	eb 20                	jmp    80130b <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8012eb:	ff 75 14             	pushl  0x14(%ebp)
  8012ee:	ff 75 10             	pushl  0x10(%ebp)
  8012f1:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8012f4:	50                   	push   %eax
  8012f5:	68 81 12 80 00       	push   $0x801281
  8012fa:	e8 80 fb ff ff       	call   800e7f <vprintfmt>
  8012ff:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801302:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801305:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801308:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80130b:	c9                   	leave  
  80130c:	c3                   	ret    

0080130d <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  80130d:	55                   	push   %ebp
  80130e:	89 e5                	mov    %esp,%ebp
  801310:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801313:	8d 45 10             	lea    0x10(%ebp),%eax
  801316:	83 c0 04             	add    $0x4,%eax
  801319:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  80131c:	8b 45 10             	mov    0x10(%ebp),%eax
  80131f:	ff 75 f4             	pushl  -0xc(%ebp)
  801322:	50                   	push   %eax
  801323:	ff 75 0c             	pushl  0xc(%ebp)
  801326:	ff 75 08             	pushl  0x8(%ebp)
  801329:	e8 89 ff ff ff       	call   8012b7 <vsnprintf>
  80132e:	83 c4 10             	add    $0x10,%esp
  801331:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801334:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801337:	c9                   	leave  
  801338:	c3                   	ret    

00801339 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801339:	55                   	push   %ebp
  80133a:	89 e5                	mov    %esp,%ebp
  80133c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80133f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801346:	eb 06                	jmp    80134e <strlen+0x15>
		n++;
  801348:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80134b:	ff 45 08             	incl   0x8(%ebp)
  80134e:	8b 45 08             	mov    0x8(%ebp),%eax
  801351:	8a 00                	mov    (%eax),%al
  801353:	84 c0                	test   %al,%al
  801355:	75 f1                	jne    801348 <strlen+0xf>
		n++;
	return n;
  801357:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80135a:	c9                   	leave  
  80135b:	c3                   	ret    

0080135c <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80135c:	55                   	push   %ebp
  80135d:	89 e5                	mov    %esp,%ebp
  80135f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801362:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801369:	eb 09                	jmp    801374 <strnlen+0x18>
		n++;
  80136b:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80136e:	ff 45 08             	incl   0x8(%ebp)
  801371:	ff 4d 0c             	decl   0xc(%ebp)
  801374:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801378:	74 09                	je     801383 <strnlen+0x27>
  80137a:	8b 45 08             	mov    0x8(%ebp),%eax
  80137d:	8a 00                	mov    (%eax),%al
  80137f:	84 c0                	test   %al,%al
  801381:	75 e8                	jne    80136b <strnlen+0xf>
		n++;
	return n;
  801383:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801386:	c9                   	leave  
  801387:	c3                   	ret    

00801388 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801388:	55                   	push   %ebp
  801389:	89 e5                	mov    %esp,%ebp
  80138b:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  80138e:	8b 45 08             	mov    0x8(%ebp),%eax
  801391:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801394:	90                   	nop
  801395:	8b 45 08             	mov    0x8(%ebp),%eax
  801398:	8d 50 01             	lea    0x1(%eax),%edx
  80139b:	89 55 08             	mov    %edx,0x8(%ebp)
  80139e:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013a1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013a4:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013a7:	8a 12                	mov    (%edx),%dl
  8013a9:	88 10                	mov    %dl,(%eax)
  8013ab:	8a 00                	mov    (%eax),%al
  8013ad:	84 c0                	test   %al,%al
  8013af:	75 e4                	jne    801395 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8013b1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013b4:	c9                   	leave  
  8013b5:	c3                   	ret    

008013b6 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8013b6:	55                   	push   %ebp
  8013b7:	89 e5                	mov    %esp,%ebp
  8013b9:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8013bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bf:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8013c2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013c9:	eb 1f                	jmp    8013ea <strncpy+0x34>
		*dst++ = *src;
  8013cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ce:	8d 50 01             	lea    0x1(%eax),%edx
  8013d1:	89 55 08             	mov    %edx,0x8(%ebp)
  8013d4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013d7:	8a 12                	mov    (%edx),%dl
  8013d9:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8013db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013de:	8a 00                	mov    (%eax),%al
  8013e0:	84 c0                	test   %al,%al
  8013e2:	74 03                	je     8013e7 <strncpy+0x31>
			src++;
  8013e4:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8013e7:	ff 45 fc             	incl   -0x4(%ebp)
  8013ea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013ed:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013f0:	72 d9                	jb     8013cb <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8013f2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013f5:	c9                   	leave  
  8013f6:	c3                   	ret    

008013f7 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8013f7:	55                   	push   %ebp
  8013f8:	89 e5                	mov    %esp,%ebp
  8013fa:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8013fd:	8b 45 08             	mov    0x8(%ebp),%eax
  801400:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801403:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801407:	74 30                	je     801439 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801409:	eb 16                	jmp    801421 <strlcpy+0x2a>
			*dst++ = *src++;
  80140b:	8b 45 08             	mov    0x8(%ebp),%eax
  80140e:	8d 50 01             	lea    0x1(%eax),%edx
  801411:	89 55 08             	mov    %edx,0x8(%ebp)
  801414:	8b 55 0c             	mov    0xc(%ebp),%edx
  801417:	8d 4a 01             	lea    0x1(%edx),%ecx
  80141a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80141d:	8a 12                	mov    (%edx),%dl
  80141f:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801421:	ff 4d 10             	decl   0x10(%ebp)
  801424:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801428:	74 09                	je     801433 <strlcpy+0x3c>
  80142a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80142d:	8a 00                	mov    (%eax),%al
  80142f:	84 c0                	test   %al,%al
  801431:	75 d8                	jne    80140b <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801433:	8b 45 08             	mov    0x8(%ebp),%eax
  801436:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801439:	8b 55 08             	mov    0x8(%ebp),%edx
  80143c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80143f:	29 c2                	sub    %eax,%edx
  801441:	89 d0                	mov    %edx,%eax
}
  801443:	c9                   	leave  
  801444:	c3                   	ret    

00801445 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801445:	55                   	push   %ebp
  801446:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801448:	eb 06                	jmp    801450 <strcmp+0xb>
		p++, q++;
  80144a:	ff 45 08             	incl   0x8(%ebp)
  80144d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801450:	8b 45 08             	mov    0x8(%ebp),%eax
  801453:	8a 00                	mov    (%eax),%al
  801455:	84 c0                	test   %al,%al
  801457:	74 0e                	je     801467 <strcmp+0x22>
  801459:	8b 45 08             	mov    0x8(%ebp),%eax
  80145c:	8a 10                	mov    (%eax),%dl
  80145e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801461:	8a 00                	mov    (%eax),%al
  801463:	38 c2                	cmp    %al,%dl
  801465:	74 e3                	je     80144a <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801467:	8b 45 08             	mov    0x8(%ebp),%eax
  80146a:	8a 00                	mov    (%eax),%al
  80146c:	0f b6 d0             	movzbl %al,%edx
  80146f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801472:	8a 00                	mov    (%eax),%al
  801474:	0f b6 c0             	movzbl %al,%eax
  801477:	29 c2                	sub    %eax,%edx
  801479:	89 d0                	mov    %edx,%eax
}
  80147b:	5d                   	pop    %ebp
  80147c:	c3                   	ret    

0080147d <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80147d:	55                   	push   %ebp
  80147e:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801480:	eb 09                	jmp    80148b <strncmp+0xe>
		n--, p++, q++;
  801482:	ff 4d 10             	decl   0x10(%ebp)
  801485:	ff 45 08             	incl   0x8(%ebp)
  801488:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80148b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80148f:	74 17                	je     8014a8 <strncmp+0x2b>
  801491:	8b 45 08             	mov    0x8(%ebp),%eax
  801494:	8a 00                	mov    (%eax),%al
  801496:	84 c0                	test   %al,%al
  801498:	74 0e                	je     8014a8 <strncmp+0x2b>
  80149a:	8b 45 08             	mov    0x8(%ebp),%eax
  80149d:	8a 10                	mov    (%eax),%dl
  80149f:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a2:	8a 00                	mov    (%eax),%al
  8014a4:	38 c2                	cmp    %al,%dl
  8014a6:	74 da                	je     801482 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014a8:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014ac:	75 07                	jne    8014b5 <strncmp+0x38>
		return 0;
  8014ae:	b8 00 00 00 00       	mov    $0x0,%eax
  8014b3:	eb 14                	jmp    8014c9 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8014b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b8:	8a 00                	mov    (%eax),%al
  8014ba:	0f b6 d0             	movzbl %al,%edx
  8014bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c0:	8a 00                	mov    (%eax),%al
  8014c2:	0f b6 c0             	movzbl %al,%eax
  8014c5:	29 c2                	sub    %eax,%edx
  8014c7:	89 d0                	mov    %edx,%eax
}
  8014c9:	5d                   	pop    %ebp
  8014ca:	c3                   	ret    

008014cb <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8014cb:	55                   	push   %ebp
  8014cc:	89 e5                	mov    %esp,%ebp
  8014ce:	83 ec 04             	sub    $0x4,%esp
  8014d1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d4:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8014d7:	eb 12                	jmp    8014eb <strchr+0x20>
		if (*s == c)
  8014d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014dc:	8a 00                	mov    (%eax),%al
  8014de:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8014e1:	75 05                	jne    8014e8 <strchr+0x1d>
			return (char *) s;
  8014e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e6:	eb 11                	jmp    8014f9 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8014e8:	ff 45 08             	incl   0x8(%ebp)
  8014eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ee:	8a 00                	mov    (%eax),%al
  8014f0:	84 c0                	test   %al,%al
  8014f2:	75 e5                	jne    8014d9 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8014f4:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8014f9:	c9                   	leave  
  8014fa:	c3                   	ret    

008014fb <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8014fb:	55                   	push   %ebp
  8014fc:	89 e5                	mov    %esp,%ebp
  8014fe:	83 ec 04             	sub    $0x4,%esp
  801501:	8b 45 0c             	mov    0xc(%ebp),%eax
  801504:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801507:	eb 0d                	jmp    801516 <strfind+0x1b>
		if (*s == c)
  801509:	8b 45 08             	mov    0x8(%ebp),%eax
  80150c:	8a 00                	mov    (%eax),%al
  80150e:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801511:	74 0e                	je     801521 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801513:	ff 45 08             	incl   0x8(%ebp)
  801516:	8b 45 08             	mov    0x8(%ebp),%eax
  801519:	8a 00                	mov    (%eax),%al
  80151b:	84 c0                	test   %al,%al
  80151d:	75 ea                	jne    801509 <strfind+0xe>
  80151f:	eb 01                	jmp    801522 <strfind+0x27>
		if (*s == c)
			break;
  801521:	90                   	nop
	return (char *) s;
  801522:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801525:	c9                   	leave  
  801526:	c3                   	ret    

00801527 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801527:	55                   	push   %ebp
  801528:	89 e5                	mov    %esp,%ebp
  80152a:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80152d:	8b 45 08             	mov    0x8(%ebp),%eax
  801530:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801533:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801537:	76 63                	jbe    80159c <memset+0x75>
		uint64 data_block = c;
  801539:	8b 45 0c             	mov    0xc(%ebp),%eax
  80153c:	99                   	cltd   
  80153d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801540:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801543:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801546:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801549:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80154d:	c1 e0 08             	shl    $0x8,%eax
  801550:	09 45 f0             	or     %eax,-0x10(%ebp)
  801553:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801556:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801559:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80155c:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801560:	c1 e0 10             	shl    $0x10,%eax
  801563:	09 45 f0             	or     %eax,-0x10(%ebp)
  801566:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801569:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80156c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80156f:	89 c2                	mov    %eax,%edx
  801571:	b8 00 00 00 00       	mov    $0x0,%eax
  801576:	09 45 f0             	or     %eax,-0x10(%ebp)
  801579:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80157c:	eb 18                	jmp    801596 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80157e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801581:	8d 41 08             	lea    0x8(%ecx),%eax
  801584:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801587:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80158a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80158d:	89 01                	mov    %eax,(%ecx)
  80158f:	89 51 04             	mov    %edx,0x4(%ecx)
  801592:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801596:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80159a:	77 e2                	ja     80157e <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80159c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015a0:	74 23                	je     8015c5 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015a2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015a5:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015a8:	eb 0e                	jmp    8015b8 <memset+0x91>
			*p8++ = (uint8)c;
  8015aa:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015ad:	8d 50 01             	lea    0x1(%eax),%edx
  8015b0:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8015b3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015b6:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8015b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8015bb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015be:	89 55 10             	mov    %edx,0x10(%ebp)
  8015c1:	85 c0                	test   %eax,%eax
  8015c3:	75 e5                	jne    8015aa <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8015c5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015c8:	c9                   	leave  
  8015c9:	c3                   	ret    

008015ca <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8015ca:	55                   	push   %ebp
  8015cb:	89 e5                	mov    %esp,%ebp
  8015cd:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8015d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015d3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8015d6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8015dc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015e0:	76 24                	jbe    801606 <memcpy+0x3c>
		while(n >= 8){
  8015e2:	eb 1c                	jmp    801600 <memcpy+0x36>
			*d64 = *s64;
  8015e4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015e7:	8b 50 04             	mov    0x4(%eax),%edx
  8015ea:	8b 00                	mov    (%eax),%eax
  8015ec:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8015ef:	89 01                	mov    %eax,(%ecx)
  8015f1:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8015f4:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8015f8:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8015fc:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801600:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801604:	77 de                	ja     8015e4 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801606:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80160a:	74 31                	je     80163d <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  80160c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80160f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801612:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801615:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801618:	eb 16                	jmp    801630 <memcpy+0x66>
			*d8++ = *s8++;
  80161a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80161d:	8d 50 01             	lea    0x1(%eax),%edx
  801620:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801623:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801626:	8d 4a 01             	lea    0x1(%edx),%ecx
  801629:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80162c:	8a 12                	mov    (%edx),%dl
  80162e:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801630:	8b 45 10             	mov    0x10(%ebp),%eax
  801633:	8d 50 ff             	lea    -0x1(%eax),%edx
  801636:	89 55 10             	mov    %edx,0x10(%ebp)
  801639:	85 c0                	test   %eax,%eax
  80163b:	75 dd                	jne    80161a <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80163d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801640:	c9                   	leave  
  801641:	c3                   	ret    

00801642 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801642:	55                   	push   %ebp
  801643:	89 e5                	mov    %esp,%ebp
  801645:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801648:	8b 45 0c             	mov    0xc(%ebp),%eax
  80164b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80164e:	8b 45 08             	mov    0x8(%ebp),%eax
  801651:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801654:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801657:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80165a:	73 50                	jae    8016ac <memmove+0x6a>
  80165c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80165f:	8b 45 10             	mov    0x10(%ebp),%eax
  801662:	01 d0                	add    %edx,%eax
  801664:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801667:	76 43                	jbe    8016ac <memmove+0x6a>
		s += n;
  801669:	8b 45 10             	mov    0x10(%ebp),%eax
  80166c:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80166f:	8b 45 10             	mov    0x10(%ebp),%eax
  801672:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801675:	eb 10                	jmp    801687 <memmove+0x45>
			*--d = *--s;
  801677:	ff 4d f8             	decl   -0x8(%ebp)
  80167a:	ff 4d fc             	decl   -0x4(%ebp)
  80167d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801680:	8a 10                	mov    (%eax),%dl
  801682:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801685:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801687:	8b 45 10             	mov    0x10(%ebp),%eax
  80168a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80168d:	89 55 10             	mov    %edx,0x10(%ebp)
  801690:	85 c0                	test   %eax,%eax
  801692:	75 e3                	jne    801677 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801694:	eb 23                	jmp    8016b9 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801696:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801699:	8d 50 01             	lea    0x1(%eax),%edx
  80169c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80169f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016a2:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016a5:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016a8:	8a 12                	mov    (%edx),%dl
  8016aa:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016ac:	8b 45 10             	mov    0x10(%ebp),%eax
  8016af:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016b2:	89 55 10             	mov    %edx,0x10(%ebp)
  8016b5:	85 c0                	test   %eax,%eax
  8016b7:	75 dd                	jne    801696 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8016b9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016bc:	c9                   	leave  
  8016bd:	c3                   	ret    

008016be <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8016be:	55                   	push   %ebp
  8016bf:	89 e5                	mov    %esp,%ebp
  8016c1:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8016c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8016ca:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016cd:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8016d0:	eb 2a                	jmp    8016fc <memcmp+0x3e>
		if (*s1 != *s2)
  8016d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016d5:	8a 10                	mov    (%eax),%dl
  8016d7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016da:	8a 00                	mov    (%eax),%al
  8016dc:	38 c2                	cmp    %al,%dl
  8016de:	74 16                	je     8016f6 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8016e0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016e3:	8a 00                	mov    (%eax),%al
  8016e5:	0f b6 d0             	movzbl %al,%edx
  8016e8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016eb:	8a 00                	mov    (%eax),%al
  8016ed:	0f b6 c0             	movzbl %al,%eax
  8016f0:	29 c2                	sub    %eax,%edx
  8016f2:	89 d0                	mov    %edx,%eax
  8016f4:	eb 18                	jmp    80170e <memcmp+0x50>
		s1++, s2++;
  8016f6:	ff 45 fc             	incl   -0x4(%ebp)
  8016f9:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8016fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8016ff:	8d 50 ff             	lea    -0x1(%eax),%edx
  801702:	89 55 10             	mov    %edx,0x10(%ebp)
  801705:	85 c0                	test   %eax,%eax
  801707:	75 c9                	jne    8016d2 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801709:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80170e:	c9                   	leave  
  80170f:	c3                   	ret    

00801710 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801710:	55                   	push   %ebp
  801711:	89 e5                	mov    %esp,%ebp
  801713:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801716:	8b 55 08             	mov    0x8(%ebp),%edx
  801719:	8b 45 10             	mov    0x10(%ebp),%eax
  80171c:	01 d0                	add    %edx,%eax
  80171e:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801721:	eb 15                	jmp    801738 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801723:	8b 45 08             	mov    0x8(%ebp),%eax
  801726:	8a 00                	mov    (%eax),%al
  801728:	0f b6 d0             	movzbl %al,%edx
  80172b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80172e:	0f b6 c0             	movzbl %al,%eax
  801731:	39 c2                	cmp    %eax,%edx
  801733:	74 0d                	je     801742 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801735:	ff 45 08             	incl   0x8(%ebp)
  801738:	8b 45 08             	mov    0x8(%ebp),%eax
  80173b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80173e:	72 e3                	jb     801723 <memfind+0x13>
  801740:	eb 01                	jmp    801743 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801742:	90                   	nop
	return (void *) s;
  801743:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801746:	c9                   	leave  
  801747:	c3                   	ret    

00801748 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801748:	55                   	push   %ebp
  801749:	89 e5                	mov    %esp,%ebp
  80174b:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80174e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801755:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80175c:	eb 03                	jmp    801761 <strtol+0x19>
		s++;
  80175e:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801761:	8b 45 08             	mov    0x8(%ebp),%eax
  801764:	8a 00                	mov    (%eax),%al
  801766:	3c 20                	cmp    $0x20,%al
  801768:	74 f4                	je     80175e <strtol+0x16>
  80176a:	8b 45 08             	mov    0x8(%ebp),%eax
  80176d:	8a 00                	mov    (%eax),%al
  80176f:	3c 09                	cmp    $0x9,%al
  801771:	74 eb                	je     80175e <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801773:	8b 45 08             	mov    0x8(%ebp),%eax
  801776:	8a 00                	mov    (%eax),%al
  801778:	3c 2b                	cmp    $0x2b,%al
  80177a:	75 05                	jne    801781 <strtol+0x39>
		s++;
  80177c:	ff 45 08             	incl   0x8(%ebp)
  80177f:	eb 13                	jmp    801794 <strtol+0x4c>
	else if (*s == '-')
  801781:	8b 45 08             	mov    0x8(%ebp),%eax
  801784:	8a 00                	mov    (%eax),%al
  801786:	3c 2d                	cmp    $0x2d,%al
  801788:	75 0a                	jne    801794 <strtol+0x4c>
		s++, neg = 1;
  80178a:	ff 45 08             	incl   0x8(%ebp)
  80178d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801794:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801798:	74 06                	je     8017a0 <strtol+0x58>
  80179a:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80179e:	75 20                	jne    8017c0 <strtol+0x78>
  8017a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a3:	8a 00                	mov    (%eax),%al
  8017a5:	3c 30                	cmp    $0x30,%al
  8017a7:	75 17                	jne    8017c0 <strtol+0x78>
  8017a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ac:	40                   	inc    %eax
  8017ad:	8a 00                	mov    (%eax),%al
  8017af:	3c 78                	cmp    $0x78,%al
  8017b1:	75 0d                	jne    8017c0 <strtol+0x78>
		s += 2, base = 16;
  8017b3:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8017b7:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8017be:	eb 28                	jmp    8017e8 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8017c0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017c4:	75 15                	jne    8017db <strtol+0x93>
  8017c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c9:	8a 00                	mov    (%eax),%al
  8017cb:	3c 30                	cmp    $0x30,%al
  8017cd:	75 0c                	jne    8017db <strtol+0x93>
		s++, base = 8;
  8017cf:	ff 45 08             	incl   0x8(%ebp)
  8017d2:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8017d9:	eb 0d                	jmp    8017e8 <strtol+0xa0>
	else if (base == 0)
  8017db:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017df:	75 07                	jne    8017e8 <strtol+0xa0>
		base = 10;
  8017e1:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8017e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017eb:	8a 00                	mov    (%eax),%al
  8017ed:	3c 2f                	cmp    $0x2f,%al
  8017ef:	7e 19                	jle    80180a <strtol+0xc2>
  8017f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f4:	8a 00                	mov    (%eax),%al
  8017f6:	3c 39                	cmp    $0x39,%al
  8017f8:	7f 10                	jg     80180a <strtol+0xc2>
			dig = *s - '0';
  8017fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8017fd:	8a 00                	mov    (%eax),%al
  8017ff:	0f be c0             	movsbl %al,%eax
  801802:	83 e8 30             	sub    $0x30,%eax
  801805:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801808:	eb 42                	jmp    80184c <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  80180a:	8b 45 08             	mov    0x8(%ebp),%eax
  80180d:	8a 00                	mov    (%eax),%al
  80180f:	3c 60                	cmp    $0x60,%al
  801811:	7e 19                	jle    80182c <strtol+0xe4>
  801813:	8b 45 08             	mov    0x8(%ebp),%eax
  801816:	8a 00                	mov    (%eax),%al
  801818:	3c 7a                	cmp    $0x7a,%al
  80181a:	7f 10                	jg     80182c <strtol+0xe4>
			dig = *s - 'a' + 10;
  80181c:	8b 45 08             	mov    0x8(%ebp),%eax
  80181f:	8a 00                	mov    (%eax),%al
  801821:	0f be c0             	movsbl %al,%eax
  801824:	83 e8 57             	sub    $0x57,%eax
  801827:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80182a:	eb 20                	jmp    80184c <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80182c:	8b 45 08             	mov    0x8(%ebp),%eax
  80182f:	8a 00                	mov    (%eax),%al
  801831:	3c 40                	cmp    $0x40,%al
  801833:	7e 39                	jle    80186e <strtol+0x126>
  801835:	8b 45 08             	mov    0x8(%ebp),%eax
  801838:	8a 00                	mov    (%eax),%al
  80183a:	3c 5a                	cmp    $0x5a,%al
  80183c:	7f 30                	jg     80186e <strtol+0x126>
			dig = *s - 'A' + 10;
  80183e:	8b 45 08             	mov    0x8(%ebp),%eax
  801841:	8a 00                	mov    (%eax),%al
  801843:	0f be c0             	movsbl %al,%eax
  801846:	83 e8 37             	sub    $0x37,%eax
  801849:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80184c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80184f:	3b 45 10             	cmp    0x10(%ebp),%eax
  801852:	7d 19                	jge    80186d <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801854:	ff 45 08             	incl   0x8(%ebp)
  801857:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80185a:	0f af 45 10          	imul   0x10(%ebp),%eax
  80185e:	89 c2                	mov    %eax,%edx
  801860:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801863:	01 d0                	add    %edx,%eax
  801865:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801868:	e9 7b ff ff ff       	jmp    8017e8 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80186d:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80186e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801872:	74 08                	je     80187c <strtol+0x134>
		*endptr = (char *) s;
  801874:	8b 45 0c             	mov    0xc(%ebp),%eax
  801877:	8b 55 08             	mov    0x8(%ebp),%edx
  80187a:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80187c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801880:	74 07                	je     801889 <strtol+0x141>
  801882:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801885:	f7 d8                	neg    %eax
  801887:	eb 03                	jmp    80188c <strtol+0x144>
  801889:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80188c:	c9                   	leave  
  80188d:	c3                   	ret    

0080188e <ltostr>:

void
ltostr(long value, char *str)
{
  80188e:	55                   	push   %ebp
  80188f:	89 e5                	mov    %esp,%ebp
  801891:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801894:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80189b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018a2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018a6:	79 13                	jns    8018bb <ltostr+0x2d>
	{
		neg = 1;
  8018a8:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8018af:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018b2:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8018b5:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8018b8:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8018bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8018be:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8018c3:	99                   	cltd   
  8018c4:	f7 f9                	idiv   %ecx
  8018c6:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8018c9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018cc:	8d 50 01             	lea    0x1(%eax),%edx
  8018cf:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018d2:	89 c2                	mov    %eax,%edx
  8018d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018d7:	01 d0                	add    %edx,%eax
  8018d9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8018dc:	83 c2 30             	add    $0x30,%edx
  8018df:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8018e1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8018e4:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8018e9:	f7 e9                	imul   %ecx
  8018eb:	c1 fa 02             	sar    $0x2,%edx
  8018ee:	89 c8                	mov    %ecx,%eax
  8018f0:	c1 f8 1f             	sar    $0x1f,%eax
  8018f3:	29 c2                	sub    %eax,%edx
  8018f5:	89 d0                	mov    %edx,%eax
  8018f7:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8018fa:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018fe:	75 bb                	jne    8018bb <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801900:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801907:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80190a:	48                   	dec    %eax
  80190b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80190e:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801912:	74 3d                	je     801951 <ltostr+0xc3>
		start = 1 ;
  801914:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  80191b:	eb 34                	jmp    801951 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  80191d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801920:	8b 45 0c             	mov    0xc(%ebp),%eax
  801923:	01 d0                	add    %edx,%eax
  801925:	8a 00                	mov    (%eax),%al
  801927:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80192a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80192d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801930:	01 c2                	add    %eax,%edx
  801932:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801935:	8b 45 0c             	mov    0xc(%ebp),%eax
  801938:	01 c8                	add    %ecx,%eax
  80193a:	8a 00                	mov    (%eax),%al
  80193c:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80193e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801941:	8b 45 0c             	mov    0xc(%ebp),%eax
  801944:	01 c2                	add    %eax,%edx
  801946:	8a 45 eb             	mov    -0x15(%ebp),%al
  801949:	88 02                	mov    %al,(%edx)
		start++ ;
  80194b:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80194e:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801951:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801954:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801957:	7c c4                	jl     80191d <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801959:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80195c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80195f:	01 d0                	add    %edx,%eax
  801961:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801964:	90                   	nop
  801965:	c9                   	leave  
  801966:	c3                   	ret    

00801967 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801967:	55                   	push   %ebp
  801968:	89 e5                	mov    %esp,%ebp
  80196a:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80196d:	ff 75 08             	pushl  0x8(%ebp)
  801970:	e8 c4 f9 ff ff       	call   801339 <strlen>
  801975:	83 c4 04             	add    $0x4,%esp
  801978:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80197b:	ff 75 0c             	pushl  0xc(%ebp)
  80197e:	e8 b6 f9 ff ff       	call   801339 <strlen>
  801983:	83 c4 04             	add    $0x4,%esp
  801986:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801989:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801990:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801997:	eb 17                	jmp    8019b0 <strcconcat+0x49>
		final[s] = str1[s] ;
  801999:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80199c:	8b 45 10             	mov    0x10(%ebp),%eax
  80199f:	01 c2                	add    %eax,%edx
  8019a1:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a7:	01 c8                	add    %ecx,%eax
  8019a9:	8a 00                	mov    (%eax),%al
  8019ab:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019ad:	ff 45 fc             	incl   -0x4(%ebp)
  8019b0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019b3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019b6:	7c e1                	jl     801999 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8019b8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8019bf:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8019c6:	eb 1f                	jmp    8019e7 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8019c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019cb:	8d 50 01             	lea    0x1(%eax),%edx
  8019ce:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8019d1:	89 c2                	mov    %eax,%edx
  8019d3:	8b 45 10             	mov    0x10(%ebp),%eax
  8019d6:	01 c2                	add    %eax,%edx
  8019d8:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8019db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019de:	01 c8                	add    %ecx,%eax
  8019e0:	8a 00                	mov    (%eax),%al
  8019e2:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8019e4:	ff 45 f8             	incl   -0x8(%ebp)
  8019e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019ea:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8019ed:	7c d9                	jl     8019c8 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8019ef:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f5:	01 d0                	add    %edx,%eax
  8019f7:	c6 00 00             	movb   $0x0,(%eax)
}
  8019fa:	90                   	nop
  8019fb:	c9                   	leave  
  8019fc:	c3                   	ret    

008019fd <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8019fd:	55                   	push   %ebp
  8019fe:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a00:	8b 45 14             	mov    0x14(%ebp),%eax
  801a03:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a09:	8b 45 14             	mov    0x14(%ebp),%eax
  801a0c:	8b 00                	mov    (%eax),%eax
  801a0e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a15:	8b 45 10             	mov    0x10(%ebp),%eax
  801a18:	01 d0                	add    %edx,%eax
  801a1a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a20:	eb 0c                	jmp    801a2e <strsplit+0x31>
			*string++ = 0;
  801a22:	8b 45 08             	mov    0x8(%ebp),%eax
  801a25:	8d 50 01             	lea    0x1(%eax),%edx
  801a28:	89 55 08             	mov    %edx,0x8(%ebp)
  801a2b:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a2e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a31:	8a 00                	mov    (%eax),%al
  801a33:	84 c0                	test   %al,%al
  801a35:	74 18                	je     801a4f <strsplit+0x52>
  801a37:	8b 45 08             	mov    0x8(%ebp),%eax
  801a3a:	8a 00                	mov    (%eax),%al
  801a3c:	0f be c0             	movsbl %al,%eax
  801a3f:	50                   	push   %eax
  801a40:	ff 75 0c             	pushl  0xc(%ebp)
  801a43:	e8 83 fa ff ff       	call   8014cb <strchr>
  801a48:	83 c4 08             	add    $0x8,%esp
  801a4b:	85 c0                	test   %eax,%eax
  801a4d:	75 d3                	jne    801a22 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a4f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a52:	8a 00                	mov    (%eax),%al
  801a54:	84 c0                	test   %al,%al
  801a56:	74 5a                	je     801ab2 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a58:	8b 45 14             	mov    0x14(%ebp),%eax
  801a5b:	8b 00                	mov    (%eax),%eax
  801a5d:	83 f8 0f             	cmp    $0xf,%eax
  801a60:	75 07                	jne    801a69 <strsplit+0x6c>
		{
			return 0;
  801a62:	b8 00 00 00 00       	mov    $0x0,%eax
  801a67:	eb 66                	jmp    801acf <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801a69:	8b 45 14             	mov    0x14(%ebp),%eax
  801a6c:	8b 00                	mov    (%eax),%eax
  801a6e:	8d 48 01             	lea    0x1(%eax),%ecx
  801a71:	8b 55 14             	mov    0x14(%ebp),%edx
  801a74:	89 0a                	mov    %ecx,(%edx)
  801a76:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a7d:	8b 45 10             	mov    0x10(%ebp),%eax
  801a80:	01 c2                	add    %eax,%edx
  801a82:	8b 45 08             	mov    0x8(%ebp),%eax
  801a85:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801a87:	eb 03                	jmp    801a8c <strsplit+0x8f>
			string++;
  801a89:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801a8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8f:	8a 00                	mov    (%eax),%al
  801a91:	84 c0                	test   %al,%al
  801a93:	74 8b                	je     801a20 <strsplit+0x23>
  801a95:	8b 45 08             	mov    0x8(%ebp),%eax
  801a98:	8a 00                	mov    (%eax),%al
  801a9a:	0f be c0             	movsbl %al,%eax
  801a9d:	50                   	push   %eax
  801a9e:	ff 75 0c             	pushl  0xc(%ebp)
  801aa1:	e8 25 fa ff ff       	call   8014cb <strchr>
  801aa6:	83 c4 08             	add    $0x8,%esp
  801aa9:	85 c0                	test   %eax,%eax
  801aab:	74 dc                	je     801a89 <strsplit+0x8c>
			string++;
	}
  801aad:	e9 6e ff ff ff       	jmp    801a20 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801ab2:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801ab3:	8b 45 14             	mov    0x14(%ebp),%eax
  801ab6:	8b 00                	mov    (%eax),%eax
  801ab8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801abf:	8b 45 10             	mov    0x10(%ebp),%eax
  801ac2:	01 d0                	add    %edx,%eax
  801ac4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801aca:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801acf:	c9                   	leave  
  801ad0:	c3                   	ret    

00801ad1 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801ad1:	55                   	push   %ebp
  801ad2:	89 e5                	mov    %esp,%ebp
  801ad4:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801ad7:	8b 45 08             	mov    0x8(%ebp),%eax
  801ada:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801add:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801ae4:	eb 4a                	jmp    801b30 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801ae6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ae9:	8b 45 08             	mov    0x8(%ebp),%eax
  801aec:	01 c2                	add    %eax,%edx
  801aee:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801af1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801af4:	01 c8                	add    %ecx,%eax
  801af6:	8a 00                	mov    (%eax),%al
  801af8:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801afa:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801afd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b00:	01 d0                	add    %edx,%eax
  801b02:	8a 00                	mov    (%eax),%al
  801b04:	3c 40                	cmp    $0x40,%al
  801b06:	7e 25                	jle    801b2d <str2lower+0x5c>
  801b08:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b0b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b0e:	01 d0                	add    %edx,%eax
  801b10:	8a 00                	mov    (%eax),%al
  801b12:	3c 5a                	cmp    $0x5a,%al
  801b14:	7f 17                	jg     801b2d <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b16:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b19:	8b 45 08             	mov    0x8(%ebp),%eax
  801b1c:	01 d0                	add    %edx,%eax
  801b1e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b21:	8b 55 08             	mov    0x8(%ebp),%edx
  801b24:	01 ca                	add    %ecx,%edx
  801b26:	8a 12                	mov    (%edx),%dl
  801b28:	83 c2 20             	add    $0x20,%edx
  801b2b:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b2d:	ff 45 fc             	incl   -0x4(%ebp)
  801b30:	ff 75 0c             	pushl  0xc(%ebp)
  801b33:	e8 01 f8 ff ff       	call   801339 <strlen>
  801b38:	83 c4 04             	add    $0x4,%esp
  801b3b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b3e:	7f a6                	jg     801ae6 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b40:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b43:	c9                   	leave  
  801b44:	c3                   	ret    

00801b45 <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b45:	55                   	push   %ebp
  801b46:	89 e5                	mov    %esp,%ebp
  801b48:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801b4b:	a1 10 40 80 00       	mov    0x804010,%eax
  801b50:	85 c0                	test   %eax,%eax
  801b52:	74 2d                	je     801b81 <uheap_init+0x3c>
	{
		buddy_init();
  801b54:	e8 38 0d 00 00       	call   802891 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b59:	e8 e2 0b 00 00       	call   802740 <sys_get_uheap_strategy>
  801b5e:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801b63:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801b6a:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801b6d:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801b74:	00 00 80 
		__firstTimeFlag = 0;
  801b77:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801b7e:	00 00 00 
	}
}
  801b81:	90                   	nop
  801b82:	c9                   	leave  
  801b83:	c3                   	ret    

00801b84 <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801b84:	55                   	push   %ebp
  801b85:	89 e5                	mov    %esp,%ebp
  801b87:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801b8a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b8d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801b90:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b93:	05 00 00 00 80       	add    $0x80000000,%eax
  801b98:	c1 e8 0c             	shr    $0xc,%eax
  801b9b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801b9e:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801ba1:	c9                   	leave  
  801ba2:	c3                   	ret    

00801ba3 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801ba3:	55                   	push   %ebp
  801ba4:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801ba6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ba9:	05 00 00 08 00       	add    $0x80000,%eax
  801bae:	c1 e0 0c             	shl    $0xc,%eax
}
  801bb1:	5d                   	pop    %ebp
  801bb2:	c3                   	ret    

00801bb3 <uremgap>:

void uremgap(uint32 curgap)
{
  801bb3:	55                   	push   %ebp
  801bb4:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801bb6:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb9:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801bc0:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801bc5:	74 1d                	je     801be4 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801bc7:	8b 45 08             	mov    0x8(%ebp),%eax
  801bca:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801bd1:	8b 55 08             	mov    0x8(%ebp),%edx
  801bd4:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801bdb:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801be2:	eb 0f                	jmp    801bf3 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801be4:	8b 45 08             	mov    0x8(%ebp),%eax
  801be7:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801bee:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801bf3:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf6:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801bfd:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c02:	74 1d                	je     801c21 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801c04:	8b 45 08             	mov    0x8(%ebp),%eax
  801c07:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c0e:	8b 55 08             	mov    0x8(%ebp),%edx
  801c11:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801c18:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801c1f:	eb 0f                	jmp    801c30 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801c21:	8b 45 08             	mov    0x8(%ebp),%eax
  801c24:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801c2b:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801c30:	8b 45 08             	mov    0x8(%ebp),%eax
  801c33:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801c3a:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801c3e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c41:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801c48:	00 00 00 a0 
}
  801c4c:	90                   	nop
  801c4d:	5d                   	pop    %ebp
  801c4e:	c3                   	ret    

00801c4f <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801c4f:	55                   	push   %ebp
  801c50:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801c52:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c55:	8b 55 08             	mov    0x8(%ebp),%edx
  801c58:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801c5f:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801c66:	75 1a                	jne    801c82 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801c68:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801c6e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c71:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801c78:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c7b:	a3 08 40 80 00       	mov    %eax,0x804008
  801c80:	eb 21                	jmp    801ca3 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801c82:	8b 45 08             	mov    0x8(%ebp),%eax
  801c85:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801c8c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c8f:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801c96:	8b 45 08             	mov    0x8(%ebp),%eax
  801c99:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c9c:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801ca3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ca6:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cad:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cb2:	74 16                	je     801cca <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801cb4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cb7:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cbe:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cc1:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801cc8:	eb 08                	jmp    801cd2 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801cca:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ccd:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801cd2:	90                   	nop
  801cd3:	5d                   	pop    %ebp
  801cd4:	c3                   	ret    

00801cd5 <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801cd5:	55                   	push   %ebp
  801cd6:	89 e5                	mov    %esp,%ebp
  801cd8:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801cdb:	83 ec 0c             	sub    $0xc,%esp
  801cde:	68 00 10 00 00       	push   $0x1000
  801ce3:	e8 6a 00 00 00       	call   801d52 <malloc>
  801ce8:	83 c4 10             	add    $0x10,%esp
  801ceb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801cee:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801cf2:	75 07                	jne    801cfb <create_buddy_space+0x26>
  801cf4:	b8 00 00 00 00       	mov    $0x0,%eax
  801cf9:	eb 22                	jmp    801d1d <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801cfb:	83 ec 0c             	sub    $0xc,%esp
  801cfe:	ff 75 f4             	pushl  -0xc(%ebp)
  801d01:	e8 7e fe ff ff       	call   801b84 <ugetindex>
  801d06:	83 c4 10             	add    $0x10,%esp
  801d09:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801d0c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d0f:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801d16:	01 00 00 00 
	return va;
  801d1a:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d1d:	c9                   	leave  
  801d1e:	c3                   	ret    

00801d1f <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801d1f:	55                   	push   %ebp
  801d20:	89 e5                	mov    %esp,%ebp
  801d22:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801d25:	ff 75 08             	pushl  0x8(%ebp)
  801d28:	e8 57 fe ff ff       	call   801b84 <ugetindex>
  801d2d:	83 c4 04             	add    $0x4,%esp
  801d30:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801d33:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d36:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801d3d:	00 00 00 00 
	free(va);
  801d41:	83 ec 0c             	sub    $0xc,%esp
  801d44:	ff 75 08             	pushl  0x8(%ebp)
  801d47:	e8 4c 02 00 00       	call   801f98 <free>
  801d4c:	83 c4 10             	add    $0x10,%esp
}
  801d4f:	90                   	nop
  801d50:	c9                   	leave  
  801d51:	c3                   	ret    

00801d52 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801d52:	55                   	push   %ebp
  801d53:	89 e5                	mov    %esp,%ebp
  801d55:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d58:	e8 e8 fd ff ff       	call   801b45 <uheap_init>
	if (size == 0) return NULL ;
  801d5d:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d61:	75 0a                	jne    801d6d <malloc+0x1b>
  801d63:	b8 00 00 00 00       	mov    $0x0,%eax
  801d68:	e9 29 02 00 00       	jmp    801f96 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801d6d:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801d74:	77 13                	ja     801d89 <malloc+0x37>
  801d76:	83 ec 0c             	sub    $0xc,%esp
  801d79:	ff 75 08             	pushl  0x8(%ebp)
  801d7c:	e8 ca 0b 00 00       	call   80294b <alloc_block>
  801d81:	83 c4 10             	add    $0x10,%esp
  801d84:	e9 0d 02 00 00       	jmp    801f96 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801d89:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801d90:	76 0a                	jbe    801d9c <malloc+0x4a>
  801d92:	b8 00 00 00 00       	mov    $0x0,%eax
  801d97:	e9 fa 01 00 00       	jmp    801f96 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801d9c:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801da3:	8b 55 08             	mov    0x8(%ebp),%edx
  801da6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801da9:	01 d0                	add    %edx,%eax
  801dab:	48                   	dec    %eax
  801dac:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801daf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801db2:	ba 00 00 00 00       	mov    $0x0,%edx
  801db7:	f7 75 ec             	divl   -0x14(%ebp)
  801dba:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dbd:	29 d0                	sub    %edx,%eax
  801dbf:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801dc2:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801dc9:	a1 08 40 80 00       	mov    0x804008,%eax
  801dce:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801dd1:	eb 4b                	jmp    801e1e <malloc+0xcc>
	{
		if(usz[cur] == size){
  801dd3:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dd6:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ddd:	3b 45 08             	cmp    0x8(%ebp),%eax
  801de0:	75 08                	jne    801dea <malloc+0x98>
			mx = cur;
  801de2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801de5:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801de8:	eb 3d                	jmp    801e27 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801dea:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801df1:	74 18                	je     801e0b <malloc+0xb9>
  801df3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801df6:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801dfd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e00:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e07:	39 c2                	cmp    %eax,%edx
  801e09:	73 06                	jae    801e11 <malloc+0xbf>
  801e0b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e0e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e11:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e14:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801e1b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e1e:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801e25:	75 ac                	jne    801dd3 <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801e27:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e2e:	0f 84 a3 00 00 00    	je     801ed7 <malloc+0x185>
  801e34:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e37:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e3e:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e41:	0f 86 90 00 00 00    	jbe    801ed7 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801e47:	83 ec 0c             	sub    $0xc,%esp
  801e4a:	ff 75 f0             	pushl  -0x10(%ebp)
  801e4d:	e8 51 fd ff ff       	call   801ba3 <ugetaddr>
  801e52:	83 c4 10             	add    $0x10,%esp
  801e55:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801e58:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e5b:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e62:	2b 45 08             	sub    0x8(%ebp),%eax
  801e65:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801e68:	8b 45 08             	mov    0x8(%ebp),%eax
  801e6b:	c1 e8 0c             	shr    $0xc,%eax
  801e6e:	89 c2                	mov    %eax,%edx
  801e70:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e73:	01 d0                	add    %edx,%eax
  801e75:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801e78:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e7b:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801e82:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801e85:	83 ec 0c             	sub    $0xc,%esp
  801e88:	ff 75 f0             	pushl  -0x10(%ebp)
  801e8b:	e8 23 fd ff ff       	call   801bb3 <uremgap>
  801e90:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801e93:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e96:	8b 55 08             	mov    0x8(%ebp),%edx
  801e99:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801ea0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ea3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ea6:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801ead:	83 ec 08             	sub    $0x8,%esp
  801eb0:	ff 75 dc             	pushl  -0x24(%ebp)
  801eb3:	ff 75 d8             	pushl  -0x28(%ebp)
  801eb6:	e8 94 fd ff ff       	call   801c4f <uaddgap>
  801ebb:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801ebe:	83 ec 08             	sub    $0x8,%esp
  801ec1:	ff 75 08             	pushl  0x8(%ebp)
  801ec4:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ec7:	e8 a9 09 00 00       	call   802875 <sys_allocate_user_mem>
  801ecc:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801ecf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801ed2:	e9 bf 00 00 00       	jmp    801f96 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801ed7:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801ede:	74 51                	je     801f31 <malloc+0x1df>
  801ee0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ee3:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801eea:	3b 45 08             	cmp    0x8(%ebp),%eax
  801eed:	75 42                	jne    801f31 <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801eef:	83 ec 0c             	sub    $0xc,%esp
  801ef2:	ff 75 f0             	pushl  -0x10(%ebp)
  801ef5:	e8 a9 fc ff ff       	call   801ba3 <ugetaddr>
  801efa:	83 c4 10             	add    $0x10,%esp
  801efd:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801f00:	83 ec 0c             	sub    $0xc,%esp
  801f03:	ff 75 f0             	pushl  -0x10(%ebp)
  801f06:	e8 a8 fc ff ff       	call   801bb3 <uremgap>
  801f0b:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f0e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f11:	8b 55 08             	mov    0x8(%ebp),%edx
  801f14:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801f1b:	83 ec 08             	sub    $0x8,%esp
  801f1e:	ff 75 08             	pushl  0x8(%ebp)
  801f21:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f24:	e8 4c 09 00 00       	call   802875 <sys_allocate_user_mem>
  801f29:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f2c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f2f:	eb 65                	jmp    801f96 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801f31:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801f36:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f3b:	29 c2                	sub    %eax,%edx
  801f3d:	89 d0                	mov    %edx,%eax
  801f3f:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f42:	73 07                	jae    801f4b <malloc+0x1f9>
  801f44:	b8 00 00 00 00       	mov    $0x0,%eax
  801f49:	eb 4b                	jmp    801f96 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801f4b:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801f50:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801f53:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801f56:	83 ec 0c             	sub    $0xc,%esp
  801f59:	50                   	push   %eax
  801f5a:	e8 25 fc ff ff       	call   801b84 <ugetindex>
  801f5f:	83 c4 10             	add    $0x10,%esp
  801f62:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801f65:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f68:	8b 55 08             	mov    0x8(%ebp),%edx
  801f6b:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  801f72:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  801f78:	8b 45 08             	mov    0x8(%ebp),%eax
  801f7b:	01 d0                	add    %edx,%eax
  801f7d:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801f82:	83 ec 08             	sub    $0x8,%esp
  801f85:	ff 75 08             	pushl  0x8(%ebp)
  801f88:	ff 75 d0             	pushl  -0x30(%ebp)
  801f8b:	e8 e5 08 00 00       	call   802875 <sys_allocate_user_mem>
  801f90:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f93:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801f96:	c9                   	leave  
  801f97:	c3                   	ret    

00801f98 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801f98:	55                   	push   %ebp
  801f99:	89 e5                	mov    %esp,%ebp
  801f9b:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801f9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa1:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801fa4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fa7:	85 c0                	test   %eax,%eax
  801fa9:	0f 89 fd 01 00 00    	jns    8021ac <free+0x214>
  801faf:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801fb4:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801fb7:	0f 83 ef 01 00 00    	jae    8021ac <free+0x214>
  801fbd:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801fc1:	0f 84 e5 01 00 00    	je     8021ac <free+0x214>
	uint32 index = ugetindex((void*)va);
  801fc7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fca:	50                   	push   %eax
  801fcb:	e8 b4 fb ff ff       	call   801b84 <ugetindex>
  801fd0:	83 c4 04             	add    $0x4,%esp
  801fd3:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801fd6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801fd9:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  801fe0:	85 c0                	test   %eax,%eax
  801fe2:	74 13                	je     801ff7 <free+0x5f>
		free_block(virtual_address);
  801fe4:	83 ec 0c             	sub    $0xc,%esp
  801fe7:	ff 75 08             	pushl  0x8(%ebp)
  801fea:	e8 12 0e 00 00       	call   802e01 <free_block>
  801fef:	83 c4 10             	add    $0x10,%esp
		return;
  801ff2:	e9 b9 01 00 00       	jmp    8021b0 <free+0x218>
	}
	uint32 size = usz[index];
  801ff7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ffa:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802001:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802004:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802007:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80200a:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802011:	a1 08 40 80 00       	mov    0x804008,%eax
  802016:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802019:	eb 1b                	jmp    802036 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80201b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80201e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802021:	73 1e                	jae    802041 <free+0xa9>
  802023:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802026:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802029:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80202c:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802033:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802036:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80203d:	75 dc                	jne    80201b <free+0x83>
  80203f:	eb 01                	jmp    802042 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802041:	90                   	nop
	}
	uaddgap(insertidx, cur);
  802042:	83 ec 08             	sub    $0x8,%esp
  802045:	ff 75 e0             	pushl  -0x20(%ebp)
  802048:	ff 75 f0             	pushl  -0x10(%ebp)
  80204b:	e8 ff fb ff ff       	call   801c4f <uaddgap>
  802050:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  802053:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802056:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80205d:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802060:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802063:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  80206a:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  80206d:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  802074:	74 55                	je     8020cb <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802076:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802079:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802080:	c1 e8 0c             	shr    $0xc,%eax
  802083:	89 c2                	mov    %eax,%edx
  802085:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802088:	01 d0                	add    %edx,%eax
  80208a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80208d:	75 3c                	jne    8020cb <free+0x133>
			usz[cur] += usz[nxt];
  80208f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802092:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802099:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80209c:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020a3:	01 c2                	add    %eax,%edx
  8020a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020a8:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  8020af:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020b2:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8020b9:	00 00 00 00 
			uremgap(nxt);
  8020bd:	83 ec 0c             	sub    $0xc,%esp
  8020c0:	ff 75 dc             	pushl  -0x24(%ebp)
  8020c3:	e8 eb fa ff ff       	call   801bb3 <uremgap>
  8020c8:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8020cb:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8020d2:	74 5b                	je     80212f <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8020d4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020d7:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020de:	c1 e8 0c             	shr    $0xc,%eax
  8020e1:	89 c2                	mov    %eax,%edx
  8020e3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020e6:	01 d0                	add    %edx,%eax
  8020e8:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8020eb:	75 42                	jne    80212f <free+0x197>
			usz[prv] += usz[cur];
  8020ed:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020f0:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8020f7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020fa:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802101:	01 c2                	add    %eax,%edx
  802103:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802106:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  80210d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802110:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802117:	00 00 00 00 
			uremgap(cur);
  80211b:	83 ec 0c             	sub    $0xc,%esp
  80211e:	ff 75 e0             	pushl  -0x20(%ebp)
  802121:	e8 8d fa ff ff       	call   801bb3 <uremgap>
  802126:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802129:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80212c:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80212f:	83 ec 08             	sub    $0x8,%esp
  802132:	ff 75 e4             	pushl  -0x1c(%ebp)
  802135:	ff 75 ec             	pushl  -0x14(%ebp)
  802138:	e8 1c 07 00 00       	call   802859 <sys_free_user_mem>
  80213d:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802140:	eb 5c                	jmp    80219e <free+0x206>
		uint32 tmp = ULastGap;
  802142:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802147:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80214a:	83 ec 0c             	sub    $0xc,%esp
  80214d:	ff 75 d4             	pushl  -0x2c(%ebp)
  802150:	e8 4e fa ff ff       	call   801ba3 <ugetaddr>
  802155:	83 c4 10             	add    $0x10,%esp
  802158:	89 c2                	mov    %eax,%edx
  80215a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80215d:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802164:	01 c2                	add    %eax,%edx
  802166:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  80216b:	39 c2                	cmp    %eax,%edx
  80216d:	75 40                	jne    8021af <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  80216f:	83 ec 0c             	sub    $0xc,%esp
  802172:	ff 75 d4             	pushl  -0x2c(%ebp)
  802175:	e8 29 fa ff ff       	call   801ba3 <ugetaddr>
  80217a:	83 c4 10             	add    $0x10,%esp
  80217d:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  802182:	83 ec 0c             	sub    $0xc,%esp
  802185:	ff 75 d4             	pushl  -0x2c(%ebp)
  802188:	e8 26 fa ff ff       	call   801bb3 <uremgap>
  80218d:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802190:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802193:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  80219a:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  80219e:	a1 0c 40 80 00       	mov    0x80400c,%eax
  8021a3:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8021a8:	75 98                	jne    802142 <free+0x1aa>
  8021aa:	eb 04                	jmp    8021b0 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8021ac:	90                   	nop
  8021ad:	eb 01                	jmp    8021b0 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8021af:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8021b0:	c9                   	leave  
  8021b1:	c3                   	ret    

008021b2 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8021b2:	55                   	push   %ebp
  8021b3:	89 e5                	mov    %esp,%ebp
  8021b5:	83 ec 38             	sub    $0x38,%esp
  8021b8:	8b 45 10             	mov    0x10(%ebp),%eax
  8021bb:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8021be:	e8 82 f9 ff ff       	call   801b45 <uheap_init>
	if (size == 0) return NULL ;
  8021c3:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8021c7:	75 0a                	jne    8021d3 <smalloc+0x21>
  8021c9:	b8 00 00 00 00       	mov    $0x0,%eax
  8021ce:	e9 87 00 00 00       	jmp    80225a <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8021d3:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8021da:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021dd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021e0:	01 d0                	add    %edx,%eax
  8021e2:	48                   	dec    %eax
  8021e3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8021e6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021e9:	ba 00 00 00 00       	mov    $0x0,%edx
  8021ee:	f7 75 f4             	divl   -0xc(%ebp)
  8021f1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021f4:	29 d0                	sub    %edx,%eax
  8021f6:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  8021f9:	83 ec 0c             	sub    $0xc,%esp
  8021fc:	ff 75 ec             	pushl  -0x14(%ebp)
  8021ff:	e8 4e fb ff ff       	call   801d52 <malloc>
  802204:	83 c4 10             	add    $0x10,%esp
  802207:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80220a:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80220e:	75 07                	jne    802217 <smalloc+0x65>
  802210:	b8 00 00 00 00       	mov    $0x0,%eax
  802215:	eb 43                	jmp    80225a <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802217:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80221b:	ff 75 e8             	pushl  -0x18(%ebp)
  80221e:	50                   	push   %eax
  80221f:	ff 75 0c             	pushl  0xc(%ebp)
  802222:	ff 75 08             	pushl  0x8(%ebp)
  802225:	e8 eb 02 00 00       	call   802515 <sys_create_shared_object>
  80222a:	83 c4 10             	add    $0x10,%esp
  80222d:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  802230:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  802234:	74 0c                	je     802242 <smalloc+0x90>
  802236:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  80223a:	74 06                	je     802242 <smalloc+0x90>
  80223c:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  802240:	75 15                	jne    802257 <smalloc+0xa5>
		free(va);
  802242:	83 ec 0c             	sub    $0xc,%esp
  802245:	ff 75 e8             	pushl  -0x18(%ebp)
  802248:	e8 4b fd ff ff       	call   801f98 <free>
  80224d:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802250:	b8 00 00 00 00       	mov    $0x0,%eax
  802255:	eb 03                	jmp    80225a <smalloc+0xa8>
	}
	return va;
  802257:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80225a:	c9                   	leave  
  80225b:	c3                   	ret    

0080225c <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  80225c:	55                   	push   %ebp
  80225d:	89 e5                	mov    %esp,%ebp
  80225f:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802262:	e8 de f8 ff ff       	call   801b45 <uheap_init>
	//==============================================================
	int size = 0;
  802267:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  80226e:	8b 45 08             	mov    0x8(%ebp),%eax
  802271:	83 ec 04             	sub    $0x4,%esp
  802274:	8d 55 e0             	lea    -0x20(%ebp),%edx
  802277:	52                   	push   %edx
  802278:	ff 75 0c             	pushl  0xc(%ebp)
  80227b:	50                   	push   %eax
  80227c:	e8 be 02 00 00       	call   80253f <sys_get_share_info>
  802281:	83 c4 10             	add    $0x10,%esp
  802284:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  802287:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  80228b:	75 07                	jne    802294 <sget+0x38>
  80228d:	b8 00 00 00 00       	mov    $0x0,%eax
  802292:	eb 6b                	jmp    8022ff <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  802294:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  80229b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80229e:	89 c2                	mov    %eax,%edx
  8022a0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022a3:	01 d0                	add    %edx,%eax
  8022a5:	48                   	dec    %eax
  8022a6:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8022a9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022ac:	ba 00 00 00 00       	mov    $0x0,%edx
  8022b1:	f7 75 f0             	divl   -0x10(%ebp)
  8022b4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022b7:	29 d0                	sub    %edx,%eax
  8022b9:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8022bc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022bf:	83 ec 0c             	sub    $0xc,%esp
  8022c2:	50                   	push   %eax
  8022c3:	e8 8a fa ff ff       	call   801d52 <malloc>
  8022c8:	83 c4 10             	add    $0x10,%esp
  8022cb:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8022ce:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8022d2:	75 07                	jne    8022db <sget+0x7f>
  8022d4:	b8 00 00 00 00       	mov    $0x0,%eax
  8022d9:	eb 24                	jmp    8022ff <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8022db:	83 ec 08             	sub    $0x8,%esp
  8022de:	ff 75 e8             	pushl  -0x18(%ebp)
  8022e1:	ff 75 f4             	pushl  -0xc(%ebp)
  8022e4:	e8 74 02 00 00       	call   80255d <sys_get_shared_object>
  8022e9:	83 c4 10             	add    $0x10,%esp
  8022ec:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8022ef:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8022f3:	75 05                	jne    8022fa <sget+0x9e>
  8022f5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8022f8:	eb 05                	jmp    8022ff <sget+0xa3>
	else return NULL;
  8022fa:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8022ff:	c9                   	leave  
  802300:	c3                   	ret    

00802301 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802301:	55                   	push   %ebp
  802302:	89 e5                	mov    %esp,%ebp
  802304:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802307:	83 ec 04             	sub    $0x4,%esp
  80230a:	68 48 3b 80 00       	push   $0x803b48
  80230f:	68 0b 01 00 00       	push   $0x10b
  802314:	68 6c 3b 80 00       	push   $0x803b6c
  802319:	e8 74 e6 ff ff       	call   800992 <_panic>

0080231e <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  80231e:	55                   	push   %ebp
  80231f:	89 e5                	mov    %esp,%ebp
  802321:	57                   	push   %edi
  802322:	56                   	push   %esi
  802323:	53                   	push   %ebx
  802324:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802327:	8b 45 08             	mov    0x8(%ebp),%eax
  80232a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80232d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802330:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802333:	8b 7d 18             	mov    0x18(%ebp),%edi
  802336:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802339:	cd 30                	int    $0x30
  80233b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80233e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802341:	83 c4 10             	add    $0x10,%esp
  802344:	5b                   	pop    %ebx
  802345:	5e                   	pop    %esi
  802346:	5f                   	pop    %edi
  802347:	5d                   	pop    %ebp
  802348:	c3                   	ret    

00802349 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802349:	55                   	push   %ebp
  80234a:	89 e5                	mov    %esp,%ebp
  80234c:	83 ec 04             	sub    $0x4,%esp
  80234f:	8b 45 10             	mov    0x10(%ebp),%eax
  802352:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802355:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802358:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80235c:	8b 45 08             	mov    0x8(%ebp),%eax
  80235f:	6a 00                	push   $0x0
  802361:	51                   	push   %ecx
  802362:	52                   	push   %edx
  802363:	ff 75 0c             	pushl  0xc(%ebp)
  802366:	50                   	push   %eax
  802367:	6a 00                	push   $0x0
  802369:	e8 b0 ff ff ff       	call   80231e <syscall>
  80236e:	83 c4 18             	add    $0x18,%esp
}
  802371:	90                   	nop
  802372:	c9                   	leave  
  802373:	c3                   	ret    

00802374 <sys_cgetc>:

int
sys_cgetc(void)
{
  802374:	55                   	push   %ebp
  802375:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802377:	6a 00                	push   $0x0
  802379:	6a 00                	push   $0x0
  80237b:	6a 00                	push   $0x0
  80237d:	6a 00                	push   $0x0
  80237f:	6a 00                	push   $0x0
  802381:	6a 02                	push   $0x2
  802383:	e8 96 ff ff ff       	call   80231e <syscall>
  802388:	83 c4 18             	add    $0x18,%esp
}
  80238b:	c9                   	leave  
  80238c:	c3                   	ret    

0080238d <sys_lock_cons>:

void sys_lock_cons(void)
{
  80238d:	55                   	push   %ebp
  80238e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802390:	6a 00                	push   $0x0
  802392:	6a 00                	push   $0x0
  802394:	6a 00                	push   $0x0
  802396:	6a 00                	push   $0x0
  802398:	6a 00                	push   $0x0
  80239a:	6a 03                	push   $0x3
  80239c:	e8 7d ff ff ff       	call   80231e <syscall>
  8023a1:	83 c4 18             	add    $0x18,%esp
}
  8023a4:	90                   	nop
  8023a5:	c9                   	leave  
  8023a6:	c3                   	ret    

008023a7 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8023a7:	55                   	push   %ebp
  8023a8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8023aa:	6a 00                	push   $0x0
  8023ac:	6a 00                	push   $0x0
  8023ae:	6a 00                	push   $0x0
  8023b0:	6a 00                	push   $0x0
  8023b2:	6a 00                	push   $0x0
  8023b4:	6a 04                	push   $0x4
  8023b6:	e8 63 ff ff ff       	call   80231e <syscall>
  8023bb:	83 c4 18             	add    $0x18,%esp
}
  8023be:	90                   	nop
  8023bf:	c9                   	leave  
  8023c0:	c3                   	ret    

008023c1 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8023c1:	55                   	push   %ebp
  8023c2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8023c4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8023ca:	6a 00                	push   $0x0
  8023cc:	6a 00                	push   $0x0
  8023ce:	6a 00                	push   $0x0
  8023d0:	52                   	push   %edx
  8023d1:	50                   	push   %eax
  8023d2:	6a 08                	push   $0x8
  8023d4:	e8 45 ff ff ff       	call   80231e <syscall>
  8023d9:	83 c4 18             	add    $0x18,%esp
}
  8023dc:	c9                   	leave  
  8023dd:	c3                   	ret    

008023de <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8023de:	55                   	push   %ebp
  8023df:	89 e5                	mov    %esp,%ebp
  8023e1:	56                   	push   %esi
  8023e2:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8023e3:	8b 75 18             	mov    0x18(%ebp),%esi
  8023e6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8023e9:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8023ec:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f2:	56                   	push   %esi
  8023f3:	53                   	push   %ebx
  8023f4:	51                   	push   %ecx
  8023f5:	52                   	push   %edx
  8023f6:	50                   	push   %eax
  8023f7:	6a 09                	push   $0x9
  8023f9:	e8 20 ff ff ff       	call   80231e <syscall>
  8023fe:	83 c4 18             	add    $0x18,%esp
}
  802401:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802404:	5b                   	pop    %ebx
  802405:	5e                   	pop    %esi
  802406:	5d                   	pop    %ebp
  802407:	c3                   	ret    

00802408 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802408:	55                   	push   %ebp
  802409:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80240b:	6a 00                	push   $0x0
  80240d:	6a 00                	push   $0x0
  80240f:	6a 00                	push   $0x0
  802411:	6a 00                	push   $0x0
  802413:	ff 75 08             	pushl  0x8(%ebp)
  802416:	6a 0a                	push   $0xa
  802418:	e8 01 ff ff ff       	call   80231e <syscall>
  80241d:	83 c4 18             	add    $0x18,%esp
}
  802420:	c9                   	leave  
  802421:	c3                   	ret    

00802422 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802422:	55                   	push   %ebp
  802423:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802425:	6a 00                	push   $0x0
  802427:	6a 00                	push   $0x0
  802429:	6a 00                	push   $0x0
  80242b:	ff 75 0c             	pushl  0xc(%ebp)
  80242e:	ff 75 08             	pushl  0x8(%ebp)
  802431:	6a 0b                	push   $0xb
  802433:	e8 e6 fe ff ff       	call   80231e <syscall>
  802438:	83 c4 18             	add    $0x18,%esp
}
  80243b:	c9                   	leave  
  80243c:	c3                   	ret    

0080243d <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80243d:	55                   	push   %ebp
  80243e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802440:	6a 00                	push   $0x0
  802442:	6a 00                	push   $0x0
  802444:	6a 00                	push   $0x0
  802446:	6a 00                	push   $0x0
  802448:	6a 00                	push   $0x0
  80244a:	6a 0c                	push   $0xc
  80244c:	e8 cd fe ff ff       	call   80231e <syscall>
  802451:	83 c4 18             	add    $0x18,%esp
}
  802454:	c9                   	leave  
  802455:	c3                   	ret    

00802456 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802456:	55                   	push   %ebp
  802457:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802459:	6a 00                	push   $0x0
  80245b:	6a 00                	push   $0x0
  80245d:	6a 00                	push   $0x0
  80245f:	6a 00                	push   $0x0
  802461:	6a 00                	push   $0x0
  802463:	6a 0d                	push   $0xd
  802465:	e8 b4 fe ff ff       	call   80231e <syscall>
  80246a:	83 c4 18             	add    $0x18,%esp
}
  80246d:	c9                   	leave  
  80246e:	c3                   	ret    

0080246f <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80246f:	55                   	push   %ebp
  802470:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802472:	6a 00                	push   $0x0
  802474:	6a 00                	push   $0x0
  802476:	6a 00                	push   $0x0
  802478:	6a 00                	push   $0x0
  80247a:	6a 00                	push   $0x0
  80247c:	6a 0e                	push   $0xe
  80247e:	e8 9b fe ff ff       	call   80231e <syscall>
  802483:	83 c4 18             	add    $0x18,%esp
}
  802486:	c9                   	leave  
  802487:	c3                   	ret    

00802488 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802488:	55                   	push   %ebp
  802489:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80248b:	6a 00                	push   $0x0
  80248d:	6a 00                	push   $0x0
  80248f:	6a 00                	push   $0x0
  802491:	6a 00                	push   $0x0
  802493:	6a 00                	push   $0x0
  802495:	6a 0f                	push   $0xf
  802497:	e8 82 fe ff ff       	call   80231e <syscall>
  80249c:	83 c4 18             	add    $0x18,%esp
}
  80249f:	c9                   	leave  
  8024a0:	c3                   	ret    

008024a1 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8024a1:	55                   	push   %ebp
  8024a2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8024a4:	6a 00                	push   $0x0
  8024a6:	6a 00                	push   $0x0
  8024a8:	6a 00                	push   $0x0
  8024aa:	6a 00                	push   $0x0
  8024ac:	ff 75 08             	pushl  0x8(%ebp)
  8024af:	6a 10                	push   $0x10
  8024b1:	e8 68 fe ff ff       	call   80231e <syscall>
  8024b6:	83 c4 18             	add    $0x18,%esp
}
  8024b9:	c9                   	leave  
  8024ba:	c3                   	ret    

008024bb <sys_scarce_memory>:

void sys_scarce_memory()
{
  8024bb:	55                   	push   %ebp
  8024bc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8024be:	6a 00                	push   $0x0
  8024c0:	6a 00                	push   $0x0
  8024c2:	6a 00                	push   $0x0
  8024c4:	6a 00                	push   $0x0
  8024c6:	6a 00                	push   $0x0
  8024c8:	6a 11                	push   $0x11
  8024ca:	e8 4f fe ff ff       	call   80231e <syscall>
  8024cf:	83 c4 18             	add    $0x18,%esp
}
  8024d2:	90                   	nop
  8024d3:	c9                   	leave  
  8024d4:	c3                   	ret    

008024d5 <sys_cputc>:

void
sys_cputc(const char c)
{
  8024d5:	55                   	push   %ebp
  8024d6:	89 e5                	mov    %esp,%ebp
  8024d8:	83 ec 04             	sub    $0x4,%esp
  8024db:	8b 45 08             	mov    0x8(%ebp),%eax
  8024de:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8024e1:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8024e5:	6a 00                	push   $0x0
  8024e7:	6a 00                	push   $0x0
  8024e9:	6a 00                	push   $0x0
  8024eb:	6a 00                	push   $0x0
  8024ed:	50                   	push   %eax
  8024ee:	6a 01                	push   $0x1
  8024f0:	e8 29 fe ff ff       	call   80231e <syscall>
  8024f5:	83 c4 18             	add    $0x18,%esp
}
  8024f8:	90                   	nop
  8024f9:	c9                   	leave  
  8024fa:	c3                   	ret    

008024fb <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8024fb:	55                   	push   %ebp
  8024fc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8024fe:	6a 00                	push   $0x0
  802500:	6a 00                	push   $0x0
  802502:	6a 00                	push   $0x0
  802504:	6a 00                	push   $0x0
  802506:	6a 00                	push   $0x0
  802508:	6a 14                	push   $0x14
  80250a:	e8 0f fe ff ff       	call   80231e <syscall>
  80250f:	83 c4 18             	add    $0x18,%esp
}
  802512:	90                   	nop
  802513:	c9                   	leave  
  802514:	c3                   	ret    

00802515 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802515:	55                   	push   %ebp
  802516:	89 e5                	mov    %esp,%ebp
  802518:	83 ec 04             	sub    $0x4,%esp
  80251b:	8b 45 10             	mov    0x10(%ebp),%eax
  80251e:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802521:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802524:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802528:	8b 45 08             	mov    0x8(%ebp),%eax
  80252b:	6a 00                	push   $0x0
  80252d:	51                   	push   %ecx
  80252e:	52                   	push   %edx
  80252f:	ff 75 0c             	pushl  0xc(%ebp)
  802532:	50                   	push   %eax
  802533:	6a 15                	push   $0x15
  802535:	e8 e4 fd ff ff       	call   80231e <syscall>
  80253a:	83 c4 18             	add    $0x18,%esp
}
  80253d:	c9                   	leave  
  80253e:	c3                   	ret    

0080253f <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80253f:	55                   	push   %ebp
  802540:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802542:	8b 55 10             	mov    0x10(%ebp),%edx
  802545:	8b 45 0c             	mov    0xc(%ebp),%eax
  802548:	6a 00                	push   $0x0
  80254a:	6a 00                	push   $0x0
  80254c:	52                   	push   %edx
  80254d:	50                   	push   %eax
  80254e:	ff 75 08             	pushl  0x8(%ebp)
  802551:	6a 16                	push   $0x16
  802553:	e8 c6 fd ff ff       	call   80231e <syscall>
  802558:	83 c4 18             	add    $0x18,%esp
}
  80255b:	c9                   	leave  
  80255c:	c3                   	ret    

0080255d <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80255d:	55                   	push   %ebp
  80255e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802560:	8b 55 0c             	mov    0xc(%ebp),%edx
  802563:	8b 45 08             	mov    0x8(%ebp),%eax
  802566:	6a 00                	push   $0x0
  802568:	6a 00                	push   $0x0
  80256a:	6a 00                	push   $0x0
  80256c:	52                   	push   %edx
  80256d:	50                   	push   %eax
  80256e:	6a 17                	push   $0x17
  802570:	e8 a9 fd ff ff       	call   80231e <syscall>
  802575:	83 c4 18             	add    $0x18,%esp
}
  802578:	c9                   	leave  
  802579:	c3                   	ret    

0080257a <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80257a:	55                   	push   %ebp
  80257b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80257d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802580:	8b 45 08             	mov    0x8(%ebp),%eax
  802583:	6a 00                	push   $0x0
  802585:	6a 00                	push   $0x0
  802587:	6a 00                	push   $0x0
  802589:	52                   	push   %edx
  80258a:	50                   	push   %eax
  80258b:	6a 18                	push   $0x18
  80258d:	e8 8c fd ff ff       	call   80231e <syscall>
  802592:	83 c4 18             	add    $0x18,%esp
}
  802595:	c9                   	leave  
  802596:	c3                   	ret    

00802597 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802597:	55                   	push   %ebp
  802598:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  80259a:	8b 45 08             	mov    0x8(%ebp),%eax
  80259d:	6a 00                	push   $0x0
  80259f:	ff 75 14             	pushl  0x14(%ebp)
  8025a2:	ff 75 10             	pushl  0x10(%ebp)
  8025a5:	ff 75 0c             	pushl  0xc(%ebp)
  8025a8:	50                   	push   %eax
  8025a9:	6a 19                	push   $0x19
  8025ab:	e8 6e fd ff ff       	call   80231e <syscall>
  8025b0:	83 c4 18             	add    $0x18,%esp
}
  8025b3:	c9                   	leave  
  8025b4:	c3                   	ret    

008025b5 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8025b5:	55                   	push   %ebp
  8025b6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8025b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8025bb:	6a 00                	push   $0x0
  8025bd:	6a 00                	push   $0x0
  8025bf:	6a 00                	push   $0x0
  8025c1:	6a 00                	push   $0x0
  8025c3:	50                   	push   %eax
  8025c4:	6a 1a                	push   $0x1a
  8025c6:	e8 53 fd ff ff       	call   80231e <syscall>
  8025cb:	83 c4 18             	add    $0x18,%esp
}
  8025ce:	90                   	nop
  8025cf:	c9                   	leave  
  8025d0:	c3                   	ret    

008025d1 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8025d1:	55                   	push   %ebp
  8025d2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8025d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8025d7:	6a 00                	push   $0x0
  8025d9:	6a 00                	push   $0x0
  8025db:	6a 00                	push   $0x0
  8025dd:	6a 00                	push   $0x0
  8025df:	50                   	push   %eax
  8025e0:	6a 1b                	push   $0x1b
  8025e2:	e8 37 fd ff ff       	call   80231e <syscall>
  8025e7:	83 c4 18             	add    $0x18,%esp
}
  8025ea:	c9                   	leave  
  8025eb:	c3                   	ret    

008025ec <sys_getenvid>:

int32 sys_getenvid(void)
{
  8025ec:	55                   	push   %ebp
  8025ed:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8025ef:	6a 00                	push   $0x0
  8025f1:	6a 00                	push   $0x0
  8025f3:	6a 00                	push   $0x0
  8025f5:	6a 00                	push   $0x0
  8025f7:	6a 00                	push   $0x0
  8025f9:	6a 05                	push   $0x5
  8025fb:	e8 1e fd ff ff       	call   80231e <syscall>
  802600:	83 c4 18             	add    $0x18,%esp
}
  802603:	c9                   	leave  
  802604:	c3                   	ret    

00802605 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802605:	55                   	push   %ebp
  802606:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802608:	6a 00                	push   $0x0
  80260a:	6a 00                	push   $0x0
  80260c:	6a 00                	push   $0x0
  80260e:	6a 00                	push   $0x0
  802610:	6a 00                	push   $0x0
  802612:	6a 06                	push   $0x6
  802614:	e8 05 fd ff ff       	call   80231e <syscall>
  802619:	83 c4 18             	add    $0x18,%esp
}
  80261c:	c9                   	leave  
  80261d:	c3                   	ret    

0080261e <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  80261e:	55                   	push   %ebp
  80261f:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802621:	6a 00                	push   $0x0
  802623:	6a 00                	push   $0x0
  802625:	6a 00                	push   $0x0
  802627:	6a 00                	push   $0x0
  802629:	6a 00                	push   $0x0
  80262b:	6a 07                	push   $0x7
  80262d:	e8 ec fc ff ff       	call   80231e <syscall>
  802632:	83 c4 18             	add    $0x18,%esp
}
  802635:	c9                   	leave  
  802636:	c3                   	ret    

00802637 <sys_exit_env>:


void sys_exit_env(void)
{
  802637:	55                   	push   %ebp
  802638:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80263a:	6a 00                	push   $0x0
  80263c:	6a 00                	push   $0x0
  80263e:	6a 00                	push   $0x0
  802640:	6a 00                	push   $0x0
  802642:	6a 00                	push   $0x0
  802644:	6a 1c                	push   $0x1c
  802646:	e8 d3 fc ff ff       	call   80231e <syscall>
  80264b:	83 c4 18             	add    $0x18,%esp
}
  80264e:	90                   	nop
  80264f:	c9                   	leave  
  802650:	c3                   	ret    

00802651 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802651:	55                   	push   %ebp
  802652:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802654:	6a 00                	push   $0x0
  802656:	6a 00                	push   $0x0
  802658:	ff 75 10             	pushl  0x10(%ebp)
  80265b:	ff 75 0c             	pushl  0xc(%ebp)
  80265e:	ff 75 08             	pushl  0x8(%ebp)
  802661:	6a 13                	push   $0x13
  802663:	e8 b6 fc ff ff       	call   80231e <syscall>
  802668:	83 c4 18             	add    $0x18,%esp
	return ;
  80266b:	90                   	nop
}
  80266c:	c9                   	leave  
  80266d:	c3                   	ret    

0080266e <sys_rcr2>:
uint32 sys_rcr2()
{
  80266e:	55                   	push   %ebp
  80266f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802671:	6a 00                	push   $0x0
  802673:	6a 00                	push   $0x0
  802675:	6a 00                	push   $0x0
  802677:	6a 00                	push   $0x0
  802679:	6a 00                	push   $0x0
  80267b:	6a 1e                	push   $0x1e
  80267d:	e8 9c fc ff ff       	call   80231e <syscall>
  802682:	83 c4 18             	add    $0x18,%esp
}
  802685:	c9                   	leave  
  802686:	c3                   	ret    

00802687 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802687:	55                   	push   %ebp
  802688:	89 e5                	mov    %esp,%ebp
  80268a:	83 ec 04             	sub    $0x4,%esp
  80268d:	8b 45 08             	mov    0x8(%ebp),%eax
  802690:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802693:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802697:	6a 00                	push   $0x0
  802699:	6a 00                	push   $0x0
  80269b:	6a 00                	push   $0x0
  80269d:	6a 00                	push   $0x0
  80269f:	50                   	push   %eax
  8026a0:	6a 1f                	push   $0x1f
  8026a2:	e8 77 fc ff ff       	call   80231e <syscall>
  8026a7:	83 c4 18             	add    $0x18,%esp
	return ;
  8026aa:	90                   	nop
}
  8026ab:	c9                   	leave  
  8026ac:	c3                   	ret    

008026ad <rsttst>:
void rsttst()
{
  8026ad:	55                   	push   %ebp
  8026ae:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8026b0:	6a 00                	push   $0x0
  8026b2:	6a 00                	push   $0x0
  8026b4:	6a 00                	push   $0x0
  8026b6:	6a 00                	push   $0x0
  8026b8:	6a 00                	push   $0x0
  8026ba:	6a 21                	push   $0x21
  8026bc:	e8 5d fc ff ff       	call   80231e <syscall>
  8026c1:	83 c4 18             	add    $0x18,%esp
	return ;
  8026c4:	90                   	nop
}
  8026c5:	c9                   	leave  
  8026c6:	c3                   	ret    

008026c7 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8026c7:	55                   	push   %ebp
  8026c8:	89 e5                	mov    %esp,%ebp
  8026ca:	83 ec 04             	sub    $0x4,%esp
  8026cd:	8b 45 14             	mov    0x14(%ebp),%eax
  8026d0:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8026d3:	8b 55 18             	mov    0x18(%ebp),%edx
  8026d6:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8026da:	52                   	push   %edx
  8026db:	50                   	push   %eax
  8026dc:	ff 75 10             	pushl  0x10(%ebp)
  8026df:	ff 75 0c             	pushl  0xc(%ebp)
  8026e2:	ff 75 08             	pushl  0x8(%ebp)
  8026e5:	6a 20                	push   $0x20
  8026e7:	e8 32 fc ff ff       	call   80231e <syscall>
  8026ec:	83 c4 18             	add    $0x18,%esp
	return ;
  8026ef:	90                   	nop
}
  8026f0:	c9                   	leave  
  8026f1:	c3                   	ret    

008026f2 <chktst>:
void chktst(uint32 n)
{
  8026f2:	55                   	push   %ebp
  8026f3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8026f5:	6a 00                	push   $0x0
  8026f7:	6a 00                	push   $0x0
  8026f9:	6a 00                	push   $0x0
  8026fb:	6a 00                	push   $0x0
  8026fd:	ff 75 08             	pushl  0x8(%ebp)
  802700:	6a 22                	push   $0x22
  802702:	e8 17 fc ff ff       	call   80231e <syscall>
  802707:	83 c4 18             	add    $0x18,%esp
	return ;
  80270a:	90                   	nop
}
  80270b:	c9                   	leave  
  80270c:	c3                   	ret    

0080270d <inctst>:

void inctst()
{
  80270d:	55                   	push   %ebp
  80270e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802710:	6a 00                	push   $0x0
  802712:	6a 00                	push   $0x0
  802714:	6a 00                	push   $0x0
  802716:	6a 00                	push   $0x0
  802718:	6a 00                	push   $0x0
  80271a:	6a 23                	push   $0x23
  80271c:	e8 fd fb ff ff       	call   80231e <syscall>
  802721:	83 c4 18             	add    $0x18,%esp
	return ;
  802724:	90                   	nop
}
  802725:	c9                   	leave  
  802726:	c3                   	ret    

00802727 <gettst>:
uint32 gettst()
{
  802727:	55                   	push   %ebp
  802728:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80272a:	6a 00                	push   $0x0
  80272c:	6a 00                	push   $0x0
  80272e:	6a 00                	push   $0x0
  802730:	6a 00                	push   $0x0
  802732:	6a 00                	push   $0x0
  802734:	6a 24                	push   $0x24
  802736:	e8 e3 fb ff ff       	call   80231e <syscall>
  80273b:	83 c4 18             	add    $0x18,%esp
}
  80273e:	c9                   	leave  
  80273f:	c3                   	ret    

00802740 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802740:	55                   	push   %ebp
  802741:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802743:	6a 00                	push   $0x0
  802745:	6a 00                	push   $0x0
  802747:	6a 00                	push   $0x0
  802749:	6a 00                	push   $0x0
  80274b:	6a 00                	push   $0x0
  80274d:	6a 25                	push   $0x25
  80274f:	e8 ca fb ff ff       	call   80231e <syscall>
  802754:	83 c4 18             	add    $0x18,%esp
  802757:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  80275c:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  802761:	c9                   	leave  
  802762:	c3                   	ret    

00802763 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802763:	55                   	push   %ebp
  802764:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802766:	8b 45 08             	mov    0x8(%ebp),%eax
  802769:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80276e:	6a 00                	push   $0x0
  802770:	6a 00                	push   $0x0
  802772:	6a 00                	push   $0x0
  802774:	6a 00                	push   $0x0
  802776:	ff 75 08             	pushl  0x8(%ebp)
  802779:	6a 26                	push   $0x26
  80277b:	e8 9e fb ff ff       	call   80231e <syscall>
  802780:	83 c4 18             	add    $0x18,%esp
	return ;
  802783:	90                   	nop
}
  802784:	c9                   	leave  
  802785:	c3                   	ret    

00802786 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802786:	55                   	push   %ebp
  802787:	89 e5                	mov    %esp,%ebp
  802789:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80278a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80278d:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802790:	8b 55 0c             	mov    0xc(%ebp),%edx
  802793:	8b 45 08             	mov    0x8(%ebp),%eax
  802796:	6a 00                	push   $0x0
  802798:	53                   	push   %ebx
  802799:	51                   	push   %ecx
  80279a:	52                   	push   %edx
  80279b:	50                   	push   %eax
  80279c:	6a 27                	push   $0x27
  80279e:	e8 7b fb ff ff       	call   80231e <syscall>
  8027a3:	83 c4 18             	add    $0x18,%esp
}
  8027a6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8027a9:	c9                   	leave  
  8027aa:	c3                   	ret    

008027ab <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8027ab:	55                   	push   %ebp
  8027ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8027ae:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8027b4:	6a 00                	push   $0x0
  8027b6:	6a 00                	push   $0x0
  8027b8:	6a 00                	push   $0x0
  8027ba:	52                   	push   %edx
  8027bb:	50                   	push   %eax
  8027bc:	6a 28                	push   $0x28
  8027be:	e8 5b fb ff ff       	call   80231e <syscall>
  8027c3:	83 c4 18             	add    $0x18,%esp
}
  8027c6:	c9                   	leave  
  8027c7:	c3                   	ret    

008027c8 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8027c8:	55                   	push   %ebp
  8027c9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8027cb:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8027ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8027d4:	6a 00                	push   $0x0
  8027d6:	51                   	push   %ecx
  8027d7:	ff 75 10             	pushl  0x10(%ebp)
  8027da:	52                   	push   %edx
  8027db:	50                   	push   %eax
  8027dc:	6a 29                	push   $0x29
  8027de:	e8 3b fb ff ff       	call   80231e <syscall>
  8027e3:	83 c4 18             	add    $0x18,%esp
}
  8027e6:	c9                   	leave  
  8027e7:	c3                   	ret    

008027e8 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8027e8:	55                   	push   %ebp
  8027e9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8027eb:	6a 00                	push   $0x0
  8027ed:	6a 00                	push   $0x0
  8027ef:	ff 75 10             	pushl  0x10(%ebp)
  8027f2:	ff 75 0c             	pushl  0xc(%ebp)
  8027f5:	ff 75 08             	pushl  0x8(%ebp)
  8027f8:	6a 12                	push   $0x12
  8027fa:	e8 1f fb ff ff       	call   80231e <syscall>
  8027ff:	83 c4 18             	add    $0x18,%esp
	return ;
  802802:	90                   	nop
}
  802803:	c9                   	leave  
  802804:	c3                   	ret    

00802805 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802805:	55                   	push   %ebp
  802806:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802808:	8b 55 0c             	mov    0xc(%ebp),%edx
  80280b:	8b 45 08             	mov    0x8(%ebp),%eax
  80280e:	6a 00                	push   $0x0
  802810:	6a 00                	push   $0x0
  802812:	6a 00                	push   $0x0
  802814:	52                   	push   %edx
  802815:	50                   	push   %eax
  802816:	6a 2a                	push   $0x2a
  802818:	e8 01 fb ff ff       	call   80231e <syscall>
  80281d:	83 c4 18             	add    $0x18,%esp
	return;
  802820:	90                   	nop
}
  802821:	c9                   	leave  
  802822:	c3                   	ret    

00802823 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802823:	55                   	push   %ebp
  802824:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802826:	6a 00                	push   $0x0
  802828:	6a 00                	push   $0x0
  80282a:	6a 00                	push   $0x0
  80282c:	6a 00                	push   $0x0
  80282e:	6a 00                	push   $0x0
  802830:	6a 2b                	push   $0x2b
  802832:	e8 e7 fa ff ff       	call   80231e <syscall>
  802837:	83 c4 18             	add    $0x18,%esp
}
  80283a:	c9                   	leave  
  80283b:	c3                   	ret    

0080283c <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80283c:	55                   	push   %ebp
  80283d:	89 e5                	mov    %esp,%ebp
  80283f:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802842:	83 ec 04             	sub    $0x4,%esp
  802845:	68 78 3b 80 00       	push   $0x803b78
  80284a:	68 0a 01 00 00       	push   $0x10a
  80284f:	68 88 3b 80 00       	push   $0x803b88
  802854:	e8 39 e1 ff ff       	call   800992 <_panic>

00802859 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802859:	55                   	push   %ebp
  80285a:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80285c:	6a 00                	push   $0x0
  80285e:	6a 00                	push   $0x0
  802860:	6a 00                	push   $0x0
  802862:	ff 75 0c             	pushl  0xc(%ebp)
  802865:	ff 75 08             	pushl  0x8(%ebp)
  802868:	6a 33                	push   $0x33
  80286a:	e8 af fa ff ff       	call   80231e <syscall>
  80286f:	83 c4 18             	add    $0x18,%esp
	return;
  802872:	90                   	nop
}
  802873:	c9                   	leave  
  802874:	c3                   	ret    

00802875 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802875:	55                   	push   %ebp
  802876:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802878:	6a 00                	push   $0x0
  80287a:	6a 00                	push   $0x0
  80287c:	6a 00                	push   $0x0
  80287e:	ff 75 0c             	pushl  0xc(%ebp)
  802881:	ff 75 08             	pushl  0x8(%ebp)
  802884:	6a 34                	push   $0x34
  802886:	e8 93 fa ff ff       	call   80231e <syscall>
  80288b:	83 c4 18             	add    $0x18,%esp
	return ;
  80288e:	90                   	nop
}
  80288f:	c9                   	leave  
  802890:	c3                   	ret    

00802891 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802891:	55                   	push   %ebp
  802892:	89 e5                	mov    %esp,%ebp
  802894:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802897:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80289e:	eb 36                	jmp    8028d6 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8028a0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028a3:	c1 e0 04             	shl    $0x4,%eax
  8028a6:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8028ab:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028b1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028b4:	c1 e0 04             	shl    $0x4,%eax
  8028b7:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  8028bc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028c2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028c5:	c1 e0 04             	shl    $0x4,%eax
  8028c8:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8028cd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028d3:	ff 45 fc             	incl   -0x4(%ebp)
  8028d6:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8028da:	7e c4                	jle    8028a0 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8028dc:	90                   	nop
  8028dd:	c9                   	leave  
  8028de:	c3                   	ret    

008028df <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8028df:	55                   	push   %ebp
  8028e0:	89 e5                	mov    %esp,%ebp
  8028e2:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8028e5:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8028ec:	eb 24                	jmp    802912 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8028ee:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028f1:	c1 e0 04             	shl    $0x4,%eax
  8028f4:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8028f9:	8b 00                	mov    (%eax),%eax
  8028fb:	83 ec 04             	sub    $0x4,%esp
  8028fe:	50                   	push   %eax
  8028ff:	ff 75 f4             	pushl  -0xc(%ebp)
  802902:	68 98 3b 80 00       	push   $0x803b98
  802907:	e8 54 e3 ff ff       	call   800c60 <cprintf>
  80290c:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80290f:	ff 45 f4             	incl   -0xc(%ebp)
  802912:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802916:	7e d6                	jle    8028ee <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802918:	90                   	nop
  802919:	c9                   	leave  
  80291a:	c3                   	ret    

0080291b <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80291b:	55                   	push   %ebp
  80291c:	89 e5                	mov    %esp,%ebp
  80291e:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802921:	8b 45 08             	mov    0x8(%ebp),%eax
  802924:	83 e8 0a             	sub    $0xa,%eax
  802927:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  80292a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80292d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802930:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802933:	8a 00                	mov    (%eax),%al
  802935:	0f b6 c0             	movzbl %al,%eax
  802938:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  80293b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80293e:	ba 01 00 00 00       	mov    $0x1,%edx
  802943:	88 c1                	mov    %al,%cl
  802945:	d3 e2                	shl    %cl,%edx
  802947:	89 d0                	mov    %edx,%eax

}
  802949:	c9                   	leave  
  80294a:	c3                   	ret    

0080294b <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  80294b:	55                   	push   %ebp
  80294c:	89 e5                	mov    %esp,%ebp
  80294e:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802951:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802955:	75 0a                	jne    802961 <alloc_block+0x16>
  802957:	b8 00 00 00 00       	mov    $0x0,%eax
  80295c:	e9 9e 04 00 00       	jmp    802dff <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802961:	8b 45 08             	mov    0x8(%ebp),%eax
  802964:	83 c0 0a             	add    $0xa,%eax
  802967:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80296a:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802971:	eb 1e                	jmp    802991 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802973:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802976:	ba 01 00 00 00       	mov    $0x1,%edx
  80297b:	88 c1                	mov    %al,%cl
  80297d:	d3 e2                	shl    %cl,%edx
  80297f:	89 d0                	mov    %edx,%eax
  802981:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802984:	72 08                	jb     80298e <alloc_block+0x43>
			level=i;
  802986:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802989:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80298c:	eb 09                	jmp    802997 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80298e:	ff 45 f0             	incl   -0x10(%ebp)
  802991:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802995:	7e dc                	jle    802973 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802997:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  80299e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029a1:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8029a4:	eb 23                	jmp    8029c9 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8029a6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029a9:	c1 e0 04             	shl    $0x4,%eax
  8029ac:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8029b1:	8b 00                	mov    (%eax),%eax
  8029b3:	85 c0                	test   %eax,%eax
  8029b5:	74 0f                	je     8029c6 <alloc_block+0x7b>
			found = 1;
  8029b7:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8029be:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029c1:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8029c4:	eb 09                	jmp    8029cf <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8029c6:	ff 45 e4             	incl   -0x1c(%ebp)
  8029c9:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8029cd:	7e d7                	jle    8029a6 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8029cf:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8029d3:	0f 85 4e 03 00 00    	jne    802d27 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8029d9:	e8 f7 f2 ff ff       	call   801cd5 <create_buddy_space>
  8029de:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8029e1:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8029e5:	75 0a                	jne    8029f1 <alloc_block+0xa6>
  8029e7:	b8 00 00 00 00       	mov    $0x0,%eax
  8029ec:	e9 0e 04 00 00       	jmp    802dff <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8029f1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8029f4:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  8029f7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8029fa:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  8029fd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a00:	05 00 08 00 00       	add    $0x800,%eax
  802a05:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802a08:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802a0b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802a0e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a11:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802a15:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a18:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802a1b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a1e:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802a22:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a25:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802a28:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802a2c:	75 14                	jne    802a42 <alloc_block+0xf7>
  802a2e:	83 ec 04             	sub    $0x4,%esp
  802a31:	68 a8 3b 80 00       	push   $0x803ba8
  802a36:	6a 5a                	push   $0x5a
  802a38:	68 cb 3b 80 00       	push   $0x803bcb
  802a3d:	e8 50 df ff ff       	call   800992 <_panic>
  802a42:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802a48:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a4b:	89 50 02             	mov    %edx,0x2(%eax)
  802a4e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a51:	8b 40 02             	mov    0x2(%eax),%eax
  802a54:	85 c0                	test   %eax,%eax
  802a56:	74 0d                	je     802a65 <alloc_block+0x11a>
  802a58:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802a5d:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802a60:	89 50 06             	mov    %edx,0x6(%eax)
  802a63:	eb 08                	jmp    802a6d <alloc_block+0x122>
  802a65:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a68:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802a6d:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a70:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802a75:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a78:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a7f:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802a84:	40                   	inc    %eax
  802a85:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802a8a:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802a8e:	75 14                	jne    802aa4 <alloc_block+0x159>
  802a90:	83 ec 04             	sub    $0x4,%esp
  802a93:	68 a8 3b 80 00       	push   $0x803ba8
  802a98:	6a 5b                	push   $0x5b
  802a9a:	68 cb 3b 80 00       	push   $0x803bcb
  802a9f:	e8 ee de ff ff       	call   800992 <_panic>
  802aa4:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802aaa:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802aad:	89 50 02             	mov    %edx,0x2(%eax)
  802ab0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ab3:	8b 40 02             	mov    0x2(%eax),%eax
  802ab6:	85 c0                	test   %eax,%eax
  802ab8:	74 0d                	je     802ac7 <alloc_block+0x17c>
  802aba:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802abf:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802ac2:	89 50 06             	mov    %edx,0x6(%eax)
  802ac5:	eb 08                	jmp    802acf <alloc_block+0x184>
  802ac7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802aca:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802acf:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ad2:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802ad7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ada:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ae1:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802ae6:	40                   	inc    %eax
  802ae7:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802aec:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802af3:	e9 2f 02 00 00       	jmp    802d27 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802af8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802afb:	c1 e0 04             	shl    $0x4,%eax
  802afe:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b03:	8b 00                	mov    (%eax),%eax
  802b05:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802b08:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802b0c:	75 14                	jne    802b22 <alloc_block+0x1d7>
  802b0e:	83 ec 04             	sub    $0x4,%esp
  802b11:	68 e3 3b 80 00       	push   $0x803be3
  802b16:	6a 62                	push   $0x62
  802b18:	68 cb 3b 80 00       	push   $0x803bcb
  802b1d:	e8 70 de ff ff       	call   800992 <_panic>
  802b22:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b25:	8b 40 02             	mov    0x2(%eax),%eax
  802b28:	85 c0                	test   %eax,%eax
  802b2a:	74 11                	je     802b3d <alloc_block+0x1f2>
  802b2c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b2f:	8b 40 02             	mov    0x2(%eax),%eax
  802b32:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b35:	8b 52 06             	mov    0x6(%edx),%edx
  802b38:	89 50 06             	mov    %edx,0x6(%eax)
  802b3b:	eb 14                	jmp    802b51 <alloc_block+0x206>
  802b3d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b40:	8b 40 06             	mov    0x6(%eax),%eax
  802b43:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b46:	c1 e2 04             	shl    $0x4,%edx
  802b49:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802b4f:	89 02                	mov    %eax,(%edx)
  802b51:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b54:	8b 40 06             	mov    0x6(%eax),%eax
  802b57:	85 c0                	test   %eax,%eax
  802b59:	74 11                	je     802b6c <alloc_block+0x221>
  802b5b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b5e:	8b 40 06             	mov    0x6(%eax),%eax
  802b61:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b64:	8b 52 02             	mov    0x2(%edx),%edx
  802b67:	89 50 02             	mov    %edx,0x2(%eax)
  802b6a:	eb 14                	jmp    802b80 <alloc_block+0x235>
  802b6c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b6f:	8b 40 02             	mov    0x2(%eax),%eax
  802b72:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b75:	c1 e2 04             	shl    $0x4,%edx
  802b78:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802b7e:	89 02                	mov    %eax,(%edx)
  802b80:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b83:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802b8a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b8d:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b94:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b97:	c1 e0 04             	shl    $0x4,%eax
  802b9a:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802b9f:	8b 00                	mov    (%eax),%eax
  802ba1:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ba4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ba7:	c1 e0 04             	shl    $0x4,%eax
  802baa:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802baf:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802bb1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bb4:	48                   	dec    %eax
  802bb5:	ba 01 00 00 00       	mov    $0x1,%edx
  802bba:	88 c1                	mov    %al,%cl
  802bbc:	d3 e2                	shl    %cl,%edx
  802bbe:	89 d0                	mov    %edx,%eax
  802bc0:	89 c2                	mov    %eax,%edx
  802bc2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bc5:	31 d0                	xor    %edx,%eax
  802bc7:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802bca:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bcd:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802bd0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bd3:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bd6:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bd9:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802bdb:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802bde:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802be2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802be5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802be9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bec:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bef:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bf2:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802bf4:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802bf8:	75 14                	jne    802c0e <alloc_block+0x2c3>
  802bfa:	83 ec 04             	sub    $0x4,%esp
  802bfd:	68 a8 3b 80 00       	push   $0x803ba8
  802c02:	6a 69                	push   $0x69
  802c04:	68 cb 3b 80 00       	push   $0x803bcb
  802c09:	e8 84 dd ff ff       	call   800992 <_panic>
  802c0e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c11:	48                   	dec    %eax
  802c12:	c1 e0 04             	shl    $0x4,%eax
  802c15:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c1a:	8b 10                	mov    (%eax),%edx
  802c1c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c1f:	89 50 02             	mov    %edx,0x2(%eax)
  802c22:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c25:	8b 40 02             	mov    0x2(%eax),%eax
  802c28:	85 c0                	test   %eax,%eax
  802c2a:	74 16                	je     802c42 <alloc_block+0x2f7>
  802c2c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c2f:	48                   	dec    %eax
  802c30:	c1 e0 04             	shl    $0x4,%eax
  802c33:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c38:	8b 00                	mov    (%eax),%eax
  802c3a:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802c3d:	89 50 06             	mov    %edx,0x6(%eax)
  802c40:	eb 12                	jmp    802c54 <alloc_block+0x309>
  802c42:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c45:	48                   	dec    %eax
  802c46:	c1 e0 04             	shl    $0x4,%eax
  802c49:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802c4f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c52:	89 02                	mov    %eax,(%edx)
  802c54:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c57:	48                   	dec    %eax
  802c58:	c1 e0 04             	shl    $0x4,%eax
  802c5b:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802c61:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c64:	89 02                	mov    %eax,(%edx)
  802c66:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c69:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c70:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c73:	48                   	dec    %eax
  802c74:	89 c2                	mov    %eax,%edx
  802c76:	c1 e2 04             	shl    $0x4,%edx
  802c79:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802c7f:	8b 12                	mov    (%edx),%edx
  802c81:	42                   	inc    %edx
  802c82:	c1 e0 04             	shl    $0x4,%eax
  802c85:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c8a:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802c8c:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802c90:	75 14                	jne    802ca6 <alloc_block+0x35b>
  802c92:	83 ec 04             	sub    $0x4,%esp
  802c95:	68 a8 3b 80 00       	push   $0x803ba8
  802c9a:	6a 6a                	push   $0x6a
  802c9c:	68 cb 3b 80 00       	push   $0x803bcb
  802ca1:	e8 ec dc ff ff       	call   800992 <_panic>
  802ca6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ca9:	48                   	dec    %eax
  802caa:	c1 e0 04             	shl    $0x4,%eax
  802cad:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802cb2:	8b 10                	mov    (%eax),%edx
  802cb4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cb7:	89 50 02             	mov    %edx,0x2(%eax)
  802cba:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cbd:	8b 40 02             	mov    0x2(%eax),%eax
  802cc0:	85 c0                	test   %eax,%eax
  802cc2:	74 16                	je     802cda <alloc_block+0x38f>
  802cc4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cc7:	48                   	dec    %eax
  802cc8:	c1 e0 04             	shl    $0x4,%eax
  802ccb:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802cd0:	8b 00                	mov    (%eax),%eax
  802cd2:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802cd5:	89 50 06             	mov    %edx,0x6(%eax)
  802cd8:	eb 12                	jmp    802cec <alloc_block+0x3a1>
  802cda:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cdd:	48                   	dec    %eax
  802cde:	c1 e0 04             	shl    $0x4,%eax
  802ce1:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802ce7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cea:	89 02                	mov    %eax,(%edx)
  802cec:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cef:	48                   	dec    %eax
  802cf0:	c1 e0 04             	shl    $0x4,%eax
  802cf3:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802cf9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cfc:	89 02                	mov    %eax,(%edx)
  802cfe:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d01:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d08:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d0b:	48                   	dec    %eax
  802d0c:	89 c2                	mov    %eax,%edx
  802d0e:	c1 e2 04             	shl    $0x4,%edx
  802d11:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802d17:	8b 12                	mov    (%edx),%edx
  802d19:	42                   	inc    %edx
  802d1a:	c1 e0 04             	shl    $0x4,%eax
  802d1d:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802d22:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802d24:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802d27:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d2a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d2d:	0f 87 c5 fd ff ff    	ja     802af8 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802d33:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d36:	c1 e0 04             	shl    $0x4,%eax
  802d39:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d3e:	8b 00                	mov    (%eax),%eax
  802d40:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802d43:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802d47:	75 14                	jne    802d5d <alloc_block+0x412>
  802d49:	83 ec 04             	sub    $0x4,%esp
  802d4c:	68 e3 3b 80 00       	push   $0x803be3
  802d51:	6a 6e                	push   $0x6e
  802d53:	68 cb 3b 80 00       	push   $0x803bcb
  802d58:	e8 35 dc ff ff       	call   800992 <_panic>
  802d5d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d60:	8b 40 02             	mov    0x2(%eax),%eax
  802d63:	85 c0                	test   %eax,%eax
  802d65:	74 11                	je     802d78 <alloc_block+0x42d>
  802d67:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d6a:	8b 40 02             	mov    0x2(%eax),%eax
  802d6d:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802d70:	8b 52 06             	mov    0x6(%edx),%edx
  802d73:	89 50 06             	mov    %edx,0x6(%eax)
  802d76:	eb 14                	jmp    802d8c <alloc_block+0x441>
  802d78:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d7b:	8b 40 06             	mov    0x6(%eax),%eax
  802d7e:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802d81:	c1 e2 04             	shl    $0x4,%edx
  802d84:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802d8a:	89 02                	mov    %eax,(%edx)
  802d8c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d8f:	8b 40 06             	mov    0x6(%eax),%eax
  802d92:	85 c0                	test   %eax,%eax
  802d94:	74 11                	je     802da7 <alloc_block+0x45c>
  802d96:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d99:	8b 40 06             	mov    0x6(%eax),%eax
  802d9c:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802d9f:	8b 52 02             	mov    0x2(%edx),%edx
  802da2:	89 50 02             	mov    %edx,0x2(%eax)
  802da5:	eb 14                	jmp    802dbb <alloc_block+0x470>
  802da7:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802daa:	8b 40 02             	mov    0x2(%eax),%eax
  802dad:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802db0:	c1 e2 04             	shl    $0x4,%edx
  802db3:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802db9:	89 02                	mov    %eax,(%edx)
  802dbb:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dbe:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802dc5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dc8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dcf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dd2:	c1 e0 04             	shl    $0x4,%eax
  802dd5:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802dda:	8b 00                	mov    (%eax),%eax
  802ddc:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ddf:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802de2:	c1 e0 04             	shl    $0x4,%eax
  802de5:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802dea:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802dec:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802def:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802df3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802df6:	83 c0 0a             	add    $0xa,%eax
  802df9:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802dfc:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802dff:	c9                   	leave  
  802e00:	c3                   	ret    

00802e01 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802e01:	55                   	push   %ebp
  802e02:	89 e5                	mov    %esp,%ebp
  802e04:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802e07:	8b 45 08             	mov    0x8(%ebp),%eax
  802e0a:	83 e8 0a             	sub    $0xa,%eax
  802e0d:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802e10:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e13:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802e16:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e19:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802e1d:	e9 1a 01 00 00       	jmp    802f3c <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802e22:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e25:	83 c0 0a             	add    $0xa,%eax
  802e28:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802e2b:	ff 75 ec             	pushl  -0x14(%ebp)
  802e2e:	e8 e8 fa ff ff       	call   80291b <get_block_size>
  802e33:	83 c4 04             	add    $0x4,%esp
  802e36:	33 45 f4             	xor    -0xc(%ebp),%eax
  802e39:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802e3c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e3f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802e42:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e45:	8a 40 01             	mov    0x1(%eax),%al
  802e48:	3c 01                	cmp    $0x1,%al
  802e4a:	0f 85 f9 00 00 00    	jne    802f49 <free_block+0x148>
  802e50:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e53:	8a 10                	mov    (%eax),%dl
  802e55:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e58:	8a 00                	mov    (%eax),%al
  802e5a:	38 c2                	cmp    %al,%dl
  802e5c:	0f 85 e7 00 00 00    	jne    802f49 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802e62:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e65:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e68:	73 06                	jae    802e70 <free_block+0x6f>
  802e6a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e6d:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802e70:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802e74:	75 17                	jne    802e8d <free_block+0x8c>
  802e76:	83 ec 04             	sub    $0x4,%esp
  802e79:	68 e3 3b 80 00       	push   $0x803be3
  802e7e:	68 83 00 00 00       	push   $0x83
  802e83:	68 cb 3b 80 00       	push   $0x803bcb
  802e88:	e8 05 db ff ff       	call   800992 <_panic>
  802e8d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e90:	8b 40 02             	mov    0x2(%eax),%eax
  802e93:	85 c0                	test   %eax,%eax
  802e95:	74 11                	je     802ea8 <free_block+0xa7>
  802e97:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e9a:	8b 40 02             	mov    0x2(%eax),%eax
  802e9d:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802ea0:	8b 52 06             	mov    0x6(%edx),%edx
  802ea3:	89 50 06             	mov    %edx,0x6(%eax)
  802ea6:	eb 19                	jmp    802ec1 <free_block+0xc0>
  802ea8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eab:	8a 00                	mov    (%eax),%al
  802ead:	0f b6 d0             	movzbl %al,%edx
  802eb0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eb3:	8b 40 06             	mov    0x6(%eax),%eax
  802eb6:	c1 e2 04             	shl    $0x4,%edx
  802eb9:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802ebf:	89 02                	mov    %eax,(%edx)
  802ec1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ec4:	8b 40 06             	mov    0x6(%eax),%eax
  802ec7:	85 c0                	test   %eax,%eax
  802ec9:	74 11                	je     802edc <free_block+0xdb>
  802ecb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ece:	8b 40 06             	mov    0x6(%eax),%eax
  802ed1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802ed4:	8b 52 02             	mov    0x2(%edx),%edx
  802ed7:	89 50 02             	mov    %edx,0x2(%eax)
  802eda:	eb 19                	jmp    802ef5 <free_block+0xf4>
  802edc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802edf:	8a 00                	mov    (%eax),%al
  802ee1:	0f b6 d0             	movzbl %al,%edx
  802ee4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ee7:	8b 40 02             	mov    0x2(%eax),%eax
  802eea:	c1 e2 04             	shl    $0x4,%edx
  802eed:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802ef3:	89 02                	mov    %eax,(%edx)
  802ef5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ef8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802eff:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f02:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f09:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f0c:	8a 00                	mov    (%eax),%al
  802f0e:	0f b6 c0             	movzbl %al,%eax
  802f11:	89 c2                	mov    %eax,%edx
  802f13:	c1 e2 04             	shl    $0x4,%edx
  802f16:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802f1c:	8b 12                	mov    (%edx),%edx
  802f1e:	4a                   	dec    %edx
  802f1f:	c1 e0 04             	shl    $0x4,%eax
  802f22:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802f27:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802f29:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f2c:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802f2f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f32:	8a 00                	mov    (%eax),%al
  802f34:	8d 50 01             	lea    0x1(%eax),%edx
  802f37:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f3a:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f3c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f3f:	8a 00                	mov    (%eax),%al
  802f41:	3c 0b                	cmp    $0xb,%al
  802f43:	0f 86 d9 fe ff ff    	jbe    802e22 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802f49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f4c:	8a 00                	mov    (%eax),%al
  802f4e:	3c 0b                	cmp    $0xb,%al
  802f50:	76 1c                	jbe    802f6e <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802f52:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f55:	83 c0 0a             	add    $0xa,%eax
  802f58:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802f5b:	83 ec 0c             	sub    $0xc,%esp
  802f5e:	ff 75 e0             	pushl  -0x20(%ebp)
  802f61:	e8 b9 ed ff ff       	call   801d1f <delete_buddy_space>
  802f66:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802f69:	e9 af 00 00 00       	jmp    80301d <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802f6e:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802f72:	75 17                	jne    802f8b <free_block+0x18a>
  802f74:	83 ec 04             	sub    $0x4,%esp
  802f77:	68 a8 3b 80 00       	push   $0x803ba8
  802f7c:	68 8d 00 00 00       	push   $0x8d
  802f81:	68 cb 3b 80 00       	push   $0x803bcb
  802f86:	e8 07 da ff ff       	call   800992 <_panic>
  802f8b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f8e:	8a 00                	mov    (%eax),%al
  802f90:	0f b6 c0             	movzbl %al,%eax
  802f93:	c1 e0 04             	shl    $0x4,%eax
  802f96:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802f9b:	8b 10                	mov    (%eax),%edx
  802f9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fa0:	89 50 02             	mov    %edx,0x2(%eax)
  802fa3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fa6:	8b 40 02             	mov    0x2(%eax),%eax
  802fa9:	85 c0                	test   %eax,%eax
  802fab:	74 1a                	je     802fc7 <free_block+0x1c6>
  802fad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fb0:	8a 00                	mov    (%eax),%al
  802fb2:	0f b6 c0             	movzbl %al,%eax
  802fb5:	c1 e0 04             	shl    $0x4,%eax
  802fb8:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802fbd:	8b 00                	mov    (%eax),%eax
  802fbf:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802fc2:	89 50 06             	mov    %edx,0x6(%eax)
  802fc5:	eb 16                	jmp    802fdd <free_block+0x1dc>
  802fc7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fca:	8a 00                	mov    (%eax),%al
  802fcc:	0f b6 c0             	movzbl %al,%eax
  802fcf:	c1 e0 04             	shl    $0x4,%eax
  802fd2:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802fd8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fdb:	89 02                	mov    %eax,(%edx)
  802fdd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe0:	8a 00                	mov    (%eax),%al
  802fe2:	0f b6 c0             	movzbl %al,%eax
  802fe5:	c1 e0 04             	shl    $0x4,%eax
  802fe8:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802fee:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ff1:	89 02                	mov    %eax,(%edx)
  802ff3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ff6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ffd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803000:	8a 00                	mov    (%eax),%al
  803002:	0f b6 c0             	movzbl %al,%eax
  803005:	89 c2                	mov    %eax,%edx
  803007:	c1 e2 04             	shl    $0x4,%edx
  80300a:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  803010:	8b 12                	mov    (%edx),%edx
  803012:	42                   	inc    %edx
  803013:	c1 e0 04             	shl    $0x4,%eax
  803016:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80301b:	89 10                	mov    %edx,(%eax)
}
  80301d:	90                   	nop
  80301e:	c9                   	leave  
  80301f:	c3                   	ret    

00803020 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  803020:	55                   	push   %ebp
  803021:	89 e5                	mov    %esp,%ebp
  803023:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803026:	83 ec 04             	sub    $0x4,%esp
  803029:	68 04 3c 80 00       	push   $0x803c04
  80302e:	68 9c 00 00 00       	push   $0x9c
  803033:	68 cb 3b 80 00       	push   $0x803bcb
  803038:	e8 55 d9 ff ff       	call   800992 <_panic>
  80303d:	66 90                	xchg   %ax,%ax
  80303f:	90                   	nop

00803040 <__udivdi3>:
  803040:	55                   	push   %ebp
  803041:	57                   	push   %edi
  803042:	56                   	push   %esi
  803043:	53                   	push   %ebx
  803044:	83 ec 1c             	sub    $0x1c,%esp
  803047:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  80304b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  80304f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803053:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  803057:	89 ca                	mov    %ecx,%edx
  803059:	89 f8                	mov    %edi,%eax
  80305b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  80305f:	85 f6                	test   %esi,%esi
  803061:	75 2d                	jne    803090 <__udivdi3+0x50>
  803063:	39 cf                	cmp    %ecx,%edi
  803065:	77 65                	ja     8030cc <__udivdi3+0x8c>
  803067:	89 fd                	mov    %edi,%ebp
  803069:	85 ff                	test   %edi,%edi
  80306b:	75 0b                	jne    803078 <__udivdi3+0x38>
  80306d:	b8 01 00 00 00       	mov    $0x1,%eax
  803072:	31 d2                	xor    %edx,%edx
  803074:	f7 f7                	div    %edi
  803076:	89 c5                	mov    %eax,%ebp
  803078:	31 d2                	xor    %edx,%edx
  80307a:	89 c8                	mov    %ecx,%eax
  80307c:	f7 f5                	div    %ebp
  80307e:	89 c1                	mov    %eax,%ecx
  803080:	89 d8                	mov    %ebx,%eax
  803082:	f7 f5                	div    %ebp
  803084:	89 cf                	mov    %ecx,%edi
  803086:	89 fa                	mov    %edi,%edx
  803088:	83 c4 1c             	add    $0x1c,%esp
  80308b:	5b                   	pop    %ebx
  80308c:	5e                   	pop    %esi
  80308d:	5f                   	pop    %edi
  80308e:	5d                   	pop    %ebp
  80308f:	c3                   	ret    
  803090:	39 ce                	cmp    %ecx,%esi
  803092:	77 28                	ja     8030bc <__udivdi3+0x7c>
  803094:	0f bd fe             	bsr    %esi,%edi
  803097:	83 f7 1f             	xor    $0x1f,%edi
  80309a:	75 40                	jne    8030dc <__udivdi3+0x9c>
  80309c:	39 ce                	cmp    %ecx,%esi
  80309e:	72 0a                	jb     8030aa <__udivdi3+0x6a>
  8030a0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8030a4:	0f 87 9e 00 00 00    	ja     803148 <__udivdi3+0x108>
  8030aa:	b8 01 00 00 00       	mov    $0x1,%eax
  8030af:	89 fa                	mov    %edi,%edx
  8030b1:	83 c4 1c             	add    $0x1c,%esp
  8030b4:	5b                   	pop    %ebx
  8030b5:	5e                   	pop    %esi
  8030b6:	5f                   	pop    %edi
  8030b7:	5d                   	pop    %ebp
  8030b8:	c3                   	ret    
  8030b9:	8d 76 00             	lea    0x0(%esi),%esi
  8030bc:	31 ff                	xor    %edi,%edi
  8030be:	31 c0                	xor    %eax,%eax
  8030c0:	89 fa                	mov    %edi,%edx
  8030c2:	83 c4 1c             	add    $0x1c,%esp
  8030c5:	5b                   	pop    %ebx
  8030c6:	5e                   	pop    %esi
  8030c7:	5f                   	pop    %edi
  8030c8:	5d                   	pop    %ebp
  8030c9:	c3                   	ret    
  8030ca:	66 90                	xchg   %ax,%ax
  8030cc:	89 d8                	mov    %ebx,%eax
  8030ce:	f7 f7                	div    %edi
  8030d0:	31 ff                	xor    %edi,%edi
  8030d2:	89 fa                	mov    %edi,%edx
  8030d4:	83 c4 1c             	add    $0x1c,%esp
  8030d7:	5b                   	pop    %ebx
  8030d8:	5e                   	pop    %esi
  8030d9:	5f                   	pop    %edi
  8030da:	5d                   	pop    %ebp
  8030db:	c3                   	ret    
  8030dc:	bd 20 00 00 00       	mov    $0x20,%ebp
  8030e1:	89 eb                	mov    %ebp,%ebx
  8030e3:	29 fb                	sub    %edi,%ebx
  8030e5:	89 f9                	mov    %edi,%ecx
  8030e7:	d3 e6                	shl    %cl,%esi
  8030e9:	89 c5                	mov    %eax,%ebp
  8030eb:	88 d9                	mov    %bl,%cl
  8030ed:	d3 ed                	shr    %cl,%ebp
  8030ef:	89 e9                	mov    %ebp,%ecx
  8030f1:	09 f1                	or     %esi,%ecx
  8030f3:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8030f7:	89 f9                	mov    %edi,%ecx
  8030f9:	d3 e0                	shl    %cl,%eax
  8030fb:	89 c5                	mov    %eax,%ebp
  8030fd:	89 d6                	mov    %edx,%esi
  8030ff:	88 d9                	mov    %bl,%cl
  803101:	d3 ee                	shr    %cl,%esi
  803103:	89 f9                	mov    %edi,%ecx
  803105:	d3 e2                	shl    %cl,%edx
  803107:	8b 44 24 08          	mov    0x8(%esp),%eax
  80310b:	88 d9                	mov    %bl,%cl
  80310d:	d3 e8                	shr    %cl,%eax
  80310f:	09 c2                	or     %eax,%edx
  803111:	89 d0                	mov    %edx,%eax
  803113:	89 f2                	mov    %esi,%edx
  803115:	f7 74 24 0c          	divl   0xc(%esp)
  803119:	89 d6                	mov    %edx,%esi
  80311b:	89 c3                	mov    %eax,%ebx
  80311d:	f7 e5                	mul    %ebp
  80311f:	39 d6                	cmp    %edx,%esi
  803121:	72 19                	jb     80313c <__udivdi3+0xfc>
  803123:	74 0b                	je     803130 <__udivdi3+0xf0>
  803125:	89 d8                	mov    %ebx,%eax
  803127:	31 ff                	xor    %edi,%edi
  803129:	e9 58 ff ff ff       	jmp    803086 <__udivdi3+0x46>
  80312e:	66 90                	xchg   %ax,%ax
  803130:	8b 54 24 08          	mov    0x8(%esp),%edx
  803134:	89 f9                	mov    %edi,%ecx
  803136:	d3 e2                	shl    %cl,%edx
  803138:	39 c2                	cmp    %eax,%edx
  80313a:	73 e9                	jae    803125 <__udivdi3+0xe5>
  80313c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80313f:	31 ff                	xor    %edi,%edi
  803141:	e9 40 ff ff ff       	jmp    803086 <__udivdi3+0x46>
  803146:	66 90                	xchg   %ax,%ax
  803148:	31 c0                	xor    %eax,%eax
  80314a:	e9 37 ff ff ff       	jmp    803086 <__udivdi3+0x46>
  80314f:	90                   	nop

00803150 <__umoddi3>:
  803150:	55                   	push   %ebp
  803151:	57                   	push   %edi
  803152:	56                   	push   %esi
  803153:	53                   	push   %ebx
  803154:	83 ec 1c             	sub    $0x1c,%esp
  803157:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80315b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80315f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803163:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803167:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80316b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80316f:	89 f3                	mov    %esi,%ebx
  803171:	89 fa                	mov    %edi,%edx
  803173:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803177:	89 34 24             	mov    %esi,(%esp)
  80317a:	85 c0                	test   %eax,%eax
  80317c:	75 1a                	jne    803198 <__umoddi3+0x48>
  80317e:	39 f7                	cmp    %esi,%edi
  803180:	0f 86 a2 00 00 00    	jbe    803228 <__umoddi3+0xd8>
  803186:	89 c8                	mov    %ecx,%eax
  803188:	89 f2                	mov    %esi,%edx
  80318a:	f7 f7                	div    %edi
  80318c:	89 d0                	mov    %edx,%eax
  80318e:	31 d2                	xor    %edx,%edx
  803190:	83 c4 1c             	add    $0x1c,%esp
  803193:	5b                   	pop    %ebx
  803194:	5e                   	pop    %esi
  803195:	5f                   	pop    %edi
  803196:	5d                   	pop    %ebp
  803197:	c3                   	ret    
  803198:	39 f0                	cmp    %esi,%eax
  80319a:	0f 87 ac 00 00 00    	ja     80324c <__umoddi3+0xfc>
  8031a0:	0f bd e8             	bsr    %eax,%ebp
  8031a3:	83 f5 1f             	xor    $0x1f,%ebp
  8031a6:	0f 84 ac 00 00 00    	je     803258 <__umoddi3+0x108>
  8031ac:	bf 20 00 00 00       	mov    $0x20,%edi
  8031b1:	29 ef                	sub    %ebp,%edi
  8031b3:	89 fe                	mov    %edi,%esi
  8031b5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8031b9:	89 e9                	mov    %ebp,%ecx
  8031bb:	d3 e0                	shl    %cl,%eax
  8031bd:	89 d7                	mov    %edx,%edi
  8031bf:	89 f1                	mov    %esi,%ecx
  8031c1:	d3 ef                	shr    %cl,%edi
  8031c3:	09 c7                	or     %eax,%edi
  8031c5:	89 e9                	mov    %ebp,%ecx
  8031c7:	d3 e2                	shl    %cl,%edx
  8031c9:	89 14 24             	mov    %edx,(%esp)
  8031cc:	89 d8                	mov    %ebx,%eax
  8031ce:	d3 e0                	shl    %cl,%eax
  8031d0:	89 c2                	mov    %eax,%edx
  8031d2:	8b 44 24 08          	mov    0x8(%esp),%eax
  8031d6:	d3 e0                	shl    %cl,%eax
  8031d8:	89 44 24 04          	mov    %eax,0x4(%esp)
  8031dc:	8b 44 24 08          	mov    0x8(%esp),%eax
  8031e0:	89 f1                	mov    %esi,%ecx
  8031e2:	d3 e8                	shr    %cl,%eax
  8031e4:	09 d0                	or     %edx,%eax
  8031e6:	d3 eb                	shr    %cl,%ebx
  8031e8:	89 da                	mov    %ebx,%edx
  8031ea:	f7 f7                	div    %edi
  8031ec:	89 d3                	mov    %edx,%ebx
  8031ee:	f7 24 24             	mull   (%esp)
  8031f1:	89 c6                	mov    %eax,%esi
  8031f3:	89 d1                	mov    %edx,%ecx
  8031f5:	39 d3                	cmp    %edx,%ebx
  8031f7:	0f 82 87 00 00 00    	jb     803284 <__umoddi3+0x134>
  8031fd:	0f 84 91 00 00 00    	je     803294 <__umoddi3+0x144>
  803203:	8b 54 24 04          	mov    0x4(%esp),%edx
  803207:	29 f2                	sub    %esi,%edx
  803209:	19 cb                	sbb    %ecx,%ebx
  80320b:	89 d8                	mov    %ebx,%eax
  80320d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803211:	d3 e0                	shl    %cl,%eax
  803213:	89 e9                	mov    %ebp,%ecx
  803215:	d3 ea                	shr    %cl,%edx
  803217:	09 d0                	or     %edx,%eax
  803219:	89 e9                	mov    %ebp,%ecx
  80321b:	d3 eb                	shr    %cl,%ebx
  80321d:	89 da                	mov    %ebx,%edx
  80321f:	83 c4 1c             	add    $0x1c,%esp
  803222:	5b                   	pop    %ebx
  803223:	5e                   	pop    %esi
  803224:	5f                   	pop    %edi
  803225:	5d                   	pop    %ebp
  803226:	c3                   	ret    
  803227:	90                   	nop
  803228:	89 fd                	mov    %edi,%ebp
  80322a:	85 ff                	test   %edi,%edi
  80322c:	75 0b                	jne    803239 <__umoddi3+0xe9>
  80322e:	b8 01 00 00 00       	mov    $0x1,%eax
  803233:	31 d2                	xor    %edx,%edx
  803235:	f7 f7                	div    %edi
  803237:	89 c5                	mov    %eax,%ebp
  803239:	89 f0                	mov    %esi,%eax
  80323b:	31 d2                	xor    %edx,%edx
  80323d:	f7 f5                	div    %ebp
  80323f:	89 c8                	mov    %ecx,%eax
  803241:	f7 f5                	div    %ebp
  803243:	89 d0                	mov    %edx,%eax
  803245:	e9 44 ff ff ff       	jmp    80318e <__umoddi3+0x3e>
  80324a:	66 90                	xchg   %ax,%ax
  80324c:	89 c8                	mov    %ecx,%eax
  80324e:	89 f2                	mov    %esi,%edx
  803250:	83 c4 1c             	add    $0x1c,%esp
  803253:	5b                   	pop    %ebx
  803254:	5e                   	pop    %esi
  803255:	5f                   	pop    %edi
  803256:	5d                   	pop    %ebp
  803257:	c3                   	ret    
  803258:	3b 04 24             	cmp    (%esp),%eax
  80325b:	72 06                	jb     803263 <__umoddi3+0x113>
  80325d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803261:	77 0f                	ja     803272 <__umoddi3+0x122>
  803263:	89 f2                	mov    %esi,%edx
  803265:	29 f9                	sub    %edi,%ecx
  803267:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80326b:	89 14 24             	mov    %edx,(%esp)
  80326e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803272:	8b 44 24 04          	mov    0x4(%esp),%eax
  803276:	8b 14 24             	mov    (%esp),%edx
  803279:	83 c4 1c             	add    $0x1c,%esp
  80327c:	5b                   	pop    %ebx
  80327d:	5e                   	pop    %esi
  80327e:	5f                   	pop    %edi
  80327f:	5d                   	pop    %ebp
  803280:	c3                   	ret    
  803281:	8d 76 00             	lea    0x0(%esi),%esi
  803284:	2b 04 24             	sub    (%esp),%eax
  803287:	19 fa                	sbb    %edi,%edx
  803289:	89 d1                	mov    %edx,%ecx
  80328b:	89 c6                	mov    %eax,%esi
  80328d:	e9 71 ff ff ff       	jmp    803203 <__umoddi3+0xb3>
  803292:	66 90                	xchg   %ax,%ax
  803294:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803298:	72 ea                	jb     803284 <__umoddi3+0x134>
  80329a:	89 d9                	mov    %ebx,%ecx
  80329c:	e9 62 ff ff ff       	jmp    803203 <__umoddi3+0xb3>
