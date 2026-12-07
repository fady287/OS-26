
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
  80004b:	e8 0a 24 00 00       	call   80245a <sys_lock_cons>
		{
			cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 20 37 80 00       	push   $0x803720
  800058:	e8 1f 0c 00 00       	call   800c7c <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 22 37 80 00       	push   $0x803722
  800068:	e8 0f 0c 00 00       	call   800c7c <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 38 37 80 00       	push   $0x803738
  800078:	e8 ff 0b 00 00       	call   800c7c <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 22 37 80 00       	push   $0x803722
  800088:	e8 ef 0b 00 00       	call   800c7c <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 20 37 80 00       	push   $0x803720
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
  8000c2:	68 50 37 80 00       	push   $0x803750
  8000c7:	e8 b0 0b 00 00       	call   800c7c <cprintf>
  8000cc:	83 c4 10             	add    $0x10,%esp
			//		cprintf("a) Ascending\n") ;
			//		cprintf("b) Descending\n") ;
			//		cprintf("c) Semi random\n");
			do
			{
				cprintf("Select: ") ;
  8000cf:	83 ec 0c             	sub    $0xc,%esp
  8000d2:	68 72 37 80 00       	push   $0x803772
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
  8000ec:	68 7b 37 80 00       	push   $0x80377b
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
  800108:	68 89 37 80 00       	push   $0x803789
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
  800127:	e8 48 23 00 00       	call   802474 <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  80012c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80012f:	c1 e0 02             	shl    $0x2,%eax
  800132:	83 ec 0c             	sub    $0xc,%esp
  800135:	50                   	push   %eax
  800136:	e8 44 1c 00 00       	call   801d7f <malloc>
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
  8001b1:	e8 a4 22 00 00       	call   80245a <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001b6:	83 ec 0c             	sub    $0xc,%esp
  8001b9:	68 9c 37 80 00       	push   $0x80379c
  8001be:	e8 b9 0a 00 00       	call   800c7c <cprintf>
  8001c3:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8001c6:	e8 a9 22 00 00       	call   802474 <sys_unlock_cons>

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
  8001e8:	68 d0 37 80 00       	push   $0x8037d0
  8001ed:	6a 5c                	push   $0x5c
  8001ef:	68 f2 37 80 00       	push   $0x8037f2
  8001f4:	e8 b5 07 00 00       	call   8009ae <_panic>
		else
		{
			sys_lock_cons();
  8001f9:	e8 5c 22 00 00       	call   80245a <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  8001fe:	83 ec 0c             	sub    $0xc,%esp
  800201:	68 0c 38 80 00       	push   $0x80380c
  800206:	e8 71 0a 00 00       	call   800c7c <cprintf>
  80020b:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  80020e:	83 ec 0c             	sub    $0xc,%esp
  800211:	68 40 38 80 00       	push   $0x803840
  800216:	e8 61 0a 00 00       	call   800c7c <cprintf>
  80021b:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  80021e:	83 ec 0c             	sub    $0xc,%esp
  800221:	68 74 38 80 00       	push   $0x803874
  800226:	e8 51 0a 00 00       	call   800c7c <cprintf>
  80022b:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  80022e:	e8 41 22 00 00       	call   802474 <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800233:	e8 22 22 00 00       	call   80245a <sys_lock_cons>
		{
			Chose = 0 ;
  800238:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  80023c:	eb 4a                	jmp    800288 <_main+0x250>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  80023e:	83 ec 0c             	sub    $0xc,%esp
  800241:	68 a6 38 80 00       	push   $0x8038a6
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
  800294:	e8 db 21 00 00       	call   802474 <sys_unlock_cons>

	} while (Chose == 'y');
  800299:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  80029d:	0f 84 a5 fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002a3:	e8 32 25 00 00       	call   8027da <inctst>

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
  80043a:	68 20 37 80 00       	push   $0x803720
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
  80045c:	68 c4 38 80 00       	push   $0x8038c4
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
  80048a:	68 c9 38 80 00       	push   $0x8038c9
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
  800530:	e8 4a 18 00 00       	call   801d7f <malloc>
  800535:	83 c4 10             	add    $0x10,%esp
  800538:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  80053b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80053e:	c1 e0 02             	shl    $0x2,%eax
  800541:	83 ec 0c             	sub    $0xc,%esp
  800544:	50                   	push   %eax
  800545:	e8 35 18 00 00       	call   801d7f <malloc>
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
  800703:	e8 9a 1e 00 00       	call   8025a2 <sys_cputc>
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
  800714:	e8 28 1d 00 00       	call   802441 <sys_cgetc>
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
  80073d:	e8 90 1f 00 00       	call   8026d2 <sys_getenvindex>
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
  80075c:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800761:	a1 24 50 80 00       	mov    0x805024,%eax
  800766:	8a 40 18             	mov    0x18(%eax),%al
  800769:	84 c0                	test   %al,%al
  80076b:	74 0d                	je     80077a <libmain+0x49>
		binaryname = myEnv->prog_name;
  80076d:	a1 24 50 80 00       	mov    0x805024,%eax
  800772:	83 c0 18             	add    $0x18,%eax
  800775:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80077a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80077e:	7e 0a                	jle    80078a <libmain+0x59>
		binaryname = argv[0];
  800780:	8b 45 0c             	mov    0xc(%ebp),%eax
  800783:	8b 00                	mov    (%eax),%eax
  800785:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  80078a:	83 ec 08             	sub    $0x8,%esp
  80078d:	ff 75 0c             	pushl  0xc(%ebp)
  800790:	ff 75 08             	pushl  0x8(%ebp)
  800793:	e8 a0 f8 ff ff       	call   800038 <_main>
  800798:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80079b:	a1 00 50 80 00       	mov    0x805000,%eax
  8007a0:	85 c0                	test   %eax,%eax
  8007a2:	0f 84 d4 01 00 00    	je     80097c <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007a8:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007ae:	bb 4b 3a 80 00       	mov    $0x803a4b,%ebx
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
  8007e6:	e8 e7 20 00 00       	call   8028d2 <sys_utilities>
  8007eb:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007ee:	e8 67 1c 00 00       	call   80245a <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007f3:	83 ec 0c             	sub    $0xc,%esp
  8007f6:	68 e8 38 80 00       	push   $0x8038e8
  8007fb:	e8 7c 04 00 00       	call   800c7c <cprintf>
  800800:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  800803:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800806:	85 c0                	test   %eax,%eax
  800808:	74 58                	je     800862 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  80080a:	e8 e1 20 00 00       	call   8028f0 <sys_get_optimal_num_faults>
  80080f:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  800812:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800818:	bb af 3a 80 00       	mov    $0x803aaf,%ebx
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
  800845:	e8 88 20 00 00       	call   8028d2 <sys_utilities>
  80084a:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80084d:	83 ec 08             	sub    $0x8,%esp
  800850:	ff 75 dc             	pushl  -0x24(%ebp)
  800853:	68 10 39 80 00       	push   $0x803910
  800858:	e8 1f 04 00 00       	call   800c7c <cprintf>
  80085d:	83 c4 10             	add    $0x10,%esp
  800860:	eb 59                	jmp    8008bb <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800862:	a1 24 50 80 00       	mov    0x805024,%eax
  800867:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80086d:	a1 24 50 80 00       	mov    0x805024,%eax
  800872:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800878:	83 ec 04             	sub    $0x4,%esp
  80087b:	52                   	push   %edx
  80087c:	50                   	push   %eax
  80087d:	68 34 39 80 00       	push   $0x803934
  800882:	e8 f5 03 00 00       	call   800c7c <cprintf>
  800887:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80088a:	a1 24 50 80 00       	mov    0x805024,%eax
  80088f:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800895:	a1 24 50 80 00       	mov    0x805024,%eax
  80089a:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8008a0:	a1 24 50 80 00       	mov    0x805024,%eax
  8008a5:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008ab:	51                   	push   %ecx
  8008ac:	52                   	push   %edx
  8008ad:	50                   	push   %eax
  8008ae:	68 60 39 80 00       	push   $0x803960
  8008b3:	e8 c4 03 00 00       	call   800c7c <cprintf>
  8008b8:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008bb:	a1 24 50 80 00       	mov    0x805024,%eax
  8008c0:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8008c6:	83 ec 08             	sub    $0x8,%esp
  8008c9:	50                   	push   %eax
  8008ca:	68 bd 39 80 00       	push   $0x8039bd
  8008cf:	e8 a8 03 00 00       	call   800c7c <cprintf>
  8008d4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8008d7:	83 ec 0c             	sub    $0xc,%esp
  8008da:	68 d6 39 80 00       	push   $0x8039d6
  8008df:	e8 98 03 00 00       	call   800c7c <cprintf>
  8008e4:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008e7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8008ee:	eb 29                	jmp    800919 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8008f0:	a1 24 50 80 00       	mov    0x805024,%eax
  8008f5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8008f8:	81 c2 74 04 00 00    	add    $0x474,%edx
  8008fe:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  800902:	83 ec 04             	sub    $0x4,%esp
  800905:	50                   	push   %eax
  800906:	ff 75 e4             	pushl  -0x1c(%ebp)
  800909:	68 f2 39 80 00       	push   $0x8039f2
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
  800922:	68 01 3a 80 00       	push   $0x803a01
  800927:	e8 50 03 00 00       	call   800c7c <cprintf>
  80092c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80092f:	a1 24 50 80 00       	mov    0x805024,%eax
  800934:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80093a:	83 ec 08             	sub    $0x8,%esp
  80093d:	50                   	push   %eax
  80093e:	68 08 3a 80 00       	push   $0x803a08
  800943:	e8 34 03 00 00       	call   800c7c <cprintf>
  800948:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80094b:	a1 24 50 80 00       	mov    0x805024,%eax
  800950:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800956:	83 ec 08             	sub    $0x8,%esp
  800959:	50                   	push   %eax
  80095a:	68 28 3a 80 00       	push   $0x803a28
  80095f:	e8 18 03 00 00       	call   800c7c <cprintf>
  800964:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800967:	83 ec 0c             	sub    $0xc,%esp
  80096a:	68 e8 38 80 00       	push   $0x8038e8
  80096f:	e8 08 03 00 00       	call   800c7c <cprintf>
  800974:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800977:	e8 f8 1a 00 00       	call   802474 <sys_unlock_cons>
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
  800995:	e8 04 1d 00 00       	call   80269e <sys_destroy_env>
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
  8009a6:	e8 59 1d 00 00       	call   802704 <sys_exit_env>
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
  8009bd:	a1 28 51 80 00       	mov    0x805128,%eax
  8009c2:	85 c0                	test   %eax,%eax
  8009c4:	74 16                	je     8009dc <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009c6:	a1 28 51 80 00       	mov    0x805128,%eax
  8009cb:	83 ec 08             	sub    $0x8,%esp
  8009ce:	50                   	push   %eax
  8009cf:	68 14 3b 80 00       	push   $0x803b14
  8009d4:	e8 a3 02 00 00       	call   800c7c <cprintf>
  8009d9:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009dc:	a1 04 50 80 00       	mov    0x805004,%eax
  8009e1:	83 ec 0c             	sub    $0xc,%esp
  8009e4:	ff 75 0c             	pushl  0xc(%ebp)
  8009e7:	ff 75 08             	pushl  0x8(%ebp)
  8009ea:	50                   	push   %eax
  8009eb:	68 1c 3b 80 00       	push   $0x803b1c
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
  800a11:	68 44 3b 80 00       	push   $0x803b44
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
  800a2b:	a1 24 50 80 00       	mov    0x805024,%eax
  800a30:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a36:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a39:	39 c2                	cmp    %eax,%edx
  800a3b:	74 14                	je     800a51 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a3d:	83 ec 04             	sub    $0x4,%esp
  800a40:	68 48 3b 80 00       	push   $0x803b48
  800a45:	6a 26                	push   $0x26
  800a47:	68 94 3b 80 00       	push   $0x803b94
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
  800a91:	a1 24 50 80 00       	mov    0x805024,%eax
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
  800ab1:	a1 24 50 80 00       	mov    0x805024,%eax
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
  800afa:	a1 24 50 80 00       	mov    0x805024,%eax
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
  800b15:	68 a0 3b 80 00       	push   $0x803ba0
  800b1a:	6a 3a                	push   $0x3a
  800b1c:	68 94 3b 80 00       	push   $0x803b94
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
  800b45:	a1 24 50 80 00       	mov    0x805024,%eax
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
  800b6b:	a1 24 50 80 00       	mov    0x805024,%eax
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
  800b88:	68 f4 3b 80 00       	push   $0x803bf4
  800b8d:	6a 44                	push   $0x44
  800b8f:	68 94 3b 80 00       	push   $0x803b94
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
  800bc8:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800bce:	a0 40 50 80 00       	mov    0x805040,%al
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
  800be7:	e8 2a 18 00 00       	call   802416 <sys_cputs>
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
  800c44:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800c4a:	a0 40 50 80 00       	mov    0x805040,%al
  800c4f:	0f b6 c0             	movzbl %al,%eax
  800c52:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c58:	52                   	push   %edx
  800c59:	50                   	push   %eax
  800c5a:	51                   	push   %ecx
  800c5b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c61:	83 c0 08             	add    $0x8,%eax
  800c64:	50                   	push   %eax
  800c65:	e8 ac 17 00 00       	call   802416 <sys_cputs>
  800c6a:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c6d:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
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
  800c82:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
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
  800caf:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cb6:	8b 45 08             	mov    0x8(%ebp),%eax
  800cb9:	c1 e0 08             	shl    $0x8,%eax
  800cbc:	a3 2c 51 80 00       	mov    %eax,0x80512c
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
  800cdf:	c7 05 2c 51 80 00 00 	movl   $0x700,0x80512c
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
  800cf4:	e8 61 17 00 00       	call   80245a <sys_lock_cons>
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
  800d14:	e8 5b 17 00 00       	call   802474 <sys_unlock_cons>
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
  800d5e:	e8 55 27 00 00       	call   8034b8 <__udivdi3>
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
  800dae:	e8 15 28 00 00       	call   8035c8 <__umoddi3>
  800db3:	83 c4 10             	add    $0x10,%esp
  800db6:	05 54 3e 80 00       	add    $0x803e54,%eax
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
  800f09:	8b 04 85 78 3e 80 00 	mov    0x803e78(,%eax,4),%eax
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
  800fea:	8b 34 9d c0 3c 80 00 	mov    0x803cc0(,%ebx,4),%esi
  800ff1:	85 f6                	test   %esi,%esi
  800ff3:	75 19                	jne    80100e <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800ff5:	53                   	push   %ebx
  800ff6:	68 65 3e 80 00       	push   $0x803e65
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
  80100f:	68 6e 3e 80 00       	push   $0x803e6e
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
  80103c:	be 71 3e 80 00       	mov    $0x803e71,%esi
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
  801234:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  80123b:	eb 2c                	jmp    801269 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80123d:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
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
  801b67:	a1 10 50 80 00       	mov    0x805010,%eax
  801b6c:	85 c0                	test   %eax,%eax
  801b6e:	74 2d                	je     801b9d <uheap_init+0x3c>
	{
		buddy_init();
  801b70:	e8 e9 0d 00 00       	call   80295e <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b75:	e8 93 0c 00 00       	call   80280d <sys_get_uheap_strategy>
  801b7a:	a3 48 50 80 00       	mov    %eax,0x805048
		uheapPageAllocStart = USER_HEAP_START;
  801b7f:	c7 05 20 51 80 00 00 	movl   $0x80000000,0x805120
  801b86:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801b89:	c7 05 4c 50 80 00 00 	movl   $0x80000000,0x80504c
  801b90:	00 00 80 
		__firstTimeFlag = 0;
  801b93:	c7 05 10 50 80 00 00 	movl   $0x0,0x805010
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
  801bd5:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801bdc:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801be1:	74 1d                	je     801c00 <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801be3:	8b 45 08             	mov    0x8(%ebp),%eax
  801be6:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801bed:	8b 55 08             	mov    0x8(%ebp),%edx
  801bf0:	8b 14 95 a0 51 98 00 	mov    0x9851a0(,%edx,4),%edx
  801bf7:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
  801bfe:	eb 0f                	jmp    801c0f <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801c00:	8b 45 08             	mov    0x8(%ebp),%eax
  801c03:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801c0a:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801c0f:	8b 45 08             	mov    0x8(%ebp),%eax
  801c12:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801c19:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c1e:	74 1d                	je     801c3d <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801c20:	8b 45 08             	mov    0x8(%ebp),%eax
  801c23:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801c2a:	8b 55 08             	mov    0x8(%ebp),%edx
  801c2d:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801c34:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801c3b:	eb 0f                	jmp    801c4c <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801c3d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c40:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c47:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801c4c:	8b 45 08             	mov    0x8(%ebp),%eax
  801c4f:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801c56:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801c5a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c5d:	c7 04 85 a0 51 98 00 	movl   $0xa0000000,0x9851a0(,%eax,4)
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
  801c74:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)

    if (idxafter == UMAXXING)
  801c7b:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801c82:	75 1a                	jne    801c9e <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801c84:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801c8a:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c8d:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        UFirstGap = curgap;
  801c94:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c97:	a3 08 50 80 00       	mov    %eax,0x805008
  801c9c:	eb 21                	jmp    801cbf <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801c9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801ca1:	8b 14 85 80 51 90 00 	mov    0x905180(,%eax,4),%edx
  801ca8:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cab:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        unext[idxafter] = curgap;
  801cb2:	8b 45 08             	mov    0x8(%ebp),%eax
  801cb5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cb8:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801cbf:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cc2:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801cc9:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cce:	74 16                	je     801ce6 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801cd0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cd3:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801cda:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cdd:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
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
  801ce9:	a3 0c 50 80 00       	mov    %eax,0x80500c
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
  801cff:	e8 7b 00 00 00       	call   801d7f <malloc>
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
  801d2b:	c7 04 85 c0 51 a0 00 	movl   $0x1,0xa051c0(,%eax,4)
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
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  801d41:	8b 45 08             	mov    0x8(%ebp),%eax
  801d44:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801d47:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d4a:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801d4f:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  801d52:	ff 75 08             	pushl  0x8(%ebp)
  801d55:	e8 46 fe ff ff       	call   801ba0 <ugetindex>
  801d5a:	83 c4 04             	add    $0x4,%esp
  801d5d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  801d60:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d63:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  801d6a:	00 00 00 00 
	free(va);
  801d6e:	83 ec 0c             	sub    $0xc,%esp
  801d71:	ff 75 08             	pushl  0x8(%ebp)
  801d74:	e8 50 02 00 00       	call   801fc9 <free>
  801d79:	83 c4 10             	add    $0x10,%esp
}
  801d7c:	90                   	nop
  801d7d:	c9                   	leave  
  801d7e:	c3                   	ret    

00801d7f <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801d7f:	55                   	push   %ebp
  801d80:	89 e5                	mov    %esp,%ebp
  801d82:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d85:	e8 d7 fd ff ff       	call   801b61 <uheap_init>
	if (size == 0) return NULL ;
  801d8a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d8e:	75 0a                	jne    801d9a <malloc+0x1b>
  801d90:	b8 00 00 00 00       	mov    $0x0,%eax
  801d95:	e9 2d 02 00 00       	jmp    801fc7 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801d9a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d9d:	83 c0 0a             	add    $0xa,%eax
  801da0:	3d 00 08 00 00       	cmp    $0x800,%eax
  801da5:	77 13                	ja     801dba <malloc+0x3b>
  801da7:	83 ec 0c             	sub    $0xc,%esp
  801daa:	ff 75 08             	pushl  0x8(%ebp)
  801dad:	e8 66 0c 00 00       	call   802a18 <alloc_block>
  801db2:	83 c4 10             	add    $0x10,%esp
  801db5:	e9 0d 02 00 00       	jmp    801fc7 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801dba:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801dc1:	8b 55 08             	mov    0x8(%ebp),%edx
  801dc4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801dc7:	01 d0                	add    %edx,%eax
  801dc9:	48                   	dec    %eax
  801dca:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801dcd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dd0:	ba 00 00 00 00       	mov    $0x0,%edx
  801dd5:	f7 75 ec             	divl   -0x14(%ebp)
  801dd8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ddb:	29 d0                	sub    %edx,%eax
  801ddd:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801de0:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801de7:	76 0a                	jbe    801df3 <malloc+0x74>
  801de9:	b8 00 00 00 00       	mov    $0x0,%eax
  801dee:	e9 d4 01 00 00       	jmp    801fc7 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801df3:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801dfa:	a1 08 50 80 00       	mov    0x805008,%eax
  801dff:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e02:	eb 4b                	jmp    801e4f <malloc+0xd0>
	{
		if(usz[cur] == size){
  801e04:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e07:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e0e:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e11:	75 08                	jne    801e1b <malloc+0x9c>
			mx = cur;
  801e13:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e16:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801e19:	eb 3d                	jmp    801e58 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801e1b:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e22:	74 18                	je     801e3c <malloc+0xbd>
  801e24:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e27:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801e2e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e31:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e38:	39 c2                	cmp    %eax,%edx
  801e3a:	73 06                	jae    801e42 <malloc+0xc3>
  801e3c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e3f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e42:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e45:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801e4c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e4f:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801e56:	75 ac                	jne    801e04 <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801e58:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e5f:	0f 84 a3 00 00 00    	je     801f08 <malloc+0x189>
  801e65:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e68:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e6f:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e72:	0f 86 90 00 00 00    	jbe    801f08 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801e78:	83 ec 0c             	sub    $0xc,%esp
  801e7b:	ff 75 f0             	pushl  -0x10(%ebp)
  801e7e:	e8 3c fd ff ff       	call   801bbf <ugetaddr>
  801e83:	83 c4 10             	add    $0x10,%esp
  801e86:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801e89:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e8c:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e93:	2b 45 08             	sub    0x8(%ebp),%eax
  801e96:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801e99:	8b 45 08             	mov    0x8(%ebp),%eax
  801e9c:	c1 e8 0c             	shr    $0xc,%eax
  801e9f:	89 c2                	mov    %eax,%edx
  801ea1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ea4:	01 d0                	add    %edx,%eax
  801ea6:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801ea9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eac:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801eb3:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801eb6:	83 ec 0c             	sub    $0xc,%esp
  801eb9:	ff 75 f0             	pushl  -0x10(%ebp)
  801ebc:	e8 0e fd ff ff       	call   801bcf <uremgap>
  801ec1:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801ec4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ec7:	8b 55 08             	mov    0x8(%ebp),%edx
  801eca:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  801ed1:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ed4:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ed7:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  801ede:	83 ec 08             	sub    $0x8,%esp
  801ee1:	ff 75 dc             	pushl  -0x24(%ebp)
  801ee4:	ff 75 d8             	pushl  -0x28(%ebp)
  801ee7:	e8 7f fd ff ff       	call   801c6b <uaddgap>
  801eec:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801eef:	83 ec 08             	sub    $0x8,%esp
  801ef2:	ff 75 08             	pushl  0x8(%ebp)
  801ef5:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ef8:	e8 45 0a 00 00       	call   802942 <sys_allocate_user_mem>
  801efd:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f00:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f03:	e9 bf 00 00 00       	jmp    801fc7 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801f08:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f0f:	74 51                	je     801f62 <malloc+0x1e3>
  801f11:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f14:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f1b:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f1e:	75 42                	jne    801f62 <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801f20:	83 ec 0c             	sub    $0xc,%esp
  801f23:	ff 75 f0             	pushl  -0x10(%ebp)
  801f26:	e8 94 fc ff ff       	call   801bbf <ugetaddr>
  801f2b:	83 c4 10             	add    $0x10,%esp
  801f2e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801f31:	83 ec 0c             	sub    $0xc,%esp
  801f34:	ff 75 f0             	pushl  -0x10(%ebp)
  801f37:	e8 93 fc ff ff       	call   801bcf <uremgap>
  801f3c:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f3f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f42:	8b 55 08             	mov    0x8(%ebp),%edx
  801f45:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801f4c:	83 ec 08             	sub    $0x8,%esp
  801f4f:	ff 75 08             	pushl  0x8(%ebp)
  801f52:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f55:	e8 e8 09 00 00       	call   802942 <sys_allocate_user_mem>
  801f5a:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f5d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f60:	eb 65                	jmp    801fc7 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801f62:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801f67:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f6c:	29 c2                	sub    %eax,%edx
  801f6e:	89 d0                	mov    %edx,%eax
  801f70:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f73:	73 07                	jae    801f7c <malloc+0x1fd>
  801f75:	b8 00 00 00 00       	mov    $0x0,%eax
  801f7a:	eb 4b                	jmp    801fc7 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801f7c:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801f81:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801f84:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801f87:	83 ec 0c             	sub    $0xc,%esp
  801f8a:	50                   	push   %eax
  801f8b:	e8 10 fc ff ff       	call   801ba0 <ugetindex>
  801f90:	83 c4 10             	add    $0x10,%esp
  801f93:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801f96:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f99:	8b 55 08             	mov    0x8(%ebp),%edx
  801f9c:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  801fa3:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  801fa9:	8b 45 08             	mov    0x8(%ebp),%eax
  801fac:	01 d0                	add    %edx,%eax
  801fae:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  801fb3:	83 ec 08             	sub    $0x8,%esp
  801fb6:	ff 75 08             	pushl  0x8(%ebp)
  801fb9:	ff 75 d0             	pushl  -0x30(%ebp)
  801fbc:	e8 81 09 00 00       	call   802942 <sys_allocate_user_mem>
  801fc1:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fc4:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801fc7:	c9                   	leave  
  801fc8:	c3                   	ret    

00801fc9 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801fc9:	55                   	push   %ebp
  801fca:	89 e5                	mov    %esp,%ebp
  801fcc:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801fcf:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd2:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801fd5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fd8:	85 c0                	test   %eax,%eax
  801fda:	0f 89 fd 01 00 00    	jns    8021dd <free+0x214>
  801fe0:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801fe5:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801fe8:	0f 83 ef 01 00 00    	jae    8021dd <free+0x214>
  801fee:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801ff2:	0f 84 e5 01 00 00    	je     8021dd <free+0x214>
	uint32 index = ugetindex((void*)va);
  801ff8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ffb:	50                   	push   %eax
  801ffc:	e8 9f fb ff ff       	call   801ba0 <ugetindex>
  802001:	83 c4 04             	add    $0x4,%esp
  802004:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802007:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80200a:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  802011:	85 c0                	test   %eax,%eax
  802013:	74 13                	je     802028 <free+0x5f>
		free_block(virtual_address);
  802015:	83 ec 0c             	sub    $0xc,%esp
  802018:	ff 75 08             	pushl  0x8(%ebp)
  80201b:	e8 ae 0e 00 00       	call   802ece <free_block>
  802020:	83 c4 10             	add    $0x10,%esp
		return;
  802023:	e9 b9 01 00 00       	jmp    8021e1 <free+0x218>
	}
	uint32 size = usz[index];
  802028:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80202b:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802032:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  802035:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802038:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  80203b:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802042:	a1 08 50 80 00       	mov    0x805008,%eax
  802047:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80204a:	eb 1b                	jmp    802067 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  80204c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80204f:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802052:	73 1e                	jae    802072 <free+0xa9>
  802054:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802057:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80205a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80205d:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802064:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802067:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  80206e:	75 dc                	jne    80204c <free+0x83>
  802070:	eb 01                	jmp    802073 <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  802072:	90                   	nop
	}
	uaddgap(insertidx, cur);
  802073:	83 ec 08             	sub    $0x8,%esp
  802076:	ff 75 e0             	pushl  -0x20(%ebp)
  802079:	ff 75 f0             	pushl  -0x10(%ebp)
  80207c:	e8 ea fb ff ff       	call   801c6b <uaddgap>
  802081:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  802084:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802087:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80208e:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802091:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802094:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  80209b:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  80209e:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8020a5:	74 55                	je     8020fc <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8020a7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020aa:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020b1:	c1 e8 0c             	shr    $0xc,%eax
  8020b4:	89 c2                	mov    %eax,%edx
  8020b6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020b9:	01 d0                	add    %edx,%eax
  8020bb:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8020be:	75 3c                	jne    8020fc <free+0x133>
			usz[cur] += usz[nxt];
  8020c0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020c3:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  8020ca:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020cd:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020d4:	01 c2                	add    %eax,%edx
  8020d6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020d9:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  8020e0:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020e3:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8020ea:	00 00 00 00 
			uremgap(nxt);
  8020ee:	83 ec 0c             	sub    $0xc,%esp
  8020f1:	ff 75 dc             	pushl  -0x24(%ebp)
  8020f4:	e8 d6 fa ff ff       	call   801bcf <uremgap>
  8020f9:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8020fc:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  802103:	74 5b                	je     802160 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  802105:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802108:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80210f:	c1 e8 0c             	shr    $0xc,%eax
  802112:	89 c2                	mov    %eax,%edx
  802114:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802117:	01 d0                	add    %edx,%eax
  802119:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80211c:	75 42                	jne    802160 <free+0x197>
			usz[prv] += usz[cur];
  80211e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802121:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802128:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80212b:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802132:	01 c2                	add    %eax,%edx
  802134:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802137:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  80213e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802141:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802148:	00 00 00 00 
			uremgap(cur);
  80214c:	83 ec 0c             	sub    $0xc,%esp
  80214f:	ff 75 e0             	pushl  -0x20(%ebp)
  802152:	e8 78 fa ff ff       	call   801bcf <uremgap>
  802157:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  80215a:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80215d:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802160:	83 ec 08             	sub    $0x8,%esp
  802163:	ff 75 e4             	pushl  -0x1c(%ebp)
  802166:	ff 75 ec             	pushl  -0x14(%ebp)
  802169:	e8 b8 07 00 00       	call   802926 <sys_free_user_mem>
  80216e:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802171:	eb 5c                	jmp    8021cf <free+0x206>
		uint32 tmp = ULastGap;
  802173:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802178:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  80217b:	83 ec 0c             	sub    $0xc,%esp
  80217e:	ff 75 d4             	pushl  -0x2c(%ebp)
  802181:	e8 39 fa ff ff       	call   801bbf <ugetaddr>
  802186:	83 c4 10             	add    $0x10,%esp
  802189:	89 c2                	mov    %eax,%edx
  80218b:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80218e:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802195:	01 c2                	add    %eax,%edx
  802197:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80219c:	39 c2                	cmp    %eax,%edx
  80219e:	75 40                	jne    8021e0 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8021a0:	83 ec 0c             	sub    $0xc,%esp
  8021a3:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021a6:	e8 14 fa ff ff       	call   801bbf <ugetaddr>
  8021ab:	83 c4 10             	add    $0x10,%esp
  8021ae:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8021b3:	83 ec 0c             	sub    $0xc,%esp
  8021b6:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021b9:	e8 11 fa ff ff       	call   801bcf <uremgap>
  8021be:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8021c1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021c4:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8021cb:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8021cf:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8021d4:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8021d9:	75 98                	jne    802173 <free+0x1aa>
  8021db:	eb 04                	jmp    8021e1 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8021dd:	90                   	nop
  8021de:	eb 01                	jmp    8021e1 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8021e0:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8021e1:	c9                   	leave  
  8021e2:	c3                   	ret    

008021e3 <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8021e3:	55                   	push   %ebp
  8021e4:	89 e5                	mov    %esp,%ebp
  8021e6:	83 ec 38             	sub    $0x38,%esp
  8021e9:	8b 45 10             	mov    0x10(%ebp),%eax
  8021ec:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8021ef:	e8 6d f9 ff ff       	call   801b61 <uheap_init>
	if (size == 0) return NULL ;
  8021f4:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8021f8:	75 0a                	jne    802204 <smalloc+0x21>
  8021fa:	b8 00 00 00 00       	mov    $0x0,%eax
  8021ff:	e9 93 00 00 00       	jmp    802297 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  802204:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  80220b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80220e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802211:	01 d0                	add    %edx,%eax
  802213:	48                   	dec    %eax
  802214:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802217:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80221a:	ba 00 00 00 00       	mov    $0x0,%edx
  80221f:	f7 75 f4             	divl   -0xc(%ebp)
  802222:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802225:	29 d0                	sub    %edx,%eax
  802227:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  80222a:	83 ec 0c             	sub    $0xc,%esp
  80222d:	ff 75 ec             	pushl  -0x14(%ebp)
  802230:	e8 4a fb ff ff       	call   801d7f <malloc>
  802235:	83 c4 10             	add    $0x10,%esp
  802238:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80223b:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80223f:	75 07                	jne    802248 <smalloc+0x65>
  802241:	b8 00 00 00 00       	mov    $0x0,%eax
  802246:	eb 4f                	jmp    802297 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802248:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  80224c:	ff 75 e8             	pushl  -0x18(%ebp)
  80224f:	50                   	push   %eax
  802250:	ff 75 0c             	pushl  0xc(%ebp)
  802253:	ff 75 08             	pushl  0x8(%ebp)
  802256:	e8 87 03 00 00       	call   8025e2 <sys_create_shared_object>
  80225b:	83 c4 10             	add    $0x10,%esp
  80225e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  802261:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802265:	7f 15                	jg     80227c <smalloc+0x99>
		free(va);
  802267:	83 ec 0c             	sub    $0xc,%esp
  80226a:	ff 75 e8             	pushl  -0x18(%ebp)
  80226d:	e8 57 fd ff ff       	call   801fc9 <free>
  802272:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802275:	b8 00 00 00 00       	mov    $0x0,%eax
  80227a:	eb 1b                	jmp    802297 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  80227c:	83 ec 0c             	sub    $0xc,%esp
  80227f:	ff 75 e8             	pushl  -0x18(%ebp)
  802282:	e8 19 f9 ff ff       	call   801ba0 <ugetindex>
  802287:	83 c4 10             	add    $0x10,%esp
  80228a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  80228d:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  802294:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802297:	c9                   	leave  
  802298:	c3                   	ret    

00802299 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802299:	55                   	push   %ebp
  80229a:	89 e5                	mov    %esp,%ebp
  80229c:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80229f:	e8 bd f8 ff ff       	call   801b61 <uheap_init>
	//==============================================================
	int size = 0;
  8022a4:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8022ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8022ae:	83 ec 04             	sub    $0x4,%esp
  8022b1:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8022b4:	52                   	push   %edx
  8022b5:	ff 75 0c             	pushl  0xc(%ebp)
  8022b8:	50                   	push   %eax
  8022b9:	e8 4e 03 00 00       	call   80260c <sys_get_share_info>
  8022be:	83 c4 10             	add    $0x10,%esp
  8022c1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  8022c4:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8022c8:	7f 0a                	jg     8022d4 <sget+0x3b>
  8022ca:	b8 00 00 00 00       	mov    $0x0,%eax
  8022cf:	e9 91 00 00 00       	jmp    802365 <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  8022d4:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8022db:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022de:	89 c2                	mov    %eax,%edx
  8022e0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022e3:	01 d0                	add    %edx,%eax
  8022e5:	48                   	dec    %eax
  8022e6:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8022e9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022ec:	ba 00 00 00 00       	mov    $0x0,%edx
  8022f1:	f7 75 f0             	divl   -0x10(%ebp)
  8022f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022f7:	29 d0                	sub    %edx,%eax
  8022f9:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8022fc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022ff:	83 ec 0c             	sub    $0xc,%esp
  802302:	50                   	push   %eax
  802303:	e8 77 fa ff ff       	call   801d7f <malloc>
  802308:	83 c4 10             	add    $0x10,%esp
  80230b:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  80230e:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802312:	75 07                	jne    80231b <sget+0x82>
  802314:	b8 00 00 00 00       	mov    $0x0,%eax
  802319:	eb 4a                	jmp    802365 <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  80231b:	83 ec 08             	sub    $0x8,%esp
  80231e:	ff 75 e8             	pushl  -0x18(%ebp)
  802321:	ff 75 f4             	pushl  -0xc(%ebp)
  802324:	e8 01 03 00 00       	call   80262a <sys_get_shared_object>
  802329:	83 c4 10             	add    $0x10,%esp
  80232c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  80232f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802333:	74 15                	je     80234a <sget+0xb1>
		free(va);
  802335:	83 ec 0c             	sub    $0xc,%esp
  802338:	ff 75 e8             	pushl  -0x18(%ebp)
  80233b:	e8 89 fc ff ff       	call   801fc9 <free>
  802340:	83 c4 10             	add    $0x10,%esp
		return NULL;
  802343:	b8 00 00 00 00       	mov    $0x0,%eax
  802348:	eb 1b                	jmp    802365 <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  80234a:	83 ec 0c             	sub    $0xc,%esp
  80234d:	ff 75 e8             	pushl  -0x18(%ebp)
  802350:	e8 4b f8 ff ff       	call   801ba0 <ugetindex>
  802355:	83 c4 10             	add    $0x10,%esp
  802358:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80235b:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  802362:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802365:	c9                   	leave  
  802366:	c3                   	ret    

00802367 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802367:	55                   	push   %ebp
  802368:	89 e5                	mov    %esp,%ebp
  80236a:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  80236d:	8b 45 08             	mov    0x8(%ebp),%eax
  802370:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  802373:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802376:	85 c0                	test   %eax,%eax
  802378:	79 6b                	jns    8023e5 <sfree+0x7e>
  80237a:	a1 4c 50 80 00       	mov    0x80504c,%eax
  80237f:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  802382:	73 61                	jae    8023e5 <sfree+0x7e>
  802384:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802387:	25 ff 0f 00 00       	and    $0xfff,%eax
  80238c:	85 c0                	test   %eax,%eax
  80238e:	75 55                	jne    8023e5 <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  802390:	ff 75 08             	pushl  0x8(%ebp)
  802393:	e8 08 f8 ff ff       	call   801ba0 <ugetindex>
  802398:	83 c4 04             	add    $0x4,%esp
  80239b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  80239e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023a1:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8023a8:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8023ab:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8023af:	74 37                	je     8023e8 <sfree+0x81>
  8023b1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023b4:	83 ec 08             	sub    $0x8,%esp
  8023b7:	ff 75 08             	pushl  0x8(%ebp)
  8023ba:	50                   	push   %eax
  8023bb:	e8 87 02 00 00       	call   802647 <sys_delete_shared_object>
  8023c0:	83 c4 10             	add    $0x10,%esp
  8023c3:	85 c0                	test   %eax,%eax
  8023c5:	75 21                	jne    8023e8 <sfree+0x81>
	Shared_ID[i]=0;
  8023c7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023ca:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8023d1:	00 00 00 00 
	free(virtual_address);
  8023d5:	83 ec 0c             	sub    $0xc,%esp
  8023d8:	ff 75 08             	pushl  0x8(%ebp)
  8023db:	e8 e9 fb ff ff       	call   801fc9 <free>
  8023e0:	83 c4 10             	add    $0x10,%esp
  8023e3:	eb 04                	jmp    8023e9 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8023e5:	90                   	nop
  8023e6:	eb 01                	jmp    8023e9 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8023e8:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  8023e9:	c9                   	leave  
  8023ea:	c3                   	ret    

008023eb <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8023eb:	55                   	push   %ebp
  8023ec:	89 e5                	mov    %esp,%ebp
  8023ee:	57                   	push   %edi
  8023ef:	56                   	push   %esi
  8023f0:	53                   	push   %ebx
  8023f1:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8023f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023fa:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8023fd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802400:	8b 7d 18             	mov    0x18(%ebp),%edi
  802403:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802406:	cd 30                	int    $0x30
  802408:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  80240b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80240e:	83 c4 10             	add    $0x10,%esp
  802411:	5b                   	pop    %ebx
  802412:	5e                   	pop    %esi
  802413:	5f                   	pop    %edi
  802414:	5d                   	pop    %ebp
  802415:	c3                   	ret    

00802416 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802416:	55                   	push   %ebp
  802417:	89 e5                	mov    %esp,%ebp
  802419:	83 ec 04             	sub    $0x4,%esp
  80241c:	8b 45 10             	mov    0x10(%ebp),%eax
  80241f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802422:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802425:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802429:	8b 45 08             	mov    0x8(%ebp),%eax
  80242c:	6a 00                	push   $0x0
  80242e:	51                   	push   %ecx
  80242f:	52                   	push   %edx
  802430:	ff 75 0c             	pushl  0xc(%ebp)
  802433:	50                   	push   %eax
  802434:	6a 00                	push   $0x0
  802436:	e8 b0 ff ff ff       	call   8023eb <syscall>
  80243b:	83 c4 18             	add    $0x18,%esp
}
  80243e:	90                   	nop
  80243f:	c9                   	leave  
  802440:	c3                   	ret    

00802441 <sys_cgetc>:

int
sys_cgetc(void)
{
  802441:	55                   	push   %ebp
  802442:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802444:	6a 00                	push   $0x0
  802446:	6a 00                	push   $0x0
  802448:	6a 00                	push   $0x0
  80244a:	6a 00                	push   $0x0
  80244c:	6a 00                	push   $0x0
  80244e:	6a 02                	push   $0x2
  802450:	e8 96 ff ff ff       	call   8023eb <syscall>
  802455:	83 c4 18             	add    $0x18,%esp
}
  802458:	c9                   	leave  
  802459:	c3                   	ret    

0080245a <sys_lock_cons>:

void sys_lock_cons(void)
{
  80245a:	55                   	push   %ebp
  80245b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80245d:	6a 00                	push   $0x0
  80245f:	6a 00                	push   $0x0
  802461:	6a 00                	push   $0x0
  802463:	6a 00                	push   $0x0
  802465:	6a 00                	push   $0x0
  802467:	6a 03                	push   $0x3
  802469:	e8 7d ff ff ff       	call   8023eb <syscall>
  80246e:	83 c4 18             	add    $0x18,%esp
}
  802471:	90                   	nop
  802472:	c9                   	leave  
  802473:	c3                   	ret    

00802474 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  802474:	55                   	push   %ebp
  802475:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802477:	6a 00                	push   $0x0
  802479:	6a 00                	push   $0x0
  80247b:	6a 00                	push   $0x0
  80247d:	6a 00                	push   $0x0
  80247f:	6a 00                	push   $0x0
  802481:	6a 04                	push   $0x4
  802483:	e8 63 ff ff ff       	call   8023eb <syscall>
  802488:	83 c4 18             	add    $0x18,%esp
}
  80248b:	90                   	nop
  80248c:	c9                   	leave  
  80248d:	c3                   	ret    

0080248e <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  80248e:	55                   	push   %ebp
  80248f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  802491:	8b 55 0c             	mov    0xc(%ebp),%edx
  802494:	8b 45 08             	mov    0x8(%ebp),%eax
  802497:	6a 00                	push   $0x0
  802499:	6a 00                	push   $0x0
  80249b:	6a 00                	push   $0x0
  80249d:	52                   	push   %edx
  80249e:	50                   	push   %eax
  80249f:	6a 08                	push   $0x8
  8024a1:	e8 45 ff ff ff       	call   8023eb <syscall>
  8024a6:	83 c4 18             	add    $0x18,%esp
}
  8024a9:	c9                   	leave  
  8024aa:	c3                   	ret    

008024ab <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8024ab:	55                   	push   %ebp
  8024ac:	89 e5                	mov    %esp,%ebp
  8024ae:	56                   	push   %esi
  8024af:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8024b0:	8b 75 18             	mov    0x18(%ebp),%esi
  8024b3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8024b6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024b9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8024bf:	56                   	push   %esi
  8024c0:	53                   	push   %ebx
  8024c1:	51                   	push   %ecx
  8024c2:	52                   	push   %edx
  8024c3:	50                   	push   %eax
  8024c4:	6a 09                	push   $0x9
  8024c6:	e8 20 ff ff ff       	call   8023eb <syscall>
  8024cb:	83 c4 18             	add    $0x18,%esp
}
  8024ce:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8024d1:	5b                   	pop    %ebx
  8024d2:	5e                   	pop    %esi
  8024d3:	5d                   	pop    %ebp
  8024d4:	c3                   	ret    

008024d5 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8024d5:	55                   	push   %ebp
  8024d6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8024d8:	6a 00                	push   $0x0
  8024da:	6a 00                	push   $0x0
  8024dc:	6a 00                	push   $0x0
  8024de:	6a 00                	push   $0x0
  8024e0:	ff 75 08             	pushl  0x8(%ebp)
  8024e3:	6a 0a                	push   $0xa
  8024e5:	e8 01 ff ff ff       	call   8023eb <syscall>
  8024ea:	83 c4 18             	add    $0x18,%esp
}
  8024ed:	c9                   	leave  
  8024ee:	c3                   	ret    

008024ef <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8024ef:	55                   	push   %ebp
  8024f0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8024f2:	6a 00                	push   $0x0
  8024f4:	6a 00                	push   $0x0
  8024f6:	6a 00                	push   $0x0
  8024f8:	ff 75 0c             	pushl  0xc(%ebp)
  8024fb:	ff 75 08             	pushl  0x8(%ebp)
  8024fe:	6a 0b                	push   $0xb
  802500:	e8 e6 fe ff ff       	call   8023eb <syscall>
  802505:	83 c4 18             	add    $0x18,%esp
}
  802508:	c9                   	leave  
  802509:	c3                   	ret    

0080250a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  80250a:	55                   	push   %ebp
  80250b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80250d:	6a 00                	push   $0x0
  80250f:	6a 00                	push   $0x0
  802511:	6a 00                	push   $0x0
  802513:	6a 00                	push   $0x0
  802515:	6a 00                	push   $0x0
  802517:	6a 0c                	push   $0xc
  802519:	e8 cd fe ff ff       	call   8023eb <syscall>
  80251e:	83 c4 18             	add    $0x18,%esp
}
  802521:	c9                   	leave  
  802522:	c3                   	ret    

00802523 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802523:	55                   	push   %ebp
  802524:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802526:	6a 00                	push   $0x0
  802528:	6a 00                	push   $0x0
  80252a:	6a 00                	push   $0x0
  80252c:	6a 00                	push   $0x0
  80252e:	6a 00                	push   $0x0
  802530:	6a 0d                	push   $0xd
  802532:	e8 b4 fe ff ff       	call   8023eb <syscall>
  802537:	83 c4 18             	add    $0x18,%esp
}
  80253a:	c9                   	leave  
  80253b:	c3                   	ret    

0080253c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  80253c:	55                   	push   %ebp
  80253d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80253f:	6a 00                	push   $0x0
  802541:	6a 00                	push   $0x0
  802543:	6a 00                	push   $0x0
  802545:	6a 00                	push   $0x0
  802547:	6a 00                	push   $0x0
  802549:	6a 0e                	push   $0xe
  80254b:	e8 9b fe ff ff       	call   8023eb <syscall>
  802550:	83 c4 18             	add    $0x18,%esp
}
  802553:	c9                   	leave  
  802554:	c3                   	ret    

00802555 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802555:	55                   	push   %ebp
  802556:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802558:	6a 00                	push   $0x0
  80255a:	6a 00                	push   $0x0
  80255c:	6a 00                	push   $0x0
  80255e:	6a 00                	push   $0x0
  802560:	6a 00                	push   $0x0
  802562:	6a 0f                	push   $0xf
  802564:	e8 82 fe ff ff       	call   8023eb <syscall>
  802569:	83 c4 18             	add    $0x18,%esp
}
  80256c:	c9                   	leave  
  80256d:	c3                   	ret    

0080256e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  80256e:	55                   	push   %ebp
  80256f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  802571:	6a 00                	push   $0x0
  802573:	6a 00                	push   $0x0
  802575:	6a 00                	push   $0x0
  802577:	6a 00                	push   $0x0
  802579:	ff 75 08             	pushl  0x8(%ebp)
  80257c:	6a 10                	push   $0x10
  80257e:	e8 68 fe ff ff       	call   8023eb <syscall>
  802583:	83 c4 18             	add    $0x18,%esp
}
  802586:	c9                   	leave  
  802587:	c3                   	ret    

00802588 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802588:	55                   	push   %ebp
  802589:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  80258b:	6a 00                	push   $0x0
  80258d:	6a 00                	push   $0x0
  80258f:	6a 00                	push   $0x0
  802591:	6a 00                	push   $0x0
  802593:	6a 00                	push   $0x0
  802595:	6a 11                	push   $0x11
  802597:	e8 4f fe ff ff       	call   8023eb <syscall>
  80259c:	83 c4 18             	add    $0x18,%esp
}
  80259f:	90                   	nop
  8025a0:	c9                   	leave  
  8025a1:	c3                   	ret    

008025a2 <sys_cputc>:

void
sys_cputc(const char c)
{
  8025a2:	55                   	push   %ebp
  8025a3:	89 e5                	mov    %esp,%ebp
  8025a5:	83 ec 04             	sub    $0x4,%esp
  8025a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ab:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8025ae:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025b2:	6a 00                	push   $0x0
  8025b4:	6a 00                	push   $0x0
  8025b6:	6a 00                	push   $0x0
  8025b8:	6a 00                	push   $0x0
  8025ba:	50                   	push   %eax
  8025bb:	6a 01                	push   $0x1
  8025bd:	e8 29 fe ff ff       	call   8023eb <syscall>
  8025c2:	83 c4 18             	add    $0x18,%esp
}
  8025c5:	90                   	nop
  8025c6:	c9                   	leave  
  8025c7:	c3                   	ret    

008025c8 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8025c8:	55                   	push   %ebp
  8025c9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8025cb:	6a 00                	push   $0x0
  8025cd:	6a 00                	push   $0x0
  8025cf:	6a 00                	push   $0x0
  8025d1:	6a 00                	push   $0x0
  8025d3:	6a 00                	push   $0x0
  8025d5:	6a 14                	push   $0x14
  8025d7:	e8 0f fe ff ff       	call   8023eb <syscall>
  8025dc:	83 c4 18             	add    $0x18,%esp
}
  8025df:	90                   	nop
  8025e0:	c9                   	leave  
  8025e1:	c3                   	ret    

008025e2 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8025e2:	55                   	push   %ebp
  8025e3:	89 e5                	mov    %esp,%ebp
  8025e5:	83 ec 04             	sub    $0x4,%esp
  8025e8:	8b 45 10             	mov    0x10(%ebp),%eax
  8025eb:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8025ee:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8025f1:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8025f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8025f8:	6a 00                	push   $0x0
  8025fa:	51                   	push   %ecx
  8025fb:	52                   	push   %edx
  8025fc:	ff 75 0c             	pushl  0xc(%ebp)
  8025ff:	50                   	push   %eax
  802600:	6a 15                	push   $0x15
  802602:	e8 e4 fd ff ff       	call   8023eb <syscall>
  802607:	83 c4 18             	add    $0x18,%esp
}
  80260a:	c9                   	leave  
  80260b:	c3                   	ret    

0080260c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  80260c:	55                   	push   %ebp
  80260d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80260f:	8b 55 10             	mov    0x10(%ebp),%edx
  802612:	8b 45 0c             	mov    0xc(%ebp),%eax
  802615:	6a 00                	push   $0x0
  802617:	6a 00                	push   $0x0
  802619:	52                   	push   %edx
  80261a:	50                   	push   %eax
  80261b:	ff 75 08             	pushl  0x8(%ebp)
  80261e:	6a 16                	push   $0x16
  802620:	e8 c6 fd ff ff       	call   8023eb <syscall>
  802625:	83 c4 18             	add    $0x18,%esp
}
  802628:	c9                   	leave  
  802629:	c3                   	ret    

0080262a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  80262a:	55                   	push   %ebp
  80262b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80262d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802630:	8b 45 08             	mov    0x8(%ebp),%eax
  802633:	6a 00                	push   $0x0
  802635:	6a 00                	push   $0x0
  802637:	6a 00                	push   $0x0
  802639:	52                   	push   %edx
  80263a:	50                   	push   %eax
  80263b:	6a 17                	push   $0x17
  80263d:	e8 a9 fd ff ff       	call   8023eb <syscall>
  802642:	83 c4 18             	add    $0x18,%esp
}
  802645:	c9                   	leave  
  802646:	c3                   	ret    

00802647 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802647:	55                   	push   %ebp
  802648:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80264a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80264d:	8b 45 08             	mov    0x8(%ebp),%eax
  802650:	6a 00                	push   $0x0
  802652:	6a 00                	push   $0x0
  802654:	6a 00                	push   $0x0
  802656:	52                   	push   %edx
  802657:	50                   	push   %eax
  802658:	6a 18                	push   $0x18
  80265a:	e8 8c fd ff ff       	call   8023eb <syscall>
  80265f:	83 c4 18             	add    $0x18,%esp
}
  802662:	c9                   	leave  
  802663:	c3                   	ret    

00802664 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  802664:	55                   	push   %ebp
  802665:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802667:	8b 45 08             	mov    0x8(%ebp),%eax
  80266a:	6a 00                	push   $0x0
  80266c:	ff 75 14             	pushl  0x14(%ebp)
  80266f:	ff 75 10             	pushl  0x10(%ebp)
  802672:	ff 75 0c             	pushl  0xc(%ebp)
  802675:	50                   	push   %eax
  802676:	6a 19                	push   $0x19
  802678:	e8 6e fd ff ff       	call   8023eb <syscall>
  80267d:	83 c4 18             	add    $0x18,%esp
}
  802680:	c9                   	leave  
  802681:	c3                   	ret    

00802682 <sys_run_env>:

void sys_run_env(int32 envId)
{
  802682:	55                   	push   %ebp
  802683:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  802685:	8b 45 08             	mov    0x8(%ebp),%eax
  802688:	6a 00                	push   $0x0
  80268a:	6a 00                	push   $0x0
  80268c:	6a 00                	push   $0x0
  80268e:	6a 00                	push   $0x0
  802690:	50                   	push   %eax
  802691:	6a 1a                	push   $0x1a
  802693:	e8 53 fd ff ff       	call   8023eb <syscall>
  802698:	83 c4 18             	add    $0x18,%esp
}
  80269b:	90                   	nop
  80269c:	c9                   	leave  
  80269d:	c3                   	ret    

0080269e <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  80269e:	55                   	push   %ebp
  80269f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8026a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a4:	6a 00                	push   $0x0
  8026a6:	6a 00                	push   $0x0
  8026a8:	6a 00                	push   $0x0
  8026aa:	6a 00                	push   $0x0
  8026ac:	50                   	push   %eax
  8026ad:	6a 1b                	push   $0x1b
  8026af:	e8 37 fd ff ff       	call   8023eb <syscall>
  8026b4:	83 c4 18             	add    $0x18,%esp
}
  8026b7:	c9                   	leave  
  8026b8:	c3                   	ret    

008026b9 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8026b9:	55                   	push   %ebp
  8026ba:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8026bc:	6a 00                	push   $0x0
  8026be:	6a 00                	push   $0x0
  8026c0:	6a 00                	push   $0x0
  8026c2:	6a 00                	push   $0x0
  8026c4:	6a 00                	push   $0x0
  8026c6:	6a 05                	push   $0x5
  8026c8:	e8 1e fd ff ff       	call   8023eb <syscall>
  8026cd:	83 c4 18             	add    $0x18,%esp
}
  8026d0:	c9                   	leave  
  8026d1:	c3                   	ret    

008026d2 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8026d2:	55                   	push   %ebp
  8026d3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8026d5:	6a 00                	push   $0x0
  8026d7:	6a 00                	push   $0x0
  8026d9:	6a 00                	push   $0x0
  8026db:	6a 00                	push   $0x0
  8026dd:	6a 00                	push   $0x0
  8026df:	6a 06                	push   $0x6
  8026e1:	e8 05 fd ff ff       	call   8023eb <syscall>
  8026e6:	83 c4 18             	add    $0x18,%esp
}
  8026e9:	c9                   	leave  
  8026ea:	c3                   	ret    

008026eb <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8026eb:	55                   	push   %ebp
  8026ec:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8026ee:	6a 00                	push   $0x0
  8026f0:	6a 00                	push   $0x0
  8026f2:	6a 00                	push   $0x0
  8026f4:	6a 00                	push   $0x0
  8026f6:	6a 00                	push   $0x0
  8026f8:	6a 07                	push   $0x7
  8026fa:	e8 ec fc ff ff       	call   8023eb <syscall>
  8026ff:	83 c4 18             	add    $0x18,%esp
}
  802702:	c9                   	leave  
  802703:	c3                   	ret    

00802704 <sys_exit_env>:


void sys_exit_env(void)
{
  802704:	55                   	push   %ebp
  802705:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802707:	6a 00                	push   $0x0
  802709:	6a 00                	push   $0x0
  80270b:	6a 00                	push   $0x0
  80270d:	6a 00                	push   $0x0
  80270f:	6a 00                	push   $0x0
  802711:	6a 1c                	push   $0x1c
  802713:	e8 d3 fc ff ff       	call   8023eb <syscall>
  802718:	83 c4 18             	add    $0x18,%esp
}
  80271b:	90                   	nop
  80271c:	c9                   	leave  
  80271d:	c3                   	ret    

0080271e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80271e:	55                   	push   %ebp
  80271f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802721:	6a 00                	push   $0x0
  802723:	6a 00                	push   $0x0
  802725:	ff 75 10             	pushl  0x10(%ebp)
  802728:	ff 75 0c             	pushl  0xc(%ebp)
  80272b:	ff 75 08             	pushl  0x8(%ebp)
  80272e:	6a 13                	push   $0x13
  802730:	e8 b6 fc ff ff       	call   8023eb <syscall>
  802735:	83 c4 18             	add    $0x18,%esp
	return ;
  802738:	90                   	nop
}
  802739:	c9                   	leave  
  80273a:	c3                   	ret    

0080273b <sys_rcr2>:
uint32 sys_rcr2()
{
  80273b:	55                   	push   %ebp
  80273c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80273e:	6a 00                	push   $0x0
  802740:	6a 00                	push   $0x0
  802742:	6a 00                	push   $0x0
  802744:	6a 00                	push   $0x0
  802746:	6a 00                	push   $0x0
  802748:	6a 1e                	push   $0x1e
  80274a:	e8 9c fc ff ff       	call   8023eb <syscall>
  80274f:	83 c4 18             	add    $0x18,%esp
}
  802752:	c9                   	leave  
  802753:	c3                   	ret    

00802754 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802754:	55                   	push   %ebp
  802755:	89 e5                	mov    %esp,%ebp
  802757:	83 ec 04             	sub    $0x4,%esp
  80275a:	8b 45 08             	mov    0x8(%ebp),%eax
  80275d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802760:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  802764:	6a 00                	push   $0x0
  802766:	6a 00                	push   $0x0
  802768:	6a 00                	push   $0x0
  80276a:	6a 00                	push   $0x0
  80276c:	50                   	push   %eax
  80276d:	6a 1f                	push   $0x1f
  80276f:	e8 77 fc ff ff       	call   8023eb <syscall>
  802774:	83 c4 18             	add    $0x18,%esp
	return ;
  802777:	90                   	nop
}
  802778:	c9                   	leave  
  802779:	c3                   	ret    

0080277a <rsttst>:
void rsttst()
{
  80277a:	55                   	push   %ebp
  80277b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  80277d:	6a 00                	push   $0x0
  80277f:	6a 00                	push   $0x0
  802781:	6a 00                	push   $0x0
  802783:	6a 00                	push   $0x0
  802785:	6a 00                	push   $0x0
  802787:	6a 21                	push   $0x21
  802789:	e8 5d fc ff ff       	call   8023eb <syscall>
  80278e:	83 c4 18             	add    $0x18,%esp
	return ;
  802791:	90                   	nop
}
  802792:	c9                   	leave  
  802793:	c3                   	ret    

00802794 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  802794:	55                   	push   %ebp
  802795:	89 e5                	mov    %esp,%ebp
  802797:	83 ec 04             	sub    $0x4,%esp
  80279a:	8b 45 14             	mov    0x14(%ebp),%eax
  80279d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8027a0:	8b 55 18             	mov    0x18(%ebp),%edx
  8027a3:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027a7:	52                   	push   %edx
  8027a8:	50                   	push   %eax
  8027a9:	ff 75 10             	pushl  0x10(%ebp)
  8027ac:	ff 75 0c             	pushl  0xc(%ebp)
  8027af:	ff 75 08             	pushl  0x8(%ebp)
  8027b2:	6a 20                	push   $0x20
  8027b4:	e8 32 fc ff ff       	call   8023eb <syscall>
  8027b9:	83 c4 18             	add    $0x18,%esp
	return ;
  8027bc:	90                   	nop
}
  8027bd:	c9                   	leave  
  8027be:	c3                   	ret    

008027bf <chktst>:
void chktst(uint32 n)
{
  8027bf:	55                   	push   %ebp
  8027c0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8027c2:	6a 00                	push   $0x0
  8027c4:	6a 00                	push   $0x0
  8027c6:	6a 00                	push   $0x0
  8027c8:	6a 00                	push   $0x0
  8027ca:	ff 75 08             	pushl  0x8(%ebp)
  8027cd:	6a 22                	push   $0x22
  8027cf:	e8 17 fc ff ff       	call   8023eb <syscall>
  8027d4:	83 c4 18             	add    $0x18,%esp
	return ;
  8027d7:	90                   	nop
}
  8027d8:	c9                   	leave  
  8027d9:	c3                   	ret    

008027da <inctst>:

void inctst()
{
  8027da:	55                   	push   %ebp
  8027db:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8027dd:	6a 00                	push   $0x0
  8027df:	6a 00                	push   $0x0
  8027e1:	6a 00                	push   $0x0
  8027e3:	6a 00                	push   $0x0
  8027e5:	6a 00                	push   $0x0
  8027e7:	6a 23                	push   $0x23
  8027e9:	e8 fd fb ff ff       	call   8023eb <syscall>
  8027ee:	83 c4 18             	add    $0x18,%esp
	return ;
  8027f1:	90                   	nop
}
  8027f2:	c9                   	leave  
  8027f3:	c3                   	ret    

008027f4 <gettst>:
uint32 gettst()
{
  8027f4:	55                   	push   %ebp
  8027f5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8027f7:	6a 00                	push   $0x0
  8027f9:	6a 00                	push   $0x0
  8027fb:	6a 00                	push   $0x0
  8027fd:	6a 00                	push   $0x0
  8027ff:	6a 00                	push   $0x0
  802801:	6a 24                	push   $0x24
  802803:	e8 e3 fb ff ff       	call   8023eb <syscall>
  802808:	83 c4 18             	add    $0x18,%esp
}
  80280b:	c9                   	leave  
  80280c:	c3                   	ret    

0080280d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80280d:	55                   	push   %ebp
  80280e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802810:	6a 00                	push   $0x0
  802812:	6a 00                	push   $0x0
  802814:	6a 00                	push   $0x0
  802816:	6a 00                	push   $0x0
  802818:	6a 00                	push   $0x0
  80281a:	6a 25                	push   $0x25
  80281c:	e8 ca fb ff ff       	call   8023eb <syscall>
  802821:	83 c4 18             	add    $0x18,%esp
  802824:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802829:	a1 48 50 80 00       	mov    0x805048,%eax
}
  80282e:	c9                   	leave  
  80282f:	c3                   	ret    

00802830 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802830:	55                   	push   %ebp
  802831:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802833:	8b 45 08             	mov    0x8(%ebp),%eax
  802836:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  80283b:	6a 00                	push   $0x0
  80283d:	6a 00                	push   $0x0
  80283f:	6a 00                	push   $0x0
  802841:	6a 00                	push   $0x0
  802843:	ff 75 08             	pushl  0x8(%ebp)
  802846:	6a 26                	push   $0x26
  802848:	e8 9e fb ff ff       	call   8023eb <syscall>
  80284d:	83 c4 18             	add    $0x18,%esp
	return ;
  802850:	90                   	nop
}
  802851:	c9                   	leave  
  802852:	c3                   	ret    

00802853 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802853:	55                   	push   %ebp
  802854:	89 e5                	mov    %esp,%ebp
  802856:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802857:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80285a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80285d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802860:	8b 45 08             	mov    0x8(%ebp),%eax
  802863:	6a 00                	push   $0x0
  802865:	53                   	push   %ebx
  802866:	51                   	push   %ecx
  802867:	52                   	push   %edx
  802868:	50                   	push   %eax
  802869:	6a 27                	push   $0x27
  80286b:	e8 7b fb ff ff       	call   8023eb <syscall>
  802870:	83 c4 18             	add    $0x18,%esp
}
  802873:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802876:	c9                   	leave  
  802877:	c3                   	ret    

00802878 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802878:	55                   	push   %ebp
  802879:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  80287b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80287e:	8b 45 08             	mov    0x8(%ebp),%eax
  802881:	6a 00                	push   $0x0
  802883:	6a 00                	push   $0x0
  802885:	6a 00                	push   $0x0
  802887:	52                   	push   %edx
  802888:	50                   	push   %eax
  802889:	6a 28                	push   $0x28
  80288b:	e8 5b fb ff ff       	call   8023eb <syscall>
  802890:	83 c4 18             	add    $0x18,%esp
}
  802893:	c9                   	leave  
  802894:	c3                   	ret    

00802895 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  802895:	55                   	push   %ebp
  802896:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802898:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80289b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80289e:	8b 45 08             	mov    0x8(%ebp),%eax
  8028a1:	6a 00                	push   $0x0
  8028a3:	51                   	push   %ecx
  8028a4:	ff 75 10             	pushl  0x10(%ebp)
  8028a7:	52                   	push   %edx
  8028a8:	50                   	push   %eax
  8028a9:	6a 29                	push   $0x29
  8028ab:	e8 3b fb ff ff       	call   8023eb <syscall>
  8028b0:	83 c4 18             	add    $0x18,%esp
}
  8028b3:	c9                   	leave  
  8028b4:	c3                   	ret    

008028b5 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8028b5:	55                   	push   %ebp
  8028b6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8028b8:	6a 00                	push   $0x0
  8028ba:	6a 00                	push   $0x0
  8028bc:	ff 75 10             	pushl  0x10(%ebp)
  8028bf:	ff 75 0c             	pushl  0xc(%ebp)
  8028c2:	ff 75 08             	pushl  0x8(%ebp)
  8028c5:	6a 12                	push   $0x12
  8028c7:	e8 1f fb ff ff       	call   8023eb <syscall>
  8028cc:	83 c4 18             	add    $0x18,%esp
	return ;
  8028cf:	90                   	nop
}
  8028d0:	c9                   	leave  
  8028d1:	c3                   	ret    

008028d2 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8028d2:	55                   	push   %ebp
  8028d3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8028d5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8028db:	6a 00                	push   $0x0
  8028dd:	6a 00                	push   $0x0
  8028df:	6a 00                	push   $0x0
  8028e1:	52                   	push   %edx
  8028e2:	50                   	push   %eax
  8028e3:	6a 2a                	push   $0x2a
  8028e5:	e8 01 fb ff ff       	call   8023eb <syscall>
  8028ea:	83 c4 18             	add    $0x18,%esp
	return;
  8028ed:	90                   	nop
}
  8028ee:	c9                   	leave  
  8028ef:	c3                   	ret    

008028f0 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8028f0:	55                   	push   %ebp
  8028f1:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8028f3:	6a 00                	push   $0x0
  8028f5:	6a 00                	push   $0x0
  8028f7:	6a 00                	push   $0x0
  8028f9:	6a 00                	push   $0x0
  8028fb:	6a 00                	push   $0x0
  8028fd:	6a 2b                	push   $0x2b
  8028ff:	e8 e7 fa ff ff       	call   8023eb <syscall>
  802904:	83 c4 18             	add    $0x18,%esp
}
  802907:	c9                   	leave  
  802908:	c3                   	ret    

00802909 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802909:	55                   	push   %ebp
  80290a:	89 e5                	mov    %esp,%ebp
  80290c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80290f:	83 ec 04             	sub    $0x4,%esp
  802912:	68 e8 3f 80 00       	push   $0x803fe8
  802917:	68 0a 01 00 00       	push   $0x10a
  80291c:	68 f8 3f 80 00       	push   $0x803ff8
  802921:	e8 88 e0 ff ff       	call   8009ae <_panic>

00802926 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802926:	55                   	push   %ebp
  802927:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802929:	6a 00                	push   $0x0
  80292b:	6a 00                	push   $0x0
  80292d:	6a 00                	push   $0x0
  80292f:	ff 75 0c             	pushl  0xc(%ebp)
  802932:	ff 75 08             	pushl  0x8(%ebp)
  802935:	6a 33                	push   $0x33
  802937:	e8 af fa ff ff       	call   8023eb <syscall>
  80293c:	83 c4 18             	add    $0x18,%esp
	return;
  80293f:	90                   	nop
}
  802940:	c9                   	leave  
  802941:	c3                   	ret    

00802942 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802942:	55                   	push   %ebp
  802943:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802945:	6a 00                	push   $0x0
  802947:	6a 00                	push   $0x0
  802949:	6a 00                	push   $0x0
  80294b:	ff 75 0c             	pushl  0xc(%ebp)
  80294e:	ff 75 08             	pushl  0x8(%ebp)
  802951:	6a 34                	push   $0x34
  802953:	e8 93 fa ff ff       	call   8023eb <syscall>
  802958:	83 c4 18             	add    $0x18,%esp
	return ;
  80295b:	90                   	nop
}
  80295c:	c9                   	leave  
  80295d:	c3                   	ret    

0080295e <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80295e:	55                   	push   %ebp
  80295f:	89 e5                	mov    %esp,%ebp
  802961:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802964:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  80296b:	eb 36                	jmp    8029a3 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  80296d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802970:	c1 e0 04             	shl    $0x4,%eax
  802973:	05 60 50 80 00       	add    $0x805060,%eax
  802978:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80297e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802981:	c1 e0 04             	shl    $0x4,%eax
  802984:	05 64 50 80 00       	add    $0x805064,%eax
  802989:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  80298f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802992:	c1 e0 04             	shl    $0x4,%eax
  802995:	05 6c 50 80 00       	add    $0x80506c,%eax
  80299a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8029a0:	ff 45 fc             	incl   -0x4(%ebp)
  8029a3:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8029a7:	7e c4                	jle    80296d <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8029a9:	90                   	nop
  8029aa:	c9                   	leave  
  8029ab:	c3                   	ret    

008029ac <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8029ac:	55                   	push   %ebp
  8029ad:	89 e5                	mov    %esp,%ebp
  8029af:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029b2:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8029b9:	eb 24                	jmp    8029df <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8029bb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029be:	c1 e0 04             	shl    $0x4,%eax
  8029c1:	05 6c 50 80 00       	add    $0x80506c,%eax
  8029c6:	8b 00                	mov    (%eax),%eax
  8029c8:	83 ec 04             	sub    $0x4,%esp
  8029cb:	50                   	push   %eax
  8029cc:	ff 75 f4             	pushl  -0xc(%ebp)
  8029cf:	68 08 40 80 00       	push   $0x804008
  8029d4:	e8 a3 e2 ff ff       	call   800c7c <cprintf>
  8029d9:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029dc:	ff 45 f4             	incl   -0xc(%ebp)
  8029df:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8029e3:	7e d6                	jle    8029bb <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8029e5:	90                   	nop
  8029e6:	c9                   	leave  
  8029e7:	c3                   	ret    

008029e8 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8029e8:	55                   	push   %ebp
  8029e9:	89 e5                	mov    %esp,%ebp
  8029eb:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8029ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8029f1:	83 e8 0a             	sub    $0xa,%eax
  8029f4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8029f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029fa:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8029fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a00:	8a 00                	mov    (%eax),%al
  802a02:	0f b6 c0             	movzbl %al,%eax
  802a05:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802a08:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a0b:	ba 01 00 00 00       	mov    $0x1,%edx
  802a10:	88 c1                	mov    %al,%cl
  802a12:	d3 e2                	shl    %cl,%edx
  802a14:	89 d0                	mov    %edx,%eax

}
  802a16:	c9                   	leave  
  802a17:	c3                   	ret    

00802a18 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802a18:	55                   	push   %ebp
  802a19:	89 e5                	mov    %esp,%ebp
  802a1b:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802a1e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a22:	75 0a                	jne    802a2e <alloc_block+0x16>
  802a24:	b8 00 00 00 00       	mov    $0x0,%eax
  802a29:	e9 9e 04 00 00       	jmp    802ecc <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802a2e:	8b 45 08             	mov    0x8(%ebp),%eax
  802a31:	83 c0 0a             	add    $0xa,%eax
  802a34:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a37:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802a3e:	eb 1e                	jmp    802a5e <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802a40:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a43:	ba 01 00 00 00       	mov    $0x1,%edx
  802a48:	88 c1                	mov    %al,%cl
  802a4a:	d3 e2                	shl    %cl,%edx
  802a4c:	89 d0                	mov    %edx,%eax
  802a4e:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802a51:	72 08                	jb     802a5b <alloc_block+0x43>
			level=i;
  802a53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a56:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802a59:	eb 09                	jmp    802a64 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a5b:	ff 45 f0             	incl   -0x10(%ebp)
  802a5e:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a62:	7e dc                	jle    802a40 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802a64:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a6b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a6e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802a71:	eb 23                	jmp    802a96 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802a73:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a76:	c1 e0 04             	shl    $0x4,%eax
  802a79:	05 6c 50 80 00       	add    $0x80506c,%eax
  802a7e:	8b 00                	mov    (%eax),%eax
  802a80:	85 c0                	test   %eax,%eax
  802a82:	74 0f                	je     802a93 <alloc_block+0x7b>
			found = 1;
  802a84:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802a8b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a8e:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802a91:	eb 09                	jmp    802a9c <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a93:	ff 45 e4             	incl   -0x1c(%ebp)
  802a96:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802a9a:	7e d7                	jle    802a73 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802a9c:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802aa0:	0f 85 4e 03 00 00    	jne    802df4 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802aa6:	e8 46 f2 ff ff       	call   801cf1 <create_buddy_space>
  802aab:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802aae:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802ab2:	75 0a                	jne    802abe <alloc_block+0xa6>
  802ab4:	b8 00 00 00 00       	mov    $0x0,%eax
  802ab9:	e9 0e 04 00 00       	jmp    802ecc <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802abe:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ac1:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802ac4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ac7:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802aca:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802acd:	05 00 08 00 00       	add    $0x800,%eax
  802ad2:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802ad5:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802ad8:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802adb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ade:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802ae2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ae5:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802ae8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802aeb:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802aef:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802af2:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802af5:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802af9:	75 14                	jne    802b0f <alloc_block+0xf7>
  802afb:	83 ec 04             	sub    $0x4,%esp
  802afe:	68 18 40 80 00       	push   $0x804018
  802b03:	6a 5a                	push   $0x5a
  802b05:	68 3b 40 80 00       	push   $0x80403b
  802b0a:	e8 9f de ff ff       	call   8009ae <_panic>
  802b0f:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802b15:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b18:	89 50 02             	mov    %edx,0x2(%eax)
  802b1b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b1e:	8b 40 02             	mov    0x2(%eax),%eax
  802b21:	85 c0                	test   %eax,%eax
  802b23:	74 0d                	je     802b32 <alloc_block+0x11a>
  802b25:	a1 10 51 80 00       	mov    0x805110,%eax
  802b2a:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802b2d:	89 50 06             	mov    %edx,0x6(%eax)
  802b30:	eb 08                	jmp    802b3a <alloc_block+0x122>
  802b32:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b35:	a3 14 51 80 00       	mov    %eax,0x805114
  802b3a:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b3d:	a3 10 51 80 00       	mov    %eax,0x805110
  802b42:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b45:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b4c:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802b51:	40                   	inc    %eax
  802b52:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802b57:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b5b:	75 14                	jne    802b71 <alloc_block+0x159>
  802b5d:	83 ec 04             	sub    $0x4,%esp
  802b60:	68 18 40 80 00       	push   $0x804018
  802b65:	6a 5b                	push   $0x5b
  802b67:	68 3b 40 80 00       	push   $0x80403b
  802b6c:	e8 3d de ff ff       	call   8009ae <_panic>
  802b71:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802b77:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b7a:	89 50 02             	mov    %edx,0x2(%eax)
  802b7d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b80:	8b 40 02             	mov    0x2(%eax),%eax
  802b83:	85 c0                	test   %eax,%eax
  802b85:	74 0d                	je     802b94 <alloc_block+0x17c>
  802b87:	a1 10 51 80 00       	mov    0x805110,%eax
  802b8c:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802b8f:	89 50 06             	mov    %edx,0x6(%eax)
  802b92:	eb 08                	jmp    802b9c <alloc_block+0x184>
  802b94:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b97:	a3 14 51 80 00       	mov    %eax,0x805114
  802b9c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b9f:	a3 10 51 80 00       	mov    %eax,0x805110
  802ba4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bae:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802bb3:	40                   	inc    %eax
  802bb4:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802bb9:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802bc0:	e9 2f 02 00 00       	jmp    802df4 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802bc5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bc8:	c1 e0 04             	shl    $0x4,%eax
  802bcb:	05 60 50 80 00       	add    $0x805060,%eax
  802bd0:	8b 00                	mov    (%eax),%eax
  802bd2:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802bd5:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802bd9:	75 14                	jne    802bef <alloc_block+0x1d7>
  802bdb:	83 ec 04             	sub    $0x4,%esp
  802bde:	68 53 40 80 00       	push   $0x804053
  802be3:	6a 62                	push   $0x62
  802be5:	68 3b 40 80 00       	push   $0x80403b
  802bea:	e8 bf dd ff ff       	call   8009ae <_panic>
  802bef:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bf2:	8b 40 02             	mov    0x2(%eax),%eax
  802bf5:	85 c0                	test   %eax,%eax
  802bf7:	74 11                	je     802c0a <alloc_block+0x1f2>
  802bf9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bfc:	8b 40 02             	mov    0x2(%eax),%eax
  802bff:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c02:	8b 52 06             	mov    0x6(%edx),%edx
  802c05:	89 50 06             	mov    %edx,0x6(%eax)
  802c08:	eb 14                	jmp    802c1e <alloc_block+0x206>
  802c0a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c0d:	8b 40 06             	mov    0x6(%eax),%eax
  802c10:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c13:	c1 e2 04             	shl    $0x4,%edx
  802c16:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802c1c:	89 02                	mov    %eax,(%edx)
  802c1e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c21:	8b 40 06             	mov    0x6(%eax),%eax
  802c24:	85 c0                	test   %eax,%eax
  802c26:	74 11                	je     802c39 <alloc_block+0x221>
  802c28:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c2b:	8b 40 06             	mov    0x6(%eax),%eax
  802c2e:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c31:	8b 52 02             	mov    0x2(%edx),%edx
  802c34:	89 50 02             	mov    %edx,0x2(%eax)
  802c37:	eb 14                	jmp    802c4d <alloc_block+0x235>
  802c39:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c3c:	8b 40 02             	mov    0x2(%eax),%eax
  802c3f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c42:	c1 e2 04             	shl    $0x4,%edx
  802c45:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802c4b:	89 02                	mov    %eax,(%edx)
  802c4d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c50:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c57:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c5a:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c61:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c64:	c1 e0 04             	shl    $0x4,%eax
  802c67:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c6c:	8b 00                	mov    (%eax),%eax
  802c6e:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c71:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c74:	c1 e0 04             	shl    $0x4,%eax
  802c77:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c7c:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802c7e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c81:	48                   	dec    %eax
  802c82:	ba 01 00 00 00       	mov    $0x1,%edx
  802c87:	88 c1                	mov    %al,%cl
  802c89:	d3 e2                	shl    %cl,%edx
  802c8b:	89 d0                	mov    %edx,%eax
  802c8d:	89 c2                	mov    %eax,%edx
  802c8f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c92:	31 d0                	xor    %edx,%eax
  802c94:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802c97:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c9a:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802c9d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ca0:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ca3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ca6:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802ca8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cab:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802caf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cb2:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802cb6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cb9:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cbc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cbf:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802cc1:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802cc5:	75 14                	jne    802cdb <alloc_block+0x2c3>
  802cc7:	83 ec 04             	sub    $0x4,%esp
  802cca:	68 18 40 80 00       	push   $0x804018
  802ccf:	6a 69                	push   $0x69
  802cd1:	68 3b 40 80 00       	push   $0x80403b
  802cd6:	e8 d3 dc ff ff       	call   8009ae <_panic>
  802cdb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cde:	48                   	dec    %eax
  802cdf:	c1 e0 04             	shl    $0x4,%eax
  802ce2:	05 60 50 80 00       	add    $0x805060,%eax
  802ce7:	8b 10                	mov    (%eax),%edx
  802ce9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cec:	89 50 02             	mov    %edx,0x2(%eax)
  802cef:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cf2:	8b 40 02             	mov    0x2(%eax),%eax
  802cf5:	85 c0                	test   %eax,%eax
  802cf7:	74 16                	je     802d0f <alloc_block+0x2f7>
  802cf9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cfc:	48                   	dec    %eax
  802cfd:	c1 e0 04             	shl    $0x4,%eax
  802d00:	05 60 50 80 00       	add    $0x805060,%eax
  802d05:	8b 00                	mov    (%eax),%eax
  802d07:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802d0a:	89 50 06             	mov    %edx,0x6(%eax)
  802d0d:	eb 12                	jmp    802d21 <alloc_block+0x309>
  802d0f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d12:	48                   	dec    %eax
  802d13:	c1 e0 04             	shl    $0x4,%eax
  802d16:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802d1c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d1f:	89 02                	mov    %eax,(%edx)
  802d21:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d24:	48                   	dec    %eax
  802d25:	c1 e0 04             	shl    $0x4,%eax
  802d28:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802d2e:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d31:	89 02                	mov    %eax,(%edx)
  802d33:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d36:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d3d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d40:	48                   	dec    %eax
  802d41:	89 c2                	mov    %eax,%edx
  802d43:	c1 e2 04             	shl    $0x4,%edx
  802d46:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802d4c:	8b 12                	mov    (%edx),%edx
  802d4e:	42                   	inc    %edx
  802d4f:	c1 e0 04             	shl    $0x4,%eax
  802d52:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d57:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802d59:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d5d:	75 14                	jne    802d73 <alloc_block+0x35b>
  802d5f:	83 ec 04             	sub    $0x4,%esp
  802d62:	68 18 40 80 00       	push   $0x804018
  802d67:	6a 6a                	push   $0x6a
  802d69:	68 3b 40 80 00       	push   $0x80403b
  802d6e:	e8 3b dc ff ff       	call   8009ae <_panic>
  802d73:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d76:	48                   	dec    %eax
  802d77:	c1 e0 04             	shl    $0x4,%eax
  802d7a:	05 60 50 80 00       	add    $0x805060,%eax
  802d7f:	8b 10                	mov    (%eax),%edx
  802d81:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d84:	89 50 02             	mov    %edx,0x2(%eax)
  802d87:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d8a:	8b 40 02             	mov    0x2(%eax),%eax
  802d8d:	85 c0                	test   %eax,%eax
  802d8f:	74 16                	je     802da7 <alloc_block+0x38f>
  802d91:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d94:	48                   	dec    %eax
  802d95:	c1 e0 04             	shl    $0x4,%eax
  802d98:	05 60 50 80 00       	add    $0x805060,%eax
  802d9d:	8b 00                	mov    (%eax),%eax
  802d9f:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802da2:	89 50 06             	mov    %edx,0x6(%eax)
  802da5:	eb 12                	jmp    802db9 <alloc_block+0x3a1>
  802da7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802daa:	48                   	dec    %eax
  802dab:	c1 e0 04             	shl    $0x4,%eax
  802dae:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802db4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802db7:	89 02                	mov    %eax,(%edx)
  802db9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dbc:	48                   	dec    %eax
  802dbd:	c1 e0 04             	shl    $0x4,%eax
  802dc0:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802dc6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dc9:	89 02                	mov    %eax,(%edx)
  802dcb:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dce:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dd5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dd8:	48                   	dec    %eax
  802dd9:	89 c2                	mov    %eax,%edx
  802ddb:	c1 e2 04             	shl    $0x4,%edx
  802dde:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802de4:	8b 12                	mov    (%edx),%edx
  802de6:	42                   	inc    %edx
  802de7:	c1 e0 04             	shl    $0x4,%eax
  802dea:	05 6c 50 80 00       	add    $0x80506c,%eax
  802def:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802df1:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802df4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802df7:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802dfa:	0f 87 c5 fd ff ff    	ja     802bc5 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802e00:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e03:	c1 e0 04             	shl    $0x4,%eax
  802e06:	05 60 50 80 00       	add    $0x805060,%eax
  802e0b:	8b 00                	mov    (%eax),%eax
  802e0d:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802e10:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802e14:	75 14                	jne    802e2a <alloc_block+0x412>
  802e16:	83 ec 04             	sub    $0x4,%esp
  802e19:	68 53 40 80 00       	push   $0x804053
  802e1e:	6a 6e                	push   $0x6e
  802e20:	68 3b 40 80 00       	push   $0x80403b
  802e25:	e8 84 db ff ff       	call   8009ae <_panic>
  802e2a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e2d:	8b 40 02             	mov    0x2(%eax),%eax
  802e30:	85 c0                	test   %eax,%eax
  802e32:	74 11                	je     802e45 <alloc_block+0x42d>
  802e34:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e37:	8b 40 02             	mov    0x2(%eax),%eax
  802e3a:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e3d:	8b 52 06             	mov    0x6(%edx),%edx
  802e40:	89 50 06             	mov    %edx,0x6(%eax)
  802e43:	eb 14                	jmp    802e59 <alloc_block+0x441>
  802e45:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e48:	8b 40 06             	mov    0x6(%eax),%eax
  802e4b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e4e:	c1 e2 04             	shl    $0x4,%edx
  802e51:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802e57:	89 02                	mov    %eax,(%edx)
  802e59:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e5c:	8b 40 06             	mov    0x6(%eax),%eax
  802e5f:	85 c0                	test   %eax,%eax
  802e61:	74 11                	je     802e74 <alloc_block+0x45c>
  802e63:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e66:	8b 40 06             	mov    0x6(%eax),%eax
  802e69:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e6c:	8b 52 02             	mov    0x2(%edx),%edx
  802e6f:	89 50 02             	mov    %edx,0x2(%eax)
  802e72:	eb 14                	jmp    802e88 <alloc_block+0x470>
  802e74:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e77:	8b 40 02             	mov    0x2(%eax),%eax
  802e7a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e7d:	c1 e2 04             	shl    $0x4,%edx
  802e80:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802e86:	89 02                	mov    %eax,(%edx)
  802e88:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e8b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e92:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e95:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e9c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e9f:	c1 e0 04             	shl    $0x4,%eax
  802ea2:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ea7:	8b 00                	mov    (%eax),%eax
  802ea9:	8d 50 ff             	lea    -0x1(%eax),%edx
  802eac:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eaf:	c1 e0 04             	shl    $0x4,%eax
  802eb2:	05 6c 50 80 00       	add    $0x80506c,%eax
  802eb7:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802eb9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ebc:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802ec0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ec3:	83 c0 0a             	add    $0xa,%eax
  802ec6:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802ec9:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802ecc:	c9                   	leave  
  802ecd:	c3                   	ret    

00802ece <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802ece:	55                   	push   %ebp
  802ecf:	89 e5                	mov    %esp,%ebp
  802ed1:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802ed4:	8b 45 08             	mov    0x8(%ebp),%eax
  802ed7:	83 e8 0a             	sub    $0xa,%eax
  802eda:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802edd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ee0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802ee3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ee6:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802eea:	e9 1a 01 00 00       	jmp    803009 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802eef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ef2:	83 c0 0a             	add    $0xa,%eax
  802ef5:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802ef8:	ff 75 ec             	pushl  -0x14(%ebp)
  802efb:	e8 e8 fa ff ff       	call   8029e8 <get_block_size>
  802f00:	83 c4 04             	add    $0x4,%esp
  802f03:	33 45 f4             	xor    -0xc(%ebp),%eax
  802f06:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802f09:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f0c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802f0f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f12:	8a 40 01             	mov    0x1(%eax),%al
  802f15:	3c 01                	cmp    $0x1,%al
  802f17:	0f 85 f9 00 00 00    	jne    803016 <free_block+0x148>
  802f1d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f20:	8a 10                	mov    (%eax),%dl
  802f22:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f25:	8a 00                	mov    (%eax),%al
  802f27:	38 c2                	cmp    %al,%dl
  802f29:	0f 85 e7 00 00 00    	jne    803016 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802f2f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f32:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f35:	73 06                	jae    802f3d <free_block+0x6f>
  802f37:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f3a:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802f3d:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f41:	75 17                	jne    802f5a <free_block+0x8c>
  802f43:	83 ec 04             	sub    $0x4,%esp
  802f46:	68 53 40 80 00       	push   $0x804053
  802f4b:	68 83 00 00 00       	push   $0x83
  802f50:	68 3b 40 80 00       	push   $0x80403b
  802f55:	e8 54 da ff ff       	call   8009ae <_panic>
  802f5a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f5d:	8b 40 02             	mov    0x2(%eax),%eax
  802f60:	85 c0                	test   %eax,%eax
  802f62:	74 11                	je     802f75 <free_block+0xa7>
  802f64:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f67:	8b 40 02             	mov    0x2(%eax),%eax
  802f6a:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f6d:	8b 52 06             	mov    0x6(%edx),%edx
  802f70:	89 50 06             	mov    %edx,0x6(%eax)
  802f73:	eb 19                	jmp    802f8e <free_block+0xc0>
  802f75:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f78:	8a 00                	mov    (%eax),%al
  802f7a:	0f b6 d0             	movzbl %al,%edx
  802f7d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f80:	8b 40 06             	mov    0x6(%eax),%eax
  802f83:	c1 e2 04             	shl    $0x4,%edx
  802f86:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802f8c:	89 02                	mov    %eax,(%edx)
  802f8e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f91:	8b 40 06             	mov    0x6(%eax),%eax
  802f94:	85 c0                	test   %eax,%eax
  802f96:	74 11                	je     802fa9 <free_block+0xdb>
  802f98:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f9b:	8b 40 06             	mov    0x6(%eax),%eax
  802f9e:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802fa1:	8b 52 02             	mov    0x2(%edx),%edx
  802fa4:	89 50 02             	mov    %edx,0x2(%eax)
  802fa7:	eb 19                	jmp    802fc2 <free_block+0xf4>
  802fa9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fac:	8a 00                	mov    (%eax),%al
  802fae:	0f b6 d0             	movzbl %al,%edx
  802fb1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fb4:	8b 40 02             	mov    0x2(%eax),%eax
  802fb7:	c1 e2 04             	shl    $0x4,%edx
  802fba:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802fc0:	89 02                	mov    %eax,(%edx)
  802fc2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fc5:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802fcc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fcf:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fd6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fd9:	8a 00                	mov    (%eax),%al
  802fdb:	0f b6 c0             	movzbl %al,%eax
  802fde:	89 c2                	mov    %eax,%edx
  802fe0:	c1 e2 04             	shl    $0x4,%edx
  802fe3:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802fe9:	8b 12                	mov    (%edx),%edx
  802feb:	4a                   	dec    %edx
  802fec:	c1 e0 04             	shl    $0x4,%eax
  802fef:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ff4:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802ff6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ff9:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802ffc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fff:	8a 00                	mov    (%eax),%al
  803001:	8d 50 01             	lea    0x1(%eax),%edx
  803004:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803007:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803009:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80300c:	8a 00                	mov    (%eax),%al
  80300e:	3c 0b                	cmp    $0xb,%al
  803010:	0f 86 d9 fe ff ff    	jbe    802eef <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803016:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803019:	8a 00                	mov    (%eax),%al
  80301b:	3c 0b                	cmp    $0xb,%al
  80301d:	76 1c                	jbe    80303b <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  80301f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803022:	83 c0 0a             	add    $0xa,%eax
  803025:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803028:	83 ec 0c             	sub    $0xc,%esp
  80302b:	ff 75 e0             	pushl  -0x20(%ebp)
  80302e:	e8 08 ed ff ff       	call   801d3b <delete_buddy_space>
  803033:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803036:	e9 af 00 00 00       	jmp    8030ea <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  80303b:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  80303f:	75 17                	jne    803058 <free_block+0x18a>
  803041:	83 ec 04             	sub    $0x4,%esp
  803044:	68 18 40 80 00       	push   $0x804018
  803049:	68 8d 00 00 00       	push   $0x8d
  80304e:	68 3b 40 80 00       	push   $0x80403b
  803053:	e8 56 d9 ff ff       	call   8009ae <_panic>
  803058:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80305b:	8a 00                	mov    (%eax),%al
  80305d:	0f b6 c0             	movzbl %al,%eax
  803060:	c1 e0 04             	shl    $0x4,%eax
  803063:	05 60 50 80 00       	add    $0x805060,%eax
  803068:	8b 10                	mov    (%eax),%edx
  80306a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80306d:	89 50 02             	mov    %edx,0x2(%eax)
  803070:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803073:	8b 40 02             	mov    0x2(%eax),%eax
  803076:	85 c0                	test   %eax,%eax
  803078:	74 1a                	je     803094 <free_block+0x1c6>
  80307a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80307d:	8a 00                	mov    (%eax),%al
  80307f:	0f b6 c0             	movzbl %al,%eax
  803082:	c1 e0 04             	shl    $0x4,%eax
  803085:	05 60 50 80 00       	add    $0x805060,%eax
  80308a:	8b 00                	mov    (%eax),%eax
  80308c:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80308f:	89 50 06             	mov    %edx,0x6(%eax)
  803092:	eb 16                	jmp    8030aa <free_block+0x1dc>
  803094:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803097:	8a 00                	mov    (%eax),%al
  803099:	0f b6 c0             	movzbl %al,%eax
  80309c:	c1 e0 04             	shl    $0x4,%eax
  80309f:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8030a5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a8:	89 02                	mov    %eax,(%edx)
  8030aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030ad:	8a 00                	mov    (%eax),%al
  8030af:	0f b6 c0             	movzbl %al,%eax
  8030b2:	c1 e0 04             	shl    $0x4,%eax
  8030b5:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8030bb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030be:	89 02                	mov    %eax,(%edx)
  8030c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c3:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030cd:	8a 00                	mov    (%eax),%al
  8030cf:	0f b6 c0             	movzbl %al,%eax
  8030d2:	89 c2                	mov    %eax,%edx
  8030d4:	c1 e2 04             	shl    $0x4,%edx
  8030d7:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8030dd:	8b 12                	mov    (%edx),%edx
  8030df:	42                   	inc    %edx
  8030e0:	c1 e0 04             	shl    $0x4,%eax
  8030e3:	05 6c 50 80 00       	add    $0x80506c,%eax
  8030e8:	89 10                	mov    %edx,(%eax)
}
  8030ea:	90                   	nop
  8030eb:	c9                   	leave  
  8030ec:	c3                   	ret    

008030ed <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8030ed:	55                   	push   %ebp
  8030ee:	89 e5                	mov    %esp,%ebp
  8030f0:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  8030f3:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8030f7:	75 13                	jne    80310c <realloc_block+0x1f>
  8030f9:	83 ec 0c             	sub    $0xc,%esp
  8030fc:	ff 75 0c             	pushl  0xc(%ebp)
  8030ff:	e8 14 f9 ff ff       	call   802a18 <alloc_block>
  803104:	83 c4 10             	add    $0x10,%esp
  803107:	e9 a7 03 00 00       	jmp    8034b3 <realloc_block+0x3c6>
	if(newSize==0){
  80310c:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803110:	75 18                	jne    80312a <realloc_block+0x3d>
		free_block(va);
  803112:	83 ec 0c             	sub    $0xc,%esp
  803115:	ff 75 08             	pushl  0x8(%ebp)
  803118:	e8 b1 fd ff ff       	call   802ece <free_block>
  80311d:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803120:	b8 00 00 00 00       	mov    $0x0,%eax
  803125:	e9 89 03 00 00       	jmp    8034b3 <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  80312a:	8b 45 08             	mov    0x8(%ebp),%eax
  80312d:	83 e8 0a             	sub    $0xa,%eax
  803130:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  803133:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803136:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803139:	8b 45 0c             	mov    0xc(%ebp),%eax
  80313c:	83 c0 0a             	add    $0xa,%eax
  80313f:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  803142:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803149:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803150:	eb 1e                	jmp    803170 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  803152:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803155:	ba 01 00 00 00       	mov    $0x1,%edx
  80315a:	88 c1                	mov    %al,%cl
  80315c:	d3 e2                	shl    %cl,%edx
  80315e:	89 d0                	mov    %edx,%eax
  803160:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  803163:	72 08                	jb     80316d <realloc_block+0x80>
			needed_level=i;
  803165:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803168:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80316b:	eb 09                	jmp    803176 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  80316d:	ff 45 f0             	incl   -0x10(%ebp)
  803170:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  803174:	7e dc                	jle    803152 <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  803176:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  80317a:	75 0a                	jne    803186 <realloc_block+0x99>
  80317c:	b8 00 00 00 00       	mov    $0x0,%eax
  803181:	e9 2d 03 00 00       	jmp    8034b3 <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  803186:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803189:	8a 00                	mov    (%eax),%al
  80318b:	0f b6 c0             	movzbl %al,%eax
  80318e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803191:	0f 8c 0b 01 00 00    	jl     8032a2 <realloc_block+0x1b5>
		while(cur->level>needed_level){
  803197:	e9 ed 00 00 00       	jmp    803289 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  80319c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80319f:	8a 00                	mov    (%eax),%al
  8031a1:	0f b6 c0             	movzbl %al,%eax
  8031a4:	48                   	dec    %eax
  8031a5:	ba 01 00 00 00       	mov    $0x1,%edx
  8031aa:	88 c1                	mov    %al,%cl
  8031ac:	d3 e2                	shl    %cl,%edx
  8031ae:	89 d0                	mov    %edx,%eax
  8031b0:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8031b3:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8031b6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031b9:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8031bc:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031bf:	8a 00                	mov    (%eax),%al
  8031c1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8031c4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031c7:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8031c9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031cc:	8a 10                	mov    (%eax),%dl
  8031ce:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031d1:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8031d3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031d6:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8031da:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8031de:	75 17                	jne    8031f7 <realloc_block+0x10a>
  8031e0:	83 ec 04             	sub    $0x4,%esp
  8031e3:	68 18 40 80 00       	push   $0x804018
  8031e8:	68 b4 00 00 00       	push   $0xb4
  8031ed:	68 3b 40 80 00       	push   $0x80403b
  8031f2:	e8 b7 d7 ff ff       	call   8009ae <_panic>
  8031f7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031fa:	8a 00                	mov    (%eax),%al
  8031fc:	0f b6 c0             	movzbl %al,%eax
  8031ff:	c1 e0 04             	shl    $0x4,%eax
  803202:	05 60 50 80 00       	add    $0x805060,%eax
  803207:	8b 10                	mov    (%eax),%edx
  803209:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80320c:	89 50 02             	mov    %edx,0x2(%eax)
  80320f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803212:	8b 40 02             	mov    0x2(%eax),%eax
  803215:	85 c0                	test   %eax,%eax
  803217:	74 1a                	je     803233 <realloc_block+0x146>
  803219:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80321c:	8a 00                	mov    (%eax),%al
  80321e:	0f b6 c0             	movzbl %al,%eax
  803221:	c1 e0 04             	shl    $0x4,%eax
  803224:	05 60 50 80 00       	add    $0x805060,%eax
  803229:	8b 00                	mov    (%eax),%eax
  80322b:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  80322e:	89 50 06             	mov    %edx,0x6(%eax)
  803231:	eb 16                	jmp    803249 <realloc_block+0x15c>
  803233:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803236:	8a 00                	mov    (%eax),%al
  803238:	0f b6 c0             	movzbl %al,%eax
  80323b:	c1 e0 04             	shl    $0x4,%eax
  80323e:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  803244:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803247:	89 02                	mov    %eax,(%edx)
  803249:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80324c:	8a 00                	mov    (%eax),%al
  80324e:	0f b6 c0             	movzbl %al,%eax
  803251:	c1 e0 04             	shl    $0x4,%eax
  803254:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  80325a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80325d:	89 02                	mov    %eax,(%edx)
  80325f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803262:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803269:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80326c:	8a 00                	mov    (%eax),%al
  80326e:	0f b6 c0             	movzbl %al,%eax
  803271:	89 c2                	mov    %eax,%edx
  803273:	c1 e2 04             	shl    $0x4,%edx
  803276:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  80327c:	8b 12                	mov    (%edx),%edx
  80327e:	42                   	inc    %edx
  80327f:	c1 e0 04             	shl    $0x4,%eax
  803282:	05 6c 50 80 00       	add    $0x80506c,%eax
  803287:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803289:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80328c:	8a 00                	mov    (%eax),%al
  80328e:	0f b6 c0             	movzbl %al,%eax
  803291:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803294:	0f 8f 02 ff ff ff    	jg     80319c <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  80329a:	8b 45 08             	mov    0x8(%ebp),%eax
  80329d:	e9 11 02 00 00       	jmp    8034b3 <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  8032a2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032a5:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8032a8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032ab:	8a 00                	mov    (%eax),%al
  8032ad:	0f b6 c0             	movzbl %al,%eax
  8032b0:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8032b3:	eb 42                	jmp    8032f7 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8032b5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032b8:	ba 01 00 00 00       	mov    $0x1,%edx
  8032bd:	88 c1                	mov    %al,%cl
  8032bf:	d3 e2                	shl    %cl,%edx
  8032c1:	89 d0                	mov    %edx,%eax
  8032c3:	33 45 ec             	xor    -0x14(%ebp),%eax
  8032c6:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8032c9:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032cc:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8032cf:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032d2:	8a 40 01             	mov    0x1(%eax),%al
  8032d5:	3c 01                	cmp    $0x1,%al
  8032d7:	75 26                	jne    8032ff <realloc_block+0x212>
  8032d9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032dc:	8a 00                	mov    (%eax),%al
  8032de:	0f b6 c0             	movzbl %al,%eax
  8032e1:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8032e4:	75 19                	jne    8032ff <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  8032e6:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032e9:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8032ec:	73 06                	jae    8032f4 <realloc_block+0x207>
  8032ee:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032f1:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8032f4:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  8032f7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032fa:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032fd:	7c b6                	jl     8032b5 <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  8032ff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803302:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803305:	0f 85 56 01 00 00    	jne    803461 <realloc_block+0x374>
		check_address=address;
  80330b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80330e:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  803311:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803314:	8a 00                	mov    (%eax),%al
  803316:	0f b6 c0             	movzbl %al,%eax
  803319:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  80331c:	e9 e4 00 00 00       	jmp    803405 <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  803321:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803324:	ba 01 00 00 00       	mov    $0x1,%edx
  803329:	88 c1                	mov    %al,%cl
  80332b:	d3 e2                	shl    %cl,%edx
  80332d:	89 d0                	mov    %edx,%eax
  80332f:	33 45 ec             	xor    -0x14(%ebp),%eax
  803332:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  803335:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803338:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  80333b:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  80333f:	75 17                	jne    803358 <realloc_block+0x26b>
  803341:	83 ec 04             	sub    $0x4,%esp
  803344:	68 53 40 80 00       	push   $0x804053
  803349:	68 ca 00 00 00       	push   $0xca
  80334e:	68 3b 40 80 00       	push   $0x80403b
  803353:	e8 56 d6 ff ff       	call   8009ae <_panic>
  803358:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80335b:	8b 40 02             	mov    0x2(%eax),%eax
  80335e:	85 c0                	test   %eax,%eax
  803360:	74 11                	je     803373 <realloc_block+0x286>
  803362:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803365:	8b 40 02             	mov    0x2(%eax),%eax
  803368:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80336b:	8b 52 06             	mov    0x6(%edx),%edx
  80336e:	89 50 06             	mov    %edx,0x6(%eax)
  803371:	eb 19                	jmp    80338c <realloc_block+0x29f>
  803373:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803376:	8a 00                	mov    (%eax),%al
  803378:	0f b6 d0             	movzbl %al,%edx
  80337b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80337e:	8b 40 06             	mov    0x6(%eax),%eax
  803381:	c1 e2 04             	shl    $0x4,%edx
  803384:	81 c2 64 50 80 00    	add    $0x805064,%edx
  80338a:	89 02                	mov    %eax,(%edx)
  80338c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80338f:	8b 40 06             	mov    0x6(%eax),%eax
  803392:	85 c0                	test   %eax,%eax
  803394:	74 11                	je     8033a7 <realloc_block+0x2ba>
  803396:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803399:	8b 40 06             	mov    0x6(%eax),%eax
  80339c:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  80339f:	8b 52 02             	mov    0x2(%edx),%edx
  8033a2:	89 50 02             	mov    %edx,0x2(%eax)
  8033a5:	eb 19                	jmp    8033c0 <realloc_block+0x2d3>
  8033a7:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033aa:	8a 00                	mov    (%eax),%al
  8033ac:	0f b6 d0             	movzbl %al,%edx
  8033af:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033b2:	8b 40 02             	mov    0x2(%eax),%eax
  8033b5:	c1 e2 04             	shl    $0x4,%edx
  8033b8:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8033be:	89 02                	mov    %eax,(%edx)
  8033c0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033c3:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8033ca:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033cd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8033d4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033d7:	8a 00                	mov    (%eax),%al
  8033d9:	0f b6 c0             	movzbl %al,%eax
  8033dc:	89 c2                	mov    %eax,%edx
  8033de:	c1 e2 04             	shl    $0x4,%edx
  8033e1:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8033e7:	8b 12                	mov    (%edx),%edx
  8033e9:	4a                   	dec    %edx
  8033ea:	c1 e0 04             	shl    $0x4,%eax
  8033ed:	05 6c 50 80 00       	add    $0x80506c,%eax
  8033f2:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8033f4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8033f7:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8033fa:	73 06                	jae    803402 <realloc_block+0x315>
  8033fc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8033ff:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  803402:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  803405:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803408:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80340b:	0f 8c 10 ff ff ff    	jl     803321 <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  803411:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803414:	83 c0 0a             	add    $0xa,%eax
  803417:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  80341a:	8b 45 08             	mov    0x8(%ebp),%eax
  80341d:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  803420:	74 23                	je     803445 <realloc_block+0x358>
  803422:	83 ec 0c             	sub    $0xc,%esp
  803425:	ff 75 08             	pushl  0x8(%ebp)
  803428:	e8 bb f5 ff ff       	call   8029e8 <get_block_size>
  80342d:	83 c4 10             	add    $0x10,%esp
  803430:	83 e8 0a             	sub    $0xa,%eax
  803433:	83 ec 04             	sub    $0x4,%esp
  803436:	50                   	push   %eax
  803437:	ff 75 08             	pushl  0x8(%ebp)
  80343a:	ff 75 c0             	pushl  -0x40(%ebp)
  80343d:	e8 1c e2 ff ff       	call   80165e <memmove>
  803442:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  803445:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803448:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  80344b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80344e:	88 c2                	mov    %al,%dl
  803450:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803453:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  803455:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803458:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  80345c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  80345f:	eb 52                	jmp    8034b3 <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  803461:	83 ec 0c             	sub    $0xc,%esp
  803464:	ff 75 0c             	pushl  0xc(%ebp)
  803467:	e8 ac f5 ff ff       	call   802a18 <alloc_block>
  80346c:	83 c4 10             	add    $0x10,%esp
  80346f:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  803472:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  803476:	74 36                	je     8034ae <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803478:	83 ec 0c             	sub    $0xc,%esp
  80347b:	ff 75 08             	pushl  0x8(%ebp)
  80347e:	e8 65 f5 ff ff       	call   8029e8 <get_block_size>
  803483:	83 c4 10             	add    $0x10,%esp
  803486:	83 e8 0a             	sub    $0xa,%eax
  803489:	83 ec 04             	sub    $0x4,%esp
  80348c:	50                   	push   %eax
  80348d:	ff 75 08             	pushl  0x8(%ebp)
  803490:	ff 75 b8             	pushl  -0x48(%ebp)
  803493:	e8 4e e1 ff ff       	call   8015e6 <memcpy>
  803498:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  80349b:	83 ec 0c             	sub    $0xc,%esp
  80349e:	ff 75 08             	pushl  0x8(%ebp)
  8034a1:	e8 28 fa ff ff       	call   802ece <free_block>
  8034a6:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8034a9:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8034ac:	eb 05                	jmp    8034b3 <realloc_block+0x3c6>
	}
	return NULL;
  8034ae:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8034b3:	c9                   	leave  
  8034b4:	c3                   	ret    
  8034b5:	66 90                	xchg   %ax,%ax
  8034b7:	90                   	nop

008034b8 <__udivdi3>:
  8034b8:	55                   	push   %ebp
  8034b9:	57                   	push   %edi
  8034ba:	56                   	push   %esi
  8034bb:	53                   	push   %ebx
  8034bc:	83 ec 1c             	sub    $0x1c,%esp
  8034bf:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8034c3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8034c7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8034cb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8034cf:	89 ca                	mov    %ecx,%edx
  8034d1:	89 f8                	mov    %edi,%eax
  8034d3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8034d7:	85 f6                	test   %esi,%esi
  8034d9:	75 2d                	jne    803508 <__udivdi3+0x50>
  8034db:	39 cf                	cmp    %ecx,%edi
  8034dd:	77 65                	ja     803544 <__udivdi3+0x8c>
  8034df:	89 fd                	mov    %edi,%ebp
  8034e1:	85 ff                	test   %edi,%edi
  8034e3:	75 0b                	jne    8034f0 <__udivdi3+0x38>
  8034e5:	b8 01 00 00 00       	mov    $0x1,%eax
  8034ea:	31 d2                	xor    %edx,%edx
  8034ec:	f7 f7                	div    %edi
  8034ee:	89 c5                	mov    %eax,%ebp
  8034f0:	31 d2                	xor    %edx,%edx
  8034f2:	89 c8                	mov    %ecx,%eax
  8034f4:	f7 f5                	div    %ebp
  8034f6:	89 c1                	mov    %eax,%ecx
  8034f8:	89 d8                	mov    %ebx,%eax
  8034fa:	f7 f5                	div    %ebp
  8034fc:	89 cf                	mov    %ecx,%edi
  8034fe:	89 fa                	mov    %edi,%edx
  803500:	83 c4 1c             	add    $0x1c,%esp
  803503:	5b                   	pop    %ebx
  803504:	5e                   	pop    %esi
  803505:	5f                   	pop    %edi
  803506:	5d                   	pop    %ebp
  803507:	c3                   	ret    
  803508:	39 ce                	cmp    %ecx,%esi
  80350a:	77 28                	ja     803534 <__udivdi3+0x7c>
  80350c:	0f bd fe             	bsr    %esi,%edi
  80350f:	83 f7 1f             	xor    $0x1f,%edi
  803512:	75 40                	jne    803554 <__udivdi3+0x9c>
  803514:	39 ce                	cmp    %ecx,%esi
  803516:	72 0a                	jb     803522 <__udivdi3+0x6a>
  803518:	3b 44 24 08          	cmp    0x8(%esp),%eax
  80351c:	0f 87 9e 00 00 00    	ja     8035c0 <__udivdi3+0x108>
  803522:	b8 01 00 00 00       	mov    $0x1,%eax
  803527:	89 fa                	mov    %edi,%edx
  803529:	83 c4 1c             	add    $0x1c,%esp
  80352c:	5b                   	pop    %ebx
  80352d:	5e                   	pop    %esi
  80352e:	5f                   	pop    %edi
  80352f:	5d                   	pop    %ebp
  803530:	c3                   	ret    
  803531:	8d 76 00             	lea    0x0(%esi),%esi
  803534:	31 ff                	xor    %edi,%edi
  803536:	31 c0                	xor    %eax,%eax
  803538:	89 fa                	mov    %edi,%edx
  80353a:	83 c4 1c             	add    $0x1c,%esp
  80353d:	5b                   	pop    %ebx
  80353e:	5e                   	pop    %esi
  80353f:	5f                   	pop    %edi
  803540:	5d                   	pop    %ebp
  803541:	c3                   	ret    
  803542:	66 90                	xchg   %ax,%ax
  803544:	89 d8                	mov    %ebx,%eax
  803546:	f7 f7                	div    %edi
  803548:	31 ff                	xor    %edi,%edi
  80354a:	89 fa                	mov    %edi,%edx
  80354c:	83 c4 1c             	add    $0x1c,%esp
  80354f:	5b                   	pop    %ebx
  803550:	5e                   	pop    %esi
  803551:	5f                   	pop    %edi
  803552:	5d                   	pop    %ebp
  803553:	c3                   	ret    
  803554:	bd 20 00 00 00       	mov    $0x20,%ebp
  803559:	89 eb                	mov    %ebp,%ebx
  80355b:	29 fb                	sub    %edi,%ebx
  80355d:	89 f9                	mov    %edi,%ecx
  80355f:	d3 e6                	shl    %cl,%esi
  803561:	89 c5                	mov    %eax,%ebp
  803563:	88 d9                	mov    %bl,%cl
  803565:	d3 ed                	shr    %cl,%ebp
  803567:	89 e9                	mov    %ebp,%ecx
  803569:	09 f1                	or     %esi,%ecx
  80356b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80356f:	89 f9                	mov    %edi,%ecx
  803571:	d3 e0                	shl    %cl,%eax
  803573:	89 c5                	mov    %eax,%ebp
  803575:	89 d6                	mov    %edx,%esi
  803577:	88 d9                	mov    %bl,%cl
  803579:	d3 ee                	shr    %cl,%esi
  80357b:	89 f9                	mov    %edi,%ecx
  80357d:	d3 e2                	shl    %cl,%edx
  80357f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803583:	88 d9                	mov    %bl,%cl
  803585:	d3 e8                	shr    %cl,%eax
  803587:	09 c2                	or     %eax,%edx
  803589:	89 d0                	mov    %edx,%eax
  80358b:	89 f2                	mov    %esi,%edx
  80358d:	f7 74 24 0c          	divl   0xc(%esp)
  803591:	89 d6                	mov    %edx,%esi
  803593:	89 c3                	mov    %eax,%ebx
  803595:	f7 e5                	mul    %ebp
  803597:	39 d6                	cmp    %edx,%esi
  803599:	72 19                	jb     8035b4 <__udivdi3+0xfc>
  80359b:	74 0b                	je     8035a8 <__udivdi3+0xf0>
  80359d:	89 d8                	mov    %ebx,%eax
  80359f:	31 ff                	xor    %edi,%edi
  8035a1:	e9 58 ff ff ff       	jmp    8034fe <__udivdi3+0x46>
  8035a6:	66 90                	xchg   %ax,%ax
  8035a8:	8b 54 24 08          	mov    0x8(%esp),%edx
  8035ac:	89 f9                	mov    %edi,%ecx
  8035ae:	d3 e2                	shl    %cl,%edx
  8035b0:	39 c2                	cmp    %eax,%edx
  8035b2:	73 e9                	jae    80359d <__udivdi3+0xe5>
  8035b4:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8035b7:	31 ff                	xor    %edi,%edi
  8035b9:	e9 40 ff ff ff       	jmp    8034fe <__udivdi3+0x46>
  8035be:	66 90                	xchg   %ax,%ax
  8035c0:	31 c0                	xor    %eax,%eax
  8035c2:	e9 37 ff ff ff       	jmp    8034fe <__udivdi3+0x46>
  8035c7:	90                   	nop

008035c8 <__umoddi3>:
  8035c8:	55                   	push   %ebp
  8035c9:	57                   	push   %edi
  8035ca:	56                   	push   %esi
  8035cb:	53                   	push   %ebx
  8035cc:	83 ec 1c             	sub    $0x1c,%esp
  8035cf:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8035d3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8035d7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8035db:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8035df:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8035e3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8035e7:	89 f3                	mov    %esi,%ebx
  8035e9:	89 fa                	mov    %edi,%edx
  8035eb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8035ef:	89 34 24             	mov    %esi,(%esp)
  8035f2:	85 c0                	test   %eax,%eax
  8035f4:	75 1a                	jne    803610 <__umoddi3+0x48>
  8035f6:	39 f7                	cmp    %esi,%edi
  8035f8:	0f 86 a2 00 00 00    	jbe    8036a0 <__umoddi3+0xd8>
  8035fe:	89 c8                	mov    %ecx,%eax
  803600:	89 f2                	mov    %esi,%edx
  803602:	f7 f7                	div    %edi
  803604:	89 d0                	mov    %edx,%eax
  803606:	31 d2                	xor    %edx,%edx
  803608:	83 c4 1c             	add    $0x1c,%esp
  80360b:	5b                   	pop    %ebx
  80360c:	5e                   	pop    %esi
  80360d:	5f                   	pop    %edi
  80360e:	5d                   	pop    %ebp
  80360f:	c3                   	ret    
  803610:	39 f0                	cmp    %esi,%eax
  803612:	0f 87 ac 00 00 00    	ja     8036c4 <__umoddi3+0xfc>
  803618:	0f bd e8             	bsr    %eax,%ebp
  80361b:	83 f5 1f             	xor    $0x1f,%ebp
  80361e:	0f 84 ac 00 00 00    	je     8036d0 <__umoddi3+0x108>
  803624:	bf 20 00 00 00       	mov    $0x20,%edi
  803629:	29 ef                	sub    %ebp,%edi
  80362b:	89 fe                	mov    %edi,%esi
  80362d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803631:	89 e9                	mov    %ebp,%ecx
  803633:	d3 e0                	shl    %cl,%eax
  803635:	89 d7                	mov    %edx,%edi
  803637:	89 f1                	mov    %esi,%ecx
  803639:	d3 ef                	shr    %cl,%edi
  80363b:	09 c7                	or     %eax,%edi
  80363d:	89 e9                	mov    %ebp,%ecx
  80363f:	d3 e2                	shl    %cl,%edx
  803641:	89 14 24             	mov    %edx,(%esp)
  803644:	89 d8                	mov    %ebx,%eax
  803646:	d3 e0                	shl    %cl,%eax
  803648:	89 c2                	mov    %eax,%edx
  80364a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80364e:	d3 e0                	shl    %cl,%eax
  803650:	89 44 24 04          	mov    %eax,0x4(%esp)
  803654:	8b 44 24 08          	mov    0x8(%esp),%eax
  803658:	89 f1                	mov    %esi,%ecx
  80365a:	d3 e8                	shr    %cl,%eax
  80365c:	09 d0                	or     %edx,%eax
  80365e:	d3 eb                	shr    %cl,%ebx
  803660:	89 da                	mov    %ebx,%edx
  803662:	f7 f7                	div    %edi
  803664:	89 d3                	mov    %edx,%ebx
  803666:	f7 24 24             	mull   (%esp)
  803669:	89 c6                	mov    %eax,%esi
  80366b:	89 d1                	mov    %edx,%ecx
  80366d:	39 d3                	cmp    %edx,%ebx
  80366f:	0f 82 87 00 00 00    	jb     8036fc <__umoddi3+0x134>
  803675:	0f 84 91 00 00 00    	je     80370c <__umoddi3+0x144>
  80367b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80367f:	29 f2                	sub    %esi,%edx
  803681:	19 cb                	sbb    %ecx,%ebx
  803683:	89 d8                	mov    %ebx,%eax
  803685:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803689:	d3 e0                	shl    %cl,%eax
  80368b:	89 e9                	mov    %ebp,%ecx
  80368d:	d3 ea                	shr    %cl,%edx
  80368f:	09 d0                	or     %edx,%eax
  803691:	89 e9                	mov    %ebp,%ecx
  803693:	d3 eb                	shr    %cl,%ebx
  803695:	89 da                	mov    %ebx,%edx
  803697:	83 c4 1c             	add    $0x1c,%esp
  80369a:	5b                   	pop    %ebx
  80369b:	5e                   	pop    %esi
  80369c:	5f                   	pop    %edi
  80369d:	5d                   	pop    %ebp
  80369e:	c3                   	ret    
  80369f:	90                   	nop
  8036a0:	89 fd                	mov    %edi,%ebp
  8036a2:	85 ff                	test   %edi,%edi
  8036a4:	75 0b                	jne    8036b1 <__umoddi3+0xe9>
  8036a6:	b8 01 00 00 00       	mov    $0x1,%eax
  8036ab:	31 d2                	xor    %edx,%edx
  8036ad:	f7 f7                	div    %edi
  8036af:	89 c5                	mov    %eax,%ebp
  8036b1:	89 f0                	mov    %esi,%eax
  8036b3:	31 d2                	xor    %edx,%edx
  8036b5:	f7 f5                	div    %ebp
  8036b7:	89 c8                	mov    %ecx,%eax
  8036b9:	f7 f5                	div    %ebp
  8036bb:	89 d0                	mov    %edx,%eax
  8036bd:	e9 44 ff ff ff       	jmp    803606 <__umoddi3+0x3e>
  8036c2:	66 90                	xchg   %ax,%ax
  8036c4:	89 c8                	mov    %ecx,%eax
  8036c6:	89 f2                	mov    %esi,%edx
  8036c8:	83 c4 1c             	add    $0x1c,%esp
  8036cb:	5b                   	pop    %ebx
  8036cc:	5e                   	pop    %esi
  8036cd:	5f                   	pop    %edi
  8036ce:	5d                   	pop    %ebp
  8036cf:	c3                   	ret    
  8036d0:	3b 04 24             	cmp    (%esp),%eax
  8036d3:	72 06                	jb     8036db <__umoddi3+0x113>
  8036d5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8036d9:	77 0f                	ja     8036ea <__umoddi3+0x122>
  8036db:	89 f2                	mov    %esi,%edx
  8036dd:	29 f9                	sub    %edi,%ecx
  8036df:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8036e3:	89 14 24             	mov    %edx,(%esp)
  8036e6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8036ea:	8b 44 24 04          	mov    0x4(%esp),%eax
  8036ee:	8b 14 24             	mov    (%esp),%edx
  8036f1:	83 c4 1c             	add    $0x1c,%esp
  8036f4:	5b                   	pop    %ebx
  8036f5:	5e                   	pop    %esi
  8036f6:	5f                   	pop    %edi
  8036f7:	5d                   	pop    %ebp
  8036f8:	c3                   	ret    
  8036f9:	8d 76 00             	lea    0x0(%esi),%esi
  8036fc:	2b 04 24             	sub    (%esp),%eax
  8036ff:	19 fa                	sbb    %edi,%edx
  803701:	89 d1                	mov    %edx,%ecx
  803703:	89 c6                	mov    %eax,%esi
  803705:	e9 71 ff ff ff       	jmp    80367b <__umoddi3+0xb3>
  80370a:	66 90                	xchg   %ax,%ax
  80370c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803710:	72 ea                	jb     8036fc <__umoddi3+0x134>
  803712:	89 d9                	mov    %ebx,%ecx
  803714:	e9 62 ff ff ff       	jmp    80367b <__umoddi3+0xb3>
