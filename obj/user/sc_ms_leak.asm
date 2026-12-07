
obj/user/sc_ms_leak:     file format elf32-i386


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
  800031:	e8 05 07 00 00       	call   80073b <libmain>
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
  80004b:	e8 14 24 00 00       	call   802464 <sys_lock_cons>

		cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 40 37 80 00       	push   $0x803740
  800058:	e8 29 0c 00 00       	call   800c86 <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 42 37 80 00       	push   $0x803742
  800068:	e8 19 0c 00 00       	call   800c86 <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 58 37 80 00       	push   $0x803758
  800078:	e8 09 0c 00 00       	call   800c86 <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 42 37 80 00       	push   $0x803742
  800088:	e8 f9 0b 00 00       	call   800c86 <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 40 37 80 00       	push   $0x803740
  800098:	e8 e9 0b 00 00       	call   800c86 <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
		int NumOfElements = 100000;
  8000a0:	c7 45 ec a0 86 01 00 	movl   $0x186a0,-0x14(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000a7:	83 ec 08             	sub    $0x8,%esp
  8000aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8000ad:	68 70 37 80 00       	push   $0x803770
  8000b2:	e8 cf 0b 00 00       	call   800c86 <cprintf>
  8000b7:	83 c4 10             	add    $0x10,%esp

		cprintf("Chose the initialization method:\n") ;
  8000ba:	83 ec 0c             	sub    $0xc,%esp
  8000bd:	68 94 37 80 00       	push   $0x803794
  8000c2:	e8 bf 0b 00 00       	call   800c86 <cprintf>
  8000c7:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000ca:	83 ec 0c             	sub    $0xc,%esp
  8000cd:	68 b6 37 80 00       	push   $0x8037b6
  8000d2:	e8 af 0b 00 00       	call   800c86 <cprintf>
  8000d7:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000da:	83 ec 0c             	sub    $0xc,%esp
  8000dd:	68 c4 37 80 00       	push   $0x8037c4
  8000e2:	e8 9f 0b 00 00       	call   800c86 <cprintf>
  8000e7:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000ea:	83 ec 0c             	sub    $0xc,%esp
  8000ed:	68 d3 37 80 00       	push   $0x8037d3
  8000f2:	e8 8f 0b 00 00       	call   800c86 <cprintf>
  8000f7:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000fa:	83 ec 0c             	sub    $0xc,%esp
  8000fd:	68 e3 37 80 00       	push   $0x8037e3
  800102:	e8 7f 0b 00 00       	call   800c86 <cprintf>
  800107:	83 c4 10             	add    $0x10,%esp
			Chose = 'c' ;
  80010a:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
			cputchar(Chose);
  80010e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800112:	83 ec 0c             	sub    $0xc,%esp
  800115:	50                   	push   %eax
  800116:	e8 de 05 00 00       	call   8006f9 <cputchar>
  80011b:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  80011e:	83 ec 0c             	sub    $0xc,%esp
  800121:	6a 0a                	push   $0xa
  800123:	e8 d1 05 00 00       	call   8006f9 <cputchar>
  800128:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  80012b:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  80012f:	74 0c                	je     80013d <_main+0x105>
  800131:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  800135:	74 06                	je     80013d <_main+0x105>
  800137:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  80013b:	75 bd                	jne    8000fa <_main+0xc2>

		//2012: lock the interrupt
		sys_unlock_cons();
  80013d:	e8 3c 23 00 00       	call   80247e <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800142:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800145:	c1 e0 02             	shl    $0x2,%eax
  800148:	83 ec 0c             	sub    $0xc,%esp
  80014b:	50                   	push   %eax
  80014c:	e8 38 1c 00 00       	call   801d89 <malloc>
  800151:	83 c4 10             	add    $0x10,%esp
  800154:	89 45 e8             	mov    %eax,-0x18(%ebp)

		int  i ;
		switch (Chose)
  800157:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80015b:	83 f8 62             	cmp    $0x62,%eax
  80015e:	74 1d                	je     80017d <_main+0x145>
  800160:	83 f8 63             	cmp    $0x63,%eax
  800163:	74 2b                	je     800190 <_main+0x158>
  800165:	83 f8 61             	cmp    $0x61,%eax
  800168:	75 39                	jne    8001a3 <_main+0x16b>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  80016a:	83 ec 08             	sub    $0x8,%esp
  80016d:	ff 75 ec             	pushl  -0x14(%ebp)
  800170:	ff 75 e8             	pushl  -0x18(%ebp)
  800173:	e8 e7 01 00 00       	call   80035f <InitializeAscending>
  800178:	83 c4 10             	add    $0x10,%esp
			break ;
  80017b:	eb 37                	jmp    8001b4 <_main+0x17c>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  80017d:	83 ec 08             	sub    $0x8,%esp
  800180:	ff 75 ec             	pushl  -0x14(%ebp)
  800183:	ff 75 e8             	pushl  -0x18(%ebp)
  800186:	e8 05 02 00 00       	call   800390 <InitializeIdentical>
  80018b:	83 c4 10             	add    $0x10,%esp
			break ;
  80018e:	eb 24                	jmp    8001b4 <_main+0x17c>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800190:	83 ec 08             	sub    $0x8,%esp
  800193:	ff 75 ec             	pushl  -0x14(%ebp)
  800196:	ff 75 e8             	pushl  -0x18(%ebp)
  800199:	e8 27 02 00 00       	call   8003c5 <InitializeSemiRandom>
  80019e:	83 c4 10             	add    $0x10,%esp
			break ;
  8001a1:	eb 11                	jmp    8001b4 <_main+0x17c>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  8001a3:	83 ec 08             	sub    $0x8,%esp
  8001a6:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a9:	ff 75 e8             	pushl  -0x18(%ebp)
  8001ac:	e8 14 02 00 00       	call   8003c5 <InitializeSemiRandom>
  8001b1:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001b4:	83 ec 04             	sub    $0x4,%esp
  8001b7:	ff 75 ec             	pushl  -0x14(%ebp)
  8001ba:	6a 01                	push   $0x1
  8001bc:	ff 75 e8             	pushl  -0x18(%ebp)
  8001bf:	e8 e0 02 00 00       	call   8004a4 <MSort>
  8001c4:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001c7:	e8 98 22 00 00       	call   802464 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001cc:	83 ec 0c             	sub    $0xc,%esp
  8001cf:	68 ec 37 80 00       	push   $0x8037ec
  8001d4:	e8 ad 0a 00 00       	call   800c86 <cprintf>
  8001d9:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001dc:	e8 9d 22 00 00       	call   80247e <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001e1:	83 ec 08             	sub    $0x8,%esp
  8001e4:	ff 75 ec             	pushl  -0x14(%ebp)
  8001e7:	ff 75 e8             	pushl  -0x18(%ebp)
  8001ea:	e8 c6 00 00 00       	call   8002b5 <CheckSorted>
  8001ef:	83 c4 10             	add    $0x10,%esp
  8001f2:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001f5:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8001f9:	75 14                	jne    80020f <_main+0x1d7>
  8001fb:	83 ec 04             	sub    $0x4,%esp
  8001fe:	68 20 38 80 00       	push   $0x803820
  800203:	6a 4e                	push   $0x4e
  800205:	68 42 38 80 00       	push   $0x803842
  80020a:	e8 a9 07 00 00       	call   8009b8 <_panic>
		else
		{
			sys_lock_cons();
  80020f:	e8 50 22 00 00       	call   802464 <sys_lock_cons>
			cprintf("===============================================\n") ;
  800214:	83 ec 0c             	sub    $0xc,%esp
  800217:	68 54 38 80 00       	push   $0x803854
  80021c:	e8 65 0a 00 00       	call   800c86 <cprintf>
  800221:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  800224:	83 ec 0c             	sub    $0xc,%esp
  800227:	68 88 38 80 00       	push   $0x803888
  80022c:	e8 55 0a 00 00       	call   800c86 <cprintf>
  800231:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  800234:	83 ec 0c             	sub    $0xc,%esp
  800237:	68 bc 38 80 00       	push   $0x8038bc
  80023c:	e8 45 0a 00 00       	call   800c86 <cprintf>
  800241:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  800244:	e8 35 22 00 00       	call   80247e <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800249:	e8 16 22 00 00       	call   802464 <sys_lock_cons>
		Chose = 0 ;
  80024e:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
		while (Chose != 'y' && Chose != 'n')
  800252:	eb 3e                	jmp    800292 <_main+0x25a>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  800254:	83 ec 0c             	sub    $0xc,%esp
  800257:	68 ee 38 80 00       	push   $0x8038ee
  80025c:	e8 25 0a 00 00       	call   800c86 <cprintf>
  800261:	83 c4 10             	add    $0x10,%esp
			Chose = 'n' ;
  800264:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
			cputchar(Chose);
  800268:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80026c:	83 ec 0c             	sub    $0xc,%esp
  80026f:	50                   	push   %eax
  800270:	e8 84 04 00 00       	call   8006f9 <cputchar>
  800275:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800278:	83 ec 0c             	sub    $0xc,%esp
  80027b:	6a 0a                	push   $0xa
  80027d:	e8 77 04 00 00       	call   8006f9 <cputchar>
  800282:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800285:	83 ec 0c             	sub    $0xc,%esp
  800288:	6a 0a                	push   $0xa
  80028a:	e8 6a 04 00 00       	call   8006f9 <cputchar>
  80028f:	83 c4 10             	add    $0x10,%esp

		//free(Elements) ;

		sys_lock_cons();
		Chose = 0 ;
		while (Chose != 'y' && Chose != 'n')
  800292:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  800296:	74 06                	je     80029e <_main+0x266>
  800298:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  80029c:	75 b6                	jne    800254 <_main+0x21c>
			Chose = 'n' ;
			cputchar(Chose);
			cputchar('\n');
			cputchar('\n');
		}
		sys_unlock_cons();
  80029e:	e8 db 21 00 00       	call   80247e <sys_unlock_cons>

	} while (Chose == 'y');
  8002a3:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002a7:	0f 84 9b fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002ad:	e8 32 25 00 00       	call   8027e4 <inctst>

}
  8002b2:	90                   	nop
  8002b3:	c9                   	leave  
  8002b4:	c3                   	ret    

008002b5 <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002b5:	55                   	push   %ebp
  8002b6:	89 e5                	mov    %esp,%ebp
  8002b8:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8002bb:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002c2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8002c9:	eb 33                	jmp    8002fe <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8002cb:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002ce:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8002d8:	01 d0                	add    %edx,%eax
  8002da:	8b 10                	mov    (%eax),%edx
  8002dc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002df:	40                   	inc    %eax
  8002e0:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ea:	01 c8                	add    %ecx,%eax
  8002ec:	8b 00                	mov    (%eax),%eax
  8002ee:	39 c2                	cmp    %eax,%edx
  8002f0:	7e 09                	jle    8002fb <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8002f2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8002f9:	eb 0c                	jmp    800307 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002fb:	ff 45 f8             	incl   -0x8(%ebp)
  8002fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  800301:	48                   	dec    %eax
  800302:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800305:	7f c4                	jg     8002cb <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  800307:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80030a:	c9                   	leave  
  80030b:	c3                   	ret    

0080030c <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  80030c:	55                   	push   %ebp
  80030d:	89 e5                	mov    %esp,%ebp
  80030f:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800312:	8b 45 0c             	mov    0xc(%ebp),%eax
  800315:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80031c:	8b 45 08             	mov    0x8(%ebp),%eax
  80031f:	01 d0                	add    %edx,%eax
  800321:	8b 00                	mov    (%eax),%eax
  800323:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800326:	8b 45 0c             	mov    0xc(%ebp),%eax
  800329:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800330:	8b 45 08             	mov    0x8(%ebp),%eax
  800333:	01 c2                	add    %eax,%edx
  800335:	8b 45 10             	mov    0x10(%ebp),%eax
  800338:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80033f:	8b 45 08             	mov    0x8(%ebp),%eax
  800342:	01 c8                	add    %ecx,%eax
  800344:	8b 00                	mov    (%eax),%eax
  800346:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  800348:	8b 45 10             	mov    0x10(%ebp),%eax
  80034b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800352:	8b 45 08             	mov    0x8(%ebp),%eax
  800355:	01 c2                	add    %eax,%edx
  800357:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80035a:	89 02                	mov    %eax,(%edx)
}
  80035c:	90                   	nop
  80035d:	c9                   	leave  
  80035e:	c3                   	ret    

0080035f <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  80035f:	55                   	push   %ebp
  800360:	89 e5                	mov    %esp,%ebp
  800362:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800365:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80036c:	eb 17                	jmp    800385 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  80036e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800371:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800378:	8b 45 08             	mov    0x8(%ebp),%eax
  80037b:	01 c2                	add    %eax,%edx
  80037d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800380:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800382:	ff 45 fc             	incl   -0x4(%ebp)
  800385:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800388:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80038b:	7c e1                	jl     80036e <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  80038d:	90                   	nop
  80038e:	c9                   	leave  
  80038f:	c3                   	ret    

00800390 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800390:	55                   	push   %ebp
  800391:	89 e5                	mov    %esp,%ebp
  800393:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800396:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80039d:	eb 1b                	jmp    8003ba <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  80039f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003a2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8003ac:	01 c2                	add    %eax,%edx
  8003ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003b1:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003b4:	48                   	dec    %eax
  8003b5:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003b7:	ff 45 fc             	incl   -0x4(%ebp)
  8003ba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003bd:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003c0:	7c dd                	jl     80039f <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8003c2:	90                   	nop
  8003c3:	c9                   	leave  
  8003c4:	c3                   	ret    

008003c5 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8003c5:	55                   	push   %ebp
  8003c6:	89 e5                	mov    %esp,%ebp
  8003c8:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8003cb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003ce:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8003d3:	f7 e9                	imul   %ecx
  8003d5:	c1 f9 1f             	sar    $0x1f,%ecx
  8003d8:	89 d0                	mov    %edx,%eax
  8003da:	29 c8                	sub    %ecx,%eax
  8003dc:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8003df:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8003e3:	75 07                	jne    8003ec <InitializeSemiRandom+0x27>
			Repetition = 3;
  8003e5:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8003ec:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003f3:	eb 1e                	jmp    800413 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8003f5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003f8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800402:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800405:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800408:	99                   	cltd   
  800409:	f7 7d f8             	idivl  -0x8(%ebp)
  80040c:	89 d0                	mov    %edx,%eax
  80040e:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800410:	ff 45 fc             	incl   -0x4(%ebp)
  800413:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800416:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800419:	7c da                	jl     8003f5 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80041b:	90                   	nop
  80041c:	c9                   	leave  
  80041d:	c3                   	ret    

0080041e <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  80041e:	55                   	push   %ebp
  80041f:	89 e5                	mov    %esp,%ebp
  800421:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800424:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80042b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800432:	eb 42                	jmp    800476 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800434:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800437:	99                   	cltd   
  800438:	f7 7d f0             	idivl  -0x10(%ebp)
  80043b:	89 d0                	mov    %edx,%eax
  80043d:	85 c0                	test   %eax,%eax
  80043f:	75 10                	jne    800451 <PrintElements+0x33>
			cprintf("\n");
  800441:	83 ec 0c             	sub    $0xc,%esp
  800444:	68 40 37 80 00       	push   $0x803740
  800449:	e8 38 08 00 00       	call   800c86 <cprintf>
  80044e:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800451:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800454:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045b:	8b 45 08             	mov    0x8(%ebp),%eax
  80045e:	01 d0                	add    %edx,%eax
  800460:	8b 00                	mov    (%eax),%eax
  800462:	83 ec 08             	sub    $0x8,%esp
  800465:	50                   	push   %eax
  800466:	68 0c 39 80 00       	push   $0x80390c
  80046b:	e8 16 08 00 00       	call   800c86 <cprintf>
  800470:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800473:	ff 45 f4             	incl   -0xc(%ebp)
  800476:	8b 45 0c             	mov    0xc(%ebp),%eax
  800479:	48                   	dec    %eax
  80047a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80047d:	7f b5                	jg     800434 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  80047f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800482:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800489:	8b 45 08             	mov    0x8(%ebp),%eax
  80048c:	01 d0                	add    %edx,%eax
  80048e:	8b 00                	mov    (%eax),%eax
  800490:	83 ec 08             	sub    $0x8,%esp
  800493:	50                   	push   %eax
  800494:	68 11 39 80 00       	push   $0x803911
  800499:	e8 e8 07 00 00       	call   800c86 <cprintf>
  80049e:	83 c4 10             	add    $0x10,%esp

}
  8004a1:	90                   	nop
  8004a2:	c9                   	leave  
  8004a3:	c3                   	ret    

008004a4 <MSort>:


void MSort(int* A, int p, int r)
{
  8004a4:	55                   	push   %ebp
  8004a5:	89 e5                	mov    %esp,%ebp
  8004a7:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  8004aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004ad:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004b0:	7d 54                	jge    800506 <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8004b8:	01 d0                	add    %edx,%eax
  8004ba:	89 c2                	mov    %eax,%edx
  8004bc:	c1 ea 1f             	shr    $0x1f,%edx
  8004bf:	01 d0                	add    %edx,%eax
  8004c1:	d1 f8                	sar    %eax
  8004c3:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  8004c6:	83 ec 04             	sub    $0x4,%esp
  8004c9:	ff 75 f4             	pushl  -0xc(%ebp)
  8004cc:	ff 75 0c             	pushl  0xc(%ebp)
  8004cf:	ff 75 08             	pushl  0x8(%ebp)
  8004d2:	e8 cd ff ff ff       	call   8004a4 <MSort>
  8004d7:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  8004da:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004dd:	40                   	inc    %eax
  8004de:	83 ec 04             	sub    $0x4,%esp
  8004e1:	ff 75 10             	pushl  0x10(%ebp)
  8004e4:	50                   	push   %eax
  8004e5:	ff 75 08             	pushl  0x8(%ebp)
  8004e8:	e8 b7 ff ff ff       	call   8004a4 <MSort>
  8004ed:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  8004f0:	ff 75 10             	pushl  0x10(%ebp)
  8004f3:	ff 75 f4             	pushl  -0xc(%ebp)
  8004f6:	ff 75 0c             	pushl  0xc(%ebp)
  8004f9:	ff 75 08             	pushl  0x8(%ebp)
  8004fc:	e8 08 00 00 00       	call   800509 <Merge>
  800501:	83 c4 10             	add    $0x10,%esp
  800504:	eb 01                	jmp    800507 <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  800506:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  800507:	c9                   	leave  
  800508:	c3                   	ret    

00800509 <Merge>:

void Merge(int* A, int p, int q, int r)
{
  800509:	55                   	push   %ebp
  80050a:	89 e5                	mov    %esp,%ebp
  80050c:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  80050f:	8b 45 10             	mov    0x10(%ebp),%eax
  800512:	2b 45 0c             	sub    0xc(%ebp),%eax
  800515:	40                   	inc    %eax
  800516:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  800519:	8b 45 14             	mov    0x14(%ebp),%eax
  80051c:	2b 45 10             	sub    0x10(%ebp),%eax
  80051f:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  800522:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  800529:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  800530:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800533:	c1 e0 02             	shl    $0x2,%eax
  800536:	83 ec 0c             	sub    $0xc,%esp
  800539:	50                   	push   %eax
  80053a:	e8 4a 18 00 00       	call   801d89 <malloc>
  80053f:	83 c4 10             	add    $0x10,%esp
  800542:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800545:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800548:	c1 e0 02             	shl    $0x2,%eax
  80054b:	83 ec 0c             	sub    $0xc,%esp
  80054e:	50                   	push   %eax
  80054f:	e8 35 18 00 00       	call   801d89 <malloc>
  800554:	83 c4 10             	add    $0x10,%esp
  800557:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  80055a:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800561:	eb 2f                	jmp    800592 <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  800563:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800566:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80056d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800570:	01 c2                	add    %eax,%edx
  800572:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800575:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800578:	01 c8                	add    %ecx,%eax
  80057a:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80057f:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800586:	8b 45 08             	mov    0x8(%ebp),%eax
  800589:	01 c8                	add    %ecx,%eax
  80058b:	8b 00                	mov    (%eax),%eax
  80058d:	89 02                	mov    %eax,(%edx)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  80058f:	ff 45 ec             	incl   -0x14(%ebp)
  800592:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800595:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  800598:	7c c9                	jl     800563 <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  80059a:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005a1:	eb 2a                	jmp    8005cd <Merge+0xc4>
	{
		Right[j] = A[q + j];
  8005a3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005a6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005ad:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005b0:	01 c2                	add    %eax,%edx
  8005b2:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8005b5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005b8:	01 c8                	add    %ecx,%eax
  8005ba:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c4:	01 c8                	add    %ecx,%eax
  8005c6:	8b 00                	mov    (%eax),%eax
  8005c8:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005ca:	ff 45 e8             	incl   -0x18(%ebp)
  8005cd:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005d0:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005d3:	7c ce                	jl     8005a3 <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8005d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005d8:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005db:	e9 0a 01 00 00       	jmp    8006ea <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  8005e0:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005e3:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005e6:	0f 8d 95 00 00 00    	jge    800681 <Merge+0x178>
  8005ec:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005ef:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005f2:	0f 8d 89 00 00 00    	jge    800681 <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8005f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005fb:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800602:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800605:	01 d0                	add    %edx,%eax
  800607:	8b 10                	mov    (%eax),%edx
  800609:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80060c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800613:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800616:	01 c8                	add    %ecx,%eax
  800618:	8b 00                	mov    (%eax),%eax
  80061a:	39 c2                	cmp    %eax,%edx
  80061c:	7d 33                	jge    800651 <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  80061e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800621:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800626:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80062d:	8b 45 08             	mov    0x8(%ebp),%eax
  800630:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800633:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800636:	8d 50 01             	lea    0x1(%eax),%edx
  800639:	89 55 f4             	mov    %edx,-0xc(%ebp)
  80063c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800643:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800646:	01 d0                	add    %edx,%eax
  800648:	8b 00                	mov    (%eax),%eax
  80064a:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  80064c:	e9 96 00 00 00       	jmp    8006e7 <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  800651:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800654:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800659:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800660:	8b 45 08             	mov    0x8(%ebp),%eax
  800663:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800666:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800669:	8d 50 01             	lea    0x1(%eax),%edx
  80066c:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80066f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800676:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  800679:	01 d0                	add    %edx,%eax
  80067b:	8b 00                	mov    (%eax),%eax
  80067d:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  80067f:	eb 66                	jmp    8006e7 <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  800681:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800684:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  800687:	7d 30                	jge    8006b9 <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  800689:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80068c:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800691:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800698:	8b 45 08             	mov    0x8(%ebp),%eax
  80069b:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80069e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006a1:	8d 50 01             	lea    0x1(%eax),%edx
  8006a4:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8006a7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006ae:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006b1:	01 d0                	add    %edx,%eax
  8006b3:	8b 00                	mov    (%eax),%eax
  8006b5:	89 01                	mov    %eax,(%ecx)
  8006b7:	eb 2e                	jmp    8006e7 <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  8006b9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006bc:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006c1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8006cb:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006d1:	8d 50 01             	lea    0x1(%eax),%edx
  8006d4:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006d7:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006de:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006e1:	01 d0                	add    %edx,%eax
  8006e3:	8b 00                	mov    (%eax),%eax
  8006e5:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8006e7:	ff 45 e4             	incl   -0x1c(%ebp)
  8006ea:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006ed:	3b 45 14             	cmp    0x14(%ebp),%eax
  8006f0:	0f 8e ea fe ff ff    	jle    8005e0 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

}
  8006f6:	90                   	nop
  8006f7:	c9                   	leave  
  8006f8:	c3                   	ret    

008006f9 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8006f9:	55                   	push   %ebp
  8006fa:	89 e5                	mov    %esp,%ebp
  8006fc:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8006ff:	8b 45 08             	mov    0x8(%ebp),%eax
  800702:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  800705:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800709:	83 ec 0c             	sub    $0xc,%esp
  80070c:	50                   	push   %eax
  80070d:	e8 9a 1e 00 00       	call   8025ac <sys_cputc>
  800712:	83 c4 10             	add    $0x10,%esp
}
  800715:	90                   	nop
  800716:	c9                   	leave  
  800717:	c3                   	ret    

00800718 <getchar>:


int
getchar(void)
{
  800718:	55                   	push   %ebp
  800719:	89 e5                	mov    %esp,%ebp
  80071b:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  80071e:	e8 28 1d 00 00       	call   80244b <sys_cgetc>
  800723:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800726:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80072a:	74 f2                	je     80071e <getchar+0x6>
	return c;
  80072c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80072f:	c9                   	leave  
  800730:	c3                   	ret    

00800731 <iscons>:

int iscons(int fdnum)
{
  800731:	55                   	push   %ebp
  800732:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800734:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800739:	5d                   	pop    %ebp
  80073a:	c3                   	ret    

0080073b <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80073b:	55                   	push   %ebp
  80073c:	89 e5                	mov    %esp,%ebp
  80073e:	57                   	push   %edi
  80073f:	56                   	push   %esi
  800740:	53                   	push   %ebx
  800741:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800747:	e8 90 1f 00 00       	call   8026dc <sys_getenvindex>
  80074c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80074f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800752:	89 d0                	mov    %edx,%eax
  800754:	c1 e0 03             	shl    $0x3,%eax
  800757:	01 d0                	add    %edx,%eax
  800759:	c1 e0 07             	shl    $0x7,%eax
  80075c:	01 d0                	add    %edx,%eax
  80075e:	c1 e0 02             	shl    $0x2,%eax
  800761:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800766:	a3 24 50 80 00       	mov    %eax,0x805024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80076b:	a1 24 50 80 00       	mov    0x805024,%eax
  800770:	8a 40 18             	mov    0x18(%eax),%al
  800773:	84 c0                	test   %al,%al
  800775:	74 0d                	je     800784 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800777:	a1 24 50 80 00       	mov    0x805024,%eax
  80077c:	83 c0 18             	add    $0x18,%eax
  80077f:	a3 04 50 80 00       	mov    %eax,0x805004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800784:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800788:	7e 0a                	jle    800794 <libmain+0x59>
		binaryname = argv[0];
  80078a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80078d:	8b 00                	mov    (%eax),%eax
  80078f:	a3 04 50 80 00       	mov    %eax,0x805004

	// call user main routine
	_main(argc, argv);
  800794:	83 ec 08             	sub    $0x8,%esp
  800797:	ff 75 0c             	pushl  0xc(%ebp)
  80079a:	ff 75 08             	pushl  0x8(%ebp)
  80079d:	e8 96 f8 ff ff       	call   800038 <_main>
  8007a2:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007a5:	a1 00 50 80 00       	mov    0x805000,%eax
  8007aa:	85 c0                	test   %eax,%eax
  8007ac:	0f 84 d4 01 00 00    	je     800986 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007b2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007b8:	bb 93 3a 80 00       	mov    $0x803a93,%ebx
  8007bd:	ba 0e 00 00 00       	mov    $0xe,%edx
  8007c2:	89 c7                	mov    %eax,%edi
  8007c4:	89 de                	mov    %ebx,%esi
  8007c6:	89 d1                	mov    %edx,%ecx
  8007c8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8007ca:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8007d0:	b9 56 00 00 00       	mov    $0x56,%ecx
  8007d5:	b0 00                	mov    $0x0,%al
  8007d7:	89 d7                	mov    %edx,%edi
  8007d9:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8007db:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8007e2:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8007e5:	83 ec 08             	sub    $0x8,%esp
  8007e8:	50                   	push   %eax
  8007e9:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007ef:	50                   	push   %eax
  8007f0:	e8 e7 20 00 00       	call   8028dc <sys_utilities>
  8007f5:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007f8:	e8 67 1c 00 00       	call   802464 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007fd:	83 ec 0c             	sub    $0xc,%esp
  800800:	68 30 39 80 00       	push   $0x803930
  800805:	e8 7c 04 00 00       	call   800c86 <cprintf>
  80080a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80080d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800810:	85 c0                	test   %eax,%eax
  800812:	74 58                	je     80086c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800814:	e8 e1 20 00 00       	call   8028fa <sys_get_optimal_num_faults>
  800819:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80081c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800822:	bb f7 3a 80 00       	mov    $0x803af7,%ebx
  800827:	ba 11 00 00 00       	mov    $0x11,%edx
  80082c:	89 c7                	mov    %eax,%edi
  80082e:	89 de                	mov    %ebx,%esi
  800830:	89 d1                	mov    %edx,%ecx
  800832:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800834:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800837:	b9 53 00 00 00       	mov    $0x53,%ecx
  80083c:	b0 00                	mov    $0x0,%al
  80083e:	89 d7                	mov    %edx,%edi
  800840:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800842:	83 ec 08             	sub    $0x8,%esp
  800845:	ff 75 dc             	pushl  -0x24(%ebp)
  800848:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80084e:	50                   	push   %eax
  80084f:	e8 88 20 00 00       	call   8028dc <sys_utilities>
  800854:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800857:	83 ec 08             	sub    $0x8,%esp
  80085a:	ff 75 dc             	pushl  -0x24(%ebp)
  80085d:	68 58 39 80 00       	push   $0x803958
  800862:	e8 1f 04 00 00       	call   800c86 <cprintf>
  800867:	83 c4 10             	add    $0x10,%esp
  80086a:	eb 59                	jmp    8008c5 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80086c:	a1 24 50 80 00       	mov    0x805024,%eax
  800871:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800877:	a1 24 50 80 00       	mov    0x805024,%eax
  80087c:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800882:	83 ec 04             	sub    $0x4,%esp
  800885:	52                   	push   %edx
  800886:	50                   	push   %eax
  800887:	68 7c 39 80 00       	push   $0x80397c
  80088c:	e8 f5 03 00 00       	call   800c86 <cprintf>
  800891:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800894:	a1 24 50 80 00       	mov    0x805024,%eax
  800899:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80089f:	a1 24 50 80 00       	mov    0x805024,%eax
  8008a4:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8008aa:	a1 24 50 80 00       	mov    0x805024,%eax
  8008af:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008b5:	51                   	push   %ecx
  8008b6:	52                   	push   %edx
  8008b7:	50                   	push   %eax
  8008b8:	68 a8 39 80 00       	push   $0x8039a8
  8008bd:	e8 c4 03 00 00       	call   800c86 <cprintf>
  8008c2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008c5:	a1 24 50 80 00       	mov    0x805024,%eax
  8008ca:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8008d0:	83 ec 08             	sub    $0x8,%esp
  8008d3:	50                   	push   %eax
  8008d4:	68 05 3a 80 00       	push   $0x803a05
  8008d9:	e8 a8 03 00 00       	call   800c86 <cprintf>
  8008de:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8008e1:	83 ec 0c             	sub    $0xc,%esp
  8008e4:	68 1e 3a 80 00       	push   $0x803a1e
  8008e9:	e8 98 03 00 00       	call   800c86 <cprintf>
  8008ee:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008f1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8008f8:	eb 29                	jmp    800923 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8008fa:	a1 24 50 80 00       	mov    0x805024,%eax
  8008ff:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800902:	81 c2 74 04 00 00    	add    $0x474,%edx
  800908:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80090c:	83 ec 04             	sub    $0x4,%esp
  80090f:	50                   	push   %eax
  800910:	ff 75 e4             	pushl  -0x1c(%ebp)
  800913:	68 3a 3a 80 00       	push   $0x803a3a
  800918:	e8 69 03 00 00       	call   800c86 <cprintf>
  80091d:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800920:	ff 45 e4             	incl   -0x1c(%ebp)
  800923:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800927:	7e d1                	jle    8008fa <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800929:	83 ec 0c             	sub    $0xc,%esp
  80092c:	68 49 3a 80 00       	push   $0x803a49
  800931:	e8 50 03 00 00       	call   800c86 <cprintf>
  800936:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800939:	a1 24 50 80 00       	mov    0x805024,%eax
  80093e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800944:	83 ec 08             	sub    $0x8,%esp
  800947:	50                   	push   %eax
  800948:	68 50 3a 80 00       	push   $0x803a50
  80094d:	e8 34 03 00 00       	call   800c86 <cprintf>
  800952:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800955:	a1 24 50 80 00       	mov    0x805024,%eax
  80095a:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800960:	83 ec 08             	sub    $0x8,%esp
  800963:	50                   	push   %eax
  800964:	68 70 3a 80 00       	push   $0x803a70
  800969:	e8 18 03 00 00       	call   800c86 <cprintf>
  80096e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800971:	83 ec 0c             	sub    $0xc,%esp
  800974:	68 30 39 80 00       	push   $0x803930
  800979:	e8 08 03 00 00       	call   800c86 <cprintf>
  80097e:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800981:	e8 f8 1a 00 00       	call   80247e <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800986:	e8 1f 00 00 00       	call   8009aa <exit>
}
  80098b:	90                   	nop
  80098c:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80098f:	5b                   	pop    %ebx
  800990:	5e                   	pop    %esi
  800991:	5f                   	pop    %edi
  800992:	5d                   	pop    %ebp
  800993:	c3                   	ret    

00800994 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800994:	55                   	push   %ebp
  800995:	89 e5                	mov    %esp,%ebp
  800997:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80099a:	83 ec 0c             	sub    $0xc,%esp
  80099d:	6a 00                	push   $0x0
  80099f:	e8 04 1d 00 00       	call   8026a8 <sys_destroy_env>
  8009a4:	83 c4 10             	add    $0x10,%esp
}
  8009a7:	90                   	nop
  8009a8:	c9                   	leave  
  8009a9:	c3                   	ret    

008009aa <exit>:

void
exit(void)
{
  8009aa:	55                   	push   %ebp
  8009ab:	89 e5                	mov    %esp,%ebp
  8009ad:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009b0:	e8 59 1d 00 00       	call   80270e <sys_exit_env>
}
  8009b5:	90                   	nop
  8009b6:	c9                   	leave  
  8009b7:	c3                   	ret    

008009b8 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009b8:	55                   	push   %ebp
  8009b9:	89 e5                	mov    %esp,%ebp
  8009bb:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009be:	8d 45 10             	lea    0x10(%ebp),%eax
  8009c1:	83 c0 04             	add    $0x4,%eax
  8009c4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009c7:	a1 28 51 80 00       	mov    0x805128,%eax
  8009cc:	85 c0                	test   %eax,%eax
  8009ce:	74 16                	je     8009e6 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009d0:	a1 28 51 80 00       	mov    0x805128,%eax
  8009d5:	83 ec 08             	sub    $0x8,%esp
  8009d8:	50                   	push   %eax
  8009d9:	68 5c 3b 80 00       	push   $0x803b5c
  8009de:	e8 a3 02 00 00       	call   800c86 <cprintf>
  8009e3:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009e6:	a1 04 50 80 00       	mov    0x805004,%eax
  8009eb:	83 ec 0c             	sub    $0xc,%esp
  8009ee:	ff 75 0c             	pushl  0xc(%ebp)
  8009f1:	ff 75 08             	pushl  0x8(%ebp)
  8009f4:	50                   	push   %eax
  8009f5:	68 64 3b 80 00       	push   $0x803b64
  8009fa:	6a 74                	push   $0x74
  8009fc:	e8 b2 02 00 00       	call   800cb3 <cprintf_colored>
  800a01:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a04:	8b 45 10             	mov    0x10(%ebp),%eax
  800a07:	83 ec 08             	sub    $0x8,%esp
  800a0a:	ff 75 f4             	pushl  -0xc(%ebp)
  800a0d:	50                   	push   %eax
  800a0e:	e8 04 02 00 00       	call   800c17 <vcprintf>
  800a13:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a16:	83 ec 08             	sub    $0x8,%esp
  800a19:	6a 00                	push   $0x0
  800a1b:	68 8c 3b 80 00       	push   $0x803b8c
  800a20:	e8 f2 01 00 00       	call   800c17 <vcprintf>
  800a25:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a28:	e8 7d ff ff ff       	call   8009aa <exit>

	// should not return here
	while (1) ;
  800a2d:	eb fe                	jmp    800a2d <_panic+0x75>

00800a2f <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a2f:	55                   	push   %ebp
  800a30:	89 e5                	mov    %esp,%ebp
  800a32:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a35:	a1 24 50 80 00       	mov    0x805024,%eax
  800a3a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a40:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a43:	39 c2                	cmp    %eax,%edx
  800a45:	74 14                	je     800a5b <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a47:	83 ec 04             	sub    $0x4,%esp
  800a4a:	68 90 3b 80 00       	push   $0x803b90
  800a4f:	6a 26                	push   $0x26
  800a51:	68 dc 3b 80 00       	push   $0x803bdc
  800a56:	e8 5d ff ff ff       	call   8009b8 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a5b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a62:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a69:	e9 c5 00 00 00       	jmp    800b33 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a6e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a71:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a78:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7b:	01 d0                	add    %edx,%eax
  800a7d:	8b 00                	mov    (%eax),%eax
  800a7f:	85 c0                	test   %eax,%eax
  800a81:	75 08                	jne    800a8b <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a83:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a86:	e9 a5 00 00 00       	jmp    800b30 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a8b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a92:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a99:	eb 69                	jmp    800b04 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a9b:	a1 24 50 80 00       	mov    0x805024,%eax
  800aa0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800aa6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800aa9:	89 d0                	mov    %edx,%eax
  800aab:	01 c0                	add    %eax,%eax
  800aad:	01 d0                	add    %edx,%eax
  800aaf:	c1 e0 03             	shl    $0x3,%eax
  800ab2:	01 c8                	add    %ecx,%eax
  800ab4:	8a 40 04             	mov    0x4(%eax),%al
  800ab7:	84 c0                	test   %al,%al
  800ab9:	75 46                	jne    800b01 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800abb:	a1 24 50 80 00       	mov    0x805024,%eax
  800ac0:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800ac6:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800ac9:	89 d0                	mov    %edx,%eax
  800acb:	01 c0                	add    %eax,%eax
  800acd:	01 d0                	add    %edx,%eax
  800acf:	c1 e0 03             	shl    $0x3,%eax
  800ad2:	01 c8                	add    %ecx,%eax
  800ad4:	8b 00                	mov    (%eax),%eax
  800ad6:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800ad9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800adc:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800ae1:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800ae3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ae6:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800aed:	8b 45 08             	mov    0x8(%ebp),%eax
  800af0:	01 c8                	add    %ecx,%eax
  800af2:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800af4:	39 c2                	cmp    %eax,%edx
  800af6:	75 09                	jne    800b01 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800af8:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800aff:	eb 15                	jmp    800b16 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b01:	ff 45 e8             	incl   -0x18(%ebp)
  800b04:	a1 24 50 80 00       	mov    0x805024,%eax
  800b09:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b0f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b12:	39 c2                	cmp    %eax,%edx
  800b14:	77 85                	ja     800a9b <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b16:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b1a:	75 14                	jne    800b30 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b1c:	83 ec 04             	sub    $0x4,%esp
  800b1f:	68 e8 3b 80 00       	push   $0x803be8
  800b24:	6a 3a                	push   $0x3a
  800b26:	68 dc 3b 80 00       	push   $0x803bdc
  800b2b:	e8 88 fe ff ff       	call   8009b8 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b30:	ff 45 f0             	incl   -0x10(%ebp)
  800b33:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b36:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b39:	0f 8c 2f ff ff ff    	jl     800a6e <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b3f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b46:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b4d:	eb 26                	jmp    800b75 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b4f:	a1 24 50 80 00       	mov    0x805024,%eax
  800b54:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b5a:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b5d:	89 d0                	mov    %edx,%eax
  800b5f:	01 c0                	add    %eax,%eax
  800b61:	01 d0                	add    %edx,%eax
  800b63:	c1 e0 03             	shl    $0x3,%eax
  800b66:	01 c8                	add    %ecx,%eax
  800b68:	8a 40 04             	mov    0x4(%eax),%al
  800b6b:	3c 01                	cmp    $0x1,%al
  800b6d:	75 03                	jne    800b72 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b6f:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b72:	ff 45 e0             	incl   -0x20(%ebp)
  800b75:	a1 24 50 80 00       	mov    0x805024,%eax
  800b7a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b80:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b83:	39 c2                	cmp    %eax,%edx
  800b85:	77 c8                	ja     800b4f <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b87:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b8a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b8d:	74 14                	je     800ba3 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b8f:	83 ec 04             	sub    $0x4,%esp
  800b92:	68 3c 3c 80 00       	push   $0x803c3c
  800b97:	6a 44                	push   $0x44
  800b99:	68 dc 3b 80 00       	push   $0x803bdc
  800b9e:	e8 15 fe ff ff       	call   8009b8 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800ba3:	90                   	nop
  800ba4:	c9                   	leave  
  800ba5:	c3                   	ret    

00800ba6 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800ba6:	55                   	push   %ebp
  800ba7:	89 e5                	mov    %esp,%ebp
  800ba9:	53                   	push   %ebx
  800baa:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bad:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb0:	8b 00                	mov    (%eax),%eax
  800bb2:	8d 48 01             	lea    0x1(%eax),%ecx
  800bb5:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bb8:	89 0a                	mov    %ecx,(%edx)
  800bba:	8b 55 08             	mov    0x8(%ebp),%edx
  800bbd:	88 d1                	mov    %dl,%cl
  800bbf:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bc2:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800bc6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc9:	8b 00                	mov    (%eax),%eax
  800bcb:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bd0:	75 30                	jne    800c02 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bd2:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800bd8:	a0 40 50 80 00       	mov    0x805040,%al
  800bdd:	0f b6 c0             	movzbl %al,%eax
  800be0:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800be3:	8b 09                	mov    (%ecx),%ecx
  800be5:	89 cb                	mov    %ecx,%ebx
  800be7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bea:	83 c1 08             	add    $0x8,%ecx
  800bed:	52                   	push   %edx
  800bee:	50                   	push   %eax
  800bef:	53                   	push   %ebx
  800bf0:	51                   	push   %ecx
  800bf1:	e8 2a 18 00 00       	call   802420 <sys_cputs>
  800bf6:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bf9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bfc:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c02:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c05:	8b 40 04             	mov    0x4(%eax),%eax
  800c08:	8d 50 01             	lea    0x1(%eax),%edx
  800c0b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c0e:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c11:	90                   	nop
  800c12:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c15:	c9                   	leave  
  800c16:	c3                   	ret    

00800c17 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c17:	55                   	push   %ebp
  800c18:	89 e5                	mov    %esp,%ebp
  800c1a:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c20:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c27:	00 00 00 
	b.cnt = 0;
  800c2a:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c31:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c34:	ff 75 0c             	pushl  0xc(%ebp)
  800c37:	ff 75 08             	pushl  0x8(%ebp)
  800c3a:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c40:	50                   	push   %eax
  800c41:	68 a6 0b 80 00       	push   $0x800ba6
  800c46:	e8 5a 02 00 00       	call   800ea5 <vprintfmt>
  800c4b:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c4e:	8b 15 2c 51 80 00    	mov    0x80512c,%edx
  800c54:	a0 40 50 80 00       	mov    0x805040,%al
  800c59:	0f b6 c0             	movzbl %al,%eax
  800c5c:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c62:	52                   	push   %edx
  800c63:	50                   	push   %eax
  800c64:	51                   	push   %ecx
  800c65:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c6b:	83 c0 08             	add    $0x8,%eax
  800c6e:	50                   	push   %eax
  800c6f:	e8 ac 17 00 00       	call   802420 <sys_cputs>
  800c74:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c77:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
	return b.cnt;
  800c7e:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c84:	c9                   	leave  
  800c85:	c3                   	ret    

00800c86 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c86:	55                   	push   %ebp
  800c87:	89 e5                	mov    %esp,%ebp
  800c89:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c8c:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	va_start(ap, fmt);
  800c93:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c96:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c99:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9c:	83 ec 08             	sub    $0x8,%esp
  800c9f:	ff 75 f4             	pushl  -0xc(%ebp)
  800ca2:	50                   	push   %eax
  800ca3:	e8 6f ff ff ff       	call   800c17 <vcprintf>
  800ca8:	83 c4 10             	add    $0x10,%esp
  800cab:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800cae:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cb1:	c9                   	leave  
  800cb2:	c3                   	ret    

00800cb3 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800cb3:	55                   	push   %ebp
  800cb4:	89 e5                	mov    %esp,%ebp
  800cb6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cb9:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc3:	c1 e0 08             	shl    $0x8,%eax
  800cc6:	a3 2c 51 80 00       	mov    %eax,0x80512c
	va_start(ap, fmt);
  800ccb:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cce:	83 c0 04             	add    $0x4,%eax
  800cd1:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cd4:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cd7:	83 ec 08             	sub    $0x8,%esp
  800cda:	ff 75 f4             	pushl  -0xc(%ebp)
  800cdd:	50                   	push   %eax
  800cde:	e8 34 ff ff ff       	call   800c17 <vcprintf>
  800ce3:	83 c4 10             	add    $0x10,%esp
  800ce6:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800ce9:	c7 05 2c 51 80 00 00 	movl   $0x700,0x80512c
  800cf0:	07 00 00 

	return cnt;
  800cf3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cf6:	c9                   	leave  
  800cf7:	c3                   	ret    

00800cf8 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800cf8:	55                   	push   %ebp
  800cf9:	89 e5                	mov    %esp,%ebp
  800cfb:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800cfe:	e8 61 17 00 00       	call   802464 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d03:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d06:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d09:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0c:	83 ec 08             	sub    $0x8,%esp
  800d0f:	ff 75 f4             	pushl  -0xc(%ebp)
  800d12:	50                   	push   %eax
  800d13:	e8 ff fe ff ff       	call   800c17 <vcprintf>
  800d18:	83 c4 10             	add    $0x10,%esp
  800d1b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d1e:	e8 5b 17 00 00       	call   80247e <sys_unlock_cons>
	return cnt;
  800d23:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d26:	c9                   	leave  
  800d27:	c3                   	ret    

00800d28 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d28:	55                   	push   %ebp
  800d29:	89 e5                	mov    %esp,%ebp
  800d2b:	53                   	push   %ebx
  800d2c:	83 ec 14             	sub    $0x14,%esp
  800d2f:	8b 45 10             	mov    0x10(%ebp),%eax
  800d32:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d35:	8b 45 14             	mov    0x14(%ebp),%eax
  800d38:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d3b:	8b 45 18             	mov    0x18(%ebp),%eax
  800d3e:	ba 00 00 00 00       	mov    $0x0,%edx
  800d43:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d46:	77 55                	ja     800d9d <printnum+0x75>
  800d48:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d4b:	72 05                	jb     800d52 <printnum+0x2a>
  800d4d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d50:	77 4b                	ja     800d9d <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d52:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d55:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d58:	8b 45 18             	mov    0x18(%ebp),%eax
  800d5b:	ba 00 00 00 00       	mov    $0x0,%edx
  800d60:	52                   	push   %edx
  800d61:	50                   	push   %eax
  800d62:	ff 75 f4             	pushl  -0xc(%ebp)
  800d65:	ff 75 f0             	pushl  -0x10(%ebp)
  800d68:	e8 53 27 00 00       	call   8034c0 <__udivdi3>
  800d6d:	83 c4 10             	add    $0x10,%esp
  800d70:	83 ec 04             	sub    $0x4,%esp
  800d73:	ff 75 20             	pushl  0x20(%ebp)
  800d76:	53                   	push   %ebx
  800d77:	ff 75 18             	pushl  0x18(%ebp)
  800d7a:	52                   	push   %edx
  800d7b:	50                   	push   %eax
  800d7c:	ff 75 0c             	pushl  0xc(%ebp)
  800d7f:	ff 75 08             	pushl  0x8(%ebp)
  800d82:	e8 a1 ff ff ff       	call   800d28 <printnum>
  800d87:	83 c4 20             	add    $0x20,%esp
  800d8a:	eb 1a                	jmp    800da6 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d8c:	83 ec 08             	sub    $0x8,%esp
  800d8f:	ff 75 0c             	pushl  0xc(%ebp)
  800d92:	ff 75 20             	pushl  0x20(%ebp)
  800d95:	8b 45 08             	mov    0x8(%ebp),%eax
  800d98:	ff d0                	call   *%eax
  800d9a:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800d9d:	ff 4d 1c             	decl   0x1c(%ebp)
  800da0:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800da4:	7f e6                	jg     800d8c <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800da6:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800da9:	bb 00 00 00 00       	mov    $0x0,%ebx
  800dae:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800db1:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800db4:	53                   	push   %ebx
  800db5:	51                   	push   %ecx
  800db6:	52                   	push   %edx
  800db7:	50                   	push   %eax
  800db8:	e8 13 28 00 00       	call   8035d0 <__umoddi3>
  800dbd:	83 c4 10             	add    $0x10,%esp
  800dc0:	05 b4 3e 80 00       	add    $0x803eb4,%eax
  800dc5:	8a 00                	mov    (%eax),%al
  800dc7:	0f be c0             	movsbl %al,%eax
  800dca:	83 ec 08             	sub    $0x8,%esp
  800dcd:	ff 75 0c             	pushl  0xc(%ebp)
  800dd0:	50                   	push   %eax
  800dd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd4:	ff d0                	call   *%eax
  800dd6:	83 c4 10             	add    $0x10,%esp
}
  800dd9:	90                   	nop
  800dda:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800ddd:	c9                   	leave  
  800dde:	c3                   	ret    

00800ddf <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800ddf:	55                   	push   %ebp
  800de0:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800de2:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800de6:	7e 1c                	jle    800e04 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800de8:	8b 45 08             	mov    0x8(%ebp),%eax
  800deb:	8b 00                	mov    (%eax),%eax
  800ded:	8d 50 08             	lea    0x8(%eax),%edx
  800df0:	8b 45 08             	mov    0x8(%ebp),%eax
  800df3:	89 10                	mov    %edx,(%eax)
  800df5:	8b 45 08             	mov    0x8(%ebp),%eax
  800df8:	8b 00                	mov    (%eax),%eax
  800dfa:	83 e8 08             	sub    $0x8,%eax
  800dfd:	8b 50 04             	mov    0x4(%eax),%edx
  800e00:	8b 00                	mov    (%eax),%eax
  800e02:	eb 40                	jmp    800e44 <getuint+0x65>
	else if (lflag)
  800e04:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e08:	74 1e                	je     800e28 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e0a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0d:	8b 00                	mov    (%eax),%eax
  800e0f:	8d 50 04             	lea    0x4(%eax),%edx
  800e12:	8b 45 08             	mov    0x8(%ebp),%eax
  800e15:	89 10                	mov    %edx,(%eax)
  800e17:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1a:	8b 00                	mov    (%eax),%eax
  800e1c:	83 e8 04             	sub    $0x4,%eax
  800e1f:	8b 00                	mov    (%eax),%eax
  800e21:	ba 00 00 00 00       	mov    $0x0,%edx
  800e26:	eb 1c                	jmp    800e44 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e28:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2b:	8b 00                	mov    (%eax),%eax
  800e2d:	8d 50 04             	lea    0x4(%eax),%edx
  800e30:	8b 45 08             	mov    0x8(%ebp),%eax
  800e33:	89 10                	mov    %edx,(%eax)
  800e35:	8b 45 08             	mov    0x8(%ebp),%eax
  800e38:	8b 00                	mov    (%eax),%eax
  800e3a:	83 e8 04             	sub    $0x4,%eax
  800e3d:	8b 00                	mov    (%eax),%eax
  800e3f:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e44:	5d                   	pop    %ebp
  800e45:	c3                   	ret    

00800e46 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e46:	55                   	push   %ebp
  800e47:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e49:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e4d:	7e 1c                	jle    800e6b <getint+0x25>
		return va_arg(*ap, long long);
  800e4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e52:	8b 00                	mov    (%eax),%eax
  800e54:	8d 50 08             	lea    0x8(%eax),%edx
  800e57:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5a:	89 10                	mov    %edx,(%eax)
  800e5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5f:	8b 00                	mov    (%eax),%eax
  800e61:	83 e8 08             	sub    $0x8,%eax
  800e64:	8b 50 04             	mov    0x4(%eax),%edx
  800e67:	8b 00                	mov    (%eax),%eax
  800e69:	eb 38                	jmp    800ea3 <getint+0x5d>
	else if (lflag)
  800e6b:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e6f:	74 1a                	je     800e8b <getint+0x45>
		return va_arg(*ap, long);
  800e71:	8b 45 08             	mov    0x8(%ebp),%eax
  800e74:	8b 00                	mov    (%eax),%eax
  800e76:	8d 50 04             	lea    0x4(%eax),%edx
  800e79:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7c:	89 10                	mov    %edx,(%eax)
  800e7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e81:	8b 00                	mov    (%eax),%eax
  800e83:	83 e8 04             	sub    $0x4,%eax
  800e86:	8b 00                	mov    (%eax),%eax
  800e88:	99                   	cltd   
  800e89:	eb 18                	jmp    800ea3 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e8e:	8b 00                	mov    (%eax),%eax
  800e90:	8d 50 04             	lea    0x4(%eax),%edx
  800e93:	8b 45 08             	mov    0x8(%ebp),%eax
  800e96:	89 10                	mov    %edx,(%eax)
  800e98:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9b:	8b 00                	mov    (%eax),%eax
  800e9d:	83 e8 04             	sub    $0x4,%eax
  800ea0:	8b 00                	mov    (%eax),%eax
  800ea2:	99                   	cltd   
}
  800ea3:	5d                   	pop    %ebp
  800ea4:	c3                   	ret    

00800ea5 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800ea5:	55                   	push   %ebp
  800ea6:	89 e5                	mov    %esp,%ebp
  800ea8:	56                   	push   %esi
  800ea9:	53                   	push   %ebx
  800eaa:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ead:	eb 17                	jmp    800ec6 <vprintfmt+0x21>
			if (ch == '\0')
  800eaf:	85 db                	test   %ebx,%ebx
  800eb1:	0f 84 c1 03 00 00    	je     801278 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800eb7:	83 ec 08             	sub    $0x8,%esp
  800eba:	ff 75 0c             	pushl  0xc(%ebp)
  800ebd:	53                   	push   %ebx
  800ebe:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec1:	ff d0                	call   *%eax
  800ec3:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ec6:	8b 45 10             	mov    0x10(%ebp),%eax
  800ec9:	8d 50 01             	lea    0x1(%eax),%edx
  800ecc:	89 55 10             	mov    %edx,0x10(%ebp)
  800ecf:	8a 00                	mov    (%eax),%al
  800ed1:	0f b6 d8             	movzbl %al,%ebx
  800ed4:	83 fb 25             	cmp    $0x25,%ebx
  800ed7:	75 d6                	jne    800eaf <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800ed9:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800edd:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800ee4:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800eeb:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ef2:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800ef9:	8b 45 10             	mov    0x10(%ebp),%eax
  800efc:	8d 50 01             	lea    0x1(%eax),%edx
  800eff:	89 55 10             	mov    %edx,0x10(%ebp)
  800f02:	8a 00                	mov    (%eax),%al
  800f04:	0f b6 d8             	movzbl %al,%ebx
  800f07:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f0a:	83 f8 5b             	cmp    $0x5b,%eax
  800f0d:	0f 87 3d 03 00 00    	ja     801250 <vprintfmt+0x3ab>
  800f13:	8b 04 85 d8 3e 80 00 	mov    0x803ed8(,%eax,4),%eax
  800f1a:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f1c:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f20:	eb d7                	jmp    800ef9 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f22:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f26:	eb d1                	jmp    800ef9 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f28:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f2f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f32:	89 d0                	mov    %edx,%eax
  800f34:	c1 e0 02             	shl    $0x2,%eax
  800f37:	01 d0                	add    %edx,%eax
  800f39:	01 c0                	add    %eax,%eax
  800f3b:	01 d8                	add    %ebx,%eax
  800f3d:	83 e8 30             	sub    $0x30,%eax
  800f40:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f43:	8b 45 10             	mov    0x10(%ebp),%eax
  800f46:	8a 00                	mov    (%eax),%al
  800f48:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f4b:	83 fb 2f             	cmp    $0x2f,%ebx
  800f4e:	7e 3e                	jle    800f8e <vprintfmt+0xe9>
  800f50:	83 fb 39             	cmp    $0x39,%ebx
  800f53:	7f 39                	jg     800f8e <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f55:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f58:	eb d5                	jmp    800f2f <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f5a:	8b 45 14             	mov    0x14(%ebp),%eax
  800f5d:	83 c0 04             	add    $0x4,%eax
  800f60:	89 45 14             	mov    %eax,0x14(%ebp)
  800f63:	8b 45 14             	mov    0x14(%ebp),%eax
  800f66:	83 e8 04             	sub    $0x4,%eax
  800f69:	8b 00                	mov    (%eax),%eax
  800f6b:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f6e:	eb 1f                	jmp    800f8f <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f70:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f74:	79 83                	jns    800ef9 <vprintfmt+0x54>
				width = 0;
  800f76:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f7d:	e9 77 ff ff ff       	jmp    800ef9 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f82:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f89:	e9 6b ff ff ff       	jmp    800ef9 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f8e:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f8f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f93:	0f 89 60 ff ff ff    	jns    800ef9 <vprintfmt+0x54>
				width = precision, precision = -1;
  800f99:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f9c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800f9f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800fa6:	e9 4e ff ff ff       	jmp    800ef9 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800fab:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800fae:	e9 46 ff ff ff       	jmp    800ef9 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fb3:	8b 45 14             	mov    0x14(%ebp),%eax
  800fb6:	83 c0 04             	add    $0x4,%eax
  800fb9:	89 45 14             	mov    %eax,0x14(%ebp)
  800fbc:	8b 45 14             	mov    0x14(%ebp),%eax
  800fbf:	83 e8 04             	sub    $0x4,%eax
  800fc2:	8b 00                	mov    (%eax),%eax
  800fc4:	83 ec 08             	sub    $0x8,%esp
  800fc7:	ff 75 0c             	pushl  0xc(%ebp)
  800fca:	50                   	push   %eax
  800fcb:	8b 45 08             	mov    0x8(%ebp),%eax
  800fce:	ff d0                	call   *%eax
  800fd0:	83 c4 10             	add    $0x10,%esp
			break;
  800fd3:	e9 9b 02 00 00       	jmp    801273 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fd8:	8b 45 14             	mov    0x14(%ebp),%eax
  800fdb:	83 c0 04             	add    $0x4,%eax
  800fde:	89 45 14             	mov    %eax,0x14(%ebp)
  800fe1:	8b 45 14             	mov    0x14(%ebp),%eax
  800fe4:	83 e8 04             	sub    $0x4,%eax
  800fe7:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800fe9:	85 db                	test   %ebx,%ebx
  800feb:	79 02                	jns    800fef <vprintfmt+0x14a>
				err = -err;
  800fed:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800fef:	83 fb 64             	cmp    $0x64,%ebx
  800ff2:	7f 0b                	jg     800fff <vprintfmt+0x15a>
  800ff4:	8b 34 9d 20 3d 80 00 	mov    0x803d20(,%ebx,4),%esi
  800ffb:	85 f6                	test   %esi,%esi
  800ffd:	75 19                	jne    801018 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800fff:	53                   	push   %ebx
  801000:	68 c5 3e 80 00       	push   $0x803ec5
  801005:	ff 75 0c             	pushl  0xc(%ebp)
  801008:	ff 75 08             	pushl  0x8(%ebp)
  80100b:	e8 70 02 00 00       	call   801280 <printfmt>
  801010:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801013:	e9 5b 02 00 00       	jmp    801273 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  801018:	56                   	push   %esi
  801019:	68 ce 3e 80 00       	push   $0x803ece
  80101e:	ff 75 0c             	pushl  0xc(%ebp)
  801021:	ff 75 08             	pushl  0x8(%ebp)
  801024:	e8 57 02 00 00       	call   801280 <printfmt>
  801029:	83 c4 10             	add    $0x10,%esp
			break;
  80102c:	e9 42 02 00 00       	jmp    801273 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801031:	8b 45 14             	mov    0x14(%ebp),%eax
  801034:	83 c0 04             	add    $0x4,%eax
  801037:	89 45 14             	mov    %eax,0x14(%ebp)
  80103a:	8b 45 14             	mov    0x14(%ebp),%eax
  80103d:	83 e8 04             	sub    $0x4,%eax
  801040:	8b 30                	mov    (%eax),%esi
  801042:	85 f6                	test   %esi,%esi
  801044:	75 05                	jne    80104b <vprintfmt+0x1a6>
				p = "(null)";
  801046:	be d1 3e 80 00       	mov    $0x803ed1,%esi
			if (width > 0 && padc != '-')
  80104b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80104f:	7e 6d                	jle    8010be <vprintfmt+0x219>
  801051:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801055:	74 67                	je     8010be <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801057:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80105a:	83 ec 08             	sub    $0x8,%esp
  80105d:	50                   	push   %eax
  80105e:	56                   	push   %esi
  80105f:	e8 1e 03 00 00       	call   801382 <strnlen>
  801064:	83 c4 10             	add    $0x10,%esp
  801067:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80106a:	eb 16                	jmp    801082 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80106c:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801070:	83 ec 08             	sub    $0x8,%esp
  801073:	ff 75 0c             	pushl  0xc(%ebp)
  801076:	50                   	push   %eax
  801077:	8b 45 08             	mov    0x8(%ebp),%eax
  80107a:	ff d0                	call   *%eax
  80107c:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  80107f:	ff 4d e4             	decl   -0x1c(%ebp)
  801082:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801086:	7f e4                	jg     80106c <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801088:	eb 34                	jmp    8010be <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80108a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  80108e:	74 1c                	je     8010ac <vprintfmt+0x207>
  801090:	83 fb 1f             	cmp    $0x1f,%ebx
  801093:	7e 05                	jle    80109a <vprintfmt+0x1f5>
  801095:	83 fb 7e             	cmp    $0x7e,%ebx
  801098:	7e 12                	jle    8010ac <vprintfmt+0x207>
					putch('?', putdat);
  80109a:	83 ec 08             	sub    $0x8,%esp
  80109d:	ff 75 0c             	pushl  0xc(%ebp)
  8010a0:	6a 3f                	push   $0x3f
  8010a2:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a5:	ff d0                	call   *%eax
  8010a7:	83 c4 10             	add    $0x10,%esp
  8010aa:	eb 0f                	jmp    8010bb <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010ac:	83 ec 08             	sub    $0x8,%esp
  8010af:	ff 75 0c             	pushl  0xc(%ebp)
  8010b2:	53                   	push   %ebx
  8010b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8010b6:	ff d0                	call   *%eax
  8010b8:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010bb:	ff 4d e4             	decl   -0x1c(%ebp)
  8010be:	89 f0                	mov    %esi,%eax
  8010c0:	8d 70 01             	lea    0x1(%eax),%esi
  8010c3:	8a 00                	mov    (%eax),%al
  8010c5:	0f be d8             	movsbl %al,%ebx
  8010c8:	85 db                	test   %ebx,%ebx
  8010ca:	74 24                	je     8010f0 <vprintfmt+0x24b>
  8010cc:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010d0:	78 b8                	js     80108a <vprintfmt+0x1e5>
  8010d2:	ff 4d e0             	decl   -0x20(%ebp)
  8010d5:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010d9:	79 af                	jns    80108a <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010db:	eb 13                	jmp    8010f0 <vprintfmt+0x24b>
				putch(' ', putdat);
  8010dd:	83 ec 08             	sub    $0x8,%esp
  8010e0:	ff 75 0c             	pushl  0xc(%ebp)
  8010e3:	6a 20                	push   $0x20
  8010e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e8:	ff d0                	call   *%eax
  8010ea:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010ed:	ff 4d e4             	decl   -0x1c(%ebp)
  8010f0:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010f4:	7f e7                	jg     8010dd <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010f6:	e9 78 01 00 00       	jmp    801273 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010fb:	83 ec 08             	sub    $0x8,%esp
  8010fe:	ff 75 e8             	pushl  -0x18(%ebp)
  801101:	8d 45 14             	lea    0x14(%ebp),%eax
  801104:	50                   	push   %eax
  801105:	e8 3c fd ff ff       	call   800e46 <getint>
  80110a:	83 c4 10             	add    $0x10,%esp
  80110d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801110:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801113:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801116:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801119:	85 d2                	test   %edx,%edx
  80111b:	79 23                	jns    801140 <vprintfmt+0x29b>
				putch('-', putdat);
  80111d:	83 ec 08             	sub    $0x8,%esp
  801120:	ff 75 0c             	pushl  0xc(%ebp)
  801123:	6a 2d                	push   $0x2d
  801125:	8b 45 08             	mov    0x8(%ebp),%eax
  801128:	ff d0                	call   *%eax
  80112a:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  80112d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801130:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801133:	f7 d8                	neg    %eax
  801135:	83 d2 00             	adc    $0x0,%edx
  801138:	f7 da                	neg    %edx
  80113a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80113d:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801140:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801147:	e9 bc 00 00 00       	jmp    801208 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80114c:	83 ec 08             	sub    $0x8,%esp
  80114f:	ff 75 e8             	pushl  -0x18(%ebp)
  801152:	8d 45 14             	lea    0x14(%ebp),%eax
  801155:	50                   	push   %eax
  801156:	e8 84 fc ff ff       	call   800ddf <getuint>
  80115b:	83 c4 10             	add    $0x10,%esp
  80115e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801161:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801164:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80116b:	e9 98 00 00 00       	jmp    801208 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801170:	83 ec 08             	sub    $0x8,%esp
  801173:	ff 75 0c             	pushl  0xc(%ebp)
  801176:	6a 58                	push   $0x58
  801178:	8b 45 08             	mov    0x8(%ebp),%eax
  80117b:	ff d0                	call   *%eax
  80117d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801180:	83 ec 08             	sub    $0x8,%esp
  801183:	ff 75 0c             	pushl  0xc(%ebp)
  801186:	6a 58                	push   $0x58
  801188:	8b 45 08             	mov    0x8(%ebp),%eax
  80118b:	ff d0                	call   *%eax
  80118d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801190:	83 ec 08             	sub    $0x8,%esp
  801193:	ff 75 0c             	pushl  0xc(%ebp)
  801196:	6a 58                	push   $0x58
  801198:	8b 45 08             	mov    0x8(%ebp),%eax
  80119b:	ff d0                	call   *%eax
  80119d:	83 c4 10             	add    $0x10,%esp
			break;
  8011a0:	e9 ce 00 00 00       	jmp    801273 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011a5:	83 ec 08             	sub    $0x8,%esp
  8011a8:	ff 75 0c             	pushl  0xc(%ebp)
  8011ab:	6a 30                	push   $0x30
  8011ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b0:	ff d0                	call   *%eax
  8011b2:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011b5:	83 ec 08             	sub    $0x8,%esp
  8011b8:	ff 75 0c             	pushl  0xc(%ebp)
  8011bb:	6a 78                	push   $0x78
  8011bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c0:	ff d0                	call   *%eax
  8011c2:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011c5:	8b 45 14             	mov    0x14(%ebp),%eax
  8011c8:	83 c0 04             	add    $0x4,%eax
  8011cb:	89 45 14             	mov    %eax,0x14(%ebp)
  8011ce:	8b 45 14             	mov    0x14(%ebp),%eax
  8011d1:	83 e8 04             	sub    $0x4,%eax
  8011d4:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011d6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011d9:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011e0:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011e7:	eb 1f                	jmp    801208 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011e9:	83 ec 08             	sub    $0x8,%esp
  8011ec:	ff 75 e8             	pushl  -0x18(%ebp)
  8011ef:	8d 45 14             	lea    0x14(%ebp),%eax
  8011f2:	50                   	push   %eax
  8011f3:	e8 e7 fb ff ff       	call   800ddf <getuint>
  8011f8:	83 c4 10             	add    $0x10,%esp
  8011fb:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011fe:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801201:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801208:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80120c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80120f:	83 ec 04             	sub    $0x4,%esp
  801212:	52                   	push   %edx
  801213:	ff 75 e4             	pushl  -0x1c(%ebp)
  801216:	50                   	push   %eax
  801217:	ff 75 f4             	pushl  -0xc(%ebp)
  80121a:	ff 75 f0             	pushl  -0x10(%ebp)
  80121d:	ff 75 0c             	pushl  0xc(%ebp)
  801220:	ff 75 08             	pushl  0x8(%ebp)
  801223:	e8 00 fb ff ff       	call   800d28 <printnum>
  801228:	83 c4 20             	add    $0x20,%esp
			break;
  80122b:	eb 46                	jmp    801273 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  80122d:	83 ec 08             	sub    $0x8,%esp
  801230:	ff 75 0c             	pushl  0xc(%ebp)
  801233:	53                   	push   %ebx
  801234:	8b 45 08             	mov    0x8(%ebp),%eax
  801237:	ff d0                	call   *%eax
  801239:	83 c4 10             	add    $0x10,%esp
			break;
  80123c:	eb 35                	jmp    801273 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  80123e:	c6 05 40 50 80 00 00 	movb   $0x0,0x805040
			break;
  801245:	eb 2c                	jmp    801273 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801247:	c6 05 40 50 80 00 01 	movb   $0x1,0x805040
			break;
  80124e:	eb 23                	jmp    801273 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801250:	83 ec 08             	sub    $0x8,%esp
  801253:	ff 75 0c             	pushl  0xc(%ebp)
  801256:	6a 25                	push   $0x25
  801258:	8b 45 08             	mov    0x8(%ebp),%eax
  80125b:	ff d0                	call   *%eax
  80125d:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801260:	ff 4d 10             	decl   0x10(%ebp)
  801263:	eb 03                	jmp    801268 <vprintfmt+0x3c3>
  801265:	ff 4d 10             	decl   0x10(%ebp)
  801268:	8b 45 10             	mov    0x10(%ebp),%eax
  80126b:	48                   	dec    %eax
  80126c:	8a 00                	mov    (%eax),%al
  80126e:	3c 25                	cmp    $0x25,%al
  801270:	75 f3                	jne    801265 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801272:	90                   	nop
		}
	}
  801273:	e9 35 fc ff ff       	jmp    800ead <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801278:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801279:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80127c:	5b                   	pop    %ebx
  80127d:	5e                   	pop    %esi
  80127e:	5d                   	pop    %ebp
  80127f:	c3                   	ret    

00801280 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801280:	55                   	push   %ebp
  801281:	89 e5                	mov    %esp,%ebp
  801283:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801286:	8d 45 10             	lea    0x10(%ebp),%eax
  801289:	83 c0 04             	add    $0x4,%eax
  80128c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80128f:	8b 45 10             	mov    0x10(%ebp),%eax
  801292:	ff 75 f4             	pushl  -0xc(%ebp)
  801295:	50                   	push   %eax
  801296:	ff 75 0c             	pushl  0xc(%ebp)
  801299:	ff 75 08             	pushl  0x8(%ebp)
  80129c:	e8 04 fc ff ff       	call   800ea5 <vprintfmt>
  8012a1:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012a4:	90                   	nop
  8012a5:	c9                   	leave  
  8012a6:	c3                   	ret    

008012a7 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012a7:	55                   	push   %ebp
  8012a8:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ad:	8b 40 08             	mov    0x8(%eax),%eax
  8012b0:	8d 50 01             	lea    0x1(%eax),%edx
  8012b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b6:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012bc:	8b 10                	mov    (%eax),%edx
  8012be:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c1:	8b 40 04             	mov    0x4(%eax),%eax
  8012c4:	39 c2                	cmp    %eax,%edx
  8012c6:	73 12                	jae    8012da <sprintputch+0x33>
		*b->buf++ = ch;
  8012c8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cb:	8b 00                	mov    (%eax),%eax
  8012cd:	8d 48 01             	lea    0x1(%eax),%ecx
  8012d0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012d3:	89 0a                	mov    %ecx,(%edx)
  8012d5:	8b 55 08             	mov    0x8(%ebp),%edx
  8012d8:	88 10                	mov    %dl,(%eax)
}
  8012da:	90                   	nop
  8012db:	5d                   	pop    %ebp
  8012dc:	c3                   	ret    

008012dd <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012dd:	55                   	push   %ebp
  8012de:	89 e5                	mov    %esp,%ebp
  8012e0:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012e6:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012e9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ec:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012ef:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f2:	01 d0                	add    %edx,%eax
  8012f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012f7:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8012fe:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801302:	74 06                	je     80130a <vsnprintf+0x2d>
  801304:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801308:	7f 07                	jg     801311 <vsnprintf+0x34>
		return -E_INVAL;
  80130a:	b8 03 00 00 00       	mov    $0x3,%eax
  80130f:	eb 20                	jmp    801331 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801311:	ff 75 14             	pushl  0x14(%ebp)
  801314:	ff 75 10             	pushl  0x10(%ebp)
  801317:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80131a:	50                   	push   %eax
  80131b:	68 a7 12 80 00       	push   $0x8012a7
  801320:	e8 80 fb ff ff       	call   800ea5 <vprintfmt>
  801325:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  801328:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80132b:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  80132e:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801331:	c9                   	leave  
  801332:	c3                   	ret    

00801333 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801333:	55                   	push   %ebp
  801334:	89 e5                	mov    %esp,%ebp
  801336:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  801339:	8d 45 10             	lea    0x10(%ebp),%eax
  80133c:	83 c0 04             	add    $0x4,%eax
  80133f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801342:	8b 45 10             	mov    0x10(%ebp),%eax
  801345:	ff 75 f4             	pushl  -0xc(%ebp)
  801348:	50                   	push   %eax
  801349:	ff 75 0c             	pushl  0xc(%ebp)
  80134c:	ff 75 08             	pushl  0x8(%ebp)
  80134f:	e8 89 ff ff ff       	call   8012dd <vsnprintf>
  801354:	83 c4 10             	add    $0x10,%esp
  801357:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80135a:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80135d:	c9                   	leave  
  80135e:	c3                   	ret    

0080135f <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  80135f:	55                   	push   %ebp
  801360:	89 e5                	mov    %esp,%ebp
  801362:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801365:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80136c:	eb 06                	jmp    801374 <strlen+0x15>
		n++;
  80136e:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801371:	ff 45 08             	incl   0x8(%ebp)
  801374:	8b 45 08             	mov    0x8(%ebp),%eax
  801377:	8a 00                	mov    (%eax),%al
  801379:	84 c0                	test   %al,%al
  80137b:	75 f1                	jne    80136e <strlen+0xf>
		n++;
	return n;
  80137d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801380:	c9                   	leave  
  801381:	c3                   	ret    

00801382 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801382:	55                   	push   %ebp
  801383:	89 e5                	mov    %esp,%ebp
  801385:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801388:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80138f:	eb 09                	jmp    80139a <strnlen+0x18>
		n++;
  801391:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801394:	ff 45 08             	incl   0x8(%ebp)
  801397:	ff 4d 0c             	decl   0xc(%ebp)
  80139a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80139e:	74 09                	je     8013a9 <strnlen+0x27>
  8013a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a3:	8a 00                	mov    (%eax),%al
  8013a5:	84 c0                	test   %al,%al
  8013a7:	75 e8                	jne    801391 <strnlen+0xf>
		n++;
	return n;
  8013a9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013ac:	c9                   	leave  
  8013ad:	c3                   	ret    

008013ae <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013ae:	55                   	push   %ebp
  8013af:	89 e5                	mov    %esp,%ebp
  8013b1:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013b4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8013ba:	90                   	nop
  8013bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013be:	8d 50 01             	lea    0x1(%eax),%edx
  8013c1:	89 55 08             	mov    %edx,0x8(%ebp)
  8013c4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013c7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013ca:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013cd:	8a 12                	mov    (%edx),%dl
  8013cf:	88 10                	mov    %dl,(%eax)
  8013d1:	8a 00                	mov    (%eax),%al
  8013d3:	84 c0                	test   %al,%al
  8013d5:	75 e4                	jne    8013bb <strcpy+0xd>
		/* do nothing */;
	return ret;
  8013d7:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013da:	c9                   	leave  
  8013db:	c3                   	ret    

008013dc <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8013dc:	55                   	push   %ebp
  8013dd:	89 e5                	mov    %esp,%ebp
  8013df:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8013e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8013e8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013ef:	eb 1f                	jmp    801410 <strncpy+0x34>
		*dst++ = *src;
  8013f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f4:	8d 50 01             	lea    0x1(%eax),%edx
  8013f7:	89 55 08             	mov    %edx,0x8(%ebp)
  8013fa:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013fd:	8a 12                	mov    (%edx),%dl
  8013ff:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801401:	8b 45 0c             	mov    0xc(%ebp),%eax
  801404:	8a 00                	mov    (%eax),%al
  801406:	84 c0                	test   %al,%al
  801408:	74 03                	je     80140d <strncpy+0x31>
			src++;
  80140a:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80140d:	ff 45 fc             	incl   -0x4(%ebp)
  801410:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801413:	3b 45 10             	cmp    0x10(%ebp),%eax
  801416:	72 d9                	jb     8013f1 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  801418:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80141b:	c9                   	leave  
  80141c:	c3                   	ret    

0080141d <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  80141d:	55                   	push   %ebp
  80141e:	89 e5                	mov    %esp,%ebp
  801420:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801423:	8b 45 08             	mov    0x8(%ebp),%eax
  801426:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  801429:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80142d:	74 30                	je     80145f <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  80142f:	eb 16                	jmp    801447 <strlcpy+0x2a>
			*dst++ = *src++;
  801431:	8b 45 08             	mov    0x8(%ebp),%eax
  801434:	8d 50 01             	lea    0x1(%eax),%edx
  801437:	89 55 08             	mov    %edx,0x8(%ebp)
  80143a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80143d:	8d 4a 01             	lea    0x1(%edx),%ecx
  801440:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801443:	8a 12                	mov    (%edx),%dl
  801445:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801447:	ff 4d 10             	decl   0x10(%ebp)
  80144a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80144e:	74 09                	je     801459 <strlcpy+0x3c>
  801450:	8b 45 0c             	mov    0xc(%ebp),%eax
  801453:	8a 00                	mov    (%eax),%al
  801455:	84 c0                	test   %al,%al
  801457:	75 d8                	jne    801431 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801459:	8b 45 08             	mov    0x8(%ebp),%eax
  80145c:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  80145f:	8b 55 08             	mov    0x8(%ebp),%edx
  801462:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801465:	29 c2                	sub    %eax,%edx
  801467:	89 d0                	mov    %edx,%eax
}
  801469:	c9                   	leave  
  80146a:	c3                   	ret    

0080146b <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80146b:	55                   	push   %ebp
  80146c:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  80146e:	eb 06                	jmp    801476 <strcmp+0xb>
		p++, q++;
  801470:	ff 45 08             	incl   0x8(%ebp)
  801473:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801476:	8b 45 08             	mov    0x8(%ebp),%eax
  801479:	8a 00                	mov    (%eax),%al
  80147b:	84 c0                	test   %al,%al
  80147d:	74 0e                	je     80148d <strcmp+0x22>
  80147f:	8b 45 08             	mov    0x8(%ebp),%eax
  801482:	8a 10                	mov    (%eax),%dl
  801484:	8b 45 0c             	mov    0xc(%ebp),%eax
  801487:	8a 00                	mov    (%eax),%al
  801489:	38 c2                	cmp    %al,%dl
  80148b:	74 e3                	je     801470 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80148d:	8b 45 08             	mov    0x8(%ebp),%eax
  801490:	8a 00                	mov    (%eax),%al
  801492:	0f b6 d0             	movzbl %al,%edx
  801495:	8b 45 0c             	mov    0xc(%ebp),%eax
  801498:	8a 00                	mov    (%eax),%al
  80149a:	0f b6 c0             	movzbl %al,%eax
  80149d:	29 c2                	sub    %eax,%edx
  80149f:	89 d0                	mov    %edx,%eax
}
  8014a1:	5d                   	pop    %ebp
  8014a2:	c3                   	ret    

008014a3 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8014a3:	55                   	push   %ebp
  8014a4:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8014a6:	eb 09                	jmp    8014b1 <strncmp+0xe>
		n--, p++, q++;
  8014a8:	ff 4d 10             	decl   0x10(%ebp)
  8014ab:	ff 45 08             	incl   0x8(%ebp)
  8014ae:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014b1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014b5:	74 17                	je     8014ce <strncmp+0x2b>
  8014b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ba:	8a 00                	mov    (%eax),%al
  8014bc:	84 c0                	test   %al,%al
  8014be:	74 0e                	je     8014ce <strncmp+0x2b>
  8014c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c3:	8a 10                	mov    (%eax),%dl
  8014c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c8:	8a 00                	mov    (%eax),%al
  8014ca:	38 c2                	cmp    %al,%dl
  8014cc:	74 da                	je     8014a8 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014ce:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014d2:	75 07                	jne    8014db <strncmp+0x38>
		return 0;
  8014d4:	b8 00 00 00 00       	mov    $0x0,%eax
  8014d9:	eb 14                	jmp    8014ef <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8014db:	8b 45 08             	mov    0x8(%ebp),%eax
  8014de:	8a 00                	mov    (%eax),%al
  8014e0:	0f b6 d0             	movzbl %al,%edx
  8014e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e6:	8a 00                	mov    (%eax),%al
  8014e8:	0f b6 c0             	movzbl %al,%eax
  8014eb:	29 c2                	sub    %eax,%edx
  8014ed:	89 d0                	mov    %edx,%eax
}
  8014ef:	5d                   	pop    %ebp
  8014f0:	c3                   	ret    

008014f1 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8014f1:	55                   	push   %ebp
  8014f2:	89 e5                	mov    %esp,%ebp
  8014f4:	83 ec 04             	sub    $0x4,%esp
  8014f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014fa:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8014fd:	eb 12                	jmp    801511 <strchr+0x20>
		if (*s == c)
  8014ff:	8b 45 08             	mov    0x8(%ebp),%eax
  801502:	8a 00                	mov    (%eax),%al
  801504:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801507:	75 05                	jne    80150e <strchr+0x1d>
			return (char *) s;
  801509:	8b 45 08             	mov    0x8(%ebp),%eax
  80150c:	eb 11                	jmp    80151f <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80150e:	ff 45 08             	incl   0x8(%ebp)
  801511:	8b 45 08             	mov    0x8(%ebp),%eax
  801514:	8a 00                	mov    (%eax),%al
  801516:	84 c0                	test   %al,%al
  801518:	75 e5                	jne    8014ff <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80151a:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80151f:	c9                   	leave  
  801520:	c3                   	ret    

00801521 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801521:	55                   	push   %ebp
  801522:	89 e5                	mov    %esp,%ebp
  801524:	83 ec 04             	sub    $0x4,%esp
  801527:	8b 45 0c             	mov    0xc(%ebp),%eax
  80152a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80152d:	eb 0d                	jmp    80153c <strfind+0x1b>
		if (*s == c)
  80152f:	8b 45 08             	mov    0x8(%ebp),%eax
  801532:	8a 00                	mov    (%eax),%al
  801534:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801537:	74 0e                	je     801547 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  801539:	ff 45 08             	incl   0x8(%ebp)
  80153c:	8b 45 08             	mov    0x8(%ebp),%eax
  80153f:	8a 00                	mov    (%eax),%al
  801541:	84 c0                	test   %al,%al
  801543:	75 ea                	jne    80152f <strfind+0xe>
  801545:	eb 01                	jmp    801548 <strfind+0x27>
		if (*s == c)
			break;
  801547:	90                   	nop
	return (char *) s;
  801548:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80154b:	c9                   	leave  
  80154c:	c3                   	ret    

0080154d <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  80154d:	55                   	push   %ebp
  80154e:	89 e5                	mov    %esp,%ebp
  801550:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801553:	8b 45 08             	mov    0x8(%ebp),%eax
  801556:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801559:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80155d:	76 63                	jbe    8015c2 <memset+0x75>
		uint64 data_block = c;
  80155f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801562:	99                   	cltd   
  801563:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801566:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801569:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80156c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80156f:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801573:	c1 e0 08             	shl    $0x8,%eax
  801576:	09 45 f0             	or     %eax,-0x10(%ebp)
  801579:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80157c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80157f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801582:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801586:	c1 e0 10             	shl    $0x10,%eax
  801589:	09 45 f0             	or     %eax,-0x10(%ebp)
  80158c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80158f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801592:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801595:	89 c2                	mov    %eax,%edx
  801597:	b8 00 00 00 00       	mov    $0x0,%eax
  80159c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80159f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8015a2:	eb 18                	jmp    8015bc <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8015a4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015a7:	8d 41 08             	lea    0x8(%ecx),%eax
  8015aa:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015ad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015b0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015b3:	89 01                	mov    %eax,(%ecx)
  8015b5:	89 51 04             	mov    %edx,0x4(%ecx)
  8015b8:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8015bc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015c0:	77 e2                	ja     8015a4 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015c2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015c6:	74 23                	je     8015eb <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015c8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015cb:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015ce:	eb 0e                	jmp    8015de <memset+0x91>
			*p8++ = (uint8)c;
  8015d0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015d3:	8d 50 01             	lea    0x1(%eax),%edx
  8015d6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8015d9:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015dc:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8015de:	8b 45 10             	mov    0x10(%ebp),%eax
  8015e1:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015e4:	89 55 10             	mov    %edx,0x10(%ebp)
  8015e7:	85 c0                	test   %eax,%eax
  8015e9:	75 e5                	jne    8015d0 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8015eb:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015ee:	c9                   	leave  
  8015ef:	c3                   	ret    

008015f0 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8015f0:	55                   	push   %ebp
  8015f1:	89 e5                	mov    %esp,%ebp
  8015f3:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8015f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015f9:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8015fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8015ff:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801602:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801606:	76 24                	jbe    80162c <memcpy+0x3c>
		while(n >= 8){
  801608:	eb 1c                	jmp    801626 <memcpy+0x36>
			*d64 = *s64;
  80160a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80160d:	8b 50 04             	mov    0x4(%eax),%edx
  801610:	8b 00                	mov    (%eax),%eax
  801612:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801615:	89 01                	mov    %eax,(%ecx)
  801617:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80161a:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  80161e:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801622:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801626:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80162a:	77 de                	ja     80160a <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80162c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801630:	74 31                	je     801663 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801632:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801635:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  801638:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80163b:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  80163e:	eb 16                	jmp    801656 <memcpy+0x66>
			*d8++ = *s8++;
  801640:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801643:	8d 50 01             	lea    0x1(%eax),%edx
  801646:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801649:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80164c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80164f:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801652:	8a 12                	mov    (%edx),%dl
  801654:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801656:	8b 45 10             	mov    0x10(%ebp),%eax
  801659:	8d 50 ff             	lea    -0x1(%eax),%edx
  80165c:	89 55 10             	mov    %edx,0x10(%ebp)
  80165f:	85 c0                	test   %eax,%eax
  801661:	75 dd                	jne    801640 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801663:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801666:	c9                   	leave  
  801667:	c3                   	ret    

00801668 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801668:	55                   	push   %ebp
  801669:	89 e5                	mov    %esp,%ebp
  80166b:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  80166e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801671:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801674:	8b 45 08             	mov    0x8(%ebp),%eax
  801677:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80167a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80167d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801680:	73 50                	jae    8016d2 <memmove+0x6a>
  801682:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801685:	8b 45 10             	mov    0x10(%ebp),%eax
  801688:	01 d0                	add    %edx,%eax
  80168a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80168d:	76 43                	jbe    8016d2 <memmove+0x6a>
		s += n;
  80168f:	8b 45 10             	mov    0x10(%ebp),%eax
  801692:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801695:	8b 45 10             	mov    0x10(%ebp),%eax
  801698:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80169b:	eb 10                	jmp    8016ad <memmove+0x45>
			*--d = *--s;
  80169d:	ff 4d f8             	decl   -0x8(%ebp)
  8016a0:	ff 4d fc             	decl   -0x4(%ebp)
  8016a3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016a6:	8a 10                	mov    (%eax),%dl
  8016a8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016ab:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016ad:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016b3:	89 55 10             	mov    %edx,0x10(%ebp)
  8016b6:	85 c0                	test   %eax,%eax
  8016b8:	75 e3                	jne    80169d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8016ba:	eb 23                	jmp    8016df <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8016bc:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016bf:	8d 50 01             	lea    0x1(%eax),%edx
  8016c2:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016c5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016c8:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016cb:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016ce:	8a 12                	mov    (%edx),%dl
  8016d0:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8016d5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016d8:	89 55 10             	mov    %edx,0x10(%ebp)
  8016db:	85 c0                	test   %eax,%eax
  8016dd:	75 dd                	jne    8016bc <memmove+0x54>
			*d++ = *s++;

	return dst;
  8016df:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016e2:	c9                   	leave  
  8016e3:	c3                   	ret    

008016e4 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8016e4:	55                   	push   %ebp
  8016e5:	89 e5                	mov    %esp,%ebp
  8016e7:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8016ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ed:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8016f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016f3:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8016f6:	eb 2a                	jmp    801722 <memcmp+0x3e>
		if (*s1 != *s2)
  8016f8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016fb:	8a 10                	mov    (%eax),%dl
  8016fd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801700:	8a 00                	mov    (%eax),%al
  801702:	38 c2                	cmp    %al,%dl
  801704:	74 16                	je     80171c <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801706:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801709:	8a 00                	mov    (%eax),%al
  80170b:	0f b6 d0             	movzbl %al,%edx
  80170e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801711:	8a 00                	mov    (%eax),%al
  801713:	0f b6 c0             	movzbl %al,%eax
  801716:	29 c2                	sub    %eax,%edx
  801718:	89 d0                	mov    %edx,%eax
  80171a:	eb 18                	jmp    801734 <memcmp+0x50>
		s1++, s2++;
  80171c:	ff 45 fc             	incl   -0x4(%ebp)
  80171f:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801722:	8b 45 10             	mov    0x10(%ebp),%eax
  801725:	8d 50 ff             	lea    -0x1(%eax),%edx
  801728:	89 55 10             	mov    %edx,0x10(%ebp)
  80172b:	85 c0                	test   %eax,%eax
  80172d:	75 c9                	jne    8016f8 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  80172f:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801734:	c9                   	leave  
  801735:	c3                   	ret    

00801736 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801736:	55                   	push   %ebp
  801737:	89 e5                	mov    %esp,%ebp
  801739:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80173c:	8b 55 08             	mov    0x8(%ebp),%edx
  80173f:	8b 45 10             	mov    0x10(%ebp),%eax
  801742:	01 d0                	add    %edx,%eax
  801744:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801747:	eb 15                	jmp    80175e <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801749:	8b 45 08             	mov    0x8(%ebp),%eax
  80174c:	8a 00                	mov    (%eax),%al
  80174e:	0f b6 d0             	movzbl %al,%edx
  801751:	8b 45 0c             	mov    0xc(%ebp),%eax
  801754:	0f b6 c0             	movzbl %al,%eax
  801757:	39 c2                	cmp    %eax,%edx
  801759:	74 0d                	je     801768 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80175b:	ff 45 08             	incl   0x8(%ebp)
  80175e:	8b 45 08             	mov    0x8(%ebp),%eax
  801761:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801764:	72 e3                	jb     801749 <memfind+0x13>
  801766:	eb 01                	jmp    801769 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801768:	90                   	nop
	return (void *) s;
  801769:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80176c:	c9                   	leave  
  80176d:	c3                   	ret    

0080176e <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  80176e:	55                   	push   %ebp
  80176f:	89 e5                	mov    %esp,%ebp
  801771:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801774:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80177b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801782:	eb 03                	jmp    801787 <strtol+0x19>
		s++;
  801784:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801787:	8b 45 08             	mov    0x8(%ebp),%eax
  80178a:	8a 00                	mov    (%eax),%al
  80178c:	3c 20                	cmp    $0x20,%al
  80178e:	74 f4                	je     801784 <strtol+0x16>
  801790:	8b 45 08             	mov    0x8(%ebp),%eax
  801793:	8a 00                	mov    (%eax),%al
  801795:	3c 09                	cmp    $0x9,%al
  801797:	74 eb                	je     801784 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801799:	8b 45 08             	mov    0x8(%ebp),%eax
  80179c:	8a 00                	mov    (%eax),%al
  80179e:	3c 2b                	cmp    $0x2b,%al
  8017a0:	75 05                	jne    8017a7 <strtol+0x39>
		s++;
  8017a2:	ff 45 08             	incl   0x8(%ebp)
  8017a5:	eb 13                	jmp    8017ba <strtol+0x4c>
	else if (*s == '-')
  8017a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8017aa:	8a 00                	mov    (%eax),%al
  8017ac:	3c 2d                	cmp    $0x2d,%al
  8017ae:	75 0a                	jne    8017ba <strtol+0x4c>
		s++, neg = 1;
  8017b0:	ff 45 08             	incl   0x8(%ebp)
  8017b3:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8017ba:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017be:	74 06                	je     8017c6 <strtol+0x58>
  8017c0:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017c4:	75 20                	jne    8017e6 <strtol+0x78>
  8017c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c9:	8a 00                	mov    (%eax),%al
  8017cb:	3c 30                	cmp    $0x30,%al
  8017cd:	75 17                	jne    8017e6 <strtol+0x78>
  8017cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d2:	40                   	inc    %eax
  8017d3:	8a 00                	mov    (%eax),%al
  8017d5:	3c 78                	cmp    $0x78,%al
  8017d7:	75 0d                	jne    8017e6 <strtol+0x78>
		s += 2, base = 16;
  8017d9:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8017dd:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8017e4:	eb 28                	jmp    80180e <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8017e6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017ea:	75 15                	jne    801801 <strtol+0x93>
  8017ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ef:	8a 00                	mov    (%eax),%al
  8017f1:	3c 30                	cmp    $0x30,%al
  8017f3:	75 0c                	jne    801801 <strtol+0x93>
		s++, base = 8;
  8017f5:	ff 45 08             	incl   0x8(%ebp)
  8017f8:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8017ff:	eb 0d                	jmp    80180e <strtol+0xa0>
	else if (base == 0)
  801801:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801805:	75 07                	jne    80180e <strtol+0xa0>
		base = 10;
  801807:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80180e:	8b 45 08             	mov    0x8(%ebp),%eax
  801811:	8a 00                	mov    (%eax),%al
  801813:	3c 2f                	cmp    $0x2f,%al
  801815:	7e 19                	jle    801830 <strtol+0xc2>
  801817:	8b 45 08             	mov    0x8(%ebp),%eax
  80181a:	8a 00                	mov    (%eax),%al
  80181c:	3c 39                	cmp    $0x39,%al
  80181e:	7f 10                	jg     801830 <strtol+0xc2>
			dig = *s - '0';
  801820:	8b 45 08             	mov    0x8(%ebp),%eax
  801823:	8a 00                	mov    (%eax),%al
  801825:	0f be c0             	movsbl %al,%eax
  801828:	83 e8 30             	sub    $0x30,%eax
  80182b:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80182e:	eb 42                	jmp    801872 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801830:	8b 45 08             	mov    0x8(%ebp),%eax
  801833:	8a 00                	mov    (%eax),%al
  801835:	3c 60                	cmp    $0x60,%al
  801837:	7e 19                	jle    801852 <strtol+0xe4>
  801839:	8b 45 08             	mov    0x8(%ebp),%eax
  80183c:	8a 00                	mov    (%eax),%al
  80183e:	3c 7a                	cmp    $0x7a,%al
  801840:	7f 10                	jg     801852 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801842:	8b 45 08             	mov    0x8(%ebp),%eax
  801845:	8a 00                	mov    (%eax),%al
  801847:	0f be c0             	movsbl %al,%eax
  80184a:	83 e8 57             	sub    $0x57,%eax
  80184d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801850:	eb 20                	jmp    801872 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801852:	8b 45 08             	mov    0x8(%ebp),%eax
  801855:	8a 00                	mov    (%eax),%al
  801857:	3c 40                	cmp    $0x40,%al
  801859:	7e 39                	jle    801894 <strtol+0x126>
  80185b:	8b 45 08             	mov    0x8(%ebp),%eax
  80185e:	8a 00                	mov    (%eax),%al
  801860:	3c 5a                	cmp    $0x5a,%al
  801862:	7f 30                	jg     801894 <strtol+0x126>
			dig = *s - 'A' + 10;
  801864:	8b 45 08             	mov    0x8(%ebp),%eax
  801867:	8a 00                	mov    (%eax),%al
  801869:	0f be c0             	movsbl %al,%eax
  80186c:	83 e8 37             	sub    $0x37,%eax
  80186f:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801872:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801875:	3b 45 10             	cmp    0x10(%ebp),%eax
  801878:	7d 19                	jge    801893 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80187a:	ff 45 08             	incl   0x8(%ebp)
  80187d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801880:	0f af 45 10          	imul   0x10(%ebp),%eax
  801884:	89 c2                	mov    %eax,%edx
  801886:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801889:	01 d0                	add    %edx,%eax
  80188b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80188e:	e9 7b ff ff ff       	jmp    80180e <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801893:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801894:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801898:	74 08                	je     8018a2 <strtol+0x134>
		*endptr = (char *) s;
  80189a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80189d:	8b 55 08             	mov    0x8(%ebp),%edx
  8018a0:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8018a2:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8018a6:	74 07                	je     8018af <strtol+0x141>
  8018a8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ab:	f7 d8                	neg    %eax
  8018ad:	eb 03                	jmp    8018b2 <strtol+0x144>
  8018af:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018b2:	c9                   	leave  
  8018b3:	c3                   	ret    

008018b4 <ltostr>:

void
ltostr(long value, char *str)
{
  8018b4:	55                   	push   %ebp
  8018b5:	89 e5                	mov    %esp,%ebp
  8018b7:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8018ba:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018c1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018c8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018cc:	79 13                	jns    8018e1 <ltostr+0x2d>
	{
		neg = 1;
  8018ce:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8018d5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018d8:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8018db:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8018de:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8018e1:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e4:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8018e9:	99                   	cltd   
  8018ea:	f7 f9                	idiv   %ecx
  8018ec:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8018ef:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018f2:	8d 50 01             	lea    0x1(%eax),%edx
  8018f5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018f8:	89 c2                	mov    %eax,%edx
  8018fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018fd:	01 d0                	add    %edx,%eax
  8018ff:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801902:	83 c2 30             	add    $0x30,%edx
  801905:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801907:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80190a:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80190f:	f7 e9                	imul   %ecx
  801911:	c1 fa 02             	sar    $0x2,%edx
  801914:	89 c8                	mov    %ecx,%eax
  801916:	c1 f8 1f             	sar    $0x1f,%eax
  801919:	29 c2                	sub    %eax,%edx
  80191b:	89 d0                	mov    %edx,%eax
  80191d:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801920:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801924:	75 bb                	jne    8018e1 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801926:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  80192d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801930:	48                   	dec    %eax
  801931:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801934:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801938:	74 3d                	je     801977 <ltostr+0xc3>
		start = 1 ;
  80193a:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801941:	eb 34                	jmp    801977 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801943:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801946:	8b 45 0c             	mov    0xc(%ebp),%eax
  801949:	01 d0                	add    %edx,%eax
  80194b:	8a 00                	mov    (%eax),%al
  80194d:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801950:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801953:	8b 45 0c             	mov    0xc(%ebp),%eax
  801956:	01 c2                	add    %eax,%edx
  801958:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80195b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80195e:	01 c8                	add    %ecx,%eax
  801960:	8a 00                	mov    (%eax),%al
  801962:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801964:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801967:	8b 45 0c             	mov    0xc(%ebp),%eax
  80196a:	01 c2                	add    %eax,%edx
  80196c:	8a 45 eb             	mov    -0x15(%ebp),%al
  80196f:	88 02                	mov    %al,(%edx)
		start++ ;
  801971:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801974:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801977:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80197a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80197d:	7c c4                	jl     801943 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80197f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801982:	8b 45 0c             	mov    0xc(%ebp),%eax
  801985:	01 d0                	add    %edx,%eax
  801987:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80198a:	90                   	nop
  80198b:	c9                   	leave  
  80198c:	c3                   	ret    

0080198d <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80198d:	55                   	push   %ebp
  80198e:	89 e5                	mov    %esp,%ebp
  801990:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801993:	ff 75 08             	pushl  0x8(%ebp)
  801996:	e8 c4 f9 ff ff       	call   80135f <strlen>
  80199b:	83 c4 04             	add    $0x4,%esp
  80199e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8019a1:	ff 75 0c             	pushl  0xc(%ebp)
  8019a4:	e8 b6 f9 ff ff       	call   80135f <strlen>
  8019a9:	83 c4 04             	add    $0x4,%esp
  8019ac:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019af:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019b6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019bd:	eb 17                	jmp    8019d6 <strcconcat+0x49>
		final[s] = str1[s] ;
  8019bf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019c2:	8b 45 10             	mov    0x10(%ebp),%eax
  8019c5:	01 c2                	add    %eax,%edx
  8019c7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8019cd:	01 c8                	add    %ecx,%eax
  8019cf:	8a 00                	mov    (%eax),%al
  8019d1:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019d3:	ff 45 fc             	incl   -0x4(%ebp)
  8019d6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019d9:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019dc:	7c e1                	jl     8019bf <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8019de:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8019e5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8019ec:	eb 1f                	jmp    801a0d <strcconcat+0x80>
		final[s++] = str2[i] ;
  8019ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019f1:	8d 50 01             	lea    0x1(%eax),%edx
  8019f4:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8019f7:	89 c2                	mov    %eax,%edx
  8019f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8019fc:	01 c2                	add    %eax,%edx
  8019fe:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a01:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a04:	01 c8                	add    %ecx,%eax
  801a06:	8a 00                	mov    (%eax),%al
  801a08:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a0a:	ff 45 f8             	incl   -0x8(%ebp)
  801a0d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a10:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a13:	7c d9                	jl     8019ee <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a15:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a18:	8b 45 10             	mov    0x10(%ebp),%eax
  801a1b:	01 d0                	add    %edx,%eax
  801a1d:	c6 00 00             	movb   $0x0,(%eax)
}
  801a20:	90                   	nop
  801a21:	c9                   	leave  
  801a22:	c3                   	ret    

00801a23 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a23:	55                   	push   %ebp
  801a24:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a26:	8b 45 14             	mov    0x14(%ebp),%eax
  801a29:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a2f:	8b 45 14             	mov    0x14(%ebp),%eax
  801a32:	8b 00                	mov    (%eax),%eax
  801a34:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a3b:	8b 45 10             	mov    0x10(%ebp),%eax
  801a3e:	01 d0                	add    %edx,%eax
  801a40:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a46:	eb 0c                	jmp    801a54 <strsplit+0x31>
			*string++ = 0;
  801a48:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4b:	8d 50 01             	lea    0x1(%eax),%edx
  801a4e:	89 55 08             	mov    %edx,0x8(%ebp)
  801a51:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a54:	8b 45 08             	mov    0x8(%ebp),%eax
  801a57:	8a 00                	mov    (%eax),%al
  801a59:	84 c0                	test   %al,%al
  801a5b:	74 18                	je     801a75 <strsplit+0x52>
  801a5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a60:	8a 00                	mov    (%eax),%al
  801a62:	0f be c0             	movsbl %al,%eax
  801a65:	50                   	push   %eax
  801a66:	ff 75 0c             	pushl  0xc(%ebp)
  801a69:	e8 83 fa ff ff       	call   8014f1 <strchr>
  801a6e:	83 c4 08             	add    $0x8,%esp
  801a71:	85 c0                	test   %eax,%eax
  801a73:	75 d3                	jne    801a48 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a75:	8b 45 08             	mov    0x8(%ebp),%eax
  801a78:	8a 00                	mov    (%eax),%al
  801a7a:	84 c0                	test   %al,%al
  801a7c:	74 5a                	je     801ad8 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a7e:	8b 45 14             	mov    0x14(%ebp),%eax
  801a81:	8b 00                	mov    (%eax),%eax
  801a83:	83 f8 0f             	cmp    $0xf,%eax
  801a86:	75 07                	jne    801a8f <strsplit+0x6c>
		{
			return 0;
  801a88:	b8 00 00 00 00       	mov    $0x0,%eax
  801a8d:	eb 66                	jmp    801af5 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801a8f:	8b 45 14             	mov    0x14(%ebp),%eax
  801a92:	8b 00                	mov    (%eax),%eax
  801a94:	8d 48 01             	lea    0x1(%eax),%ecx
  801a97:	8b 55 14             	mov    0x14(%ebp),%edx
  801a9a:	89 0a                	mov    %ecx,(%edx)
  801a9c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801aa3:	8b 45 10             	mov    0x10(%ebp),%eax
  801aa6:	01 c2                	add    %eax,%edx
  801aa8:	8b 45 08             	mov    0x8(%ebp),%eax
  801aab:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801aad:	eb 03                	jmp    801ab2 <strsplit+0x8f>
			string++;
  801aaf:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ab2:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab5:	8a 00                	mov    (%eax),%al
  801ab7:	84 c0                	test   %al,%al
  801ab9:	74 8b                	je     801a46 <strsplit+0x23>
  801abb:	8b 45 08             	mov    0x8(%ebp),%eax
  801abe:	8a 00                	mov    (%eax),%al
  801ac0:	0f be c0             	movsbl %al,%eax
  801ac3:	50                   	push   %eax
  801ac4:	ff 75 0c             	pushl  0xc(%ebp)
  801ac7:	e8 25 fa ff ff       	call   8014f1 <strchr>
  801acc:	83 c4 08             	add    $0x8,%esp
  801acf:	85 c0                	test   %eax,%eax
  801ad1:	74 dc                	je     801aaf <strsplit+0x8c>
			string++;
	}
  801ad3:	e9 6e ff ff ff       	jmp    801a46 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801ad8:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801ad9:	8b 45 14             	mov    0x14(%ebp),%eax
  801adc:	8b 00                	mov    (%eax),%eax
  801ade:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ae5:	8b 45 10             	mov    0x10(%ebp),%eax
  801ae8:	01 d0                	add    %edx,%eax
  801aea:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801af0:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801af5:	c9                   	leave  
  801af6:	c3                   	ret    

00801af7 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801af7:	55                   	push   %ebp
  801af8:	89 e5                	mov    %esp,%ebp
  801afa:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801afd:	8b 45 08             	mov    0x8(%ebp),%eax
  801b00:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801b03:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b0a:	eb 4a                	jmp    801b56 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b0c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b0f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b12:	01 c2                	add    %eax,%edx
  801b14:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b17:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b1a:	01 c8                	add    %ecx,%eax
  801b1c:	8a 00                	mov    (%eax),%al
  801b1e:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b20:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b23:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b26:	01 d0                	add    %edx,%eax
  801b28:	8a 00                	mov    (%eax),%al
  801b2a:	3c 40                	cmp    $0x40,%al
  801b2c:	7e 25                	jle    801b53 <str2lower+0x5c>
  801b2e:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b31:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b34:	01 d0                	add    %edx,%eax
  801b36:	8a 00                	mov    (%eax),%al
  801b38:	3c 5a                	cmp    $0x5a,%al
  801b3a:	7f 17                	jg     801b53 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b3c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b3f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b42:	01 d0                	add    %edx,%eax
  801b44:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b47:	8b 55 08             	mov    0x8(%ebp),%edx
  801b4a:	01 ca                	add    %ecx,%edx
  801b4c:	8a 12                	mov    (%edx),%dl
  801b4e:	83 c2 20             	add    $0x20,%edx
  801b51:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b53:	ff 45 fc             	incl   -0x4(%ebp)
  801b56:	ff 75 0c             	pushl  0xc(%ebp)
  801b59:	e8 01 f8 ff ff       	call   80135f <strlen>
  801b5e:	83 c4 04             	add    $0x4,%esp
  801b61:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b64:	7f a6                	jg     801b0c <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b66:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b69:	c9                   	leave  
  801b6a:	c3                   	ret    

00801b6b <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b6b:	55                   	push   %ebp
  801b6c:	89 e5                	mov    %esp,%ebp
  801b6e:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801b71:	a1 10 50 80 00       	mov    0x805010,%eax
  801b76:	85 c0                	test   %eax,%eax
  801b78:	74 2d                	je     801ba7 <uheap_init+0x3c>
	{
		buddy_init();
  801b7a:	e8 e9 0d 00 00       	call   802968 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b7f:	e8 93 0c 00 00       	call   802817 <sys_get_uheap_strategy>
  801b84:	a3 48 50 80 00       	mov    %eax,0x805048
		uheapPageAllocStart = USER_HEAP_START;
  801b89:	c7 05 20 51 80 00 00 	movl   $0x80000000,0x805120
  801b90:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801b93:	c7 05 4c 50 80 00 00 	movl   $0x80000000,0x80504c
  801b9a:	00 00 80 
		__firstTimeFlag = 0;
  801b9d:	c7 05 10 50 80 00 00 	movl   $0x0,0x805010
  801ba4:	00 00 00 
	}
}
  801ba7:	90                   	nop
  801ba8:	c9                   	leave  
  801ba9:	c3                   	ret    

00801baa <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801baa:	55                   	push   %ebp
  801bab:	89 e5                	mov    %esp,%ebp
  801bad:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801bb0:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801bb6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801bb9:	05 00 00 00 80       	add    $0x80000000,%eax
  801bbe:	c1 e8 0c             	shr    $0xc,%eax
  801bc1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801bc4:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801bc7:	c9                   	leave  
  801bc8:	c3                   	ret    

00801bc9 <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801bc9:	55                   	push   %ebp
  801bca:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801bcc:	8b 45 08             	mov    0x8(%ebp),%eax
  801bcf:	05 00 00 08 00       	add    $0x80000,%eax
  801bd4:	c1 e0 0c             	shl    $0xc,%eax
}
  801bd7:	5d                   	pop    %ebp
  801bd8:	c3                   	ret    

00801bd9 <uremgap>:

void uremgap(uint32 curgap)
{
  801bd9:	55                   	push   %ebp
  801bda:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801bdc:	8b 45 08             	mov    0x8(%ebp),%eax
  801bdf:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801be6:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801beb:	74 1d                	je     801c0a <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801bed:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf0:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801bf7:	8b 55 08             	mov    0x8(%ebp),%edx
  801bfa:	8b 14 95 a0 51 98 00 	mov    0x9851a0(,%edx,4),%edx
  801c01:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
  801c08:	eb 0f                	jmp    801c19 <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801c0a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c0d:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801c14:	a3 0c 50 80 00       	mov    %eax,0x80500c

    if (uprev[curgap] != UMAXXING)
  801c19:	8b 45 08             	mov    0x8(%ebp),%eax
  801c1c:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801c23:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c28:	74 1d                	je     801c47 <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801c2a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c2d:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801c34:	8b 55 08             	mov    0x8(%ebp),%edx
  801c37:	8b 14 95 80 51 90 00 	mov    0x905180(,%edx,4),%edx
  801c3e:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
  801c45:	eb 0f                	jmp    801c56 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801c47:	8b 45 08             	mov    0x8(%ebp),%eax
  801c4a:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801c51:	a3 08 50 80 00       	mov    %eax,0x805008

    unext[curgap] = UMAXXING;
  801c56:	8b 45 08             	mov    0x8(%ebp),%eax
  801c59:	c7 04 85 80 51 90 00 	movl   $0xa0000000,0x905180(,%eax,4)
  801c60:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801c64:	8b 45 08             	mov    0x8(%ebp),%eax
  801c67:	c7 04 85 a0 51 98 00 	movl   $0xa0000000,0x9851a0(,%eax,4)
  801c6e:	00 00 00 a0 
}
  801c72:	90                   	nop
  801c73:	5d                   	pop    %ebp
  801c74:	c3                   	ret    

00801c75 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801c75:	55                   	push   %ebp
  801c76:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801c78:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c7b:	8b 55 08             	mov    0x8(%ebp),%edx
  801c7e:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)

    if (idxafter == UMAXXING)
  801c85:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801c8c:	75 1a                	jne    801ca8 <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801c8e:	8b 15 08 50 80 00    	mov    0x805008,%edx
  801c94:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c97:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        UFirstGap = curgap;
  801c9e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ca1:	a3 08 50 80 00       	mov    %eax,0x805008
  801ca6:	eb 21                	jmp    801cc9 <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801ca8:	8b 45 08             	mov    0x8(%ebp),%eax
  801cab:	8b 14 85 80 51 90 00 	mov    0x905180(,%eax,4),%edx
  801cb2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cb5:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
        unext[idxafter] = curgap;
  801cbc:	8b 45 08             	mov    0x8(%ebp),%eax
  801cbf:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cc2:	89 14 85 80 51 90 00 	mov    %edx,0x905180(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801cc9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ccc:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801cd3:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cd8:	74 16                	je     801cf0 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801cda:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cdd:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801ce4:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ce7:	89 14 85 a0 51 98 00 	mov    %edx,0x9851a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801cee:	eb 08                	jmp    801cf8 <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801cf0:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cf3:	a3 0c 50 80 00       	mov    %eax,0x80500c
}
  801cf8:	90                   	nop
  801cf9:	5d                   	pop    %ebp
  801cfa:	c3                   	ret    

00801cfb <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801cfb:	55                   	push   %ebp
  801cfc:	89 e5                	mov    %esp,%ebp
  801cfe:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801d01:	83 ec 0c             	sub    $0xc,%esp
  801d04:	68 00 10 00 00       	push   $0x1000
  801d09:	e8 7b 00 00 00       	call   801d89 <malloc>
  801d0e:	83 c4 10             	add    $0x10,%esp
  801d11:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801d14:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d18:	75 07                	jne    801d21 <create_buddy_space+0x26>
  801d1a:	b8 00 00 00 00       	mov    $0x0,%eax
  801d1f:	eb 22                	jmp    801d43 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801d21:	83 ec 0c             	sub    $0xc,%esp
  801d24:	ff 75 f4             	pushl  -0xc(%ebp)
  801d27:	e8 7e fe ff ff       	call   801baa <ugetindex>
  801d2c:	83 c4 10             	add    $0x10,%esp
  801d2f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801d32:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d35:	c7 04 85 c0 51 a0 00 	movl   $0x1,0xa051c0(,%eax,4)
  801d3c:	01 00 00 00 
	return va;
  801d40:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d43:	c9                   	leave  
  801d44:	c3                   	ret    

00801d45 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801d45:	55                   	push   %ebp
  801d46:	89 e5                	mov    %esp,%ebp
  801d48:	83 ec 18             	sub    $0x18,%esp
	va = (void*)ROUNDDOWN((uint32)va, PAGE_SIZE);
  801d4b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801d51:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d54:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  801d59:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 index = ugetindex(va);
  801d5c:	ff 75 08             	pushl  0x8(%ebp)
  801d5f:	e8 46 fe ff ff       	call   801baa <ugetindex>
  801d64:	83 c4 04             	add    $0x4,%esp
  801d67:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 0;
  801d6a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d6d:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  801d74:	00 00 00 00 
	free(va);
  801d78:	83 ec 0c             	sub    $0xc,%esp
  801d7b:	ff 75 08             	pushl  0x8(%ebp)
  801d7e:	e8 50 02 00 00       	call   801fd3 <free>
  801d83:	83 c4 10             	add    $0x10,%esp
}
  801d86:	90                   	nop
  801d87:	c9                   	leave  
  801d88:	c3                   	ret    

00801d89 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801d89:	55                   	push   %ebp
  801d8a:	89 e5                	mov    %esp,%ebp
  801d8c:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d8f:	e8 d7 fd ff ff       	call   801b6b <uheap_init>
	if (size == 0) return NULL ;
  801d94:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d98:	75 0a                	jne    801da4 <malloc+0x1b>
  801d9a:	b8 00 00 00 00       	mov    $0x0,%eax
  801d9f:	e9 2d 02 00 00       	jmp    801fd1 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801da4:	8b 45 08             	mov    0x8(%ebp),%eax
  801da7:	83 c0 0a             	add    $0xa,%eax
  801daa:	3d 00 08 00 00       	cmp    $0x800,%eax
  801daf:	77 13                	ja     801dc4 <malloc+0x3b>
  801db1:	83 ec 0c             	sub    $0xc,%esp
  801db4:	ff 75 08             	pushl  0x8(%ebp)
  801db7:	e8 66 0c 00 00       	call   802a22 <alloc_block>
  801dbc:	83 c4 10             	add    $0x10,%esp
  801dbf:	e9 0d 02 00 00       	jmp    801fd1 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801dc4:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801dcb:	8b 55 08             	mov    0x8(%ebp),%edx
  801dce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801dd1:	01 d0                	add    %edx,%eax
  801dd3:	48                   	dec    %eax
  801dd4:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801dd7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dda:	ba 00 00 00 00       	mov    $0x0,%edx
  801ddf:	f7 75 ec             	divl   -0x14(%ebp)
  801de2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801de5:	29 d0                	sub    %edx,%eax
  801de7:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801dea:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801df1:	76 0a                	jbe    801dfd <malloc+0x74>
  801df3:	b8 00 00 00 00       	mov    $0x0,%eax
  801df8:	e9 d4 01 00 00       	jmp    801fd1 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801dfd:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e04:	a1 08 50 80 00       	mov    0x805008,%eax
  801e09:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e0c:	eb 4b                	jmp    801e59 <malloc+0xd0>
	{
		if(usz[cur] == size){
  801e0e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e11:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e18:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e1b:	75 08                	jne    801e25 <malloc+0x9c>
			mx = cur;
  801e1d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e20:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801e23:	eb 3d                	jmp    801e62 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801e25:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e2c:	74 18                	je     801e46 <malloc+0xbd>
  801e2e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e31:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801e38:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e3b:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e42:	39 c2                	cmp    %eax,%edx
  801e44:	73 06                	jae    801e4c <malloc+0xc3>
  801e46:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e49:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e4c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e4f:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801e56:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e59:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801e60:	75 ac                	jne    801e0e <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801e62:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e69:	0f 84 a3 00 00 00    	je     801f12 <malloc+0x189>
  801e6f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e72:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e79:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e7c:	0f 86 90 00 00 00    	jbe    801f12 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801e82:	83 ec 0c             	sub    $0xc,%esp
  801e85:	ff 75 f0             	pushl  -0x10(%ebp)
  801e88:	e8 3c fd ff ff       	call   801bc9 <ugetaddr>
  801e8d:	83 c4 10             	add    $0x10,%esp
  801e90:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801e93:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e96:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e9d:	2b 45 08             	sub    0x8(%ebp),%eax
  801ea0:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801ea3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ea6:	c1 e8 0c             	shr    $0xc,%eax
  801ea9:	89 c2                	mov    %eax,%edx
  801eab:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eae:	01 d0                	add    %edx,%eax
  801eb0:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801eb3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eb6:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801ebd:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801ec0:	83 ec 0c             	sub    $0xc,%esp
  801ec3:	ff 75 f0             	pushl  -0x10(%ebp)
  801ec6:	e8 0e fd ff ff       	call   801bd9 <uremgap>
  801ecb:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801ece:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ed1:	8b 55 08             	mov    0x8(%ebp),%edx
  801ed4:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  801edb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ede:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ee1:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  801ee8:	83 ec 08             	sub    $0x8,%esp
  801eeb:	ff 75 dc             	pushl  -0x24(%ebp)
  801eee:	ff 75 d8             	pushl  -0x28(%ebp)
  801ef1:	e8 7f fd ff ff       	call   801c75 <uaddgap>
  801ef6:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801ef9:	83 ec 08             	sub    $0x8,%esp
  801efc:	ff 75 08             	pushl  0x8(%ebp)
  801eff:	ff 75 e4             	pushl  -0x1c(%ebp)
  801f02:	e8 45 0a 00 00       	call   80294c <sys_allocate_user_mem>
  801f07:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f0a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801f0d:	e9 bf 00 00 00       	jmp    801fd1 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801f12:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f19:	74 51                	je     801f6c <malloc+0x1e3>
  801f1b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f1e:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f25:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f28:	75 42                	jne    801f6c <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801f2a:	83 ec 0c             	sub    $0xc,%esp
  801f2d:	ff 75 f0             	pushl  -0x10(%ebp)
  801f30:	e8 94 fc ff ff       	call   801bc9 <ugetaddr>
  801f35:	83 c4 10             	add    $0x10,%esp
  801f38:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801f3b:	83 ec 0c             	sub    $0xc,%esp
  801f3e:	ff 75 f0             	pushl  -0x10(%ebp)
  801f41:	e8 93 fc ff ff       	call   801bd9 <uremgap>
  801f46:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f49:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f4c:	8b 55 08             	mov    0x8(%ebp),%edx
  801f4f:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801f56:	83 ec 08             	sub    $0x8,%esp
  801f59:	ff 75 08             	pushl  0x8(%ebp)
  801f5c:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f5f:	e8 e8 09 00 00       	call   80294c <sys_allocate_user_mem>
  801f64:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f67:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f6a:	eb 65                	jmp    801fd1 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801f6c:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801f71:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f76:	29 c2                	sub    %eax,%edx
  801f78:	89 d0                	mov    %edx,%eax
  801f7a:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f7d:	73 07                	jae    801f86 <malloc+0x1fd>
  801f7f:	b8 00 00 00 00       	mov    $0x0,%eax
  801f84:	eb 4b                	jmp    801fd1 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801f86:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801f8b:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801f8e:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801f91:	83 ec 0c             	sub    $0xc,%esp
  801f94:	50                   	push   %eax
  801f95:	e8 10 fc ff ff       	call   801baa <ugetindex>
  801f9a:	83 c4 10             	add    $0x10,%esp
  801f9d:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801fa0:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801fa3:	8b 55 08             	mov    0x8(%ebp),%edx
  801fa6:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  801fad:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  801fb3:	8b 45 08             	mov    0x8(%ebp),%eax
  801fb6:	01 d0                	add    %edx,%eax
  801fb8:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  801fbd:	83 ec 08             	sub    $0x8,%esp
  801fc0:	ff 75 08             	pushl  0x8(%ebp)
  801fc3:	ff 75 d0             	pushl  -0x30(%ebp)
  801fc6:	e8 81 09 00 00       	call   80294c <sys_allocate_user_mem>
  801fcb:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fce:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801fd1:	c9                   	leave  
  801fd2:	c3                   	ret    

00801fd3 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801fd3:	55                   	push   %ebp
  801fd4:	89 e5                	mov    %esp,%ebp
  801fd6:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801fd9:	8b 45 08             	mov    0x8(%ebp),%eax
  801fdc:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801fdf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fe2:	85 c0                	test   %eax,%eax
  801fe4:	0f 89 fd 01 00 00    	jns    8021e7 <free+0x214>
  801fea:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801fef:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801ff2:	0f 83 ef 01 00 00    	jae    8021e7 <free+0x214>
  801ff8:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801ffc:	0f 84 e5 01 00 00    	je     8021e7 <free+0x214>
	uint32 index = ugetindex((void*)va);
  802002:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802005:	50                   	push   %eax
  802006:	e8 9f fb ff ff       	call   801baa <ugetindex>
  80200b:	83 c4 04             	add    $0x4,%esp
  80200e:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802011:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802014:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  80201b:	85 c0                	test   %eax,%eax
  80201d:	74 13                	je     802032 <free+0x5f>
		free_block(virtual_address);
  80201f:	83 ec 0c             	sub    $0xc,%esp
  802022:	ff 75 08             	pushl  0x8(%ebp)
  802025:	e8 ae 0e 00 00       	call   802ed8 <free_block>
  80202a:	83 c4 10             	add    $0x10,%esp
		return;
  80202d:	e9 b9 01 00 00       	jmp    8021eb <free+0x218>
	}
	uint32 size = usz[index];
  802032:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802035:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80203c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80203f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802042:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802045:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80204c:	a1 08 50 80 00       	mov    0x805008,%eax
  802051:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802054:	eb 1b                	jmp    802071 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802056:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802059:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80205c:	73 1e                	jae    80207c <free+0xa9>
  80205e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802061:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802064:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802067:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80206e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802071:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802078:	75 dc                	jne    802056 <free+0x83>
  80207a:	eb 01                	jmp    80207d <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80207c:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80207d:	83 ec 08             	sub    $0x8,%esp
  802080:	ff 75 e0             	pushl  -0x20(%ebp)
  802083:	ff 75 f0             	pushl  -0x10(%ebp)
  802086:	e8 ea fb ff ff       	call   801c75 <uaddgap>
  80208b:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80208e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802091:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802098:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80209b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80209e:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  8020a5:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  8020a8:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  8020af:	74 55                	je     802106 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8020b1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020b4:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020bb:	c1 e8 0c             	shr    $0xc,%eax
  8020be:	89 c2                	mov    %eax,%edx
  8020c0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020c3:	01 d0                	add    %edx,%eax
  8020c5:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8020c8:	75 3c                	jne    802106 <free+0x133>
			usz[cur] += usz[nxt];
  8020ca:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020cd:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  8020d4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020d7:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020de:	01 c2                	add    %eax,%edx
  8020e0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020e3:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  8020ea:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020ed:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8020f4:	00 00 00 00 
			uremgap(nxt);
  8020f8:	83 ec 0c             	sub    $0xc,%esp
  8020fb:	ff 75 dc             	pushl  -0x24(%ebp)
  8020fe:	e8 d6 fa ff ff       	call   801bd9 <uremgap>
  802103:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  802106:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  80210d:	74 5b                	je     80216a <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  80210f:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802112:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802119:	c1 e8 0c             	shr    $0xc,%eax
  80211c:	89 c2                	mov    %eax,%edx
  80211e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802121:	01 d0                	add    %edx,%eax
  802123:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802126:	75 42                	jne    80216a <free+0x197>
			usz[prv] += usz[cur];
  802128:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80212b:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802132:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802135:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80213c:	01 c2                	add    %eax,%edx
  80213e:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802141:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  802148:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80214b:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802152:	00 00 00 00 
			uremgap(cur);
  802156:	83 ec 0c             	sub    $0xc,%esp
  802159:	ff 75 e0             	pushl  -0x20(%ebp)
  80215c:	e8 78 fa ff ff       	call   801bd9 <uremgap>
  802161:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802164:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802167:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  80216a:	83 ec 08             	sub    $0x8,%esp
  80216d:	ff 75 e4             	pushl  -0x1c(%ebp)
  802170:	ff 75 ec             	pushl  -0x14(%ebp)
  802173:	e8 b8 07 00 00       	call   802930 <sys_free_user_mem>
  802178:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80217b:	eb 5c                	jmp    8021d9 <free+0x206>
		uint32 tmp = ULastGap;
  80217d:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802182:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802185:	83 ec 0c             	sub    $0xc,%esp
  802188:	ff 75 d4             	pushl  -0x2c(%ebp)
  80218b:	e8 39 fa ff ff       	call   801bc9 <ugetaddr>
  802190:	83 c4 10             	add    $0x10,%esp
  802193:	89 c2                	mov    %eax,%edx
  802195:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802198:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80219f:	01 c2                	add    %eax,%edx
  8021a1:	a1 4c 50 80 00       	mov    0x80504c,%eax
  8021a6:	39 c2                	cmp    %eax,%edx
  8021a8:	75 40                	jne    8021ea <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  8021aa:	83 ec 0c             	sub    $0xc,%esp
  8021ad:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021b0:	e8 14 fa ff ff       	call   801bc9 <ugetaddr>
  8021b5:	83 c4 10             	add    $0x10,%esp
  8021b8:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8021bd:	83 ec 0c             	sub    $0xc,%esp
  8021c0:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021c3:	e8 11 fa ff ff       	call   801bd9 <uremgap>
  8021c8:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8021cb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021ce:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8021d5:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8021d9:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8021de:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8021e3:	75 98                	jne    80217d <free+0x1aa>
  8021e5:	eb 04                	jmp    8021eb <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8021e7:	90                   	nop
  8021e8:	eb 01                	jmp    8021eb <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8021ea:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8021eb:	c9                   	leave  
  8021ec:	c3                   	ret    

008021ed <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8021ed:	55                   	push   %ebp
  8021ee:	89 e5                	mov    %esp,%ebp
  8021f0:	83 ec 38             	sub    $0x38,%esp
  8021f3:	8b 45 10             	mov    0x10(%ebp),%eax
  8021f6:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8021f9:	e8 6d f9 ff ff       	call   801b6b <uheap_init>
	if (size == 0) return NULL ;
  8021fe:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  802202:	75 0a                	jne    80220e <smalloc+0x21>
  802204:	b8 00 00 00 00       	mov    $0x0,%eax
  802209:	e9 93 00 00 00       	jmp    8022a1 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  80220e:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  802215:	8b 55 0c             	mov    0xc(%ebp),%edx
  802218:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80221b:	01 d0                	add    %edx,%eax
  80221d:	48                   	dec    %eax
  80221e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802221:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802224:	ba 00 00 00 00       	mov    $0x0,%edx
  802229:	f7 75 f4             	divl   -0xc(%ebp)
  80222c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80222f:	29 d0                	sub    %edx,%eax
  802231:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802234:	83 ec 0c             	sub    $0xc,%esp
  802237:	ff 75 ec             	pushl  -0x14(%ebp)
  80223a:	e8 4a fb ff ff       	call   801d89 <malloc>
  80223f:	83 c4 10             	add    $0x10,%esp
  802242:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802245:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802249:	75 07                	jne    802252 <smalloc+0x65>
  80224b:	b8 00 00 00 00       	mov    $0x0,%eax
  802250:	eb 4f                	jmp    8022a1 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802252:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802256:	ff 75 e8             	pushl  -0x18(%ebp)
  802259:	50                   	push   %eax
  80225a:	ff 75 0c             	pushl  0xc(%ebp)
  80225d:	ff 75 08             	pushl  0x8(%ebp)
  802260:	e8 87 03 00 00       	call   8025ec <sys_create_shared_object>
  802265:	83 c4 10             	add    $0x10,%esp
  802268:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  80226b:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80226f:	7f 15                	jg     802286 <smalloc+0x99>
		free(va);
  802271:	83 ec 0c             	sub    $0xc,%esp
  802274:	ff 75 e8             	pushl  -0x18(%ebp)
  802277:	e8 57 fd ff ff       	call   801fd3 <free>
  80227c:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80227f:	b8 00 00 00 00       	mov    $0x0,%eax
  802284:	eb 1b                	jmp    8022a1 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  802286:	83 ec 0c             	sub    $0xc,%esp
  802289:	ff 75 e8             	pushl  -0x18(%ebp)
  80228c:	e8 19 f9 ff ff       	call   801baa <ugetindex>
  802291:	83 c4 10             	add    $0x10,%esp
  802294:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802297:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  80229e:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  8022a1:	c9                   	leave  
  8022a2:	c3                   	ret    

008022a3 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8022a3:	55                   	push   %ebp
  8022a4:	89 e5                	mov    %esp,%ebp
  8022a6:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8022a9:	e8 bd f8 ff ff       	call   801b6b <uheap_init>
	//==============================================================
	int size = 0;
  8022ae:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8022b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8022b8:	83 ec 04             	sub    $0x4,%esp
  8022bb:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8022be:	52                   	push   %edx
  8022bf:	ff 75 0c             	pushl  0xc(%ebp)
  8022c2:	50                   	push   %eax
  8022c3:	e8 4e 03 00 00       	call   802616 <sys_get_share_info>
  8022c8:	83 c4 10             	add    $0x10,%esp
  8022cb:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  8022ce:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8022d2:	7f 0a                	jg     8022de <sget+0x3b>
  8022d4:	b8 00 00 00 00       	mov    $0x0,%eax
  8022d9:	e9 91 00 00 00       	jmp    80236f <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  8022de:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8022e5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022e8:	89 c2                	mov    %eax,%edx
  8022ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022ed:	01 d0                	add    %edx,%eax
  8022ef:	48                   	dec    %eax
  8022f0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8022f3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022f6:	ba 00 00 00 00       	mov    $0x0,%edx
  8022fb:	f7 75 f0             	divl   -0x10(%ebp)
  8022fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802301:	29 d0                	sub    %edx,%eax
  802303:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  802306:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802309:	83 ec 0c             	sub    $0xc,%esp
  80230c:	50                   	push   %eax
  80230d:	e8 77 fa ff ff       	call   801d89 <malloc>
  802312:	83 c4 10             	add    $0x10,%esp
  802315:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802318:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80231c:	75 07                	jne    802325 <sget+0x82>
  80231e:	b8 00 00 00 00       	mov    $0x0,%eax
  802323:	eb 4a                	jmp    80236f <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  802325:	83 ec 08             	sub    $0x8,%esp
  802328:	ff 75 e8             	pushl  -0x18(%ebp)
  80232b:	ff 75 f4             	pushl  -0xc(%ebp)
  80232e:	e8 01 03 00 00       	call   802634 <sys_get_shared_object>
  802333:	83 c4 10             	add    $0x10,%esp
  802336:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  802339:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80233d:	74 15                	je     802354 <sget+0xb1>
		free(va);
  80233f:	83 ec 0c             	sub    $0xc,%esp
  802342:	ff 75 e8             	pushl  -0x18(%ebp)
  802345:	e8 89 fc ff ff       	call   801fd3 <free>
  80234a:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80234d:	b8 00 00 00 00       	mov    $0x0,%eax
  802352:	eb 1b                	jmp    80236f <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  802354:	83 ec 0c             	sub    $0xc,%esp
  802357:	ff 75 e8             	pushl  -0x18(%ebp)
  80235a:	e8 4b f8 ff ff       	call   801baa <ugetindex>
  80235f:	83 c4 10             	add    $0x10,%esp
  802362:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802365:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  80236c:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80236f:	c9                   	leave  
  802370:	c3                   	ret    

00802371 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802371:	55                   	push   %ebp
  802372:	89 e5                	mov    %esp,%ebp
  802374:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  802377:	8b 45 08             	mov    0x8(%ebp),%eax
  80237a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80237d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802380:	85 c0                	test   %eax,%eax
  802382:	79 6b                	jns    8023ef <sfree+0x7e>
  802384:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802389:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  80238c:	73 61                	jae    8023ef <sfree+0x7e>
  80238e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802391:	25 ff 0f 00 00       	and    $0xfff,%eax
  802396:	85 c0                	test   %eax,%eax
  802398:	75 55                	jne    8023ef <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  80239a:	ff 75 08             	pushl  0x8(%ebp)
  80239d:	e8 08 f8 ff ff       	call   801baa <ugetindex>
  8023a2:	83 c4 04             	add    $0x4,%esp
  8023a5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  8023a8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023ab:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8023b2:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8023b5:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8023b9:	74 37                	je     8023f2 <sfree+0x81>
  8023bb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023be:	83 ec 08             	sub    $0x8,%esp
  8023c1:	ff 75 08             	pushl  0x8(%ebp)
  8023c4:	50                   	push   %eax
  8023c5:	e8 87 02 00 00       	call   802651 <sys_delete_shared_object>
  8023ca:	83 c4 10             	add    $0x10,%esp
  8023cd:	85 c0                	test   %eax,%eax
  8023cf:	75 21                	jne    8023f2 <sfree+0x81>
	Shared_ID[i]=0;
  8023d1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023d4:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8023db:	00 00 00 00 
	free(virtual_address);
  8023df:	83 ec 0c             	sub    $0xc,%esp
  8023e2:	ff 75 08             	pushl  0x8(%ebp)
  8023e5:	e8 e9 fb ff ff       	call   801fd3 <free>
  8023ea:	83 c4 10             	add    $0x10,%esp
  8023ed:	eb 04                	jmp    8023f3 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8023ef:	90                   	nop
  8023f0:	eb 01                	jmp    8023f3 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8023f2:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  8023f3:	c9                   	leave  
  8023f4:	c3                   	ret    

008023f5 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8023f5:	55                   	push   %ebp
  8023f6:	89 e5                	mov    %esp,%ebp
  8023f8:	57                   	push   %edi
  8023f9:	56                   	push   %esi
  8023fa:	53                   	push   %ebx
  8023fb:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8023fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802401:	8b 55 0c             	mov    0xc(%ebp),%edx
  802404:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802407:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80240a:	8b 7d 18             	mov    0x18(%ebp),%edi
  80240d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802410:	cd 30                	int    $0x30
  802412:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802415:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802418:	83 c4 10             	add    $0x10,%esp
  80241b:	5b                   	pop    %ebx
  80241c:	5e                   	pop    %esi
  80241d:	5f                   	pop    %edi
  80241e:	5d                   	pop    %ebp
  80241f:	c3                   	ret    

00802420 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802420:	55                   	push   %ebp
  802421:	89 e5                	mov    %esp,%ebp
  802423:	83 ec 04             	sub    $0x4,%esp
  802426:	8b 45 10             	mov    0x10(%ebp),%eax
  802429:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80242c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80242f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802433:	8b 45 08             	mov    0x8(%ebp),%eax
  802436:	6a 00                	push   $0x0
  802438:	51                   	push   %ecx
  802439:	52                   	push   %edx
  80243a:	ff 75 0c             	pushl  0xc(%ebp)
  80243d:	50                   	push   %eax
  80243e:	6a 00                	push   $0x0
  802440:	e8 b0 ff ff ff       	call   8023f5 <syscall>
  802445:	83 c4 18             	add    $0x18,%esp
}
  802448:	90                   	nop
  802449:	c9                   	leave  
  80244a:	c3                   	ret    

0080244b <sys_cgetc>:

int
sys_cgetc(void)
{
  80244b:	55                   	push   %ebp
  80244c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80244e:	6a 00                	push   $0x0
  802450:	6a 00                	push   $0x0
  802452:	6a 00                	push   $0x0
  802454:	6a 00                	push   $0x0
  802456:	6a 00                	push   $0x0
  802458:	6a 02                	push   $0x2
  80245a:	e8 96 ff ff ff       	call   8023f5 <syscall>
  80245f:	83 c4 18             	add    $0x18,%esp
}
  802462:	c9                   	leave  
  802463:	c3                   	ret    

00802464 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802464:	55                   	push   %ebp
  802465:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802467:	6a 00                	push   $0x0
  802469:	6a 00                	push   $0x0
  80246b:	6a 00                	push   $0x0
  80246d:	6a 00                	push   $0x0
  80246f:	6a 00                	push   $0x0
  802471:	6a 03                	push   $0x3
  802473:	e8 7d ff ff ff       	call   8023f5 <syscall>
  802478:	83 c4 18             	add    $0x18,%esp
}
  80247b:	90                   	nop
  80247c:	c9                   	leave  
  80247d:	c3                   	ret    

0080247e <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80247e:	55                   	push   %ebp
  80247f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802481:	6a 00                	push   $0x0
  802483:	6a 00                	push   $0x0
  802485:	6a 00                	push   $0x0
  802487:	6a 00                	push   $0x0
  802489:	6a 00                	push   $0x0
  80248b:	6a 04                	push   $0x4
  80248d:	e8 63 ff ff ff       	call   8023f5 <syscall>
  802492:	83 c4 18             	add    $0x18,%esp
}
  802495:	90                   	nop
  802496:	c9                   	leave  
  802497:	c3                   	ret    

00802498 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802498:	55                   	push   %ebp
  802499:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80249b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80249e:	8b 45 08             	mov    0x8(%ebp),%eax
  8024a1:	6a 00                	push   $0x0
  8024a3:	6a 00                	push   $0x0
  8024a5:	6a 00                	push   $0x0
  8024a7:	52                   	push   %edx
  8024a8:	50                   	push   %eax
  8024a9:	6a 08                	push   $0x8
  8024ab:	e8 45 ff ff ff       	call   8023f5 <syscall>
  8024b0:	83 c4 18             	add    $0x18,%esp
}
  8024b3:	c9                   	leave  
  8024b4:	c3                   	ret    

008024b5 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8024b5:	55                   	push   %ebp
  8024b6:	89 e5                	mov    %esp,%ebp
  8024b8:	56                   	push   %esi
  8024b9:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8024ba:	8b 75 18             	mov    0x18(%ebp),%esi
  8024bd:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8024c0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024c3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8024c9:	56                   	push   %esi
  8024ca:	53                   	push   %ebx
  8024cb:	51                   	push   %ecx
  8024cc:	52                   	push   %edx
  8024cd:	50                   	push   %eax
  8024ce:	6a 09                	push   $0x9
  8024d0:	e8 20 ff ff ff       	call   8023f5 <syscall>
  8024d5:	83 c4 18             	add    $0x18,%esp
}
  8024d8:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8024db:	5b                   	pop    %ebx
  8024dc:	5e                   	pop    %esi
  8024dd:	5d                   	pop    %ebp
  8024de:	c3                   	ret    

008024df <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8024df:	55                   	push   %ebp
  8024e0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8024e2:	6a 00                	push   $0x0
  8024e4:	6a 00                	push   $0x0
  8024e6:	6a 00                	push   $0x0
  8024e8:	6a 00                	push   $0x0
  8024ea:	ff 75 08             	pushl  0x8(%ebp)
  8024ed:	6a 0a                	push   $0xa
  8024ef:	e8 01 ff ff ff       	call   8023f5 <syscall>
  8024f4:	83 c4 18             	add    $0x18,%esp
}
  8024f7:	c9                   	leave  
  8024f8:	c3                   	ret    

008024f9 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8024f9:	55                   	push   %ebp
  8024fa:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8024fc:	6a 00                	push   $0x0
  8024fe:	6a 00                	push   $0x0
  802500:	6a 00                	push   $0x0
  802502:	ff 75 0c             	pushl  0xc(%ebp)
  802505:	ff 75 08             	pushl  0x8(%ebp)
  802508:	6a 0b                	push   $0xb
  80250a:	e8 e6 fe ff ff       	call   8023f5 <syscall>
  80250f:	83 c4 18             	add    $0x18,%esp
}
  802512:	c9                   	leave  
  802513:	c3                   	ret    

00802514 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802514:	55                   	push   %ebp
  802515:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802517:	6a 00                	push   $0x0
  802519:	6a 00                	push   $0x0
  80251b:	6a 00                	push   $0x0
  80251d:	6a 00                	push   $0x0
  80251f:	6a 00                	push   $0x0
  802521:	6a 0c                	push   $0xc
  802523:	e8 cd fe ff ff       	call   8023f5 <syscall>
  802528:	83 c4 18             	add    $0x18,%esp
}
  80252b:	c9                   	leave  
  80252c:	c3                   	ret    

0080252d <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80252d:	55                   	push   %ebp
  80252e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802530:	6a 00                	push   $0x0
  802532:	6a 00                	push   $0x0
  802534:	6a 00                	push   $0x0
  802536:	6a 00                	push   $0x0
  802538:	6a 00                	push   $0x0
  80253a:	6a 0d                	push   $0xd
  80253c:	e8 b4 fe ff ff       	call   8023f5 <syscall>
  802541:	83 c4 18             	add    $0x18,%esp
}
  802544:	c9                   	leave  
  802545:	c3                   	ret    

00802546 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802546:	55                   	push   %ebp
  802547:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802549:	6a 00                	push   $0x0
  80254b:	6a 00                	push   $0x0
  80254d:	6a 00                	push   $0x0
  80254f:	6a 00                	push   $0x0
  802551:	6a 00                	push   $0x0
  802553:	6a 0e                	push   $0xe
  802555:	e8 9b fe ff ff       	call   8023f5 <syscall>
  80255a:	83 c4 18             	add    $0x18,%esp
}
  80255d:	c9                   	leave  
  80255e:	c3                   	ret    

0080255f <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80255f:	55                   	push   %ebp
  802560:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802562:	6a 00                	push   $0x0
  802564:	6a 00                	push   $0x0
  802566:	6a 00                	push   $0x0
  802568:	6a 00                	push   $0x0
  80256a:	6a 00                	push   $0x0
  80256c:	6a 0f                	push   $0xf
  80256e:	e8 82 fe ff ff       	call   8023f5 <syscall>
  802573:	83 c4 18             	add    $0x18,%esp
}
  802576:	c9                   	leave  
  802577:	c3                   	ret    

00802578 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802578:	55                   	push   %ebp
  802579:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80257b:	6a 00                	push   $0x0
  80257d:	6a 00                	push   $0x0
  80257f:	6a 00                	push   $0x0
  802581:	6a 00                	push   $0x0
  802583:	ff 75 08             	pushl  0x8(%ebp)
  802586:	6a 10                	push   $0x10
  802588:	e8 68 fe ff ff       	call   8023f5 <syscall>
  80258d:	83 c4 18             	add    $0x18,%esp
}
  802590:	c9                   	leave  
  802591:	c3                   	ret    

00802592 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802592:	55                   	push   %ebp
  802593:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802595:	6a 00                	push   $0x0
  802597:	6a 00                	push   $0x0
  802599:	6a 00                	push   $0x0
  80259b:	6a 00                	push   $0x0
  80259d:	6a 00                	push   $0x0
  80259f:	6a 11                	push   $0x11
  8025a1:	e8 4f fe ff ff       	call   8023f5 <syscall>
  8025a6:	83 c4 18             	add    $0x18,%esp
}
  8025a9:	90                   	nop
  8025aa:	c9                   	leave  
  8025ab:	c3                   	ret    

008025ac <sys_cputc>:

void
sys_cputc(const char c)
{
  8025ac:	55                   	push   %ebp
  8025ad:	89 e5                	mov    %esp,%ebp
  8025af:	83 ec 04             	sub    $0x4,%esp
  8025b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025b5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8025b8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025bc:	6a 00                	push   $0x0
  8025be:	6a 00                	push   $0x0
  8025c0:	6a 00                	push   $0x0
  8025c2:	6a 00                	push   $0x0
  8025c4:	50                   	push   %eax
  8025c5:	6a 01                	push   $0x1
  8025c7:	e8 29 fe ff ff       	call   8023f5 <syscall>
  8025cc:	83 c4 18             	add    $0x18,%esp
}
  8025cf:	90                   	nop
  8025d0:	c9                   	leave  
  8025d1:	c3                   	ret    

008025d2 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8025d2:	55                   	push   %ebp
  8025d3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8025d5:	6a 00                	push   $0x0
  8025d7:	6a 00                	push   $0x0
  8025d9:	6a 00                	push   $0x0
  8025db:	6a 00                	push   $0x0
  8025dd:	6a 00                	push   $0x0
  8025df:	6a 14                	push   $0x14
  8025e1:	e8 0f fe ff ff       	call   8023f5 <syscall>
  8025e6:	83 c4 18             	add    $0x18,%esp
}
  8025e9:	90                   	nop
  8025ea:	c9                   	leave  
  8025eb:	c3                   	ret    

008025ec <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8025ec:	55                   	push   %ebp
  8025ed:	89 e5                	mov    %esp,%ebp
  8025ef:	83 ec 04             	sub    $0x4,%esp
  8025f2:	8b 45 10             	mov    0x10(%ebp),%eax
  8025f5:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8025f8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8025fb:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8025ff:	8b 45 08             	mov    0x8(%ebp),%eax
  802602:	6a 00                	push   $0x0
  802604:	51                   	push   %ecx
  802605:	52                   	push   %edx
  802606:	ff 75 0c             	pushl  0xc(%ebp)
  802609:	50                   	push   %eax
  80260a:	6a 15                	push   $0x15
  80260c:	e8 e4 fd ff ff       	call   8023f5 <syscall>
  802611:	83 c4 18             	add    $0x18,%esp
}
  802614:	c9                   	leave  
  802615:	c3                   	ret    

00802616 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802616:	55                   	push   %ebp
  802617:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802619:	8b 55 10             	mov    0x10(%ebp),%edx
  80261c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80261f:	6a 00                	push   $0x0
  802621:	6a 00                	push   $0x0
  802623:	52                   	push   %edx
  802624:	50                   	push   %eax
  802625:	ff 75 08             	pushl  0x8(%ebp)
  802628:	6a 16                	push   $0x16
  80262a:	e8 c6 fd ff ff       	call   8023f5 <syscall>
  80262f:	83 c4 18             	add    $0x18,%esp
}
  802632:	c9                   	leave  
  802633:	c3                   	ret    

00802634 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802634:	55                   	push   %ebp
  802635:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802637:	8b 55 0c             	mov    0xc(%ebp),%edx
  80263a:	8b 45 08             	mov    0x8(%ebp),%eax
  80263d:	6a 00                	push   $0x0
  80263f:	6a 00                	push   $0x0
  802641:	6a 00                	push   $0x0
  802643:	52                   	push   %edx
  802644:	50                   	push   %eax
  802645:	6a 17                	push   $0x17
  802647:	e8 a9 fd ff ff       	call   8023f5 <syscall>
  80264c:	83 c4 18             	add    $0x18,%esp
}
  80264f:	c9                   	leave  
  802650:	c3                   	ret    

00802651 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802651:	55                   	push   %ebp
  802652:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802654:	8b 55 0c             	mov    0xc(%ebp),%edx
  802657:	8b 45 08             	mov    0x8(%ebp),%eax
  80265a:	6a 00                	push   $0x0
  80265c:	6a 00                	push   $0x0
  80265e:	6a 00                	push   $0x0
  802660:	52                   	push   %edx
  802661:	50                   	push   %eax
  802662:	6a 18                	push   $0x18
  802664:	e8 8c fd ff ff       	call   8023f5 <syscall>
  802669:	83 c4 18             	add    $0x18,%esp
}
  80266c:	c9                   	leave  
  80266d:	c3                   	ret    

0080266e <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80266e:	55                   	push   %ebp
  80266f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802671:	8b 45 08             	mov    0x8(%ebp),%eax
  802674:	6a 00                	push   $0x0
  802676:	ff 75 14             	pushl  0x14(%ebp)
  802679:	ff 75 10             	pushl  0x10(%ebp)
  80267c:	ff 75 0c             	pushl  0xc(%ebp)
  80267f:	50                   	push   %eax
  802680:	6a 19                	push   $0x19
  802682:	e8 6e fd ff ff       	call   8023f5 <syscall>
  802687:	83 c4 18             	add    $0x18,%esp
}
  80268a:	c9                   	leave  
  80268b:	c3                   	ret    

0080268c <sys_run_env>:

void sys_run_env(int32 envId)
{
  80268c:	55                   	push   %ebp
  80268d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80268f:	8b 45 08             	mov    0x8(%ebp),%eax
  802692:	6a 00                	push   $0x0
  802694:	6a 00                	push   $0x0
  802696:	6a 00                	push   $0x0
  802698:	6a 00                	push   $0x0
  80269a:	50                   	push   %eax
  80269b:	6a 1a                	push   $0x1a
  80269d:	e8 53 fd ff ff       	call   8023f5 <syscall>
  8026a2:	83 c4 18             	add    $0x18,%esp
}
  8026a5:	90                   	nop
  8026a6:	c9                   	leave  
  8026a7:	c3                   	ret    

008026a8 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8026a8:	55                   	push   %ebp
  8026a9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8026ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ae:	6a 00                	push   $0x0
  8026b0:	6a 00                	push   $0x0
  8026b2:	6a 00                	push   $0x0
  8026b4:	6a 00                	push   $0x0
  8026b6:	50                   	push   %eax
  8026b7:	6a 1b                	push   $0x1b
  8026b9:	e8 37 fd ff ff       	call   8023f5 <syscall>
  8026be:	83 c4 18             	add    $0x18,%esp
}
  8026c1:	c9                   	leave  
  8026c2:	c3                   	ret    

008026c3 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8026c3:	55                   	push   %ebp
  8026c4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8026c6:	6a 00                	push   $0x0
  8026c8:	6a 00                	push   $0x0
  8026ca:	6a 00                	push   $0x0
  8026cc:	6a 00                	push   $0x0
  8026ce:	6a 00                	push   $0x0
  8026d0:	6a 05                	push   $0x5
  8026d2:	e8 1e fd ff ff       	call   8023f5 <syscall>
  8026d7:	83 c4 18             	add    $0x18,%esp
}
  8026da:	c9                   	leave  
  8026db:	c3                   	ret    

008026dc <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8026dc:	55                   	push   %ebp
  8026dd:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8026df:	6a 00                	push   $0x0
  8026e1:	6a 00                	push   $0x0
  8026e3:	6a 00                	push   $0x0
  8026e5:	6a 00                	push   $0x0
  8026e7:	6a 00                	push   $0x0
  8026e9:	6a 06                	push   $0x6
  8026eb:	e8 05 fd ff ff       	call   8023f5 <syscall>
  8026f0:	83 c4 18             	add    $0x18,%esp
}
  8026f3:	c9                   	leave  
  8026f4:	c3                   	ret    

008026f5 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8026f5:	55                   	push   %ebp
  8026f6:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8026f8:	6a 00                	push   $0x0
  8026fa:	6a 00                	push   $0x0
  8026fc:	6a 00                	push   $0x0
  8026fe:	6a 00                	push   $0x0
  802700:	6a 00                	push   $0x0
  802702:	6a 07                	push   $0x7
  802704:	e8 ec fc ff ff       	call   8023f5 <syscall>
  802709:	83 c4 18             	add    $0x18,%esp
}
  80270c:	c9                   	leave  
  80270d:	c3                   	ret    

0080270e <sys_exit_env>:


void sys_exit_env(void)
{
  80270e:	55                   	push   %ebp
  80270f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802711:	6a 00                	push   $0x0
  802713:	6a 00                	push   $0x0
  802715:	6a 00                	push   $0x0
  802717:	6a 00                	push   $0x0
  802719:	6a 00                	push   $0x0
  80271b:	6a 1c                	push   $0x1c
  80271d:	e8 d3 fc ff ff       	call   8023f5 <syscall>
  802722:	83 c4 18             	add    $0x18,%esp
}
  802725:	90                   	nop
  802726:	c9                   	leave  
  802727:	c3                   	ret    

00802728 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802728:	55                   	push   %ebp
  802729:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80272b:	6a 00                	push   $0x0
  80272d:	6a 00                	push   $0x0
  80272f:	ff 75 10             	pushl  0x10(%ebp)
  802732:	ff 75 0c             	pushl  0xc(%ebp)
  802735:	ff 75 08             	pushl  0x8(%ebp)
  802738:	6a 13                	push   $0x13
  80273a:	e8 b6 fc ff ff       	call   8023f5 <syscall>
  80273f:	83 c4 18             	add    $0x18,%esp
	return ;
  802742:	90                   	nop
}
  802743:	c9                   	leave  
  802744:	c3                   	ret    

00802745 <sys_rcr2>:
uint32 sys_rcr2()
{
  802745:	55                   	push   %ebp
  802746:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802748:	6a 00                	push   $0x0
  80274a:	6a 00                	push   $0x0
  80274c:	6a 00                	push   $0x0
  80274e:	6a 00                	push   $0x0
  802750:	6a 00                	push   $0x0
  802752:	6a 1e                	push   $0x1e
  802754:	e8 9c fc ff ff       	call   8023f5 <syscall>
  802759:	83 c4 18             	add    $0x18,%esp
}
  80275c:	c9                   	leave  
  80275d:	c3                   	ret    

0080275e <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80275e:	55                   	push   %ebp
  80275f:	89 e5                	mov    %esp,%ebp
  802761:	83 ec 04             	sub    $0x4,%esp
  802764:	8b 45 08             	mov    0x8(%ebp),%eax
  802767:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80276a:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80276e:	6a 00                	push   $0x0
  802770:	6a 00                	push   $0x0
  802772:	6a 00                	push   $0x0
  802774:	6a 00                	push   $0x0
  802776:	50                   	push   %eax
  802777:	6a 1f                	push   $0x1f
  802779:	e8 77 fc ff ff       	call   8023f5 <syscall>
  80277e:	83 c4 18             	add    $0x18,%esp
	return ;
  802781:	90                   	nop
}
  802782:	c9                   	leave  
  802783:	c3                   	ret    

00802784 <rsttst>:
void rsttst()
{
  802784:	55                   	push   %ebp
  802785:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802787:	6a 00                	push   $0x0
  802789:	6a 00                	push   $0x0
  80278b:	6a 00                	push   $0x0
  80278d:	6a 00                	push   $0x0
  80278f:	6a 00                	push   $0x0
  802791:	6a 21                	push   $0x21
  802793:	e8 5d fc ff ff       	call   8023f5 <syscall>
  802798:	83 c4 18             	add    $0x18,%esp
	return ;
  80279b:	90                   	nop
}
  80279c:	c9                   	leave  
  80279d:	c3                   	ret    

0080279e <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80279e:	55                   	push   %ebp
  80279f:	89 e5                	mov    %esp,%ebp
  8027a1:	83 ec 04             	sub    $0x4,%esp
  8027a4:	8b 45 14             	mov    0x14(%ebp),%eax
  8027a7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8027aa:	8b 55 18             	mov    0x18(%ebp),%edx
  8027ad:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027b1:	52                   	push   %edx
  8027b2:	50                   	push   %eax
  8027b3:	ff 75 10             	pushl  0x10(%ebp)
  8027b6:	ff 75 0c             	pushl  0xc(%ebp)
  8027b9:	ff 75 08             	pushl  0x8(%ebp)
  8027bc:	6a 20                	push   $0x20
  8027be:	e8 32 fc ff ff       	call   8023f5 <syscall>
  8027c3:	83 c4 18             	add    $0x18,%esp
	return ;
  8027c6:	90                   	nop
}
  8027c7:	c9                   	leave  
  8027c8:	c3                   	ret    

008027c9 <chktst>:
void chktst(uint32 n)
{
  8027c9:	55                   	push   %ebp
  8027ca:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8027cc:	6a 00                	push   $0x0
  8027ce:	6a 00                	push   $0x0
  8027d0:	6a 00                	push   $0x0
  8027d2:	6a 00                	push   $0x0
  8027d4:	ff 75 08             	pushl  0x8(%ebp)
  8027d7:	6a 22                	push   $0x22
  8027d9:	e8 17 fc ff ff       	call   8023f5 <syscall>
  8027de:	83 c4 18             	add    $0x18,%esp
	return ;
  8027e1:	90                   	nop
}
  8027e2:	c9                   	leave  
  8027e3:	c3                   	ret    

008027e4 <inctst>:

void inctst()
{
  8027e4:	55                   	push   %ebp
  8027e5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8027e7:	6a 00                	push   $0x0
  8027e9:	6a 00                	push   $0x0
  8027eb:	6a 00                	push   $0x0
  8027ed:	6a 00                	push   $0x0
  8027ef:	6a 00                	push   $0x0
  8027f1:	6a 23                	push   $0x23
  8027f3:	e8 fd fb ff ff       	call   8023f5 <syscall>
  8027f8:	83 c4 18             	add    $0x18,%esp
	return ;
  8027fb:	90                   	nop
}
  8027fc:	c9                   	leave  
  8027fd:	c3                   	ret    

008027fe <gettst>:
uint32 gettst()
{
  8027fe:	55                   	push   %ebp
  8027ff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802801:	6a 00                	push   $0x0
  802803:	6a 00                	push   $0x0
  802805:	6a 00                	push   $0x0
  802807:	6a 00                	push   $0x0
  802809:	6a 00                	push   $0x0
  80280b:	6a 24                	push   $0x24
  80280d:	e8 e3 fb ff ff       	call   8023f5 <syscall>
  802812:	83 c4 18             	add    $0x18,%esp
}
  802815:	c9                   	leave  
  802816:	c3                   	ret    

00802817 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802817:	55                   	push   %ebp
  802818:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80281a:	6a 00                	push   $0x0
  80281c:	6a 00                	push   $0x0
  80281e:	6a 00                	push   $0x0
  802820:	6a 00                	push   $0x0
  802822:	6a 00                	push   $0x0
  802824:	6a 25                	push   $0x25
  802826:	e8 ca fb ff ff       	call   8023f5 <syscall>
  80282b:	83 c4 18             	add    $0x18,%esp
  80282e:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802833:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802838:	c9                   	leave  
  802839:	c3                   	ret    

0080283a <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80283a:	55                   	push   %ebp
  80283b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80283d:	8b 45 08             	mov    0x8(%ebp),%eax
  802840:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802845:	6a 00                	push   $0x0
  802847:	6a 00                	push   $0x0
  802849:	6a 00                	push   $0x0
  80284b:	6a 00                	push   $0x0
  80284d:	ff 75 08             	pushl  0x8(%ebp)
  802850:	6a 26                	push   $0x26
  802852:	e8 9e fb ff ff       	call   8023f5 <syscall>
  802857:	83 c4 18             	add    $0x18,%esp
	return ;
  80285a:	90                   	nop
}
  80285b:	c9                   	leave  
  80285c:	c3                   	ret    

0080285d <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80285d:	55                   	push   %ebp
  80285e:	89 e5                	mov    %esp,%ebp
  802860:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802861:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802864:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802867:	8b 55 0c             	mov    0xc(%ebp),%edx
  80286a:	8b 45 08             	mov    0x8(%ebp),%eax
  80286d:	6a 00                	push   $0x0
  80286f:	53                   	push   %ebx
  802870:	51                   	push   %ecx
  802871:	52                   	push   %edx
  802872:	50                   	push   %eax
  802873:	6a 27                	push   $0x27
  802875:	e8 7b fb ff ff       	call   8023f5 <syscall>
  80287a:	83 c4 18             	add    $0x18,%esp
}
  80287d:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  802880:	c9                   	leave  
  802881:	c3                   	ret    

00802882 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802882:	55                   	push   %ebp
  802883:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802885:	8b 55 0c             	mov    0xc(%ebp),%edx
  802888:	8b 45 08             	mov    0x8(%ebp),%eax
  80288b:	6a 00                	push   $0x0
  80288d:	6a 00                	push   $0x0
  80288f:	6a 00                	push   $0x0
  802891:	52                   	push   %edx
  802892:	50                   	push   %eax
  802893:	6a 28                	push   $0x28
  802895:	e8 5b fb ff ff       	call   8023f5 <syscall>
  80289a:	83 c4 18             	add    $0x18,%esp
}
  80289d:	c9                   	leave  
  80289e:	c3                   	ret    

0080289f <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80289f:	55                   	push   %ebp
  8028a0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8028a2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8028a5:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8028ab:	6a 00                	push   $0x0
  8028ad:	51                   	push   %ecx
  8028ae:	ff 75 10             	pushl  0x10(%ebp)
  8028b1:	52                   	push   %edx
  8028b2:	50                   	push   %eax
  8028b3:	6a 29                	push   $0x29
  8028b5:	e8 3b fb ff ff       	call   8023f5 <syscall>
  8028ba:	83 c4 18             	add    $0x18,%esp
}
  8028bd:	c9                   	leave  
  8028be:	c3                   	ret    

008028bf <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8028bf:	55                   	push   %ebp
  8028c0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8028c2:	6a 00                	push   $0x0
  8028c4:	6a 00                	push   $0x0
  8028c6:	ff 75 10             	pushl  0x10(%ebp)
  8028c9:	ff 75 0c             	pushl  0xc(%ebp)
  8028cc:	ff 75 08             	pushl  0x8(%ebp)
  8028cf:	6a 12                	push   $0x12
  8028d1:	e8 1f fb ff ff       	call   8023f5 <syscall>
  8028d6:	83 c4 18             	add    $0x18,%esp
	return ;
  8028d9:	90                   	nop
}
  8028da:	c9                   	leave  
  8028db:	c3                   	ret    

008028dc <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8028dc:	55                   	push   %ebp
  8028dd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8028df:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8028e5:	6a 00                	push   $0x0
  8028e7:	6a 00                	push   $0x0
  8028e9:	6a 00                	push   $0x0
  8028eb:	52                   	push   %edx
  8028ec:	50                   	push   %eax
  8028ed:	6a 2a                	push   $0x2a
  8028ef:	e8 01 fb ff ff       	call   8023f5 <syscall>
  8028f4:	83 c4 18             	add    $0x18,%esp
	return;
  8028f7:	90                   	nop
}
  8028f8:	c9                   	leave  
  8028f9:	c3                   	ret    

008028fa <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8028fa:	55                   	push   %ebp
  8028fb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8028fd:	6a 00                	push   $0x0
  8028ff:	6a 00                	push   $0x0
  802901:	6a 00                	push   $0x0
  802903:	6a 00                	push   $0x0
  802905:	6a 00                	push   $0x0
  802907:	6a 2b                	push   $0x2b
  802909:	e8 e7 fa ff ff       	call   8023f5 <syscall>
  80290e:	83 c4 18             	add    $0x18,%esp
}
  802911:	c9                   	leave  
  802912:	c3                   	ret    

00802913 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802913:	55                   	push   %ebp
  802914:	89 e5                	mov    %esp,%ebp
  802916:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802919:	83 ec 04             	sub    $0x4,%esp
  80291c:	68 48 40 80 00       	push   $0x804048
  802921:	68 0a 01 00 00       	push   $0x10a
  802926:	68 58 40 80 00       	push   $0x804058
  80292b:	e8 88 e0 ff ff       	call   8009b8 <_panic>

00802930 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802930:	55                   	push   %ebp
  802931:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802933:	6a 00                	push   $0x0
  802935:	6a 00                	push   $0x0
  802937:	6a 00                	push   $0x0
  802939:	ff 75 0c             	pushl  0xc(%ebp)
  80293c:	ff 75 08             	pushl  0x8(%ebp)
  80293f:	6a 33                	push   $0x33
  802941:	e8 af fa ff ff       	call   8023f5 <syscall>
  802946:	83 c4 18             	add    $0x18,%esp
	return;
  802949:	90                   	nop
}
  80294a:	c9                   	leave  
  80294b:	c3                   	ret    

0080294c <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80294c:	55                   	push   %ebp
  80294d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80294f:	6a 00                	push   $0x0
  802951:	6a 00                	push   $0x0
  802953:	6a 00                	push   $0x0
  802955:	ff 75 0c             	pushl  0xc(%ebp)
  802958:	ff 75 08             	pushl  0x8(%ebp)
  80295b:	6a 34                	push   $0x34
  80295d:	e8 93 fa ff ff       	call   8023f5 <syscall>
  802962:	83 c4 18             	add    $0x18,%esp
	return ;
  802965:	90                   	nop
}
  802966:	c9                   	leave  
  802967:	c3                   	ret    

00802968 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802968:	55                   	push   %ebp
  802969:	89 e5                	mov    %esp,%ebp
  80296b:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80296e:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802975:	eb 36                	jmp    8029ad <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802977:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80297a:	c1 e0 04             	shl    $0x4,%eax
  80297d:	05 60 50 80 00       	add    $0x805060,%eax
  802982:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802988:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80298b:	c1 e0 04             	shl    $0x4,%eax
  80298e:	05 64 50 80 00       	add    $0x805064,%eax
  802993:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802999:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80299c:	c1 e0 04             	shl    $0x4,%eax
  80299f:	05 6c 50 80 00       	add    $0x80506c,%eax
  8029a4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8029aa:	ff 45 fc             	incl   -0x4(%ebp)
  8029ad:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8029b1:	7e c4                	jle    802977 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8029b3:	90                   	nop
  8029b4:	c9                   	leave  
  8029b5:	c3                   	ret    

008029b6 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8029b6:	55                   	push   %ebp
  8029b7:	89 e5                	mov    %esp,%ebp
  8029b9:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029bc:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8029c3:	eb 24                	jmp    8029e9 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8029c5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029c8:	c1 e0 04             	shl    $0x4,%eax
  8029cb:	05 6c 50 80 00       	add    $0x80506c,%eax
  8029d0:	8b 00                	mov    (%eax),%eax
  8029d2:	83 ec 04             	sub    $0x4,%esp
  8029d5:	50                   	push   %eax
  8029d6:	ff 75 f4             	pushl  -0xc(%ebp)
  8029d9:	68 68 40 80 00       	push   $0x804068
  8029de:	e8 a3 e2 ff ff       	call   800c86 <cprintf>
  8029e3:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029e6:	ff 45 f4             	incl   -0xc(%ebp)
  8029e9:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8029ed:	7e d6                	jle    8029c5 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8029ef:	90                   	nop
  8029f0:	c9                   	leave  
  8029f1:	c3                   	ret    

008029f2 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8029f2:	55                   	push   %ebp
  8029f3:	89 e5                	mov    %esp,%ebp
  8029f5:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8029f8:	8b 45 08             	mov    0x8(%ebp),%eax
  8029fb:	83 e8 0a             	sub    $0xa,%eax
  8029fe:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802a01:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802a04:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802a07:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802a0a:	8a 00                	mov    (%eax),%al
  802a0c:	0f b6 c0             	movzbl %al,%eax
  802a0f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802a12:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a15:	ba 01 00 00 00       	mov    $0x1,%edx
  802a1a:	88 c1                	mov    %al,%cl
  802a1c:	d3 e2                	shl    %cl,%edx
  802a1e:	89 d0                	mov    %edx,%eax

}
  802a20:	c9                   	leave  
  802a21:	c3                   	ret    

00802a22 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802a22:	55                   	push   %ebp
  802a23:	89 e5                	mov    %esp,%ebp
  802a25:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802a28:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a2c:	75 0a                	jne    802a38 <alloc_block+0x16>
  802a2e:	b8 00 00 00 00       	mov    $0x0,%eax
  802a33:	e9 9e 04 00 00       	jmp    802ed6 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802a38:	8b 45 08             	mov    0x8(%ebp),%eax
  802a3b:	83 c0 0a             	add    $0xa,%eax
  802a3e:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a41:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802a48:	eb 1e                	jmp    802a68 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802a4a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a4d:	ba 01 00 00 00       	mov    $0x1,%edx
  802a52:	88 c1                	mov    %al,%cl
  802a54:	d3 e2                	shl    %cl,%edx
  802a56:	89 d0                	mov    %edx,%eax
  802a58:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802a5b:	72 08                	jb     802a65 <alloc_block+0x43>
			level=i;
  802a5d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a60:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802a63:	eb 09                	jmp    802a6e <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a65:	ff 45 f0             	incl   -0x10(%ebp)
  802a68:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a6c:	7e dc                	jle    802a4a <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802a6e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a75:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a78:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802a7b:	eb 23                	jmp    802aa0 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802a7d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a80:	c1 e0 04             	shl    $0x4,%eax
  802a83:	05 6c 50 80 00       	add    $0x80506c,%eax
  802a88:	8b 00                	mov    (%eax),%eax
  802a8a:	85 c0                	test   %eax,%eax
  802a8c:	74 0f                	je     802a9d <alloc_block+0x7b>
			found = 1;
  802a8e:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802a95:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a98:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802a9b:	eb 09                	jmp    802aa6 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a9d:	ff 45 e4             	incl   -0x1c(%ebp)
  802aa0:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802aa4:	7e d7                	jle    802a7d <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802aa6:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802aaa:	0f 85 4e 03 00 00    	jne    802dfe <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802ab0:	e8 46 f2 ff ff       	call   801cfb <create_buddy_space>
  802ab5:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802ab8:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802abc:	75 0a                	jne    802ac8 <alloc_block+0xa6>
  802abe:	b8 00 00 00 00       	mov    $0x0,%eax
  802ac3:	e9 0e 04 00 00       	jmp    802ed6 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802ac8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802acb:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802ace:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ad1:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802ad4:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ad7:	05 00 08 00 00       	add    $0x800,%eax
  802adc:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802adf:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802ae2:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802ae5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ae8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802aec:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802aef:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802af2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802af5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802af9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802afc:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802aff:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802b03:	75 14                	jne    802b19 <alloc_block+0xf7>
  802b05:	83 ec 04             	sub    $0x4,%esp
  802b08:	68 78 40 80 00       	push   $0x804078
  802b0d:	6a 5a                	push   $0x5a
  802b0f:	68 9b 40 80 00       	push   $0x80409b
  802b14:	e8 9f de ff ff       	call   8009b8 <_panic>
  802b19:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802b1f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b22:	89 50 02             	mov    %edx,0x2(%eax)
  802b25:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b28:	8b 40 02             	mov    0x2(%eax),%eax
  802b2b:	85 c0                	test   %eax,%eax
  802b2d:	74 0d                	je     802b3c <alloc_block+0x11a>
  802b2f:	a1 10 51 80 00       	mov    0x805110,%eax
  802b34:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802b37:	89 50 06             	mov    %edx,0x6(%eax)
  802b3a:	eb 08                	jmp    802b44 <alloc_block+0x122>
  802b3c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b3f:	a3 14 51 80 00       	mov    %eax,0x805114
  802b44:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b47:	a3 10 51 80 00       	mov    %eax,0x805110
  802b4c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b4f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b56:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802b5b:	40                   	inc    %eax
  802b5c:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802b61:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b65:	75 14                	jne    802b7b <alloc_block+0x159>
  802b67:	83 ec 04             	sub    $0x4,%esp
  802b6a:	68 78 40 80 00       	push   $0x804078
  802b6f:	6a 5b                	push   $0x5b
  802b71:	68 9b 40 80 00       	push   $0x80409b
  802b76:	e8 3d de ff ff       	call   8009b8 <_panic>
  802b7b:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802b81:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b84:	89 50 02             	mov    %edx,0x2(%eax)
  802b87:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b8a:	8b 40 02             	mov    0x2(%eax),%eax
  802b8d:	85 c0                	test   %eax,%eax
  802b8f:	74 0d                	je     802b9e <alloc_block+0x17c>
  802b91:	a1 10 51 80 00       	mov    0x805110,%eax
  802b96:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802b99:	89 50 06             	mov    %edx,0x6(%eax)
  802b9c:	eb 08                	jmp    802ba6 <alloc_block+0x184>
  802b9e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba1:	a3 14 51 80 00       	mov    %eax,0x805114
  802ba6:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba9:	a3 10 51 80 00       	mov    %eax,0x805110
  802bae:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802bb1:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bb8:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802bbd:	40                   	inc    %eax
  802bbe:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802bc3:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802bca:	e9 2f 02 00 00       	jmp    802dfe <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802bcf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bd2:	c1 e0 04             	shl    $0x4,%eax
  802bd5:	05 60 50 80 00       	add    $0x805060,%eax
  802bda:	8b 00                	mov    (%eax),%eax
  802bdc:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802bdf:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802be3:	75 14                	jne    802bf9 <alloc_block+0x1d7>
  802be5:	83 ec 04             	sub    $0x4,%esp
  802be8:	68 b3 40 80 00       	push   $0x8040b3
  802bed:	6a 62                	push   $0x62
  802bef:	68 9b 40 80 00       	push   $0x80409b
  802bf4:	e8 bf dd ff ff       	call   8009b8 <_panic>
  802bf9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bfc:	8b 40 02             	mov    0x2(%eax),%eax
  802bff:	85 c0                	test   %eax,%eax
  802c01:	74 11                	je     802c14 <alloc_block+0x1f2>
  802c03:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c06:	8b 40 02             	mov    0x2(%eax),%eax
  802c09:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c0c:	8b 52 06             	mov    0x6(%edx),%edx
  802c0f:	89 50 06             	mov    %edx,0x6(%eax)
  802c12:	eb 14                	jmp    802c28 <alloc_block+0x206>
  802c14:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c17:	8b 40 06             	mov    0x6(%eax),%eax
  802c1a:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c1d:	c1 e2 04             	shl    $0x4,%edx
  802c20:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802c26:	89 02                	mov    %eax,(%edx)
  802c28:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c2b:	8b 40 06             	mov    0x6(%eax),%eax
  802c2e:	85 c0                	test   %eax,%eax
  802c30:	74 11                	je     802c43 <alloc_block+0x221>
  802c32:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c35:	8b 40 06             	mov    0x6(%eax),%eax
  802c38:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c3b:	8b 52 02             	mov    0x2(%edx),%edx
  802c3e:	89 50 02             	mov    %edx,0x2(%eax)
  802c41:	eb 14                	jmp    802c57 <alloc_block+0x235>
  802c43:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c46:	8b 40 02             	mov    0x2(%eax),%eax
  802c49:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c4c:	c1 e2 04             	shl    $0x4,%edx
  802c4f:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802c55:	89 02                	mov    %eax,(%edx)
  802c57:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c5a:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c61:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c64:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c6b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c6e:	c1 e0 04             	shl    $0x4,%eax
  802c71:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c76:	8b 00                	mov    (%eax),%eax
  802c78:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c7b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c7e:	c1 e0 04             	shl    $0x4,%eax
  802c81:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c86:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802c88:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c8b:	48                   	dec    %eax
  802c8c:	ba 01 00 00 00       	mov    $0x1,%edx
  802c91:	88 c1                	mov    %al,%cl
  802c93:	d3 e2                	shl    %cl,%edx
  802c95:	89 d0                	mov    %edx,%eax
  802c97:	89 c2                	mov    %eax,%edx
  802c99:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c9c:	31 d0                	xor    %edx,%eax
  802c9e:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802ca1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ca4:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802ca7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802caa:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cad:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cb0:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802cb2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cb5:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802cb9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cbc:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802cc0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cc3:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cc6:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cc9:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802ccb:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802ccf:	75 14                	jne    802ce5 <alloc_block+0x2c3>
  802cd1:	83 ec 04             	sub    $0x4,%esp
  802cd4:	68 78 40 80 00       	push   $0x804078
  802cd9:	6a 69                	push   $0x69
  802cdb:	68 9b 40 80 00       	push   $0x80409b
  802ce0:	e8 d3 dc ff ff       	call   8009b8 <_panic>
  802ce5:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ce8:	48                   	dec    %eax
  802ce9:	c1 e0 04             	shl    $0x4,%eax
  802cec:	05 60 50 80 00       	add    $0x805060,%eax
  802cf1:	8b 10                	mov    (%eax),%edx
  802cf3:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cf6:	89 50 02             	mov    %edx,0x2(%eax)
  802cf9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802cfc:	8b 40 02             	mov    0x2(%eax),%eax
  802cff:	85 c0                	test   %eax,%eax
  802d01:	74 16                	je     802d19 <alloc_block+0x2f7>
  802d03:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d06:	48                   	dec    %eax
  802d07:	c1 e0 04             	shl    $0x4,%eax
  802d0a:	05 60 50 80 00       	add    $0x805060,%eax
  802d0f:	8b 00                	mov    (%eax),%eax
  802d11:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802d14:	89 50 06             	mov    %edx,0x6(%eax)
  802d17:	eb 12                	jmp    802d2b <alloc_block+0x309>
  802d19:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d1c:	48                   	dec    %eax
  802d1d:	c1 e0 04             	shl    $0x4,%eax
  802d20:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802d26:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d29:	89 02                	mov    %eax,(%edx)
  802d2b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d2e:	48                   	dec    %eax
  802d2f:	c1 e0 04             	shl    $0x4,%eax
  802d32:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802d38:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d3b:	89 02                	mov    %eax,(%edx)
  802d3d:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d40:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d47:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d4a:	48                   	dec    %eax
  802d4b:	89 c2                	mov    %eax,%edx
  802d4d:	c1 e2 04             	shl    $0x4,%edx
  802d50:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802d56:	8b 12                	mov    (%edx),%edx
  802d58:	42                   	inc    %edx
  802d59:	c1 e0 04             	shl    $0x4,%eax
  802d5c:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d61:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802d63:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d67:	75 14                	jne    802d7d <alloc_block+0x35b>
  802d69:	83 ec 04             	sub    $0x4,%esp
  802d6c:	68 78 40 80 00       	push   $0x804078
  802d71:	6a 6a                	push   $0x6a
  802d73:	68 9b 40 80 00       	push   $0x80409b
  802d78:	e8 3b dc ff ff       	call   8009b8 <_panic>
  802d7d:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d80:	48                   	dec    %eax
  802d81:	c1 e0 04             	shl    $0x4,%eax
  802d84:	05 60 50 80 00       	add    $0x805060,%eax
  802d89:	8b 10                	mov    (%eax),%edx
  802d8b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d8e:	89 50 02             	mov    %edx,0x2(%eax)
  802d91:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d94:	8b 40 02             	mov    0x2(%eax),%eax
  802d97:	85 c0                	test   %eax,%eax
  802d99:	74 16                	je     802db1 <alloc_block+0x38f>
  802d9b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d9e:	48                   	dec    %eax
  802d9f:	c1 e0 04             	shl    $0x4,%eax
  802da2:	05 60 50 80 00       	add    $0x805060,%eax
  802da7:	8b 00                	mov    (%eax),%eax
  802da9:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802dac:	89 50 06             	mov    %edx,0x6(%eax)
  802daf:	eb 12                	jmp    802dc3 <alloc_block+0x3a1>
  802db1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802db4:	48                   	dec    %eax
  802db5:	c1 e0 04             	shl    $0x4,%eax
  802db8:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802dbe:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dc1:	89 02                	mov    %eax,(%edx)
  802dc3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dc6:	48                   	dec    %eax
  802dc7:	c1 e0 04             	shl    $0x4,%eax
  802dca:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802dd0:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dd3:	89 02                	mov    %eax,(%edx)
  802dd5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dd8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ddf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802de2:	48                   	dec    %eax
  802de3:	89 c2                	mov    %eax,%edx
  802de5:	c1 e2 04             	shl    $0x4,%edx
  802de8:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802dee:	8b 12                	mov    (%edx),%edx
  802df0:	42                   	inc    %edx
  802df1:	c1 e0 04             	shl    $0x4,%eax
  802df4:	05 6c 50 80 00       	add    $0x80506c,%eax
  802df9:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802dfb:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802dfe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802e01:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e04:	0f 87 c5 fd ff ff    	ja     802bcf <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802e0a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e0d:	c1 e0 04             	shl    $0x4,%eax
  802e10:	05 60 50 80 00       	add    $0x805060,%eax
  802e15:	8b 00                	mov    (%eax),%eax
  802e17:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802e1a:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802e1e:	75 14                	jne    802e34 <alloc_block+0x412>
  802e20:	83 ec 04             	sub    $0x4,%esp
  802e23:	68 b3 40 80 00       	push   $0x8040b3
  802e28:	6a 6e                	push   $0x6e
  802e2a:	68 9b 40 80 00       	push   $0x80409b
  802e2f:	e8 84 db ff ff       	call   8009b8 <_panic>
  802e34:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e37:	8b 40 02             	mov    0x2(%eax),%eax
  802e3a:	85 c0                	test   %eax,%eax
  802e3c:	74 11                	je     802e4f <alloc_block+0x42d>
  802e3e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e41:	8b 40 02             	mov    0x2(%eax),%eax
  802e44:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e47:	8b 52 06             	mov    0x6(%edx),%edx
  802e4a:	89 50 06             	mov    %edx,0x6(%eax)
  802e4d:	eb 14                	jmp    802e63 <alloc_block+0x441>
  802e4f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e52:	8b 40 06             	mov    0x6(%eax),%eax
  802e55:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e58:	c1 e2 04             	shl    $0x4,%edx
  802e5b:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802e61:	89 02                	mov    %eax,(%edx)
  802e63:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e66:	8b 40 06             	mov    0x6(%eax),%eax
  802e69:	85 c0                	test   %eax,%eax
  802e6b:	74 11                	je     802e7e <alloc_block+0x45c>
  802e6d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e70:	8b 40 06             	mov    0x6(%eax),%eax
  802e73:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e76:	8b 52 02             	mov    0x2(%edx),%edx
  802e79:	89 50 02             	mov    %edx,0x2(%eax)
  802e7c:	eb 14                	jmp    802e92 <alloc_block+0x470>
  802e7e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e81:	8b 40 02             	mov    0x2(%eax),%eax
  802e84:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e87:	c1 e2 04             	shl    $0x4,%edx
  802e8a:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802e90:	89 02                	mov    %eax,(%edx)
  802e92:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e95:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e9c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e9f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ea6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ea9:	c1 e0 04             	shl    $0x4,%eax
  802eac:	05 6c 50 80 00       	add    $0x80506c,%eax
  802eb1:	8b 00                	mov    (%eax),%eax
  802eb3:	8d 50 ff             	lea    -0x1(%eax),%edx
  802eb6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eb9:	c1 e0 04             	shl    $0x4,%eax
  802ebc:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ec1:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802ec3:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ec6:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802eca:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ecd:	83 c0 0a             	add    $0xa,%eax
  802ed0:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802ed3:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802ed6:	c9                   	leave  
  802ed7:	c3                   	ret    

00802ed8 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802ed8:	55                   	push   %ebp
  802ed9:	89 e5                	mov    %esp,%ebp
  802edb:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802ede:	8b 45 08             	mov    0x8(%ebp),%eax
  802ee1:	83 e8 0a             	sub    $0xa,%eax
  802ee4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802ee7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eea:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802eed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ef0:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802ef4:	e9 1a 01 00 00       	jmp    803013 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802ef9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802efc:	83 c0 0a             	add    $0xa,%eax
  802eff:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802f02:	ff 75 ec             	pushl  -0x14(%ebp)
  802f05:	e8 e8 fa ff ff       	call   8029f2 <get_block_size>
  802f0a:	83 c4 04             	add    $0x4,%esp
  802f0d:	33 45 f4             	xor    -0xc(%ebp),%eax
  802f10:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802f13:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f16:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802f19:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f1c:	8a 40 01             	mov    0x1(%eax),%al
  802f1f:	3c 01                	cmp    $0x1,%al
  802f21:	0f 85 f9 00 00 00    	jne    803020 <free_block+0x148>
  802f27:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f2a:	8a 10                	mov    (%eax),%dl
  802f2c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f2f:	8a 00                	mov    (%eax),%al
  802f31:	38 c2                	cmp    %al,%dl
  802f33:	0f 85 e7 00 00 00    	jne    803020 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802f39:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f3c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f3f:	73 06                	jae    802f47 <free_block+0x6f>
  802f41:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f44:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802f47:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f4b:	75 17                	jne    802f64 <free_block+0x8c>
  802f4d:	83 ec 04             	sub    $0x4,%esp
  802f50:	68 b3 40 80 00       	push   $0x8040b3
  802f55:	68 83 00 00 00       	push   $0x83
  802f5a:	68 9b 40 80 00       	push   $0x80409b
  802f5f:	e8 54 da ff ff       	call   8009b8 <_panic>
  802f64:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f67:	8b 40 02             	mov    0x2(%eax),%eax
  802f6a:	85 c0                	test   %eax,%eax
  802f6c:	74 11                	je     802f7f <free_block+0xa7>
  802f6e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f71:	8b 40 02             	mov    0x2(%eax),%eax
  802f74:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f77:	8b 52 06             	mov    0x6(%edx),%edx
  802f7a:	89 50 06             	mov    %edx,0x6(%eax)
  802f7d:	eb 19                	jmp    802f98 <free_block+0xc0>
  802f7f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f82:	8a 00                	mov    (%eax),%al
  802f84:	0f b6 d0             	movzbl %al,%edx
  802f87:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f8a:	8b 40 06             	mov    0x6(%eax),%eax
  802f8d:	c1 e2 04             	shl    $0x4,%edx
  802f90:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802f96:	89 02                	mov    %eax,(%edx)
  802f98:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f9b:	8b 40 06             	mov    0x6(%eax),%eax
  802f9e:	85 c0                	test   %eax,%eax
  802fa0:	74 11                	je     802fb3 <free_block+0xdb>
  802fa2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fa5:	8b 40 06             	mov    0x6(%eax),%eax
  802fa8:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802fab:	8b 52 02             	mov    0x2(%edx),%edx
  802fae:	89 50 02             	mov    %edx,0x2(%eax)
  802fb1:	eb 19                	jmp    802fcc <free_block+0xf4>
  802fb3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fb6:	8a 00                	mov    (%eax),%al
  802fb8:	0f b6 d0             	movzbl %al,%edx
  802fbb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fbe:	8b 40 02             	mov    0x2(%eax),%eax
  802fc1:	c1 e2 04             	shl    $0x4,%edx
  802fc4:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802fca:	89 02                	mov    %eax,(%edx)
  802fcc:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fcf:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802fd6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fd9:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fe0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fe3:	8a 00                	mov    (%eax),%al
  802fe5:	0f b6 c0             	movzbl %al,%eax
  802fe8:	89 c2                	mov    %eax,%edx
  802fea:	c1 e2 04             	shl    $0x4,%edx
  802fed:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802ff3:	8b 12                	mov    (%edx),%edx
  802ff5:	4a                   	dec    %edx
  802ff6:	c1 e0 04             	shl    $0x4,%eax
  802ff9:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ffe:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  803000:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803003:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  803006:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803009:	8a 00                	mov    (%eax),%al
  80300b:	8d 50 01             	lea    0x1(%eax),%edx
  80300e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803011:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803013:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803016:	8a 00                	mov    (%eax),%al
  803018:	3c 0b                	cmp    $0xb,%al
  80301a:	0f 86 d9 fe ff ff    	jbe    802ef9 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  803020:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803023:	8a 00                	mov    (%eax),%al
  803025:	3c 0b                	cmp    $0xb,%al
  803027:	76 1c                	jbe    803045 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803029:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80302c:	83 c0 0a             	add    $0xa,%eax
  80302f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803032:	83 ec 0c             	sub    $0xc,%esp
  803035:	ff 75 e0             	pushl  -0x20(%ebp)
  803038:	e8 08 ed ff ff       	call   801d45 <delete_buddy_space>
  80303d:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  803040:	e9 af 00 00 00       	jmp    8030f4 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803045:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803049:	75 17                	jne    803062 <free_block+0x18a>
  80304b:	83 ec 04             	sub    $0x4,%esp
  80304e:	68 78 40 80 00       	push   $0x804078
  803053:	68 8d 00 00 00       	push   $0x8d
  803058:	68 9b 40 80 00       	push   $0x80409b
  80305d:	e8 56 d9 ff ff       	call   8009b8 <_panic>
  803062:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803065:	8a 00                	mov    (%eax),%al
  803067:	0f b6 c0             	movzbl %al,%eax
  80306a:	c1 e0 04             	shl    $0x4,%eax
  80306d:	05 60 50 80 00       	add    $0x805060,%eax
  803072:	8b 10                	mov    (%eax),%edx
  803074:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803077:	89 50 02             	mov    %edx,0x2(%eax)
  80307a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80307d:	8b 40 02             	mov    0x2(%eax),%eax
  803080:	85 c0                	test   %eax,%eax
  803082:	74 1a                	je     80309e <free_block+0x1c6>
  803084:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803087:	8a 00                	mov    (%eax),%al
  803089:	0f b6 c0             	movzbl %al,%eax
  80308c:	c1 e0 04             	shl    $0x4,%eax
  80308f:	05 60 50 80 00       	add    $0x805060,%eax
  803094:	8b 00                	mov    (%eax),%eax
  803096:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803099:	89 50 06             	mov    %edx,0x6(%eax)
  80309c:	eb 16                	jmp    8030b4 <free_block+0x1dc>
  80309e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a1:	8a 00                	mov    (%eax),%al
  8030a3:	0f b6 c0             	movzbl %al,%eax
  8030a6:	c1 e0 04             	shl    $0x4,%eax
  8030a9:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  8030af:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030b2:	89 02                	mov    %eax,(%edx)
  8030b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030b7:	8a 00                	mov    (%eax),%al
  8030b9:	0f b6 c0             	movzbl %al,%eax
  8030bc:	c1 e0 04             	shl    $0x4,%eax
  8030bf:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8030c5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c8:	89 02                	mov    %eax,(%edx)
  8030ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030cd:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030d4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030d7:	8a 00                	mov    (%eax),%al
  8030d9:	0f b6 c0             	movzbl %al,%eax
  8030dc:	89 c2                	mov    %eax,%edx
  8030de:	c1 e2 04             	shl    $0x4,%edx
  8030e1:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8030e7:	8b 12                	mov    (%edx),%edx
  8030e9:	42                   	inc    %edx
  8030ea:	c1 e0 04             	shl    $0x4,%eax
  8030ed:	05 6c 50 80 00       	add    $0x80506c,%eax
  8030f2:	89 10                	mov    %edx,(%eax)
}
  8030f4:	90                   	nop
  8030f5:	c9                   	leave  
  8030f6:	c3                   	ret    

008030f7 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8030f7:	55                   	push   %ebp
  8030f8:	89 e5                	mov    %esp,%ebp
  8030fa:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  8030fd:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  803101:	75 13                	jne    803116 <realloc_block+0x1f>
  803103:	83 ec 0c             	sub    $0xc,%esp
  803106:	ff 75 0c             	pushl  0xc(%ebp)
  803109:	e8 14 f9 ff ff       	call   802a22 <alloc_block>
  80310e:	83 c4 10             	add    $0x10,%esp
  803111:	e9 a7 03 00 00       	jmp    8034bd <realloc_block+0x3c6>
	if(newSize==0){
  803116:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80311a:	75 18                	jne    803134 <realloc_block+0x3d>
		free_block(va);
  80311c:	83 ec 0c             	sub    $0xc,%esp
  80311f:	ff 75 08             	pushl  0x8(%ebp)
  803122:	e8 b1 fd ff ff       	call   802ed8 <free_block>
  803127:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80312a:	b8 00 00 00 00       	mov    $0x0,%eax
  80312f:	e9 89 03 00 00       	jmp    8034bd <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  803134:	8b 45 08             	mov    0x8(%ebp),%eax
  803137:	83 e8 0a             	sub    $0xa,%eax
  80313a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80313d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803140:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803143:	8b 45 0c             	mov    0xc(%ebp),%eax
  803146:	83 c0 0a             	add    $0xa,%eax
  803149:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  80314c:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803153:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80315a:	eb 1e                	jmp    80317a <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  80315c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80315f:	ba 01 00 00 00       	mov    $0x1,%edx
  803164:	88 c1                	mov    %al,%cl
  803166:	d3 e2                	shl    %cl,%edx
  803168:	89 d0                	mov    %edx,%eax
  80316a:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80316d:	72 08                	jb     803177 <realloc_block+0x80>
			needed_level=i;
  80316f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803172:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803175:	eb 09                	jmp    803180 <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803177:	ff 45 f0             	incl   -0x10(%ebp)
  80317a:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80317e:	7e dc                	jle    80315c <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  803180:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803184:	75 0a                	jne    803190 <realloc_block+0x99>
  803186:	b8 00 00 00 00       	mov    $0x0,%eax
  80318b:	e9 2d 03 00 00       	jmp    8034bd <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  803190:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803193:	8a 00                	mov    (%eax),%al
  803195:	0f b6 c0             	movzbl %al,%eax
  803198:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80319b:	0f 8c 0b 01 00 00    	jl     8032ac <realloc_block+0x1b5>
		while(cur->level>needed_level){
  8031a1:	e9 ed 00 00 00       	jmp    803293 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  8031a6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031a9:	8a 00                	mov    (%eax),%al
  8031ab:	0f b6 c0             	movzbl %al,%eax
  8031ae:	48                   	dec    %eax
  8031af:	ba 01 00 00 00       	mov    $0x1,%edx
  8031b4:	88 c1                	mov    %al,%cl
  8031b6:	d3 e2                	shl    %cl,%edx
  8031b8:	89 d0                	mov    %edx,%eax
  8031ba:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8031bd:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8031c0:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031c3:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8031c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031c9:	8a 00                	mov    (%eax),%al
  8031cb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8031ce:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031d1:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8031d3:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031d6:	8a 10                	mov    (%eax),%dl
  8031d8:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031db:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8031dd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031e0:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8031e4:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8031e8:	75 17                	jne    803201 <realloc_block+0x10a>
  8031ea:	83 ec 04             	sub    $0x4,%esp
  8031ed:	68 78 40 80 00       	push   $0x804078
  8031f2:	68 b4 00 00 00       	push   $0xb4
  8031f7:	68 9b 40 80 00       	push   $0x80409b
  8031fc:	e8 b7 d7 ff ff       	call   8009b8 <_panic>
  803201:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803204:	8a 00                	mov    (%eax),%al
  803206:	0f b6 c0             	movzbl %al,%eax
  803209:	c1 e0 04             	shl    $0x4,%eax
  80320c:	05 60 50 80 00       	add    $0x805060,%eax
  803211:	8b 10                	mov    (%eax),%edx
  803213:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803216:	89 50 02             	mov    %edx,0x2(%eax)
  803219:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80321c:	8b 40 02             	mov    0x2(%eax),%eax
  80321f:	85 c0                	test   %eax,%eax
  803221:	74 1a                	je     80323d <realloc_block+0x146>
  803223:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803226:	8a 00                	mov    (%eax),%al
  803228:	0f b6 c0             	movzbl %al,%eax
  80322b:	c1 e0 04             	shl    $0x4,%eax
  80322e:	05 60 50 80 00       	add    $0x805060,%eax
  803233:	8b 00                	mov    (%eax),%eax
  803235:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803238:	89 50 06             	mov    %edx,0x6(%eax)
  80323b:	eb 16                	jmp    803253 <realloc_block+0x15c>
  80323d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803240:	8a 00                	mov    (%eax),%al
  803242:	0f b6 c0             	movzbl %al,%eax
  803245:	c1 e0 04             	shl    $0x4,%eax
  803248:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80324e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803251:	89 02                	mov    %eax,(%edx)
  803253:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803256:	8a 00                	mov    (%eax),%al
  803258:	0f b6 c0             	movzbl %al,%eax
  80325b:	c1 e0 04             	shl    $0x4,%eax
  80325e:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803264:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803267:	89 02                	mov    %eax,(%edx)
  803269:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80326c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803273:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803276:	8a 00                	mov    (%eax),%al
  803278:	0f b6 c0             	movzbl %al,%eax
  80327b:	89 c2                	mov    %eax,%edx
  80327d:	c1 e2 04             	shl    $0x4,%edx
  803280:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803286:	8b 12                	mov    (%edx),%edx
  803288:	42                   	inc    %edx
  803289:	c1 e0 04             	shl    $0x4,%eax
  80328c:	05 6c 50 80 00       	add    $0x80506c,%eax
  803291:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803293:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803296:	8a 00                	mov    (%eax),%al
  803298:	0f b6 c0             	movzbl %al,%eax
  80329b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80329e:	0f 8f 02 ff ff ff    	jg     8031a6 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  8032a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8032a7:	e9 11 02 00 00       	jmp    8034bd <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  8032ac:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8032af:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8032b2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032b5:	8a 00                	mov    (%eax),%al
  8032b7:	0f b6 c0             	movzbl %al,%eax
  8032ba:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8032bd:	eb 42                	jmp    803301 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8032bf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032c2:	ba 01 00 00 00       	mov    $0x1,%edx
  8032c7:	88 c1                	mov    %al,%cl
  8032c9:	d3 e2                	shl    %cl,%edx
  8032cb:	89 d0                	mov    %edx,%eax
  8032cd:	33 45 ec             	xor    -0x14(%ebp),%eax
  8032d0:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8032d3:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032d6:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8032d9:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032dc:	8a 40 01             	mov    0x1(%eax),%al
  8032df:	3c 01                	cmp    $0x1,%al
  8032e1:	75 26                	jne    803309 <realloc_block+0x212>
  8032e3:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032e6:	8a 00                	mov    (%eax),%al
  8032e8:	0f b6 c0             	movzbl %al,%eax
  8032eb:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8032ee:	75 19                	jne    803309 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  8032f0:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032f3:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8032f6:	73 06                	jae    8032fe <realloc_block+0x207>
  8032f8:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032fb:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8032fe:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  803301:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803304:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803307:	7c b6                	jl     8032bf <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  803309:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80330c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80330f:	0f 85 56 01 00 00    	jne    80346b <realloc_block+0x374>
		check_address=address;
  803315:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803318:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  80331b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80331e:	8a 00                	mov    (%eax),%al
  803320:	0f b6 c0             	movzbl %al,%eax
  803323:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  803326:	e9 e4 00 00 00       	jmp    80340f <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80332b:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80332e:	ba 01 00 00 00       	mov    $0x1,%edx
  803333:	88 c1                	mov    %al,%cl
  803335:	d3 e2                	shl    %cl,%edx
  803337:	89 d0                	mov    %edx,%eax
  803339:	33 45 ec             	xor    -0x14(%ebp),%eax
  80333c:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80333f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803342:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803345:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803349:	75 17                	jne    803362 <realloc_block+0x26b>
  80334b:	83 ec 04             	sub    $0x4,%esp
  80334e:	68 b3 40 80 00       	push   $0x8040b3
  803353:	68 ca 00 00 00       	push   $0xca
  803358:	68 9b 40 80 00       	push   $0x80409b
  80335d:	e8 56 d6 ff ff       	call   8009b8 <_panic>
  803362:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803365:	8b 40 02             	mov    0x2(%eax),%eax
  803368:	85 c0                	test   %eax,%eax
  80336a:	74 11                	je     80337d <realloc_block+0x286>
  80336c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80336f:	8b 40 02             	mov    0x2(%eax),%eax
  803372:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803375:	8b 52 06             	mov    0x6(%edx),%edx
  803378:	89 50 06             	mov    %edx,0x6(%eax)
  80337b:	eb 19                	jmp    803396 <realloc_block+0x29f>
  80337d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803380:	8a 00                	mov    (%eax),%al
  803382:	0f b6 d0             	movzbl %al,%edx
  803385:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803388:	8b 40 06             	mov    0x6(%eax),%eax
  80338b:	c1 e2 04             	shl    $0x4,%edx
  80338e:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803394:	89 02                	mov    %eax,(%edx)
  803396:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803399:	8b 40 06             	mov    0x6(%eax),%eax
  80339c:	85 c0                	test   %eax,%eax
  80339e:	74 11                	je     8033b1 <realloc_block+0x2ba>
  8033a0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033a3:	8b 40 06             	mov    0x6(%eax),%eax
  8033a6:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  8033a9:	8b 52 02             	mov    0x2(%edx),%edx
  8033ac:	89 50 02             	mov    %edx,0x2(%eax)
  8033af:	eb 19                	jmp    8033ca <realloc_block+0x2d3>
  8033b1:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033b4:	8a 00                	mov    (%eax),%al
  8033b6:	0f b6 d0             	movzbl %al,%edx
  8033b9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033bc:	8b 40 02             	mov    0x2(%eax),%eax
  8033bf:	c1 e2 04             	shl    $0x4,%edx
  8033c2:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8033c8:	89 02                	mov    %eax,(%edx)
  8033ca:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033cd:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8033d4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033d7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8033de:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033e1:	8a 00                	mov    (%eax),%al
  8033e3:	0f b6 c0             	movzbl %al,%eax
  8033e6:	89 c2                	mov    %eax,%edx
  8033e8:	c1 e2 04             	shl    $0x4,%edx
  8033eb:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8033f1:	8b 12                	mov    (%edx),%edx
  8033f3:	4a                   	dec    %edx
  8033f4:	c1 e0 04             	shl    $0x4,%eax
  8033f7:	05 6c 50 80 00       	add    $0x80506c,%eax
  8033fc:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8033fe:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803401:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  803404:	73 06                	jae    80340c <realloc_block+0x315>
  803406:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803409:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  80340c:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  80340f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803412:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803415:	0f 8c 10 ff ff ff    	jl     80332b <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  80341b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80341e:	83 c0 0a             	add    $0xa,%eax
  803421:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803424:	8b 45 08             	mov    0x8(%ebp),%eax
  803427:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  80342a:	74 23                	je     80344f <realloc_block+0x358>
  80342c:	83 ec 0c             	sub    $0xc,%esp
  80342f:	ff 75 08             	pushl  0x8(%ebp)
  803432:	e8 bb f5 ff ff       	call   8029f2 <get_block_size>
  803437:	83 c4 10             	add    $0x10,%esp
  80343a:	83 e8 0a             	sub    $0xa,%eax
  80343d:	83 ec 04             	sub    $0x4,%esp
  803440:	50                   	push   %eax
  803441:	ff 75 08             	pushl  0x8(%ebp)
  803444:	ff 75 c0             	pushl  -0x40(%ebp)
  803447:	e8 1c e2 ff ff       	call   801668 <memmove>
  80344c:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  80344f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803452:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  803455:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803458:	88 c2                	mov    %al,%dl
  80345a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80345d:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  80345f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803462:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803466:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803469:	eb 52                	jmp    8034bd <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  80346b:	83 ec 0c             	sub    $0xc,%esp
  80346e:	ff 75 0c             	pushl  0xc(%ebp)
  803471:	e8 ac f5 ff ff       	call   802a22 <alloc_block>
  803476:	83 c4 10             	add    $0x10,%esp
  803479:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  80347c:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  803480:	74 36                	je     8034b8 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803482:	83 ec 0c             	sub    $0xc,%esp
  803485:	ff 75 08             	pushl  0x8(%ebp)
  803488:	e8 65 f5 ff ff       	call   8029f2 <get_block_size>
  80348d:	83 c4 10             	add    $0x10,%esp
  803490:	83 e8 0a             	sub    $0xa,%eax
  803493:	83 ec 04             	sub    $0x4,%esp
  803496:	50                   	push   %eax
  803497:	ff 75 08             	pushl  0x8(%ebp)
  80349a:	ff 75 b8             	pushl  -0x48(%ebp)
  80349d:	e8 4e e1 ff ff       	call   8015f0 <memcpy>
  8034a2:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  8034a5:	83 ec 0c             	sub    $0xc,%esp
  8034a8:	ff 75 08             	pushl  0x8(%ebp)
  8034ab:	e8 28 fa ff ff       	call   802ed8 <free_block>
  8034b0:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8034b3:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8034b6:	eb 05                	jmp    8034bd <realloc_block+0x3c6>
	}
	return NULL;
  8034b8:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8034bd:	c9                   	leave  
  8034be:	c3                   	ret    
  8034bf:	90                   	nop

008034c0 <__udivdi3>:
  8034c0:	55                   	push   %ebp
  8034c1:	57                   	push   %edi
  8034c2:	56                   	push   %esi
  8034c3:	53                   	push   %ebx
  8034c4:	83 ec 1c             	sub    $0x1c,%esp
  8034c7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8034cb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8034cf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8034d3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8034d7:	89 ca                	mov    %ecx,%edx
  8034d9:	89 f8                	mov    %edi,%eax
  8034db:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8034df:	85 f6                	test   %esi,%esi
  8034e1:	75 2d                	jne    803510 <__udivdi3+0x50>
  8034e3:	39 cf                	cmp    %ecx,%edi
  8034e5:	77 65                	ja     80354c <__udivdi3+0x8c>
  8034e7:	89 fd                	mov    %edi,%ebp
  8034e9:	85 ff                	test   %edi,%edi
  8034eb:	75 0b                	jne    8034f8 <__udivdi3+0x38>
  8034ed:	b8 01 00 00 00       	mov    $0x1,%eax
  8034f2:	31 d2                	xor    %edx,%edx
  8034f4:	f7 f7                	div    %edi
  8034f6:	89 c5                	mov    %eax,%ebp
  8034f8:	31 d2                	xor    %edx,%edx
  8034fa:	89 c8                	mov    %ecx,%eax
  8034fc:	f7 f5                	div    %ebp
  8034fe:	89 c1                	mov    %eax,%ecx
  803500:	89 d8                	mov    %ebx,%eax
  803502:	f7 f5                	div    %ebp
  803504:	89 cf                	mov    %ecx,%edi
  803506:	89 fa                	mov    %edi,%edx
  803508:	83 c4 1c             	add    $0x1c,%esp
  80350b:	5b                   	pop    %ebx
  80350c:	5e                   	pop    %esi
  80350d:	5f                   	pop    %edi
  80350e:	5d                   	pop    %ebp
  80350f:	c3                   	ret    
  803510:	39 ce                	cmp    %ecx,%esi
  803512:	77 28                	ja     80353c <__udivdi3+0x7c>
  803514:	0f bd fe             	bsr    %esi,%edi
  803517:	83 f7 1f             	xor    $0x1f,%edi
  80351a:	75 40                	jne    80355c <__udivdi3+0x9c>
  80351c:	39 ce                	cmp    %ecx,%esi
  80351e:	72 0a                	jb     80352a <__udivdi3+0x6a>
  803520:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803524:	0f 87 9e 00 00 00    	ja     8035c8 <__udivdi3+0x108>
  80352a:	b8 01 00 00 00       	mov    $0x1,%eax
  80352f:	89 fa                	mov    %edi,%edx
  803531:	83 c4 1c             	add    $0x1c,%esp
  803534:	5b                   	pop    %ebx
  803535:	5e                   	pop    %esi
  803536:	5f                   	pop    %edi
  803537:	5d                   	pop    %ebp
  803538:	c3                   	ret    
  803539:	8d 76 00             	lea    0x0(%esi),%esi
  80353c:	31 ff                	xor    %edi,%edi
  80353e:	31 c0                	xor    %eax,%eax
  803540:	89 fa                	mov    %edi,%edx
  803542:	83 c4 1c             	add    $0x1c,%esp
  803545:	5b                   	pop    %ebx
  803546:	5e                   	pop    %esi
  803547:	5f                   	pop    %edi
  803548:	5d                   	pop    %ebp
  803549:	c3                   	ret    
  80354a:	66 90                	xchg   %ax,%ax
  80354c:	89 d8                	mov    %ebx,%eax
  80354e:	f7 f7                	div    %edi
  803550:	31 ff                	xor    %edi,%edi
  803552:	89 fa                	mov    %edi,%edx
  803554:	83 c4 1c             	add    $0x1c,%esp
  803557:	5b                   	pop    %ebx
  803558:	5e                   	pop    %esi
  803559:	5f                   	pop    %edi
  80355a:	5d                   	pop    %ebp
  80355b:	c3                   	ret    
  80355c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803561:	89 eb                	mov    %ebp,%ebx
  803563:	29 fb                	sub    %edi,%ebx
  803565:	89 f9                	mov    %edi,%ecx
  803567:	d3 e6                	shl    %cl,%esi
  803569:	89 c5                	mov    %eax,%ebp
  80356b:	88 d9                	mov    %bl,%cl
  80356d:	d3 ed                	shr    %cl,%ebp
  80356f:	89 e9                	mov    %ebp,%ecx
  803571:	09 f1                	or     %esi,%ecx
  803573:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803577:	89 f9                	mov    %edi,%ecx
  803579:	d3 e0                	shl    %cl,%eax
  80357b:	89 c5                	mov    %eax,%ebp
  80357d:	89 d6                	mov    %edx,%esi
  80357f:	88 d9                	mov    %bl,%cl
  803581:	d3 ee                	shr    %cl,%esi
  803583:	89 f9                	mov    %edi,%ecx
  803585:	d3 e2                	shl    %cl,%edx
  803587:	8b 44 24 08          	mov    0x8(%esp),%eax
  80358b:	88 d9                	mov    %bl,%cl
  80358d:	d3 e8                	shr    %cl,%eax
  80358f:	09 c2                	or     %eax,%edx
  803591:	89 d0                	mov    %edx,%eax
  803593:	89 f2                	mov    %esi,%edx
  803595:	f7 74 24 0c          	divl   0xc(%esp)
  803599:	89 d6                	mov    %edx,%esi
  80359b:	89 c3                	mov    %eax,%ebx
  80359d:	f7 e5                	mul    %ebp
  80359f:	39 d6                	cmp    %edx,%esi
  8035a1:	72 19                	jb     8035bc <__udivdi3+0xfc>
  8035a3:	74 0b                	je     8035b0 <__udivdi3+0xf0>
  8035a5:	89 d8                	mov    %ebx,%eax
  8035a7:	31 ff                	xor    %edi,%edi
  8035a9:	e9 58 ff ff ff       	jmp    803506 <__udivdi3+0x46>
  8035ae:	66 90                	xchg   %ax,%ax
  8035b0:	8b 54 24 08          	mov    0x8(%esp),%edx
  8035b4:	89 f9                	mov    %edi,%ecx
  8035b6:	d3 e2                	shl    %cl,%edx
  8035b8:	39 c2                	cmp    %eax,%edx
  8035ba:	73 e9                	jae    8035a5 <__udivdi3+0xe5>
  8035bc:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8035bf:	31 ff                	xor    %edi,%edi
  8035c1:	e9 40 ff ff ff       	jmp    803506 <__udivdi3+0x46>
  8035c6:	66 90                	xchg   %ax,%ax
  8035c8:	31 c0                	xor    %eax,%eax
  8035ca:	e9 37 ff ff ff       	jmp    803506 <__udivdi3+0x46>
  8035cf:	90                   	nop

008035d0 <__umoddi3>:
  8035d0:	55                   	push   %ebp
  8035d1:	57                   	push   %edi
  8035d2:	56                   	push   %esi
  8035d3:	53                   	push   %ebx
  8035d4:	83 ec 1c             	sub    $0x1c,%esp
  8035d7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8035db:	8b 74 24 34          	mov    0x34(%esp),%esi
  8035df:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8035e3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8035e7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8035eb:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8035ef:	89 f3                	mov    %esi,%ebx
  8035f1:	89 fa                	mov    %edi,%edx
  8035f3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8035f7:	89 34 24             	mov    %esi,(%esp)
  8035fa:	85 c0                	test   %eax,%eax
  8035fc:	75 1a                	jne    803618 <__umoddi3+0x48>
  8035fe:	39 f7                	cmp    %esi,%edi
  803600:	0f 86 a2 00 00 00    	jbe    8036a8 <__umoddi3+0xd8>
  803606:	89 c8                	mov    %ecx,%eax
  803608:	89 f2                	mov    %esi,%edx
  80360a:	f7 f7                	div    %edi
  80360c:	89 d0                	mov    %edx,%eax
  80360e:	31 d2                	xor    %edx,%edx
  803610:	83 c4 1c             	add    $0x1c,%esp
  803613:	5b                   	pop    %ebx
  803614:	5e                   	pop    %esi
  803615:	5f                   	pop    %edi
  803616:	5d                   	pop    %ebp
  803617:	c3                   	ret    
  803618:	39 f0                	cmp    %esi,%eax
  80361a:	0f 87 ac 00 00 00    	ja     8036cc <__umoddi3+0xfc>
  803620:	0f bd e8             	bsr    %eax,%ebp
  803623:	83 f5 1f             	xor    $0x1f,%ebp
  803626:	0f 84 ac 00 00 00    	je     8036d8 <__umoddi3+0x108>
  80362c:	bf 20 00 00 00       	mov    $0x20,%edi
  803631:	29 ef                	sub    %ebp,%edi
  803633:	89 fe                	mov    %edi,%esi
  803635:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803639:	89 e9                	mov    %ebp,%ecx
  80363b:	d3 e0                	shl    %cl,%eax
  80363d:	89 d7                	mov    %edx,%edi
  80363f:	89 f1                	mov    %esi,%ecx
  803641:	d3 ef                	shr    %cl,%edi
  803643:	09 c7                	or     %eax,%edi
  803645:	89 e9                	mov    %ebp,%ecx
  803647:	d3 e2                	shl    %cl,%edx
  803649:	89 14 24             	mov    %edx,(%esp)
  80364c:	89 d8                	mov    %ebx,%eax
  80364e:	d3 e0                	shl    %cl,%eax
  803650:	89 c2                	mov    %eax,%edx
  803652:	8b 44 24 08          	mov    0x8(%esp),%eax
  803656:	d3 e0                	shl    %cl,%eax
  803658:	89 44 24 04          	mov    %eax,0x4(%esp)
  80365c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803660:	89 f1                	mov    %esi,%ecx
  803662:	d3 e8                	shr    %cl,%eax
  803664:	09 d0                	or     %edx,%eax
  803666:	d3 eb                	shr    %cl,%ebx
  803668:	89 da                	mov    %ebx,%edx
  80366a:	f7 f7                	div    %edi
  80366c:	89 d3                	mov    %edx,%ebx
  80366e:	f7 24 24             	mull   (%esp)
  803671:	89 c6                	mov    %eax,%esi
  803673:	89 d1                	mov    %edx,%ecx
  803675:	39 d3                	cmp    %edx,%ebx
  803677:	0f 82 87 00 00 00    	jb     803704 <__umoddi3+0x134>
  80367d:	0f 84 91 00 00 00    	je     803714 <__umoddi3+0x144>
  803683:	8b 54 24 04          	mov    0x4(%esp),%edx
  803687:	29 f2                	sub    %esi,%edx
  803689:	19 cb                	sbb    %ecx,%ebx
  80368b:	89 d8                	mov    %ebx,%eax
  80368d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803691:	d3 e0                	shl    %cl,%eax
  803693:	89 e9                	mov    %ebp,%ecx
  803695:	d3 ea                	shr    %cl,%edx
  803697:	09 d0                	or     %edx,%eax
  803699:	89 e9                	mov    %ebp,%ecx
  80369b:	d3 eb                	shr    %cl,%ebx
  80369d:	89 da                	mov    %ebx,%edx
  80369f:	83 c4 1c             	add    $0x1c,%esp
  8036a2:	5b                   	pop    %ebx
  8036a3:	5e                   	pop    %esi
  8036a4:	5f                   	pop    %edi
  8036a5:	5d                   	pop    %ebp
  8036a6:	c3                   	ret    
  8036a7:	90                   	nop
  8036a8:	89 fd                	mov    %edi,%ebp
  8036aa:	85 ff                	test   %edi,%edi
  8036ac:	75 0b                	jne    8036b9 <__umoddi3+0xe9>
  8036ae:	b8 01 00 00 00       	mov    $0x1,%eax
  8036b3:	31 d2                	xor    %edx,%edx
  8036b5:	f7 f7                	div    %edi
  8036b7:	89 c5                	mov    %eax,%ebp
  8036b9:	89 f0                	mov    %esi,%eax
  8036bb:	31 d2                	xor    %edx,%edx
  8036bd:	f7 f5                	div    %ebp
  8036bf:	89 c8                	mov    %ecx,%eax
  8036c1:	f7 f5                	div    %ebp
  8036c3:	89 d0                	mov    %edx,%eax
  8036c5:	e9 44 ff ff ff       	jmp    80360e <__umoddi3+0x3e>
  8036ca:	66 90                	xchg   %ax,%ax
  8036cc:	89 c8                	mov    %ecx,%eax
  8036ce:	89 f2                	mov    %esi,%edx
  8036d0:	83 c4 1c             	add    $0x1c,%esp
  8036d3:	5b                   	pop    %ebx
  8036d4:	5e                   	pop    %esi
  8036d5:	5f                   	pop    %edi
  8036d6:	5d                   	pop    %ebp
  8036d7:	c3                   	ret    
  8036d8:	3b 04 24             	cmp    (%esp),%eax
  8036db:	72 06                	jb     8036e3 <__umoddi3+0x113>
  8036dd:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8036e1:	77 0f                	ja     8036f2 <__umoddi3+0x122>
  8036e3:	89 f2                	mov    %esi,%edx
  8036e5:	29 f9                	sub    %edi,%ecx
  8036e7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8036eb:	89 14 24             	mov    %edx,(%esp)
  8036ee:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8036f2:	8b 44 24 04          	mov    0x4(%esp),%eax
  8036f6:	8b 14 24             	mov    (%esp),%edx
  8036f9:	83 c4 1c             	add    $0x1c,%esp
  8036fc:	5b                   	pop    %ebx
  8036fd:	5e                   	pop    %esi
  8036fe:	5f                   	pop    %edi
  8036ff:	5d                   	pop    %ebp
  803700:	c3                   	ret    
  803701:	8d 76 00             	lea    0x0(%esi),%esi
  803704:	2b 04 24             	sub    (%esp),%eax
  803707:	19 fa                	sbb    %edi,%edx
  803709:	89 d1                	mov    %edx,%ecx
  80370b:	89 c6                	mov    %eax,%esi
  80370d:	e9 71 ff ff ff       	jmp    803683 <__umoddi3+0xb3>
  803712:	66 90                	xchg   %ax,%ax
  803714:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803718:	72 ea                	jb     803704 <__umoddi3+0x134>
  80371a:	89 d9                	mov    %ebx,%ecx
  80371c:	e9 62 ff ff ff       	jmp    803683 <__umoddi3+0xb3>
