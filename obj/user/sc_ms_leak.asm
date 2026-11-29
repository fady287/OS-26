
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
  80004b:	e8 50 22 00 00       	call   8022a0 <sys_lock_cons>

		cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 c0 31 80 00       	push   $0x8031c0
  800058:	e8 0c 0c 00 00       	call   800c69 <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 c2 31 80 00       	push   $0x8031c2
  800068:	e8 fc 0b 00 00       	call   800c69 <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 d8 31 80 00       	push   $0x8031d8
  800078:	e8 ec 0b 00 00       	call   800c69 <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 c2 31 80 00       	push   $0x8031c2
  800088:	e8 dc 0b 00 00       	call   800c69 <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 c0 31 80 00       	push   $0x8031c0
  800098:	e8 cc 0b 00 00       	call   800c69 <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
		int NumOfElements = 100000;
  8000a0:	c7 45 ec a0 86 01 00 	movl   $0x186a0,-0x14(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000a7:	83 ec 08             	sub    $0x8,%esp
  8000aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8000ad:	68 f0 31 80 00       	push   $0x8031f0
  8000b2:	e8 b2 0b 00 00       	call   800c69 <cprintf>
  8000b7:	83 c4 10             	add    $0x10,%esp

		cprintf("Chose the initialization method:\n") ;
  8000ba:	83 ec 0c             	sub    $0xc,%esp
  8000bd:	68 14 32 80 00       	push   $0x803214
  8000c2:	e8 a2 0b 00 00       	call   800c69 <cprintf>
  8000c7:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000ca:	83 ec 0c             	sub    $0xc,%esp
  8000cd:	68 36 32 80 00       	push   $0x803236
  8000d2:	e8 92 0b 00 00       	call   800c69 <cprintf>
  8000d7:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000da:	83 ec 0c             	sub    $0xc,%esp
  8000dd:	68 44 32 80 00       	push   $0x803244
  8000e2:	e8 82 0b 00 00       	call   800c69 <cprintf>
  8000e7:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000ea:	83 ec 0c             	sub    $0xc,%esp
  8000ed:	68 53 32 80 00       	push   $0x803253
  8000f2:	e8 72 0b 00 00       	call   800c69 <cprintf>
  8000f7:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000fa:	83 ec 0c             	sub    $0xc,%esp
  8000fd:	68 63 32 80 00       	push   $0x803263
  800102:	e8 62 0b 00 00       	call   800c69 <cprintf>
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
  80013d:	e8 78 21 00 00       	call   8022ba <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800142:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800145:	c1 e0 02             	shl    $0x2,%eax
  800148:	83 ec 0c             	sub    $0xc,%esp
  80014b:	50                   	push   %eax
  80014c:	e8 0a 1c 00 00       	call   801d5b <malloc>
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
  8001c7:	e8 d4 20 00 00       	call   8022a0 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001cc:	83 ec 0c             	sub    $0xc,%esp
  8001cf:	68 6c 32 80 00       	push   $0x80326c
  8001d4:	e8 90 0a 00 00       	call   800c69 <cprintf>
  8001d9:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001dc:	e8 d9 20 00 00       	call   8022ba <sys_unlock_cons>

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
  8001fe:	68 a0 32 80 00       	push   $0x8032a0
  800203:	6a 4e                	push   $0x4e
  800205:	68 c2 32 80 00       	push   $0x8032c2
  80020a:	e8 8c 07 00 00       	call   80099b <_panic>
		else
		{
			sys_lock_cons();
  80020f:	e8 8c 20 00 00       	call   8022a0 <sys_lock_cons>
			cprintf("===============================================\n") ;
  800214:	83 ec 0c             	sub    $0xc,%esp
  800217:	68 d4 32 80 00       	push   $0x8032d4
  80021c:	e8 48 0a 00 00       	call   800c69 <cprintf>
  800221:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  800224:	83 ec 0c             	sub    $0xc,%esp
  800227:	68 08 33 80 00       	push   $0x803308
  80022c:	e8 38 0a 00 00       	call   800c69 <cprintf>
  800231:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  800234:	83 ec 0c             	sub    $0xc,%esp
  800237:	68 3c 33 80 00       	push   $0x80333c
  80023c:	e8 28 0a 00 00       	call   800c69 <cprintf>
  800241:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  800244:	e8 71 20 00 00       	call   8022ba <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800249:	e8 52 20 00 00       	call   8022a0 <sys_lock_cons>
		Chose = 0 ;
  80024e:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
		while (Chose != 'y' && Chose != 'n')
  800252:	eb 3e                	jmp    800292 <_main+0x25a>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  800254:	83 ec 0c             	sub    $0xc,%esp
  800257:	68 6e 33 80 00       	push   $0x80336e
  80025c:	e8 08 0a 00 00       	call   800c69 <cprintf>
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
  80029e:	e8 17 20 00 00       	call   8022ba <sys_unlock_cons>

	} while (Chose == 'y');
  8002a3:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002a7:	0f 84 9b fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002ad:	e8 6e 23 00 00       	call   802620 <inctst>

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
  800444:	68 c0 31 80 00       	push   $0x8031c0
  800449:	e8 1b 08 00 00       	call   800c69 <cprintf>
  80044e:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800451:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800454:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045b:	8b 45 08             	mov    0x8(%ebp),%eax
  80045e:	01 d0                	add    %edx,%eax
  800460:	8b 00                	mov    (%eax),%eax
  800462:	83 ec 08             	sub    $0x8,%esp
  800465:	50                   	push   %eax
  800466:	68 8c 33 80 00       	push   $0x80338c
  80046b:	e8 f9 07 00 00       	call   800c69 <cprintf>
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
  800494:	68 91 33 80 00       	push   $0x803391
  800499:	e8 cb 07 00 00       	call   800c69 <cprintf>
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
  80053a:	e8 1c 18 00 00       	call   801d5b <malloc>
  80053f:	83 c4 10             	add    $0x10,%esp
  800542:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800545:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800548:	c1 e0 02             	shl    $0x2,%eax
  80054b:	83 ec 0c             	sub    $0xc,%esp
  80054e:	50                   	push   %eax
  80054f:	e8 07 18 00 00       	call   801d5b <malloc>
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
  80070d:	e8 d6 1c 00 00       	call   8023e8 <sys_cputc>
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
  80071e:	e8 64 1b 00 00       	call   802287 <sys_cgetc>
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
  800747:	e8 cc 1d 00 00       	call   802518 <sys_getenvindex>
  80074c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80074f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800752:	89 d0                	mov    %edx,%eax
  800754:	c1 e0 03             	shl    $0x3,%eax
  800757:	01 d0                	add    %edx,%eax
  800759:	c1 e0 07             	shl    $0x7,%eax
  80075c:	29 d0                	sub    %edx,%eax
  80075e:	c1 e0 02             	shl    $0x2,%eax
  800761:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800766:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80076b:	a1 24 40 80 00       	mov    0x804024,%eax
  800770:	8a 40 10             	mov    0x10(%eax),%al
  800773:	84 c0                	test   %al,%al
  800775:	74 0d                	je     800784 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800777:	a1 24 40 80 00       	mov    0x804024,%eax
  80077c:	83 c0 10             	add    $0x10,%eax
  80077f:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800784:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800788:	7e 0a                	jle    800794 <libmain+0x59>
		binaryname = argv[0];
  80078a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80078d:	8b 00                	mov    (%eax),%eax
  80078f:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  800794:	83 ec 08             	sub    $0x8,%esp
  800797:	ff 75 0c             	pushl  0xc(%ebp)
  80079a:	ff 75 08             	pushl  0x8(%ebp)
  80079d:	e8 96 f8 ff ff       	call   800038 <_main>
  8007a2:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007a5:	a1 00 40 80 00       	mov    0x804000,%eax
  8007aa:	85 c0                	test   %eax,%eax
  8007ac:	0f 84 b7 01 00 00    	je     800969 <libmain+0x22e>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007b2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007b8:	bb d4 34 80 00       	mov    $0x8034d4,%ebx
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
  8007f0:	e8 23 1f 00 00       	call   802718 <sys_utilities>
  8007f5:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007f8:	e8 a3 1a 00 00       	call   8022a0 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007fd:	83 ec 0c             	sub    $0xc,%esp
  800800:	68 b0 33 80 00       	push   $0x8033b0
  800805:	e8 5f 04 00 00       	call   800c69 <cprintf>
  80080a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80080d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800810:	85 c0                	test   %eax,%eax
  800812:	74 58                	je     80086c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800814:	e8 1d 1f 00 00       	call   802736 <sys_get_optimal_num_faults>
  800819:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80081c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800822:	bb 38 35 80 00       	mov    $0x803538,%ebx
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
  80084f:	e8 c4 1e 00 00       	call   802718 <sys_utilities>
  800854:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800857:	83 ec 08             	sub    $0x8,%esp
  80085a:	ff 75 dc             	pushl  -0x24(%ebp)
  80085d:	68 d8 33 80 00       	push   $0x8033d8
  800862:	e8 02 04 00 00       	call   800c69 <cprintf>
  800867:	83 c4 10             	add    $0x10,%esp
  80086a:	eb 59                	jmp    8008c5 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80086c:	a1 24 40 80 00       	mov    0x804024,%eax
  800871:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  800877:	a1 24 40 80 00       	mov    0x804024,%eax
  80087c:	8b 80 d8 11 00 00    	mov    0x11d8(%eax),%eax
  800882:	83 ec 04             	sub    $0x4,%esp
  800885:	52                   	push   %edx
  800886:	50                   	push   %eax
  800887:	68 fc 33 80 00       	push   $0x8033fc
  80088c:	e8 d8 03 00 00       	call   800c69 <cprintf>
  800891:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800894:	a1 24 40 80 00       	mov    0x804024,%eax
  800899:	8b 88 e4 11 00 00    	mov    0x11e4(%eax),%ecx
  80089f:	a1 24 40 80 00       	mov    0x804024,%eax
  8008a4:	8b 90 e0 11 00 00    	mov    0x11e0(%eax),%edx
  8008aa:	a1 24 40 80 00       	mov    0x804024,%eax
  8008af:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8008b5:	51                   	push   %ecx
  8008b6:	52                   	push   %edx
  8008b7:	50                   	push   %eax
  8008b8:	68 24 34 80 00       	push   $0x803424
  8008bd:	e8 a7 03 00 00       	call   800c69 <cprintf>
  8008c2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8008c5:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ca:	8b 80 cc 11 00 00    	mov    0x11cc(%eax),%eax
  8008d0:	83 ec 08             	sub    $0x8,%esp
  8008d3:	50                   	push   %eax
  8008d4:	68 7c 34 80 00       	push   $0x80347c
  8008d9:	e8 8b 03 00 00       	call   800c69 <cprintf>
  8008de:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8008e1:	83 ec 0c             	sub    $0xc,%esp
  8008e4:	68 90 34 80 00       	push   $0x803490
  8008e9:	e8 7b 03 00 00       	call   800c69 <cprintf>
  8008ee:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008f1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8008f8:	eb 28                	jmp    800922 <libmain+0x1e7>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8008fa:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ff:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800902:	81 c2 74 04 00 00    	add    $0x474,%edx
  800908:	8b 04 90             	mov    (%eax,%edx,4),%eax
  80090b:	83 ec 04             	sub    $0x4,%esp
  80090e:	50                   	push   %eax
  80090f:	ff 75 e4             	pushl  -0x1c(%ebp)
  800912:	68 a7 34 80 00       	push   $0x8034a7
  800917:	e8 4d 03 00 00       	call   800c69 <cprintf>
  80091c:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  80091f:	ff 45 e4             	incl   -0x1c(%ebp)
  800922:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800926:	7e d2                	jle    8008fa <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800928:	83 ec 0c             	sub    $0xc,%esp
  80092b:	68 b6 34 80 00       	push   $0x8034b6
  800930:	e8 34 03 00 00       	call   800c69 <cprintf>
  800935:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800938:	a1 24 40 80 00       	mov    0x804024,%eax
  80093d:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800943:	83 ec 08             	sub    $0x8,%esp
  800946:	50                   	push   %eax
  800947:	68 ba 34 80 00       	push   $0x8034ba
  80094c:	e8 18 03 00 00       	call   800c69 <cprintf>
  800951:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800954:	83 ec 0c             	sub    $0xc,%esp
  800957:	68 b0 33 80 00       	push   $0x8033b0
  80095c:	e8 08 03 00 00       	call   800c69 <cprintf>
  800961:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800964:	e8 51 19 00 00       	call   8022ba <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800969:	e8 1f 00 00 00       	call   80098d <exit>
}
  80096e:	90                   	nop
  80096f:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800972:	5b                   	pop    %ebx
  800973:	5e                   	pop    %esi
  800974:	5f                   	pop    %edi
  800975:	5d                   	pop    %ebp
  800976:	c3                   	ret    

00800977 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800977:	55                   	push   %ebp
  800978:	89 e5                	mov    %esp,%ebp
  80097a:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80097d:	83 ec 0c             	sub    $0xc,%esp
  800980:	6a 00                	push   $0x0
  800982:	e8 5d 1b 00 00       	call   8024e4 <sys_destroy_env>
  800987:	83 c4 10             	add    $0x10,%esp
}
  80098a:	90                   	nop
  80098b:	c9                   	leave  
  80098c:	c3                   	ret    

0080098d <exit>:

void
exit(void)
{
  80098d:	55                   	push   %ebp
  80098e:	89 e5                	mov    %esp,%ebp
  800990:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800993:	e8 b2 1b 00 00       	call   80254a <sys_exit_env>
}
  800998:	90                   	nop
  800999:	c9                   	leave  
  80099a:	c3                   	ret    

0080099b <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80099b:	55                   	push   %ebp
  80099c:	89 e5                	mov    %esp,%ebp
  80099e:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009a1:	8d 45 10             	lea    0x10(%ebp),%eax
  8009a4:	83 c0 04             	add    $0x4,%eax
  8009a7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009aa:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8009af:	85 c0                	test   %eax,%eax
  8009b1:	74 16                	je     8009c9 <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009b3:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8009b8:	83 ec 08             	sub    $0x8,%esp
  8009bb:	50                   	push   %eax
  8009bc:	68 9c 35 80 00       	push   $0x80359c
  8009c1:	e8 a3 02 00 00       	call   800c69 <cprintf>
  8009c6:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009c9:	a1 04 40 80 00       	mov    0x804004,%eax
  8009ce:	83 ec 0c             	sub    $0xc,%esp
  8009d1:	ff 75 0c             	pushl  0xc(%ebp)
  8009d4:	ff 75 08             	pushl  0x8(%ebp)
  8009d7:	50                   	push   %eax
  8009d8:	68 a4 35 80 00       	push   $0x8035a4
  8009dd:	6a 74                	push   $0x74
  8009df:	e8 b2 02 00 00       	call   800c96 <cprintf_colored>
  8009e4:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8009e7:	8b 45 10             	mov    0x10(%ebp),%eax
  8009ea:	83 ec 08             	sub    $0x8,%esp
  8009ed:	ff 75 f4             	pushl  -0xc(%ebp)
  8009f0:	50                   	push   %eax
  8009f1:	e8 04 02 00 00       	call   800bfa <vcprintf>
  8009f6:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8009f9:	83 ec 08             	sub    $0x8,%esp
  8009fc:	6a 00                	push   $0x0
  8009fe:	68 cc 35 80 00       	push   $0x8035cc
  800a03:	e8 f2 01 00 00       	call   800bfa <vcprintf>
  800a08:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a0b:	e8 7d ff ff ff       	call   80098d <exit>

	// should not return here
	while (1) ;
  800a10:	eb fe                	jmp    800a10 <_panic+0x75>

00800a12 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a12:	55                   	push   %ebp
  800a13:	89 e5                	mov    %esp,%ebp
  800a15:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a18:	a1 24 40 80 00       	mov    0x804024,%eax
  800a1d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800a23:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a26:	39 c2                	cmp    %eax,%edx
  800a28:	74 14                	je     800a3e <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a2a:	83 ec 04             	sub    $0x4,%esp
  800a2d:	68 d0 35 80 00       	push   $0x8035d0
  800a32:	6a 26                	push   $0x26
  800a34:	68 1c 36 80 00       	push   $0x80361c
  800a39:	e8 5d ff ff ff       	call   80099b <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a3e:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a45:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a4c:	e9 c5 00 00 00       	jmp    800b16 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a51:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a54:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800a5e:	01 d0                	add    %edx,%eax
  800a60:	8b 00                	mov    (%eax),%eax
  800a62:	85 c0                	test   %eax,%eax
  800a64:	75 08                	jne    800a6e <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a66:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a69:	e9 a5 00 00 00       	jmp    800b13 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a6e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a75:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a7c:	eb 69                	jmp    800ae7 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a7e:	a1 24 40 80 00       	mov    0x804024,%eax
  800a83:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800a89:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800a8c:	89 d0                	mov    %edx,%eax
  800a8e:	01 c0                	add    %eax,%eax
  800a90:	01 d0                	add    %edx,%eax
  800a92:	c1 e0 03             	shl    $0x3,%eax
  800a95:	01 c8                	add    %ecx,%eax
  800a97:	8a 40 04             	mov    0x4(%eax),%al
  800a9a:	84 c0                	test   %al,%al
  800a9c:	75 46                	jne    800ae4 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800a9e:	a1 24 40 80 00       	mov    0x804024,%eax
  800aa3:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800aa9:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800aac:	89 d0                	mov    %edx,%eax
  800aae:	01 c0                	add    %eax,%eax
  800ab0:	01 d0                	add    %edx,%eax
  800ab2:	c1 e0 03             	shl    $0x3,%eax
  800ab5:	01 c8                	add    %ecx,%eax
  800ab7:	8b 00                	mov    (%eax),%eax
  800ab9:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800abc:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800abf:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800ac4:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800ac6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800ac9:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800ad0:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad3:	01 c8                	add    %ecx,%eax
  800ad5:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800ad7:	39 c2                	cmp    %eax,%edx
  800ad9:	75 09                	jne    800ae4 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800adb:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800ae2:	eb 15                	jmp    800af9 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ae4:	ff 45 e8             	incl   -0x18(%ebp)
  800ae7:	a1 24 40 80 00       	mov    0x804024,%eax
  800aec:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800af2:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800af5:	39 c2                	cmp    %eax,%edx
  800af7:	77 85                	ja     800a7e <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800af9:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800afd:	75 14                	jne    800b13 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800aff:	83 ec 04             	sub    $0x4,%esp
  800b02:	68 28 36 80 00       	push   $0x803628
  800b07:	6a 3a                	push   $0x3a
  800b09:	68 1c 36 80 00       	push   $0x80361c
  800b0e:	e8 88 fe ff ff       	call   80099b <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b13:	ff 45 f0             	incl   -0x10(%ebp)
  800b16:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b19:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b1c:	0f 8c 2f ff ff ff    	jl     800a51 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b22:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b29:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b30:	eb 26                	jmp    800b58 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b32:	a1 24 40 80 00       	mov    0x804024,%eax
  800b37:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
  800b3d:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b40:	89 d0                	mov    %edx,%eax
  800b42:	01 c0                	add    %eax,%eax
  800b44:	01 d0                	add    %edx,%eax
  800b46:	c1 e0 03             	shl    $0x3,%eax
  800b49:	01 c8                	add    %ecx,%eax
  800b4b:	8a 40 04             	mov    0x4(%eax),%al
  800b4e:	3c 01                	cmp    $0x1,%al
  800b50:	75 03                	jne    800b55 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b52:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b55:	ff 45 e0             	incl   -0x20(%ebp)
  800b58:	a1 24 40 80 00       	mov    0x804024,%eax
  800b5d:	8b 90 a4 00 00 00    	mov    0xa4(%eax),%edx
  800b63:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b66:	39 c2                	cmp    %eax,%edx
  800b68:	77 c8                	ja     800b32 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b6a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b6d:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b70:	74 14                	je     800b86 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b72:	83 ec 04             	sub    $0x4,%esp
  800b75:	68 7c 36 80 00       	push   $0x80367c
  800b7a:	6a 44                	push   $0x44
  800b7c:	68 1c 36 80 00       	push   $0x80361c
  800b81:	e8 15 fe ff ff       	call   80099b <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800b86:	90                   	nop
  800b87:	c9                   	leave  
  800b88:	c3                   	ret    

00800b89 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800b89:	55                   	push   %ebp
  800b8a:	89 e5                	mov    %esp,%ebp
  800b8c:	53                   	push   %ebx
  800b8d:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800b90:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b93:	8b 00                	mov    (%eax),%eax
  800b95:	8d 48 01             	lea    0x1(%eax),%ecx
  800b98:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b9b:	89 0a                	mov    %ecx,(%edx)
  800b9d:	8b 55 08             	mov    0x8(%ebp),%edx
  800ba0:	88 d1                	mov    %dl,%cl
  800ba2:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ba5:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800ba9:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bac:	8b 00                	mov    (%eax),%eax
  800bae:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bb3:	75 30                	jne    800be5 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bb5:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800bbb:	a0 40 40 80 00       	mov    0x804040,%al
  800bc0:	0f b6 c0             	movzbl %al,%eax
  800bc3:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bc6:	8b 09                	mov    (%ecx),%ecx
  800bc8:	89 cb                	mov    %ecx,%ebx
  800bca:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bcd:	83 c1 08             	add    $0x8,%ecx
  800bd0:	52                   	push   %edx
  800bd1:	50                   	push   %eax
  800bd2:	53                   	push   %ebx
  800bd3:	51                   	push   %ecx
  800bd4:	e8 83 16 00 00       	call   80225c <sys_cputs>
  800bd9:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bdc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bdf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800be5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be8:	8b 40 04             	mov    0x4(%eax),%eax
  800beb:	8d 50 01             	lea    0x1(%eax),%edx
  800bee:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf1:	89 50 04             	mov    %edx,0x4(%eax)
}
  800bf4:	90                   	nop
  800bf5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800bf8:	c9                   	leave  
  800bf9:	c3                   	ret    

00800bfa <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800bfa:	55                   	push   %ebp
  800bfb:	89 e5                	mov    %esp,%ebp
  800bfd:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c03:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c0a:	00 00 00 
	b.cnt = 0;
  800c0d:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c14:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c17:	ff 75 0c             	pushl  0xc(%ebp)
  800c1a:	ff 75 08             	pushl  0x8(%ebp)
  800c1d:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c23:	50                   	push   %eax
  800c24:	68 89 0b 80 00       	push   $0x800b89
  800c29:	e8 5a 02 00 00       	call   800e88 <vprintfmt>
  800c2e:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c31:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800c37:	a0 40 40 80 00       	mov    0x804040,%al
  800c3c:	0f b6 c0             	movzbl %al,%eax
  800c3f:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c45:	52                   	push   %edx
  800c46:	50                   	push   %eax
  800c47:	51                   	push   %ecx
  800c48:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c4e:	83 c0 08             	add    $0x8,%eax
  800c51:	50                   	push   %eax
  800c52:	e8 05 16 00 00       	call   80225c <sys_cputs>
  800c57:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c5a:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800c61:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c67:	c9                   	leave  
  800c68:	c3                   	ret    

00800c69 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c69:	55                   	push   %ebp
  800c6a:	89 e5                	mov    %esp,%ebp
  800c6c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c6f:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800c76:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c79:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7f:	83 ec 08             	sub    $0x8,%esp
  800c82:	ff 75 f4             	pushl  -0xc(%ebp)
  800c85:	50                   	push   %eax
  800c86:	e8 6f ff ff ff       	call   800bfa <vcprintf>
  800c8b:	83 c4 10             	add    $0x10,%esp
  800c8e:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800c91:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800c94:	c9                   	leave  
  800c95:	c3                   	ret    

00800c96 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800c96:	55                   	push   %ebp
  800c97:	89 e5                	mov    %esp,%ebp
  800c99:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c9c:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800ca3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca6:	c1 e0 08             	shl    $0x8,%eax
  800ca9:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800cae:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cb1:	83 c0 04             	add    $0x4,%eax
  800cb4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cb7:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cba:	83 ec 08             	sub    $0x8,%esp
  800cbd:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc0:	50                   	push   %eax
  800cc1:	e8 34 ff ff ff       	call   800bfa <vcprintf>
  800cc6:	83 c4 10             	add    $0x10,%esp
  800cc9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800ccc:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800cd3:	07 00 00 

	return cnt;
  800cd6:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cd9:	c9                   	leave  
  800cda:	c3                   	ret    

00800cdb <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800cdb:	55                   	push   %ebp
  800cdc:	89 e5                	mov    %esp,%ebp
  800cde:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800ce1:	e8 ba 15 00 00       	call   8022a0 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800ce6:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ce9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800cec:	8b 45 08             	mov    0x8(%ebp),%eax
  800cef:	83 ec 08             	sub    $0x8,%esp
  800cf2:	ff 75 f4             	pushl  -0xc(%ebp)
  800cf5:	50                   	push   %eax
  800cf6:	e8 ff fe ff ff       	call   800bfa <vcprintf>
  800cfb:	83 c4 10             	add    $0x10,%esp
  800cfe:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d01:	e8 b4 15 00 00       	call   8022ba <sys_unlock_cons>
	return cnt;
  800d06:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d09:	c9                   	leave  
  800d0a:	c3                   	ret    

00800d0b <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d0b:	55                   	push   %ebp
  800d0c:	89 e5                	mov    %esp,%ebp
  800d0e:	53                   	push   %ebx
  800d0f:	83 ec 14             	sub    $0x14,%esp
  800d12:	8b 45 10             	mov    0x10(%ebp),%eax
  800d15:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d18:	8b 45 14             	mov    0x14(%ebp),%eax
  800d1b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d1e:	8b 45 18             	mov    0x18(%ebp),%eax
  800d21:	ba 00 00 00 00       	mov    $0x0,%edx
  800d26:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d29:	77 55                	ja     800d80 <printnum+0x75>
  800d2b:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d2e:	72 05                	jb     800d35 <printnum+0x2a>
  800d30:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d33:	77 4b                	ja     800d80 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d35:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d38:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d3b:	8b 45 18             	mov    0x18(%ebp),%eax
  800d3e:	ba 00 00 00 00       	mov    $0x0,%edx
  800d43:	52                   	push   %edx
  800d44:	50                   	push   %eax
  800d45:	ff 75 f4             	pushl  -0xc(%ebp)
  800d48:	ff 75 f0             	pushl  -0x10(%ebp)
  800d4b:	e8 00 22 00 00       	call   802f50 <__udivdi3>
  800d50:	83 c4 10             	add    $0x10,%esp
  800d53:	83 ec 04             	sub    $0x4,%esp
  800d56:	ff 75 20             	pushl  0x20(%ebp)
  800d59:	53                   	push   %ebx
  800d5a:	ff 75 18             	pushl  0x18(%ebp)
  800d5d:	52                   	push   %edx
  800d5e:	50                   	push   %eax
  800d5f:	ff 75 0c             	pushl  0xc(%ebp)
  800d62:	ff 75 08             	pushl  0x8(%ebp)
  800d65:	e8 a1 ff ff ff       	call   800d0b <printnum>
  800d6a:	83 c4 20             	add    $0x20,%esp
  800d6d:	eb 1a                	jmp    800d89 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d6f:	83 ec 08             	sub    $0x8,%esp
  800d72:	ff 75 0c             	pushl  0xc(%ebp)
  800d75:	ff 75 20             	pushl  0x20(%ebp)
  800d78:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7b:	ff d0                	call   *%eax
  800d7d:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800d80:	ff 4d 1c             	decl   0x1c(%ebp)
  800d83:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800d87:	7f e6                	jg     800d6f <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800d89:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800d8c:	bb 00 00 00 00       	mov    $0x0,%ebx
  800d91:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d94:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d97:	53                   	push   %ebx
  800d98:	51                   	push   %ecx
  800d99:	52                   	push   %edx
  800d9a:	50                   	push   %eax
  800d9b:	e8 c0 22 00 00       	call   803060 <__umoddi3>
  800da0:	83 c4 10             	add    $0x10,%esp
  800da3:	05 f4 38 80 00       	add    $0x8038f4,%eax
  800da8:	8a 00                	mov    (%eax),%al
  800daa:	0f be c0             	movsbl %al,%eax
  800dad:	83 ec 08             	sub    $0x8,%esp
  800db0:	ff 75 0c             	pushl  0xc(%ebp)
  800db3:	50                   	push   %eax
  800db4:	8b 45 08             	mov    0x8(%ebp),%eax
  800db7:	ff d0                	call   *%eax
  800db9:	83 c4 10             	add    $0x10,%esp
}
  800dbc:	90                   	nop
  800dbd:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800dc0:	c9                   	leave  
  800dc1:	c3                   	ret    

00800dc2 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800dc2:	55                   	push   %ebp
  800dc3:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800dc5:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800dc9:	7e 1c                	jle    800de7 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800dcb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dce:	8b 00                	mov    (%eax),%eax
  800dd0:	8d 50 08             	lea    0x8(%eax),%edx
  800dd3:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd6:	89 10                	mov    %edx,(%eax)
  800dd8:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddb:	8b 00                	mov    (%eax),%eax
  800ddd:	83 e8 08             	sub    $0x8,%eax
  800de0:	8b 50 04             	mov    0x4(%eax),%edx
  800de3:	8b 00                	mov    (%eax),%eax
  800de5:	eb 40                	jmp    800e27 <getuint+0x65>
	else if (lflag)
  800de7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800deb:	74 1e                	je     800e0b <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800ded:	8b 45 08             	mov    0x8(%ebp),%eax
  800df0:	8b 00                	mov    (%eax),%eax
  800df2:	8d 50 04             	lea    0x4(%eax),%edx
  800df5:	8b 45 08             	mov    0x8(%ebp),%eax
  800df8:	89 10                	mov    %edx,(%eax)
  800dfa:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfd:	8b 00                	mov    (%eax),%eax
  800dff:	83 e8 04             	sub    $0x4,%eax
  800e02:	8b 00                	mov    (%eax),%eax
  800e04:	ba 00 00 00 00       	mov    $0x0,%edx
  800e09:	eb 1c                	jmp    800e27 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0e:	8b 00                	mov    (%eax),%eax
  800e10:	8d 50 04             	lea    0x4(%eax),%edx
  800e13:	8b 45 08             	mov    0x8(%ebp),%eax
  800e16:	89 10                	mov    %edx,(%eax)
  800e18:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1b:	8b 00                	mov    (%eax),%eax
  800e1d:	83 e8 04             	sub    $0x4,%eax
  800e20:	8b 00                	mov    (%eax),%eax
  800e22:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e27:	5d                   	pop    %ebp
  800e28:	c3                   	ret    

00800e29 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e29:	55                   	push   %ebp
  800e2a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e2c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e30:	7e 1c                	jle    800e4e <getint+0x25>
		return va_arg(*ap, long long);
  800e32:	8b 45 08             	mov    0x8(%ebp),%eax
  800e35:	8b 00                	mov    (%eax),%eax
  800e37:	8d 50 08             	lea    0x8(%eax),%edx
  800e3a:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3d:	89 10                	mov    %edx,(%eax)
  800e3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e42:	8b 00                	mov    (%eax),%eax
  800e44:	83 e8 08             	sub    $0x8,%eax
  800e47:	8b 50 04             	mov    0x4(%eax),%edx
  800e4a:	8b 00                	mov    (%eax),%eax
  800e4c:	eb 38                	jmp    800e86 <getint+0x5d>
	else if (lflag)
  800e4e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e52:	74 1a                	je     800e6e <getint+0x45>
		return va_arg(*ap, long);
  800e54:	8b 45 08             	mov    0x8(%ebp),%eax
  800e57:	8b 00                	mov    (%eax),%eax
  800e59:	8d 50 04             	lea    0x4(%eax),%edx
  800e5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5f:	89 10                	mov    %edx,(%eax)
  800e61:	8b 45 08             	mov    0x8(%ebp),%eax
  800e64:	8b 00                	mov    (%eax),%eax
  800e66:	83 e8 04             	sub    $0x4,%eax
  800e69:	8b 00                	mov    (%eax),%eax
  800e6b:	99                   	cltd   
  800e6c:	eb 18                	jmp    800e86 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e71:	8b 00                	mov    (%eax),%eax
  800e73:	8d 50 04             	lea    0x4(%eax),%edx
  800e76:	8b 45 08             	mov    0x8(%ebp),%eax
  800e79:	89 10                	mov    %edx,(%eax)
  800e7b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7e:	8b 00                	mov    (%eax),%eax
  800e80:	83 e8 04             	sub    $0x4,%eax
  800e83:	8b 00                	mov    (%eax),%eax
  800e85:	99                   	cltd   
}
  800e86:	5d                   	pop    %ebp
  800e87:	c3                   	ret    

00800e88 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800e88:	55                   	push   %ebp
  800e89:	89 e5                	mov    %esp,%ebp
  800e8b:	56                   	push   %esi
  800e8c:	53                   	push   %ebx
  800e8d:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800e90:	eb 17                	jmp    800ea9 <vprintfmt+0x21>
			if (ch == '\0')
  800e92:	85 db                	test   %ebx,%ebx
  800e94:	0f 84 c1 03 00 00    	je     80125b <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800e9a:	83 ec 08             	sub    $0x8,%esp
  800e9d:	ff 75 0c             	pushl  0xc(%ebp)
  800ea0:	53                   	push   %ebx
  800ea1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea4:	ff d0                	call   *%eax
  800ea6:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800ea9:	8b 45 10             	mov    0x10(%ebp),%eax
  800eac:	8d 50 01             	lea    0x1(%eax),%edx
  800eaf:	89 55 10             	mov    %edx,0x10(%ebp)
  800eb2:	8a 00                	mov    (%eax),%al
  800eb4:	0f b6 d8             	movzbl %al,%ebx
  800eb7:	83 fb 25             	cmp    $0x25,%ebx
  800eba:	75 d6                	jne    800e92 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800ebc:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800ec0:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800ec7:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800ece:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ed5:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800edc:	8b 45 10             	mov    0x10(%ebp),%eax
  800edf:	8d 50 01             	lea    0x1(%eax),%edx
  800ee2:	89 55 10             	mov    %edx,0x10(%ebp)
  800ee5:	8a 00                	mov    (%eax),%al
  800ee7:	0f b6 d8             	movzbl %al,%ebx
  800eea:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800eed:	83 f8 5b             	cmp    $0x5b,%eax
  800ef0:	0f 87 3d 03 00 00    	ja     801233 <vprintfmt+0x3ab>
  800ef6:	8b 04 85 18 39 80 00 	mov    0x803918(,%eax,4),%eax
  800efd:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800eff:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f03:	eb d7                	jmp    800edc <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f05:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f09:	eb d1                	jmp    800edc <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f0b:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f12:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f15:	89 d0                	mov    %edx,%eax
  800f17:	c1 e0 02             	shl    $0x2,%eax
  800f1a:	01 d0                	add    %edx,%eax
  800f1c:	01 c0                	add    %eax,%eax
  800f1e:	01 d8                	add    %ebx,%eax
  800f20:	83 e8 30             	sub    $0x30,%eax
  800f23:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f26:	8b 45 10             	mov    0x10(%ebp),%eax
  800f29:	8a 00                	mov    (%eax),%al
  800f2b:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f2e:	83 fb 2f             	cmp    $0x2f,%ebx
  800f31:	7e 3e                	jle    800f71 <vprintfmt+0xe9>
  800f33:	83 fb 39             	cmp    $0x39,%ebx
  800f36:	7f 39                	jg     800f71 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f38:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f3b:	eb d5                	jmp    800f12 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f3d:	8b 45 14             	mov    0x14(%ebp),%eax
  800f40:	83 c0 04             	add    $0x4,%eax
  800f43:	89 45 14             	mov    %eax,0x14(%ebp)
  800f46:	8b 45 14             	mov    0x14(%ebp),%eax
  800f49:	83 e8 04             	sub    $0x4,%eax
  800f4c:	8b 00                	mov    (%eax),%eax
  800f4e:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f51:	eb 1f                	jmp    800f72 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f53:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f57:	79 83                	jns    800edc <vprintfmt+0x54>
				width = 0;
  800f59:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f60:	e9 77 ff ff ff       	jmp    800edc <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f65:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f6c:	e9 6b ff ff ff       	jmp    800edc <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f71:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f72:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f76:	0f 89 60 ff ff ff    	jns    800edc <vprintfmt+0x54>
				width = precision, precision = -1;
  800f7c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f7f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800f82:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800f89:	e9 4e ff ff ff       	jmp    800edc <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800f8e:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800f91:	e9 46 ff ff ff       	jmp    800edc <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800f96:	8b 45 14             	mov    0x14(%ebp),%eax
  800f99:	83 c0 04             	add    $0x4,%eax
  800f9c:	89 45 14             	mov    %eax,0x14(%ebp)
  800f9f:	8b 45 14             	mov    0x14(%ebp),%eax
  800fa2:	83 e8 04             	sub    $0x4,%eax
  800fa5:	8b 00                	mov    (%eax),%eax
  800fa7:	83 ec 08             	sub    $0x8,%esp
  800faa:	ff 75 0c             	pushl  0xc(%ebp)
  800fad:	50                   	push   %eax
  800fae:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb1:	ff d0                	call   *%eax
  800fb3:	83 c4 10             	add    $0x10,%esp
			break;
  800fb6:	e9 9b 02 00 00       	jmp    801256 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fbb:	8b 45 14             	mov    0x14(%ebp),%eax
  800fbe:	83 c0 04             	add    $0x4,%eax
  800fc1:	89 45 14             	mov    %eax,0x14(%ebp)
  800fc4:	8b 45 14             	mov    0x14(%ebp),%eax
  800fc7:	83 e8 04             	sub    $0x4,%eax
  800fca:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800fcc:	85 db                	test   %ebx,%ebx
  800fce:	79 02                	jns    800fd2 <vprintfmt+0x14a>
				err = -err;
  800fd0:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800fd2:	83 fb 64             	cmp    $0x64,%ebx
  800fd5:	7f 0b                	jg     800fe2 <vprintfmt+0x15a>
  800fd7:	8b 34 9d 60 37 80 00 	mov    0x803760(,%ebx,4),%esi
  800fde:	85 f6                	test   %esi,%esi
  800fe0:	75 19                	jne    800ffb <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800fe2:	53                   	push   %ebx
  800fe3:	68 05 39 80 00       	push   $0x803905
  800fe8:	ff 75 0c             	pushl  0xc(%ebp)
  800feb:	ff 75 08             	pushl  0x8(%ebp)
  800fee:	e8 70 02 00 00       	call   801263 <printfmt>
  800ff3:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ff6:	e9 5b 02 00 00       	jmp    801256 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ffb:	56                   	push   %esi
  800ffc:	68 0e 39 80 00       	push   $0x80390e
  801001:	ff 75 0c             	pushl  0xc(%ebp)
  801004:	ff 75 08             	pushl  0x8(%ebp)
  801007:	e8 57 02 00 00       	call   801263 <printfmt>
  80100c:	83 c4 10             	add    $0x10,%esp
			break;
  80100f:	e9 42 02 00 00       	jmp    801256 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801014:	8b 45 14             	mov    0x14(%ebp),%eax
  801017:	83 c0 04             	add    $0x4,%eax
  80101a:	89 45 14             	mov    %eax,0x14(%ebp)
  80101d:	8b 45 14             	mov    0x14(%ebp),%eax
  801020:	83 e8 04             	sub    $0x4,%eax
  801023:	8b 30                	mov    (%eax),%esi
  801025:	85 f6                	test   %esi,%esi
  801027:	75 05                	jne    80102e <vprintfmt+0x1a6>
				p = "(null)";
  801029:	be 11 39 80 00       	mov    $0x803911,%esi
			if (width > 0 && padc != '-')
  80102e:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801032:	7e 6d                	jle    8010a1 <vprintfmt+0x219>
  801034:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801038:	74 67                	je     8010a1 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80103a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80103d:	83 ec 08             	sub    $0x8,%esp
  801040:	50                   	push   %eax
  801041:	56                   	push   %esi
  801042:	e8 1e 03 00 00       	call   801365 <strnlen>
  801047:	83 c4 10             	add    $0x10,%esp
  80104a:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80104d:	eb 16                	jmp    801065 <vprintfmt+0x1dd>
					putch(padc, putdat);
  80104f:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801053:	83 ec 08             	sub    $0x8,%esp
  801056:	ff 75 0c             	pushl  0xc(%ebp)
  801059:	50                   	push   %eax
  80105a:	8b 45 08             	mov    0x8(%ebp),%eax
  80105d:	ff d0                	call   *%eax
  80105f:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801062:	ff 4d e4             	decl   -0x1c(%ebp)
  801065:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801069:	7f e4                	jg     80104f <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80106b:	eb 34                	jmp    8010a1 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80106d:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801071:	74 1c                	je     80108f <vprintfmt+0x207>
  801073:	83 fb 1f             	cmp    $0x1f,%ebx
  801076:	7e 05                	jle    80107d <vprintfmt+0x1f5>
  801078:	83 fb 7e             	cmp    $0x7e,%ebx
  80107b:	7e 12                	jle    80108f <vprintfmt+0x207>
					putch('?', putdat);
  80107d:	83 ec 08             	sub    $0x8,%esp
  801080:	ff 75 0c             	pushl  0xc(%ebp)
  801083:	6a 3f                	push   $0x3f
  801085:	8b 45 08             	mov    0x8(%ebp),%eax
  801088:	ff d0                	call   *%eax
  80108a:	83 c4 10             	add    $0x10,%esp
  80108d:	eb 0f                	jmp    80109e <vprintfmt+0x216>
				else
					putch(ch, putdat);
  80108f:	83 ec 08             	sub    $0x8,%esp
  801092:	ff 75 0c             	pushl  0xc(%ebp)
  801095:	53                   	push   %ebx
  801096:	8b 45 08             	mov    0x8(%ebp),%eax
  801099:	ff d0                	call   *%eax
  80109b:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80109e:	ff 4d e4             	decl   -0x1c(%ebp)
  8010a1:	89 f0                	mov    %esi,%eax
  8010a3:	8d 70 01             	lea    0x1(%eax),%esi
  8010a6:	8a 00                	mov    (%eax),%al
  8010a8:	0f be d8             	movsbl %al,%ebx
  8010ab:	85 db                	test   %ebx,%ebx
  8010ad:	74 24                	je     8010d3 <vprintfmt+0x24b>
  8010af:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010b3:	78 b8                	js     80106d <vprintfmt+0x1e5>
  8010b5:	ff 4d e0             	decl   -0x20(%ebp)
  8010b8:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010bc:	79 af                	jns    80106d <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010be:	eb 13                	jmp    8010d3 <vprintfmt+0x24b>
				putch(' ', putdat);
  8010c0:	83 ec 08             	sub    $0x8,%esp
  8010c3:	ff 75 0c             	pushl  0xc(%ebp)
  8010c6:	6a 20                	push   $0x20
  8010c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010cb:	ff d0                	call   *%eax
  8010cd:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010d0:	ff 4d e4             	decl   -0x1c(%ebp)
  8010d3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010d7:	7f e7                	jg     8010c0 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010d9:	e9 78 01 00 00       	jmp    801256 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010de:	83 ec 08             	sub    $0x8,%esp
  8010e1:	ff 75 e8             	pushl  -0x18(%ebp)
  8010e4:	8d 45 14             	lea    0x14(%ebp),%eax
  8010e7:	50                   	push   %eax
  8010e8:	e8 3c fd ff ff       	call   800e29 <getint>
  8010ed:	83 c4 10             	add    $0x10,%esp
  8010f0:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010f3:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8010f6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010f9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010fc:	85 d2                	test   %edx,%edx
  8010fe:	79 23                	jns    801123 <vprintfmt+0x29b>
				putch('-', putdat);
  801100:	83 ec 08             	sub    $0x8,%esp
  801103:	ff 75 0c             	pushl  0xc(%ebp)
  801106:	6a 2d                	push   $0x2d
  801108:	8b 45 08             	mov    0x8(%ebp),%eax
  80110b:	ff d0                	call   *%eax
  80110d:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801110:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801113:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801116:	f7 d8                	neg    %eax
  801118:	83 d2 00             	adc    $0x0,%edx
  80111b:	f7 da                	neg    %edx
  80111d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801120:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801123:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80112a:	e9 bc 00 00 00       	jmp    8011eb <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  80112f:	83 ec 08             	sub    $0x8,%esp
  801132:	ff 75 e8             	pushl  -0x18(%ebp)
  801135:	8d 45 14             	lea    0x14(%ebp),%eax
  801138:	50                   	push   %eax
  801139:	e8 84 fc ff ff       	call   800dc2 <getuint>
  80113e:	83 c4 10             	add    $0x10,%esp
  801141:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801144:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801147:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80114e:	e9 98 00 00 00       	jmp    8011eb <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801153:	83 ec 08             	sub    $0x8,%esp
  801156:	ff 75 0c             	pushl  0xc(%ebp)
  801159:	6a 58                	push   $0x58
  80115b:	8b 45 08             	mov    0x8(%ebp),%eax
  80115e:	ff d0                	call   *%eax
  801160:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801163:	83 ec 08             	sub    $0x8,%esp
  801166:	ff 75 0c             	pushl  0xc(%ebp)
  801169:	6a 58                	push   $0x58
  80116b:	8b 45 08             	mov    0x8(%ebp),%eax
  80116e:	ff d0                	call   *%eax
  801170:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801173:	83 ec 08             	sub    $0x8,%esp
  801176:	ff 75 0c             	pushl  0xc(%ebp)
  801179:	6a 58                	push   $0x58
  80117b:	8b 45 08             	mov    0x8(%ebp),%eax
  80117e:	ff d0                	call   *%eax
  801180:	83 c4 10             	add    $0x10,%esp
			break;
  801183:	e9 ce 00 00 00       	jmp    801256 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801188:	83 ec 08             	sub    $0x8,%esp
  80118b:	ff 75 0c             	pushl  0xc(%ebp)
  80118e:	6a 30                	push   $0x30
  801190:	8b 45 08             	mov    0x8(%ebp),%eax
  801193:	ff d0                	call   *%eax
  801195:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801198:	83 ec 08             	sub    $0x8,%esp
  80119b:	ff 75 0c             	pushl  0xc(%ebp)
  80119e:	6a 78                	push   $0x78
  8011a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a3:	ff d0                	call   *%eax
  8011a5:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011a8:	8b 45 14             	mov    0x14(%ebp),%eax
  8011ab:	83 c0 04             	add    $0x4,%eax
  8011ae:	89 45 14             	mov    %eax,0x14(%ebp)
  8011b1:	8b 45 14             	mov    0x14(%ebp),%eax
  8011b4:	83 e8 04             	sub    $0x4,%eax
  8011b7:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011b9:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011bc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011c3:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011ca:	eb 1f                	jmp    8011eb <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011cc:	83 ec 08             	sub    $0x8,%esp
  8011cf:	ff 75 e8             	pushl  -0x18(%ebp)
  8011d2:	8d 45 14             	lea    0x14(%ebp),%eax
  8011d5:	50                   	push   %eax
  8011d6:	e8 e7 fb ff ff       	call   800dc2 <getuint>
  8011db:	83 c4 10             	add    $0x10,%esp
  8011de:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011e1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8011e4:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8011eb:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8011ef:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011f2:	83 ec 04             	sub    $0x4,%esp
  8011f5:	52                   	push   %edx
  8011f6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8011f9:	50                   	push   %eax
  8011fa:	ff 75 f4             	pushl  -0xc(%ebp)
  8011fd:	ff 75 f0             	pushl  -0x10(%ebp)
  801200:	ff 75 0c             	pushl  0xc(%ebp)
  801203:	ff 75 08             	pushl  0x8(%ebp)
  801206:	e8 00 fb ff ff       	call   800d0b <printnum>
  80120b:	83 c4 20             	add    $0x20,%esp
			break;
  80120e:	eb 46                	jmp    801256 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801210:	83 ec 08             	sub    $0x8,%esp
  801213:	ff 75 0c             	pushl  0xc(%ebp)
  801216:	53                   	push   %ebx
  801217:	8b 45 08             	mov    0x8(%ebp),%eax
  80121a:	ff d0                	call   *%eax
  80121c:	83 c4 10             	add    $0x10,%esp
			break;
  80121f:	eb 35                	jmp    801256 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801221:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801228:	eb 2c                	jmp    801256 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80122a:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801231:	eb 23                	jmp    801256 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801233:	83 ec 08             	sub    $0x8,%esp
  801236:	ff 75 0c             	pushl  0xc(%ebp)
  801239:	6a 25                	push   $0x25
  80123b:	8b 45 08             	mov    0x8(%ebp),%eax
  80123e:	ff d0                	call   *%eax
  801240:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801243:	ff 4d 10             	decl   0x10(%ebp)
  801246:	eb 03                	jmp    80124b <vprintfmt+0x3c3>
  801248:	ff 4d 10             	decl   0x10(%ebp)
  80124b:	8b 45 10             	mov    0x10(%ebp),%eax
  80124e:	48                   	dec    %eax
  80124f:	8a 00                	mov    (%eax),%al
  801251:	3c 25                	cmp    $0x25,%al
  801253:	75 f3                	jne    801248 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801255:	90                   	nop
		}
	}
  801256:	e9 35 fc ff ff       	jmp    800e90 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80125b:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80125c:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80125f:	5b                   	pop    %ebx
  801260:	5e                   	pop    %esi
  801261:	5d                   	pop    %ebp
  801262:	c3                   	ret    

00801263 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801263:	55                   	push   %ebp
  801264:	89 e5                	mov    %esp,%ebp
  801266:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801269:	8d 45 10             	lea    0x10(%ebp),%eax
  80126c:	83 c0 04             	add    $0x4,%eax
  80126f:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801272:	8b 45 10             	mov    0x10(%ebp),%eax
  801275:	ff 75 f4             	pushl  -0xc(%ebp)
  801278:	50                   	push   %eax
  801279:	ff 75 0c             	pushl  0xc(%ebp)
  80127c:	ff 75 08             	pushl  0x8(%ebp)
  80127f:	e8 04 fc ff ff       	call   800e88 <vprintfmt>
  801284:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801287:	90                   	nop
  801288:	c9                   	leave  
  801289:	c3                   	ret    

0080128a <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80128a:	55                   	push   %ebp
  80128b:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80128d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801290:	8b 40 08             	mov    0x8(%eax),%eax
  801293:	8d 50 01             	lea    0x1(%eax),%edx
  801296:	8b 45 0c             	mov    0xc(%ebp),%eax
  801299:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80129c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80129f:	8b 10                	mov    (%eax),%edx
  8012a1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a4:	8b 40 04             	mov    0x4(%eax),%eax
  8012a7:	39 c2                	cmp    %eax,%edx
  8012a9:	73 12                	jae    8012bd <sprintputch+0x33>
		*b->buf++ = ch;
  8012ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ae:	8b 00                	mov    (%eax),%eax
  8012b0:	8d 48 01             	lea    0x1(%eax),%ecx
  8012b3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012b6:	89 0a                	mov    %ecx,(%edx)
  8012b8:	8b 55 08             	mov    0x8(%ebp),%edx
  8012bb:	88 10                	mov    %dl,(%eax)
}
  8012bd:	90                   	nop
  8012be:	5d                   	pop    %ebp
  8012bf:	c3                   	ret    

008012c0 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012c0:	55                   	push   %ebp
  8012c1:	89 e5                	mov    %esp,%ebp
  8012c3:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c9:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cf:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d5:	01 d0                	add    %edx,%eax
  8012d7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012da:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8012e1:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012e5:	74 06                	je     8012ed <vsnprintf+0x2d>
  8012e7:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012eb:	7f 07                	jg     8012f4 <vsnprintf+0x34>
		return -E_INVAL;
  8012ed:	b8 03 00 00 00       	mov    $0x3,%eax
  8012f2:	eb 20                	jmp    801314 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8012f4:	ff 75 14             	pushl  0x14(%ebp)
  8012f7:	ff 75 10             	pushl  0x10(%ebp)
  8012fa:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8012fd:	50                   	push   %eax
  8012fe:	68 8a 12 80 00       	push   $0x80128a
  801303:	e8 80 fb ff ff       	call   800e88 <vprintfmt>
  801308:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80130b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80130e:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801311:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801314:	c9                   	leave  
  801315:	c3                   	ret    

00801316 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801316:	55                   	push   %ebp
  801317:	89 e5                	mov    %esp,%ebp
  801319:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80131c:	8d 45 10             	lea    0x10(%ebp),%eax
  80131f:	83 c0 04             	add    $0x4,%eax
  801322:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801325:	8b 45 10             	mov    0x10(%ebp),%eax
  801328:	ff 75 f4             	pushl  -0xc(%ebp)
  80132b:	50                   	push   %eax
  80132c:	ff 75 0c             	pushl  0xc(%ebp)
  80132f:	ff 75 08             	pushl  0x8(%ebp)
  801332:	e8 89 ff ff ff       	call   8012c0 <vsnprintf>
  801337:	83 c4 10             	add    $0x10,%esp
  80133a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80133d:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801340:	c9                   	leave  
  801341:	c3                   	ret    

00801342 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801342:	55                   	push   %ebp
  801343:	89 e5                	mov    %esp,%ebp
  801345:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801348:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80134f:	eb 06                	jmp    801357 <strlen+0x15>
		n++;
  801351:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801354:	ff 45 08             	incl   0x8(%ebp)
  801357:	8b 45 08             	mov    0x8(%ebp),%eax
  80135a:	8a 00                	mov    (%eax),%al
  80135c:	84 c0                	test   %al,%al
  80135e:	75 f1                	jne    801351 <strlen+0xf>
		n++;
	return n;
  801360:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801363:	c9                   	leave  
  801364:	c3                   	ret    

00801365 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801365:	55                   	push   %ebp
  801366:	89 e5                	mov    %esp,%ebp
  801368:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80136b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801372:	eb 09                	jmp    80137d <strnlen+0x18>
		n++;
  801374:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801377:	ff 45 08             	incl   0x8(%ebp)
  80137a:	ff 4d 0c             	decl   0xc(%ebp)
  80137d:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801381:	74 09                	je     80138c <strnlen+0x27>
  801383:	8b 45 08             	mov    0x8(%ebp),%eax
  801386:	8a 00                	mov    (%eax),%al
  801388:	84 c0                	test   %al,%al
  80138a:	75 e8                	jne    801374 <strnlen+0xf>
		n++;
	return n;
  80138c:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80138f:	c9                   	leave  
  801390:	c3                   	ret    

00801391 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801391:	55                   	push   %ebp
  801392:	89 e5                	mov    %esp,%ebp
  801394:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801397:	8b 45 08             	mov    0x8(%ebp),%eax
  80139a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80139d:	90                   	nop
  80139e:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a1:	8d 50 01             	lea    0x1(%eax),%edx
  8013a4:	89 55 08             	mov    %edx,0x8(%ebp)
  8013a7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013aa:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013ad:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013b0:	8a 12                	mov    (%edx),%dl
  8013b2:	88 10                	mov    %dl,(%eax)
  8013b4:	8a 00                	mov    (%eax),%al
  8013b6:	84 c0                	test   %al,%al
  8013b8:	75 e4                	jne    80139e <strcpy+0xd>
		/* do nothing */;
	return ret;
  8013ba:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013bd:	c9                   	leave  
  8013be:	c3                   	ret    

008013bf <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8013bf:	55                   	push   %ebp
  8013c0:	89 e5                	mov    %esp,%ebp
  8013c2:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8013c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c8:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8013cb:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013d2:	eb 1f                	jmp    8013f3 <strncpy+0x34>
		*dst++ = *src;
  8013d4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d7:	8d 50 01             	lea    0x1(%eax),%edx
  8013da:	89 55 08             	mov    %edx,0x8(%ebp)
  8013dd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013e0:	8a 12                	mov    (%edx),%dl
  8013e2:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8013e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e7:	8a 00                	mov    (%eax),%al
  8013e9:	84 c0                	test   %al,%al
  8013eb:	74 03                	je     8013f0 <strncpy+0x31>
			src++;
  8013ed:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8013f0:	ff 45 fc             	incl   -0x4(%ebp)
  8013f3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013f6:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013f9:	72 d9                	jb     8013d4 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8013fb:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013fe:	c9                   	leave  
  8013ff:	c3                   	ret    

00801400 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801400:	55                   	push   %ebp
  801401:	89 e5                	mov    %esp,%ebp
  801403:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801406:	8b 45 08             	mov    0x8(%ebp),%eax
  801409:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80140c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801410:	74 30                	je     801442 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801412:	eb 16                	jmp    80142a <strlcpy+0x2a>
			*dst++ = *src++;
  801414:	8b 45 08             	mov    0x8(%ebp),%eax
  801417:	8d 50 01             	lea    0x1(%eax),%edx
  80141a:	89 55 08             	mov    %edx,0x8(%ebp)
  80141d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801420:	8d 4a 01             	lea    0x1(%edx),%ecx
  801423:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801426:	8a 12                	mov    (%edx),%dl
  801428:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80142a:	ff 4d 10             	decl   0x10(%ebp)
  80142d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801431:	74 09                	je     80143c <strlcpy+0x3c>
  801433:	8b 45 0c             	mov    0xc(%ebp),%eax
  801436:	8a 00                	mov    (%eax),%al
  801438:	84 c0                	test   %al,%al
  80143a:	75 d8                	jne    801414 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80143c:	8b 45 08             	mov    0x8(%ebp),%eax
  80143f:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801442:	8b 55 08             	mov    0x8(%ebp),%edx
  801445:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801448:	29 c2                	sub    %eax,%edx
  80144a:	89 d0                	mov    %edx,%eax
}
  80144c:	c9                   	leave  
  80144d:	c3                   	ret    

0080144e <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80144e:	55                   	push   %ebp
  80144f:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801451:	eb 06                	jmp    801459 <strcmp+0xb>
		p++, q++;
  801453:	ff 45 08             	incl   0x8(%ebp)
  801456:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801459:	8b 45 08             	mov    0x8(%ebp),%eax
  80145c:	8a 00                	mov    (%eax),%al
  80145e:	84 c0                	test   %al,%al
  801460:	74 0e                	je     801470 <strcmp+0x22>
  801462:	8b 45 08             	mov    0x8(%ebp),%eax
  801465:	8a 10                	mov    (%eax),%dl
  801467:	8b 45 0c             	mov    0xc(%ebp),%eax
  80146a:	8a 00                	mov    (%eax),%al
  80146c:	38 c2                	cmp    %al,%dl
  80146e:	74 e3                	je     801453 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801470:	8b 45 08             	mov    0x8(%ebp),%eax
  801473:	8a 00                	mov    (%eax),%al
  801475:	0f b6 d0             	movzbl %al,%edx
  801478:	8b 45 0c             	mov    0xc(%ebp),%eax
  80147b:	8a 00                	mov    (%eax),%al
  80147d:	0f b6 c0             	movzbl %al,%eax
  801480:	29 c2                	sub    %eax,%edx
  801482:	89 d0                	mov    %edx,%eax
}
  801484:	5d                   	pop    %ebp
  801485:	c3                   	ret    

00801486 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801486:	55                   	push   %ebp
  801487:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801489:	eb 09                	jmp    801494 <strncmp+0xe>
		n--, p++, q++;
  80148b:	ff 4d 10             	decl   0x10(%ebp)
  80148e:	ff 45 08             	incl   0x8(%ebp)
  801491:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801494:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801498:	74 17                	je     8014b1 <strncmp+0x2b>
  80149a:	8b 45 08             	mov    0x8(%ebp),%eax
  80149d:	8a 00                	mov    (%eax),%al
  80149f:	84 c0                	test   %al,%al
  8014a1:	74 0e                	je     8014b1 <strncmp+0x2b>
  8014a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a6:	8a 10                	mov    (%eax),%dl
  8014a8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ab:	8a 00                	mov    (%eax),%al
  8014ad:	38 c2                	cmp    %al,%dl
  8014af:	74 da                	je     80148b <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014b1:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014b5:	75 07                	jne    8014be <strncmp+0x38>
		return 0;
  8014b7:	b8 00 00 00 00       	mov    $0x0,%eax
  8014bc:	eb 14                	jmp    8014d2 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8014be:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c1:	8a 00                	mov    (%eax),%al
  8014c3:	0f b6 d0             	movzbl %al,%edx
  8014c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014c9:	8a 00                	mov    (%eax),%al
  8014cb:	0f b6 c0             	movzbl %al,%eax
  8014ce:	29 c2                	sub    %eax,%edx
  8014d0:	89 d0                	mov    %edx,%eax
}
  8014d2:	5d                   	pop    %ebp
  8014d3:	c3                   	ret    

008014d4 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8014d4:	55                   	push   %ebp
  8014d5:	89 e5                	mov    %esp,%ebp
  8014d7:	83 ec 04             	sub    $0x4,%esp
  8014da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014dd:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8014e0:	eb 12                	jmp    8014f4 <strchr+0x20>
		if (*s == c)
  8014e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e5:	8a 00                	mov    (%eax),%al
  8014e7:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8014ea:	75 05                	jne    8014f1 <strchr+0x1d>
			return (char *) s;
  8014ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ef:	eb 11                	jmp    801502 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8014f1:	ff 45 08             	incl   0x8(%ebp)
  8014f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f7:	8a 00                	mov    (%eax),%al
  8014f9:	84 c0                	test   %al,%al
  8014fb:	75 e5                	jne    8014e2 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8014fd:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801502:	c9                   	leave  
  801503:	c3                   	ret    

00801504 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801504:	55                   	push   %ebp
  801505:	89 e5                	mov    %esp,%ebp
  801507:	83 ec 04             	sub    $0x4,%esp
  80150a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80150d:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801510:	eb 0d                	jmp    80151f <strfind+0x1b>
		if (*s == c)
  801512:	8b 45 08             	mov    0x8(%ebp),%eax
  801515:	8a 00                	mov    (%eax),%al
  801517:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80151a:	74 0e                	je     80152a <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80151c:	ff 45 08             	incl   0x8(%ebp)
  80151f:	8b 45 08             	mov    0x8(%ebp),%eax
  801522:	8a 00                	mov    (%eax),%al
  801524:	84 c0                	test   %al,%al
  801526:	75 ea                	jne    801512 <strfind+0xe>
  801528:	eb 01                	jmp    80152b <strfind+0x27>
		if (*s == c)
			break;
  80152a:	90                   	nop
	return (char *) s;
  80152b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80152e:	c9                   	leave  
  80152f:	c3                   	ret    

00801530 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801530:	55                   	push   %ebp
  801531:	89 e5                	mov    %esp,%ebp
  801533:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801536:	8b 45 08             	mov    0x8(%ebp),%eax
  801539:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80153c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801540:	76 63                	jbe    8015a5 <memset+0x75>
		uint64 data_block = c;
  801542:	8b 45 0c             	mov    0xc(%ebp),%eax
  801545:	99                   	cltd   
  801546:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801549:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80154c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80154f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801552:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801556:	c1 e0 08             	shl    $0x8,%eax
  801559:	09 45 f0             	or     %eax,-0x10(%ebp)
  80155c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80155f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801562:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801565:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801569:	c1 e0 10             	shl    $0x10,%eax
  80156c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80156f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801572:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801575:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801578:	89 c2                	mov    %eax,%edx
  80157a:	b8 00 00 00 00       	mov    $0x0,%eax
  80157f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801582:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801585:	eb 18                	jmp    80159f <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801587:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80158a:	8d 41 08             	lea    0x8(%ecx),%eax
  80158d:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801590:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801593:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801596:	89 01                	mov    %eax,(%ecx)
  801598:	89 51 04             	mov    %edx,0x4(%ecx)
  80159b:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80159f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015a3:	77 e2                	ja     801587 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015a5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015a9:	74 23                	je     8015ce <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015ab:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015ae:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015b1:	eb 0e                	jmp    8015c1 <memset+0x91>
			*p8++ = (uint8)c;
  8015b3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015b6:	8d 50 01             	lea    0x1(%eax),%edx
  8015b9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8015bc:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015bf:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8015c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8015c4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015c7:	89 55 10             	mov    %edx,0x10(%ebp)
  8015ca:	85 c0                	test   %eax,%eax
  8015cc:	75 e5                	jne    8015b3 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8015ce:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015d1:	c9                   	leave  
  8015d2:	c3                   	ret    

008015d3 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8015d3:	55                   	push   %ebp
  8015d4:	89 e5                	mov    %esp,%ebp
  8015d6:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8015d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015dc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8015df:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e2:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8015e5:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015e9:	76 24                	jbe    80160f <memcpy+0x3c>
		while(n >= 8){
  8015eb:	eb 1c                	jmp    801609 <memcpy+0x36>
			*d64 = *s64;
  8015ed:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015f0:	8b 50 04             	mov    0x4(%eax),%edx
  8015f3:	8b 00                	mov    (%eax),%eax
  8015f5:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8015f8:	89 01                	mov    %eax,(%ecx)
  8015fa:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8015fd:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801601:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801605:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  801609:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80160d:	77 de                	ja     8015ed <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  80160f:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801613:	74 31                	je     801646 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801615:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801618:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80161b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80161e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801621:	eb 16                	jmp    801639 <memcpy+0x66>
			*d8++ = *s8++;
  801623:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801626:	8d 50 01             	lea    0x1(%eax),%edx
  801629:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80162c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80162f:	8d 4a 01             	lea    0x1(%edx),%ecx
  801632:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801635:	8a 12                	mov    (%edx),%dl
  801637:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801639:	8b 45 10             	mov    0x10(%ebp),%eax
  80163c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80163f:	89 55 10             	mov    %edx,0x10(%ebp)
  801642:	85 c0                	test   %eax,%eax
  801644:	75 dd                	jne    801623 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801646:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801649:	c9                   	leave  
  80164a:	c3                   	ret    

0080164b <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80164b:	55                   	push   %ebp
  80164c:	89 e5                	mov    %esp,%ebp
  80164e:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801651:	8b 45 0c             	mov    0xc(%ebp),%eax
  801654:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801657:	8b 45 08             	mov    0x8(%ebp),%eax
  80165a:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80165d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801660:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801663:	73 50                	jae    8016b5 <memmove+0x6a>
  801665:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801668:	8b 45 10             	mov    0x10(%ebp),%eax
  80166b:	01 d0                	add    %edx,%eax
  80166d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801670:	76 43                	jbe    8016b5 <memmove+0x6a>
		s += n;
  801672:	8b 45 10             	mov    0x10(%ebp),%eax
  801675:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801678:	8b 45 10             	mov    0x10(%ebp),%eax
  80167b:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80167e:	eb 10                	jmp    801690 <memmove+0x45>
			*--d = *--s;
  801680:	ff 4d f8             	decl   -0x8(%ebp)
  801683:	ff 4d fc             	decl   -0x4(%ebp)
  801686:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801689:	8a 10                	mov    (%eax),%dl
  80168b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80168e:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801690:	8b 45 10             	mov    0x10(%ebp),%eax
  801693:	8d 50 ff             	lea    -0x1(%eax),%edx
  801696:	89 55 10             	mov    %edx,0x10(%ebp)
  801699:	85 c0                	test   %eax,%eax
  80169b:	75 e3                	jne    801680 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80169d:	eb 23                	jmp    8016c2 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80169f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016a2:	8d 50 01             	lea    0x1(%eax),%edx
  8016a5:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016a8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016ab:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016ae:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016b1:	8a 12                	mov    (%edx),%dl
  8016b3:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016b5:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b8:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016bb:	89 55 10             	mov    %edx,0x10(%ebp)
  8016be:	85 c0                	test   %eax,%eax
  8016c0:	75 dd                	jne    80169f <memmove+0x54>
			*d++ = *s++;

	return dst;
  8016c2:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016c5:	c9                   	leave  
  8016c6:	c3                   	ret    

008016c7 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8016c7:	55                   	push   %ebp
  8016c8:	89 e5                	mov    %esp,%ebp
  8016ca:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8016cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8016d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d6:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8016d9:	eb 2a                	jmp    801705 <memcmp+0x3e>
		if (*s1 != *s2)
  8016db:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016de:	8a 10                	mov    (%eax),%dl
  8016e0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016e3:	8a 00                	mov    (%eax),%al
  8016e5:	38 c2                	cmp    %al,%dl
  8016e7:	74 16                	je     8016ff <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8016e9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016ec:	8a 00                	mov    (%eax),%al
  8016ee:	0f b6 d0             	movzbl %al,%edx
  8016f1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016f4:	8a 00                	mov    (%eax),%al
  8016f6:	0f b6 c0             	movzbl %al,%eax
  8016f9:	29 c2                	sub    %eax,%edx
  8016fb:	89 d0                	mov    %edx,%eax
  8016fd:	eb 18                	jmp    801717 <memcmp+0x50>
		s1++, s2++;
  8016ff:	ff 45 fc             	incl   -0x4(%ebp)
  801702:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801705:	8b 45 10             	mov    0x10(%ebp),%eax
  801708:	8d 50 ff             	lea    -0x1(%eax),%edx
  80170b:	89 55 10             	mov    %edx,0x10(%ebp)
  80170e:	85 c0                	test   %eax,%eax
  801710:	75 c9                	jne    8016db <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801712:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801717:	c9                   	leave  
  801718:	c3                   	ret    

00801719 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  801719:	55                   	push   %ebp
  80171a:	89 e5                	mov    %esp,%ebp
  80171c:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  80171f:	8b 55 08             	mov    0x8(%ebp),%edx
  801722:	8b 45 10             	mov    0x10(%ebp),%eax
  801725:	01 d0                	add    %edx,%eax
  801727:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80172a:	eb 15                	jmp    801741 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80172c:	8b 45 08             	mov    0x8(%ebp),%eax
  80172f:	8a 00                	mov    (%eax),%al
  801731:	0f b6 d0             	movzbl %al,%edx
  801734:	8b 45 0c             	mov    0xc(%ebp),%eax
  801737:	0f b6 c0             	movzbl %al,%eax
  80173a:	39 c2                	cmp    %eax,%edx
  80173c:	74 0d                	je     80174b <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80173e:	ff 45 08             	incl   0x8(%ebp)
  801741:	8b 45 08             	mov    0x8(%ebp),%eax
  801744:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801747:	72 e3                	jb     80172c <memfind+0x13>
  801749:	eb 01                	jmp    80174c <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80174b:	90                   	nop
	return (void *) s;
  80174c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80174f:	c9                   	leave  
  801750:	c3                   	ret    

00801751 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801751:	55                   	push   %ebp
  801752:	89 e5                	mov    %esp,%ebp
  801754:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801757:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80175e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801765:	eb 03                	jmp    80176a <strtol+0x19>
		s++;
  801767:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80176a:	8b 45 08             	mov    0x8(%ebp),%eax
  80176d:	8a 00                	mov    (%eax),%al
  80176f:	3c 20                	cmp    $0x20,%al
  801771:	74 f4                	je     801767 <strtol+0x16>
  801773:	8b 45 08             	mov    0x8(%ebp),%eax
  801776:	8a 00                	mov    (%eax),%al
  801778:	3c 09                	cmp    $0x9,%al
  80177a:	74 eb                	je     801767 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80177c:	8b 45 08             	mov    0x8(%ebp),%eax
  80177f:	8a 00                	mov    (%eax),%al
  801781:	3c 2b                	cmp    $0x2b,%al
  801783:	75 05                	jne    80178a <strtol+0x39>
		s++;
  801785:	ff 45 08             	incl   0x8(%ebp)
  801788:	eb 13                	jmp    80179d <strtol+0x4c>
	else if (*s == '-')
  80178a:	8b 45 08             	mov    0x8(%ebp),%eax
  80178d:	8a 00                	mov    (%eax),%al
  80178f:	3c 2d                	cmp    $0x2d,%al
  801791:	75 0a                	jne    80179d <strtol+0x4c>
		s++, neg = 1;
  801793:	ff 45 08             	incl   0x8(%ebp)
  801796:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80179d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017a1:	74 06                	je     8017a9 <strtol+0x58>
  8017a3:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017a7:	75 20                	jne    8017c9 <strtol+0x78>
  8017a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ac:	8a 00                	mov    (%eax),%al
  8017ae:	3c 30                	cmp    $0x30,%al
  8017b0:	75 17                	jne    8017c9 <strtol+0x78>
  8017b2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b5:	40                   	inc    %eax
  8017b6:	8a 00                	mov    (%eax),%al
  8017b8:	3c 78                	cmp    $0x78,%al
  8017ba:	75 0d                	jne    8017c9 <strtol+0x78>
		s += 2, base = 16;
  8017bc:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8017c0:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8017c7:	eb 28                	jmp    8017f1 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8017c9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017cd:	75 15                	jne    8017e4 <strtol+0x93>
  8017cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d2:	8a 00                	mov    (%eax),%al
  8017d4:	3c 30                	cmp    $0x30,%al
  8017d6:	75 0c                	jne    8017e4 <strtol+0x93>
		s++, base = 8;
  8017d8:	ff 45 08             	incl   0x8(%ebp)
  8017db:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8017e2:	eb 0d                	jmp    8017f1 <strtol+0xa0>
	else if (base == 0)
  8017e4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017e8:	75 07                	jne    8017f1 <strtol+0xa0>
		base = 10;
  8017ea:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8017f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f4:	8a 00                	mov    (%eax),%al
  8017f6:	3c 2f                	cmp    $0x2f,%al
  8017f8:	7e 19                	jle    801813 <strtol+0xc2>
  8017fa:	8b 45 08             	mov    0x8(%ebp),%eax
  8017fd:	8a 00                	mov    (%eax),%al
  8017ff:	3c 39                	cmp    $0x39,%al
  801801:	7f 10                	jg     801813 <strtol+0xc2>
			dig = *s - '0';
  801803:	8b 45 08             	mov    0x8(%ebp),%eax
  801806:	8a 00                	mov    (%eax),%al
  801808:	0f be c0             	movsbl %al,%eax
  80180b:	83 e8 30             	sub    $0x30,%eax
  80180e:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801811:	eb 42                	jmp    801855 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801813:	8b 45 08             	mov    0x8(%ebp),%eax
  801816:	8a 00                	mov    (%eax),%al
  801818:	3c 60                	cmp    $0x60,%al
  80181a:	7e 19                	jle    801835 <strtol+0xe4>
  80181c:	8b 45 08             	mov    0x8(%ebp),%eax
  80181f:	8a 00                	mov    (%eax),%al
  801821:	3c 7a                	cmp    $0x7a,%al
  801823:	7f 10                	jg     801835 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801825:	8b 45 08             	mov    0x8(%ebp),%eax
  801828:	8a 00                	mov    (%eax),%al
  80182a:	0f be c0             	movsbl %al,%eax
  80182d:	83 e8 57             	sub    $0x57,%eax
  801830:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801833:	eb 20                	jmp    801855 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801835:	8b 45 08             	mov    0x8(%ebp),%eax
  801838:	8a 00                	mov    (%eax),%al
  80183a:	3c 40                	cmp    $0x40,%al
  80183c:	7e 39                	jle    801877 <strtol+0x126>
  80183e:	8b 45 08             	mov    0x8(%ebp),%eax
  801841:	8a 00                	mov    (%eax),%al
  801843:	3c 5a                	cmp    $0x5a,%al
  801845:	7f 30                	jg     801877 <strtol+0x126>
			dig = *s - 'A' + 10;
  801847:	8b 45 08             	mov    0x8(%ebp),%eax
  80184a:	8a 00                	mov    (%eax),%al
  80184c:	0f be c0             	movsbl %al,%eax
  80184f:	83 e8 37             	sub    $0x37,%eax
  801852:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801855:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801858:	3b 45 10             	cmp    0x10(%ebp),%eax
  80185b:	7d 19                	jge    801876 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80185d:	ff 45 08             	incl   0x8(%ebp)
  801860:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801863:	0f af 45 10          	imul   0x10(%ebp),%eax
  801867:	89 c2                	mov    %eax,%edx
  801869:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80186c:	01 d0                	add    %edx,%eax
  80186e:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801871:	e9 7b ff ff ff       	jmp    8017f1 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801876:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801877:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80187b:	74 08                	je     801885 <strtol+0x134>
		*endptr = (char *) s;
  80187d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801880:	8b 55 08             	mov    0x8(%ebp),%edx
  801883:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801885:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801889:	74 07                	je     801892 <strtol+0x141>
  80188b:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80188e:	f7 d8                	neg    %eax
  801890:	eb 03                	jmp    801895 <strtol+0x144>
  801892:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801895:	c9                   	leave  
  801896:	c3                   	ret    

00801897 <ltostr>:

void
ltostr(long value, char *str)
{
  801897:	55                   	push   %ebp
  801898:	89 e5                	mov    %esp,%ebp
  80189a:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80189d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018a4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018ab:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018af:	79 13                	jns    8018c4 <ltostr+0x2d>
	{
		neg = 1;
  8018b1:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8018b8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018bb:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8018be:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8018c1:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8018c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c7:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8018cc:	99                   	cltd   
  8018cd:	f7 f9                	idiv   %ecx
  8018cf:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8018d2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018d5:	8d 50 01             	lea    0x1(%eax),%edx
  8018d8:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018db:	89 c2                	mov    %eax,%edx
  8018dd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018e0:	01 d0                	add    %edx,%eax
  8018e2:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8018e5:	83 c2 30             	add    $0x30,%edx
  8018e8:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8018ea:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8018ed:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8018f2:	f7 e9                	imul   %ecx
  8018f4:	c1 fa 02             	sar    $0x2,%edx
  8018f7:	89 c8                	mov    %ecx,%eax
  8018f9:	c1 f8 1f             	sar    $0x1f,%eax
  8018fc:	29 c2                	sub    %eax,%edx
  8018fe:	89 d0                	mov    %edx,%eax
  801900:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801903:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801907:	75 bb                	jne    8018c4 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  801909:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801910:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801913:	48                   	dec    %eax
  801914:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801917:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80191b:	74 3d                	je     80195a <ltostr+0xc3>
		start = 1 ;
  80191d:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801924:	eb 34                	jmp    80195a <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801926:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801929:	8b 45 0c             	mov    0xc(%ebp),%eax
  80192c:	01 d0                	add    %edx,%eax
  80192e:	8a 00                	mov    (%eax),%al
  801930:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801933:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801936:	8b 45 0c             	mov    0xc(%ebp),%eax
  801939:	01 c2                	add    %eax,%edx
  80193b:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80193e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801941:	01 c8                	add    %ecx,%eax
  801943:	8a 00                	mov    (%eax),%al
  801945:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801947:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80194a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80194d:	01 c2                	add    %eax,%edx
  80194f:	8a 45 eb             	mov    -0x15(%ebp),%al
  801952:	88 02                	mov    %al,(%edx)
		start++ ;
  801954:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801957:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80195a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80195d:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801960:	7c c4                	jl     801926 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801962:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801965:	8b 45 0c             	mov    0xc(%ebp),%eax
  801968:	01 d0                	add    %edx,%eax
  80196a:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80196d:	90                   	nop
  80196e:	c9                   	leave  
  80196f:	c3                   	ret    

00801970 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801970:	55                   	push   %ebp
  801971:	89 e5                	mov    %esp,%ebp
  801973:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801976:	ff 75 08             	pushl  0x8(%ebp)
  801979:	e8 c4 f9 ff ff       	call   801342 <strlen>
  80197e:	83 c4 04             	add    $0x4,%esp
  801981:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801984:	ff 75 0c             	pushl  0xc(%ebp)
  801987:	e8 b6 f9 ff ff       	call   801342 <strlen>
  80198c:	83 c4 04             	add    $0x4,%esp
  80198f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801992:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801999:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019a0:	eb 17                	jmp    8019b9 <strcconcat+0x49>
		final[s] = str1[s] ;
  8019a2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019a5:	8b 45 10             	mov    0x10(%ebp),%eax
  8019a8:	01 c2                	add    %eax,%edx
  8019aa:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b0:	01 c8                	add    %ecx,%eax
  8019b2:	8a 00                	mov    (%eax),%al
  8019b4:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019b6:	ff 45 fc             	incl   -0x4(%ebp)
  8019b9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019bc:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019bf:	7c e1                	jl     8019a2 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8019c1:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8019c8:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8019cf:	eb 1f                	jmp    8019f0 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8019d1:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019d4:	8d 50 01             	lea    0x1(%eax),%edx
  8019d7:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8019da:	89 c2                	mov    %eax,%edx
  8019dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8019df:	01 c2                	add    %eax,%edx
  8019e1:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8019e4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019e7:	01 c8                	add    %ecx,%eax
  8019e9:	8a 00                	mov    (%eax),%al
  8019eb:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8019ed:	ff 45 f8             	incl   -0x8(%ebp)
  8019f0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019f3:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8019f6:	7c d9                	jl     8019d1 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8019f8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019fb:	8b 45 10             	mov    0x10(%ebp),%eax
  8019fe:	01 d0                	add    %edx,%eax
  801a00:	c6 00 00             	movb   $0x0,(%eax)
}
  801a03:	90                   	nop
  801a04:	c9                   	leave  
  801a05:	c3                   	ret    

00801a06 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a06:	55                   	push   %ebp
  801a07:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a09:	8b 45 14             	mov    0x14(%ebp),%eax
  801a0c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a12:	8b 45 14             	mov    0x14(%ebp),%eax
  801a15:	8b 00                	mov    (%eax),%eax
  801a17:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a1e:	8b 45 10             	mov    0x10(%ebp),%eax
  801a21:	01 d0                	add    %edx,%eax
  801a23:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a29:	eb 0c                	jmp    801a37 <strsplit+0x31>
			*string++ = 0;
  801a2b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a2e:	8d 50 01             	lea    0x1(%eax),%edx
  801a31:	89 55 08             	mov    %edx,0x8(%ebp)
  801a34:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a37:	8b 45 08             	mov    0x8(%ebp),%eax
  801a3a:	8a 00                	mov    (%eax),%al
  801a3c:	84 c0                	test   %al,%al
  801a3e:	74 18                	je     801a58 <strsplit+0x52>
  801a40:	8b 45 08             	mov    0x8(%ebp),%eax
  801a43:	8a 00                	mov    (%eax),%al
  801a45:	0f be c0             	movsbl %al,%eax
  801a48:	50                   	push   %eax
  801a49:	ff 75 0c             	pushl  0xc(%ebp)
  801a4c:	e8 83 fa ff ff       	call   8014d4 <strchr>
  801a51:	83 c4 08             	add    $0x8,%esp
  801a54:	85 c0                	test   %eax,%eax
  801a56:	75 d3                	jne    801a2b <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a58:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5b:	8a 00                	mov    (%eax),%al
  801a5d:	84 c0                	test   %al,%al
  801a5f:	74 5a                	je     801abb <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a61:	8b 45 14             	mov    0x14(%ebp),%eax
  801a64:	8b 00                	mov    (%eax),%eax
  801a66:	83 f8 0f             	cmp    $0xf,%eax
  801a69:	75 07                	jne    801a72 <strsplit+0x6c>
		{
			return 0;
  801a6b:	b8 00 00 00 00       	mov    $0x0,%eax
  801a70:	eb 66                	jmp    801ad8 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801a72:	8b 45 14             	mov    0x14(%ebp),%eax
  801a75:	8b 00                	mov    (%eax),%eax
  801a77:	8d 48 01             	lea    0x1(%eax),%ecx
  801a7a:	8b 55 14             	mov    0x14(%ebp),%edx
  801a7d:	89 0a                	mov    %ecx,(%edx)
  801a7f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a86:	8b 45 10             	mov    0x10(%ebp),%eax
  801a89:	01 c2                	add    %eax,%edx
  801a8b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8e:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801a90:	eb 03                	jmp    801a95 <strsplit+0x8f>
			string++;
  801a92:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801a95:	8b 45 08             	mov    0x8(%ebp),%eax
  801a98:	8a 00                	mov    (%eax),%al
  801a9a:	84 c0                	test   %al,%al
  801a9c:	74 8b                	je     801a29 <strsplit+0x23>
  801a9e:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa1:	8a 00                	mov    (%eax),%al
  801aa3:	0f be c0             	movsbl %al,%eax
  801aa6:	50                   	push   %eax
  801aa7:	ff 75 0c             	pushl  0xc(%ebp)
  801aaa:	e8 25 fa ff ff       	call   8014d4 <strchr>
  801aaf:	83 c4 08             	add    $0x8,%esp
  801ab2:	85 c0                	test   %eax,%eax
  801ab4:	74 dc                	je     801a92 <strsplit+0x8c>
			string++;
	}
  801ab6:	e9 6e ff ff ff       	jmp    801a29 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801abb:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801abc:	8b 45 14             	mov    0x14(%ebp),%eax
  801abf:	8b 00                	mov    (%eax),%eax
  801ac1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ac8:	8b 45 10             	mov    0x10(%ebp),%eax
  801acb:	01 d0                	add    %edx,%eax
  801acd:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801ad3:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801ad8:	c9                   	leave  
  801ad9:	c3                   	ret    

00801ada <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801ada:	55                   	push   %ebp
  801adb:	89 e5                	mov    %esp,%ebp
  801add:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801ae0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801ae6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801aed:	eb 4a                	jmp    801b39 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801aef:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801af2:	8b 45 08             	mov    0x8(%ebp),%eax
  801af5:	01 c2                	add    %eax,%edx
  801af7:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801afa:	8b 45 0c             	mov    0xc(%ebp),%eax
  801afd:	01 c8                	add    %ecx,%eax
  801aff:	8a 00                	mov    (%eax),%al
  801b01:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b03:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b06:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b09:	01 d0                	add    %edx,%eax
  801b0b:	8a 00                	mov    (%eax),%al
  801b0d:	3c 40                	cmp    $0x40,%al
  801b0f:	7e 25                	jle    801b36 <str2lower+0x5c>
  801b11:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b14:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b17:	01 d0                	add    %edx,%eax
  801b19:	8a 00                	mov    (%eax),%al
  801b1b:	3c 5a                	cmp    $0x5a,%al
  801b1d:	7f 17                	jg     801b36 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b1f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b22:	8b 45 08             	mov    0x8(%ebp),%eax
  801b25:	01 d0                	add    %edx,%eax
  801b27:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b2a:	8b 55 08             	mov    0x8(%ebp),%edx
  801b2d:	01 ca                	add    %ecx,%edx
  801b2f:	8a 12                	mov    (%edx),%dl
  801b31:	83 c2 20             	add    $0x20,%edx
  801b34:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b36:	ff 45 fc             	incl   -0x4(%ebp)
  801b39:	ff 75 0c             	pushl  0xc(%ebp)
  801b3c:	e8 01 f8 ff ff       	call   801342 <strlen>
  801b41:	83 c4 04             	add    $0x4,%esp
  801b44:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b47:	7f a6                	jg     801aef <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b49:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b4c:	c9                   	leave  
  801b4d:	c3                   	ret    

00801b4e <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b4e:	55                   	push   %ebp
  801b4f:	89 e5                	mov    %esp,%ebp
  801b51:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801b54:	a1 10 40 80 00       	mov    0x804010,%eax
  801b59:	85 c0                	test   %eax,%eax
  801b5b:	74 2d                	je     801b8a <uheap_init+0x3c>
	{
		buddy_init();
  801b5d:	e8 42 0c 00 00       	call   8027a4 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b62:	e8 ec 0a 00 00       	call   802653 <sys_get_uheap_strategy>
  801b67:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801b6c:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801b73:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801b76:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801b7d:	00 00 80 
		__firstTimeFlag = 0;
  801b80:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801b87:	00 00 00 
	}
}
  801b8a:	90                   	nop
  801b8b:	c9                   	leave  
  801b8c:	c3                   	ret    

00801b8d <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801b8d:	55                   	push   %ebp
  801b8e:	89 e5                	mov    %esp,%ebp
  801b90:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801b93:	8b 45 08             	mov    0x8(%ebp),%eax
  801b96:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801b99:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b9c:	05 00 00 00 80       	add    $0x80000000,%eax
  801ba1:	c1 e8 0c             	shr    $0xc,%eax
  801ba4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801ba7:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801baa:	c9                   	leave  
  801bab:	c3                   	ret    

00801bac <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801bac:	55                   	push   %ebp
  801bad:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801baf:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb2:	05 00 00 08 00       	add    $0x80000,%eax
  801bb7:	c1 e0 0c             	shl    $0xc,%eax
}
  801bba:	5d                   	pop    %ebp
  801bbb:	c3                   	ret    

00801bbc <uremgap>:

void uremgap(uint32 curgap)
{
  801bbc:	55                   	push   %ebp
  801bbd:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801bbf:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc2:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801bc9:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801bce:	74 1d                	je     801bed <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801bd0:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd3:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801bda:	8b 55 08             	mov    0x8(%ebp),%edx
  801bdd:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801be4:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801beb:	eb 0f                	jmp    801bfc <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801bed:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf0:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801bf7:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801bfc:	8b 45 08             	mov    0x8(%ebp),%eax
  801bff:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c06:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c0b:	74 1d                	je     801c2a <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801c0d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c10:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c17:	8b 55 08             	mov    0x8(%ebp),%edx
  801c1a:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801c21:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801c28:	eb 0f                	jmp    801c39 <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801c2a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c2d:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801c34:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801c39:	8b 45 08             	mov    0x8(%ebp),%eax
  801c3c:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801c43:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801c47:	8b 45 08             	mov    0x8(%ebp),%eax
  801c4a:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801c51:	00 00 00 a0 
}
  801c55:	90                   	nop
  801c56:	5d                   	pop    %ebp
  801c57:	c3                   	ret    

00801c58 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801c58:	55                   	push   %ebp
  801c59:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801c5b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c5e:	8b 55 08             	mov    0x8(%ebp),%edx
  801c61:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801c68:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801c6f:	75 1a                	jne    801c8b <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801c71:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801c77:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c7a:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801c81:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c84:	a3 08 40 80 00       	mov    %eax,0x804008
  801c89:	eb 21                	jmp    801cac <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801c8b:	8b 45 08             	mov    0x8(%ebp),%eax
  801c8e:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801c95:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c98:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801c9f:	8b 45 08             	mov    0x8(%ebp),%eax
  801ca2:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ca5:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801cac:	8b 45 0c             	mov    0xc(%ebp),%eax
  801caf:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cb6:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cbb:	74 16                	je     801cd3 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801cbd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cc0:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cc7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cca:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801cd1:	eb 08                	jmp    801cdb <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801cd3:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cd6:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801cdb:	90                   	nop
  801cdc:	5d                   	pop    %ebp
  801cdd:	c3                   	ret    

00801cde <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801cde:	55                   	push   %ebp
  801cdf:	89 e5                	mov    %esp,%ebp
  801ce1:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801ce4:	83 ec 0c             	sub    $0xc,%esp
  801ce7:	68 00 10 00 00       	push   $0x1000
  801cec:	e8 6a 00 00 00       	call   801d5b <malloc>
  801cf1:	83 c4 10             	add    $0x10,%esp
  801cf4:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801cf7:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801cfb:	75 07                	jne    801d04 <create_buddy_space+0x26>
  801cfd:	b8 00 00 00 00       	mov    $0x0,%eax
  801d02:	eb 22                	jmp    801d26 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801d04:	83 ec 0c             	sub    $0xc,%esp
  801d07:	ff 75 f4             	pushl  -0xc(%ebp)
  801d0a:	e8 7e fe ff ff       	call   801b8d <ugetindex>
  801d0f:	83 c4 10             	add    $0x10,%esp
  801d12:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801d15:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d18:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801d1f:	01 00 00 00 
	return va;
  801d23:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d26:	c9                   	leave  
  801d27:	c3                   	ret    

00801d28 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801d28:	55                   	push   %ebp
  801d29:	89 e5                	mov    %esp,%ebp
  801d2b:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801d2e:	ff 75 08             	pushl  0x8(%ebp)
  801d31:	e8 57 fe ff ff       	call   801b8d <ugetindex>
  801d36:	83 c4 04             	add    $0x4,%esp
  801d39:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801d3c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d3f:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801d46:	00 00 00 00 
	free(va);
  801d4a:	83 ec 0c             	sub    $0xc,%esp
  801d4d:	ff 75 08             	pushl  0x8(%ebp)
  801d50:	e8 4c 02 00 00       	call   801fa1 <free>
  801d55:	83 c4 10             	add    $0x10,%esp
}
  801d58:	90                   	nop
  801d59:	c9                   	leave  
  801d5a:	c3                   	ret    

00801d5b <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801d5b:	55                   	push   %ebp
  801d5c:	89 e5                	mov    %esp,%ebp
  801d5e:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d61:	e8 e8 fd ff ff       	call   801b4e <uheap_init>
	if (size == 0) return NULL ;
  801d66:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d6a:	75 0a                	jne    801d76 <malloc+0x1b>
  801d6c:	b8 00 00 00 00       	mov    $0x0,%eax
  801d71:	e9 29 02 00 00       	jmp    801f9f <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801d76:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801d7d:	77 13                	ja     801d92 <malloc+0x37>
  801d7f:	83 ec 0c             	sub    $0xc,%esp
  801d82:	ff 75 08             	pushl  0x8(%ebp)
  801d85:	e8 d4 0a 00 00       	call   80285e <alloc_block>
  801d8a:	83 c4 10             	add    $0x10,%esp
  801d8d:	e9 0d 02 00 00       	jmp    801f9f <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801d92:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801d99:	76 0a                	jbe    801da5 <malloc+0x4a>
  801d9b:	b8 00 00 00 00       	mov    $0x0,%eax
  801da0:	e9 fa 01 00 00       	jmp    801f9f <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801da5:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801dac:	8b 55 08             	mov    0x8(%ebp),%edx
  801daf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801db2:	01 d0                	add    %edx,%eax
  801db4:	48                   	dec    %eax
  801db5:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801db8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dbb:	ba 00 00 00 00       	mov    $0x0,%edx
  801dc0:	f7 75 ec             	divl   -0x14(%ebp)
  801dc3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dc6:	29 d0                	sub    %edx,%eax
  801dc8:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801dcb:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801dd2:	a1 08 40 80 00       	mov    0x804008,%eax
  801dd7:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801dda:	eb 4b                	jmp    801e27 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801ddc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801ddf:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801de6:	3b 45 08             	cmp    0x8(%ebp),%eax
  801de9:	75 08                	jne    801df3 <malloc+0x98>
			mx = cur;
  801deb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801dee:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801df1:	eb 3d                	jmp    801e30 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801df3:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801dfa:	74 18                	je     801e14 <malloc+0xb9>
  801dfc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801dff:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801e06:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e09:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e10:	39 c2                	cmp    %eax,%edx
  801e12:	73 06                	jae    801e1a <malloc+0xbf>
  801e14:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e17:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e1a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e1d:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801e24:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e27:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801e2e:	75 ac                	jne    801ddc <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801e30:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e37:	0f 84 a3 00 00 00    	je     801ee0 <malloc+0x185>
  801e3d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e40:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e47:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e4a:	0f 86 90 00 00 00    	jbe    801ee0 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801e50:	83 ec 0c             	sub    $0xc,%esp
  801e53:	ff 75 f0             	pushl  -0x10(%ebp)
  801e56:	e8 51 fd ff ff       	call   801bac <ugetaddr>
  801e5b:	83 c4 10             	add    $0x10,%esp
  801e5e:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801e61:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e64:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e6b:	2b 45 08             	sub    0x8(%ebp),%eax
  801e6e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801e71:	8b 45 08             	mov    0x8(%ebp),%eax
  801e74:	c1 e8 0c             	shr    $0xc,%eax
  801e77:	89 c2                	mov    %eax,%edx
  801e79:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e7c:	01 d0                	add    %edx,%eax
  801e7e:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801e81:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e84:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801e8b:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801e8e:	83 ec 0c             	sub    $0xc,%esp
  801e91:	ff 75 f0             	pushl  -0x10(%ebp)
  801e94:	e8 23 fd ff ff       	call   801bbc <uremgap>
  801e99:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801e9c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e9f:	8b 55 08             	mov    0x8(%ebp),%edx
  801ea2:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801ea9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801eac:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801eaf:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801eb6:	83 ec 08             	sub    $0x8,%esp
  801eb9:	ff 75 dc             	pushl  -0x24(%ebp)
  801ebc:	ff 75 d8             	pushl  -0x28(%ebp)
  801ebf:	e8 94 fd ff ff       	call   801c58 <uaddgap>
  801ec4:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801ec7:	83 ec 08             	sub    $0x8,%esp
  801eca:	ff 75 08             	pushl  0x8(%ebp)
  801ecd:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ed0:	e8 b3 08 00 00       	call   802788 <sys_allocate_user_mem>
  801ed5:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801ed8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801edb:	e9 bf 00 00 00       	jmp    801f9f <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801ee0:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801ee7:	74 51                	je     801f3a <malloc+0x1df>
  801ee9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eec:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ef3:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ef6:	75 42                	jne    801f3a <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801ef8:	83 ec 0c             	sub    $0xc,%esp
  801efb:	ff 75 f0             	pushl  -0x10(%ebp)
  801efe:	e8 a9 fc ff ff       	call   801bac <ugetaddr>
  801f03:	83 c4 10             	add    $0x10,%esp
  801f06:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801f09:	83 ec 0c             	sub    $0xc,%esp
  801f0c:	ff 75 f0             	pushl  -0x10(%ebp)
  801f0f:	e8 a8 fc ff ff       	call   801bbc <uremgap>
  801f14:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f17:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f1a:	8b 55 08             	mov    0x8(%ebp),%edx
  801f1d:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801f24:	83 ec 08             	sub    $0x8,%esp
  801f27:	ff 75 08             	pushl  0x8(%ebp)
  801f2a:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f2d:	e8 56 08 00 00       	call   802788 <sys_allocate_user_mem>
  801f32:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f35:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f38:	eb 65                	jmp    801f9f <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801f3a:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801f3f:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f44:	29 c2                	sub    %eax,%edx
  801f46:	89 d0                	mov    %edx,%eax
  801f48:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f4b:	73 07                	jae    801f54 <malloc+0x1f9>
  801f4d:	b8 00 00 00 00       	mov    $0x0,%eax
  801f52:	eb 4b                	jmp    801f9f <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801f54:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801f59:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801f5c:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801f5f:	83 ec 0c             	sub    $0xc,%esp
  801f62:	50                   	push   %eax
  801f63:	e8 25 fc ff ff       	call   801b8d <ugetindex>
  801f68:	83 c4 10             	add    $0x10,%esp
  801f6b:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801f6e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f71:	8b 55 08             	mov    0x8(%ebp),%edx
  801f74:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  801f7b:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  801f81:	8b 45 08             	mov    0x8(%ebp),%eax
  801f84:	01 d0                	add    %edx,%eax
  801f86:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801f8b:	83 ec 08             	sub    $0x8,%esp
  801f8e:	ff 75 08             	pushl  0x8(%ebp)
  801f91:	ff 75 d0             	pushl  -0x30(%ebp)
  801f94:	e8 ef 07 00 00       	call   802788 <sys_allocate_user_mem>
  801f99:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f9c:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801f9f:	c9                   	leave  
  801fa0:	c3                   	ret    

00801fa1 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801fa1:	55                   	push   %ebp
  801fa2:	89 e5                	mov    %esp,%ebp
  801fa4:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801fa7:	8b 45 08             	mov    0x8(%ebp),%eax
  801faa:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801fad:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fb0:	85 c0                	test   %eax,%eax
  801fb2:	0f 89 fd 01 00 00    	jns    8021b5 <free+0x214>
  801fb8:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801fbd:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801fc0:	0f 83 ef 01 00 00    	jae    8021b5 <free+0x214>
  801fc6:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801fca:	0f 84 e5 01 00 00    	je     8021b5 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801fd0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fd3:	50                   	push   %eax
  801fd4:	e8 b4 fb ff ff       	call   801b8d <ugetindex>
  801fd9:	83 c4 04             	add    $0x4,%esp
  801fdc:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801fdf:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801fe2:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  801fe9:	85 c0                	test   %eax,%eax
  801feb:	74 13                	je     802000 <free+0x5f>
		free_block(virtual_address);
  801fed:	83 ec 0c             	sub    $0xc,%esp
  801ff0:	ff 75 08             	pushl  0x8(%ebp)
  801ff3:	e8 1c 0d 00 00       	call   802d14 <free_block>
  801ff8:	83 c4 10             	add    $0x10,%esp
		return;
  801ffb:	e9 b9 01 00 00       	jmp    8021b9 <free+0x218>
	}
	uint32 size = usz[index];
  802000:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802003:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80200a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80200d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802010:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802013:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80201a:	a1 08 40 80 00       	mov    0x804008,%eax
  80201f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802022:	eb 1b                	jmp    80203f <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802024:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802027:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80202a:	73 1e                	jae    80204a <free+0xa9>
  80202c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80202f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802032:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802035:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80203c:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80203f:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802046:	75 dc                	jne    802024 <free+0x83>
  802048:	eb 01                	jmp    80204b <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80204a:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80204b:	83 ec 08             	sub    $0x8,%esp
  80204e:	ff 75 e0             	pushl  -0x20(%ebp)
  802051:	ff 75 f0             	pushl  -0x10(%ebp)
  802054:	e8 ff fb ff ff       	call   801c58 <uaddgap>
  802059:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80205c:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80205f:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802066:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  802069:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80206c:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  802073:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802076:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80207d:	74 55                	je     8020d4 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  80207f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802082:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802089:	c1 e8 0c             	shr    $0xc,%eax
  80208c:	89 c2                	mov    %eax,%edx
  80208e:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802091:	01 d0                	add    %edx,%eax
  802093:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802096:	75 3c                	jne    8020d4 <free+0x133>
			usz[cur] += usz[nxt];
  802098:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80209b:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8020a2:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020a5:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020ac:	01 c2                	add    %eax,%edx
  8020ae:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020b1:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  8020b8:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020bb:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8020c2:	00 00 00 00 
			uremgap(nxt);
  8020c6:	83 ec 0c             	sub    $0xc,%esp
  8020c9:	ff 75 dc             	pushl  -0x24(%ebp)
  8020cc:	e8 eb fa ff ff       	call   801bbc <uremgap>
  8020d1:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8020d4:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8020db:	74 5b                	je     802138 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8020dd:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020e0:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020e7:	c1 e8 0c             	shr    $0xc,%eax
  8020ea:	89 c2                	mov    %eax,%edx
  8020ec:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020ef:	01 d0                	add    %edx,%eax
  8020f1:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8020f4:	75 42                	jne    802138 <free+0x197>
			usz[prv] += usz[cur];
  8020f6:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020f9:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802100:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802103:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80210a:	01 c2                	add    %eax,%edx
  80210c:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80210f:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  802116:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802119:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802120:	00 00 00 00 
			uremgap(cur);
  802124:	83 ec 0c             	sub    $0xc,%esp
  802127:	ff 75 e0             	pushl  -0x20(%ebp)
  80212a:	e8 8d fa ff ff       	call   801bbc <uremgap>
  80212f:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802132:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802135:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802138:	83 ec 08             	sub    $0x8,%esp
  80213b:	ff 75 e4             	pushl  -0x1c(%ebp)
  80213e:	ff 75 ec             	pushl  -0x14(%ebp)
  802141:	e8 26 06 00 00       	call   80276c <sys_free_user_mem>
  802146:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  802149:	eb 5c                	jmp    8021a7 <free+0x206>
		uint32 tmp = ULastGap;
  80214b:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802150:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802153:	83 ec 0c             	sub    $0xc,%esp
  802156:	ff 75 d4             	pushl  -0x2c(%ebp)
  802159:	e8 4e fa ff ff       	call   801bac <ugetaddr>
  80215e:	83 c4 10             	add    $0x10,%esp
  802161:	89 c2                	mov    %eax,%edx
  802163:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802166:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80216d:	01 c2                	add    %eax,%edx
  80216f:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802174:	39 c2                	cmp    %eax,%edx
  802176:	75 40                	jne    8021b8 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802178:	83 ec 0c             	sub    $0xc,%esp
  80217b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80217e:	e8 29 fa ff ff       	call   801bac <ugetaddr>
  802183:	83 c4 10             	add    $0x10,%esp
  802186:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  80218b:	83 ec 0c             	sub    $0xc,%esp
  80218e:	ff 75 d4             	pushl  -0x2c(%ebp)
  802191:	e8 26 fa ff ff       	call   801bbc <uremgap>
  802196:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  802199:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80219c:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8021a3:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8021a7:	a1 0c 40 80 00       	mov    0x80400c,%eax
  8021ac:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8021b1:	75 98                	jne    80214b <free+0x1aa>
  8021b3:	eb 04                	jmp    8021b9 <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8021b5:	90                   	nop
  8021b6:	eb 01                	jmp    8021b9 <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8021b8:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8021b9:	c9                   	leave  
  8021ba:	c3                   	ret    

008021bb <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8021bb:	55                   	push   %ebp
  8021bc:	89 e5                	mov    %esp,%ebp
  8021be:	83 ec 18             	sub    $0x18,%esp
  8021c1:	8b 45 10             	mov    0x10(%ebp),%eax
  8021c4:	88 45 f4             	mov    %al,-0xc(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8021c7:	e8 82 f9 ff ff       	call   801b4e <uheap_init>
	if (size == 0) return NULL ;
  8021cc:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8021d0:	75 07                	jne    8021d9 <smalloc+0x1e>
  8021d2:	b8 00 00 00 00       	mov    $0x0,%eax
  8021d7:	eb 17                	jmp    8021f0 <smalloc+0x35>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [3] smalloc
	//Your code is here
	//Comment the following line
	panic("smalloc() is not implemented yet...!!");
  8021d9:	83 ec 04             	sub    $0x4,%esp
  8021dc:	68 88 3a 80 00       	push   $0x803a88
  8021e1:	68 e4 00 00 00       	push   $0xe4
  8021e6:	68 ae 3a 80 00       	push   $0x803aae
  8021eb:	e8 ab e7 ff ff       	call   80099b <_panic>
}
  8021f0:	c9                   	leave  
  8021f1:	c3                   	ret    

008021f2 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  8021f2:	55                   	push   %ebp
  8021f3:	89 e5                	mov    %esp,%ebp
  8021f5:	83 ec 08             	sub    $0x8,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8021f8:	e8 51 f9 ff ff       	call   801b4e <uheap_init>
	//==============================================================

	//TODO: [PROJECT'26.IM#6] SHARED MEMORY - [5] sget
	//Your code is here
	//Comment the following line
	panic("sget() is not implemented yet...!!");
  8021fd:	83 ec 04             	sub    $0x4,%esp
  802200:	68 bc 3a 80 00       	push   $0x803abc
  802205:	68 f4 00 00 00       	push   $0xf4
  80220a:	68 ae 3a 80 00       	push   $0x803aae
  80220f:	e8 87 e7 ff ff       	call   80099b <_panic>

00802214 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802214:	55                   	push   %ebp
  802215:	89 e5                	mov    %esp,%ebp
  802217:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  80221a:	83 ec 04             	sub    $0x4,%esp
  80221d:	68 e0 3a 80 00       	push   $0x803ae0
  802222:	68 03 01 00 00       	push   $0x103
  802227:	68 ae 3a 80 00       	push   $0x803aae
  80222c:	e8 6a e7 ff ff       	call   80099b <_panic>

00802231 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802231:	55                   	push   %ebp
  802232:	89 e5                	mov    %esp,%ebp
  802234:	57                   	push   %edi
  802235:	56                   	push   %esi
  802236:	53                   	push   %ebx
  802237:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  80223a:	8b 45 08             	mov    0x8(%ebp),%eax
  80223d:	8b 55 0c             	mov    0xc(%ebp),%edx
  802240:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802243:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802246:	8b 7d 18             	mov    0x18(%ebp),%edi
  802249:	8b 75 1c             	mov    0x1c(%ebp),%esi
  80224c:	cd 30                	int    $0x30
  80224e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802251:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802254:	83 c4 10             	add    $0x10,%esp
  802257:	5b                   	pop    %ebx
  802258:	5e                   	pop    %esi
  802259:	5f                   	pop    %edi
  80225a:	5d                   	pop    %ebp
  80225b:	c3                   	ret    

0080225c <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80225c:	55                   	push   %ebp
  80225d:	89 e5                	mov    %esp,%ebp
  80225f:	83 ec 04             	sub    $0x4,%esp
  802262:	8b 45 10             	mov    0x10(%ebp),%eax
  802265:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  802268:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80226b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80226f:	8b 45 08             	mov    0x8(%ebp),%eax
  802272:	6a 00                	push   $0x0
  802274:	51                   	push   %ecx
  802275:	52                   	push   %edx
  802276:	ff 75 0c             	pushl  0xc(%ebp)
  802279:	50                   	push   %eax
  80227a:	6a 00                	push   $0x0
  80227c:	e8 b0 ff ff ff       	call   802231 <syscall>
  802281:	83 c4 18             	add    $0x18,%esp
}
  802284:	90                   	nop
  802285:	c9                   	leave  
  802286:	c3                   	ret    

00802287 <sys_cgetc>:

int
sys_cgetc(void)
{
  802287:	55                   	push   %ebp
  802288:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80228a:	6a 00                	push   $0x0
  80228c:	6a 00                	push   $0x0
  80228e:	6a 00                	push   $0x0
  802290:	6a 00                	push   $0x0
  802292:	6a 00                	push   $0x0
  802294:	6a 02                	push   $0x2
  802296:	e8 96 ff ff ff       	call   802231 <syscall>
  80229b:	83 c4 18             	add    $0x18,%esp
}
  80229e:	c9                   	leave  
  80229f:	c3                   	ret    

008022a0 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8022a0:	55                   	push   %ebp
  8022a1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8022a3:	6a 00                	push   $0x0
  8022a5:	6a 00                	push   $0x0
  8022a7:	6a 00                	push   $0x0
  8022a9:	6a 00                	push   $0x0
  8022ab:	6a 00                	push   $0x0
  8022ad:	6a 03                	push   $0x3
  8022af:	e8 7d ff ff ff       	call   802231 <syscall>
  8022b4:	83 c4 18             	add    $0x18,%esp
}
  8022b7:	90                   	nop
  8022b8:	c9                   	leave  
  8022b9:	c3                   	ret    

008022ba <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8022ba:	55                   	push   %ebp
  8022bb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8022bd:	6a 00                	push   $0x0
  8022bf:	6a 00                	push   $0x0
  8022c1:	6a 00                	push   $0x0
  8022c3:	6a 00                	push   $0x0
  8022c5:	6a 00                	push   $0x0
  8022c7:	6a 04                	push   $0x4
  8022c9:	e8 63 ff ff ff       	call   802231 <syscall>
  8022ce:	83 c4 18             	add    $0x18,%esp
}
  8022d1:	90                   	nop
  8022d2:	c9                   	leave  
  8022d3:	c3                   	ret    

008022d4 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8022d4:	55                   	push   %ebp
  8022d5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8022d7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8022da:	8b 45 08             	mov    0x8(%ebp),%eax
  8022dd:	6a 00                	push   $0x0
  8022df:	6a 00                	push   $0x0
  8022e1:	6a 00                	push   $0x0
  8022e3:	52                   	push   %edx
  8022e4:	50                   	push   %eax
  8022e5:	6a 08                	push   $0x8
  8022e7:	e8 45 ff ff ff       	call   802231 <syscall>
  8022ec:	83 c4 18             	add    $0x18,%esp
}
  8022ef:	c9                   	leave  
  8022f0:	c3                   	ret    

008022f1 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8022f1:	55                   	push   %ebp
  8022f2:	89 e5                	mov    %esp,%ebp
  8022f4:	56                   	push   %esi
  8022f5:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8022f6:	8b 75 18             	mov    0x18(%ebp),%esi
  8022f9:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8022fc:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8022ff:	8b 55 0c             	mov    0xc(%ebp),%edx
  802302:	8b 45 08             	mov    0x8(%ebp),%eax
  802305:	56                   	push   %esi
  802306:	53                   	push   %ebx
  802307:	51                   	push   %ecx
  802308:	52                   	push   %edx
  802309:	50                   	push   %eax
  80230a:	6a 09                	push   $0x9
  80230c:	e8 20 ff ff ff       	call   802231 <syscall>
  802311:	83 c4 18             	add    $0x18,%esp
}
  802314:	8d 65 f8             	lea    -0x8(%ebp),%esp
  802317:	5b                   	pop    %ebx
  802318:	5e                   	pop    %esi
  802319:	5d                   	pop    %ebp
  80231a:	c3                   	ret    

0080231b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  80231b:	55                   	push   %ebp
  80231c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  80231e:	6a 00                	push   $0x0
  802320:	6a 00                	push   $0x0
  802322:	6a 00                	push   $0x0
  802324:	6a 00                	push   $0x0
  802326:	ff 75 08             	pushl  0x8(%ebp)
  802329:	6a 0a                	push   $0xa
  80232b:	e8 01 ff ff ff       	call   802231 <syscall>
  802330:	83 c4 18             	add    $0x18,%esp
}
  802333:	c9                   	leave  
  802334:	c3                   	ret    

00802335 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  802335:	55                   	push   %ebp
  802336:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  802338:	6a 00                	push   $0x0
  80233a:	6a 00                	push   $0x0
  80233c:	6a 00                	push   $0x0
  80233e:	ff 75 0c             	pushl  0xc(%ebp)
  802341:	ff 75 08             	pushl  0x8(%ebp)
  802344:	6a 0b                	push   $0xb
  802346:	e8 e6 fe ff ff       	call   802231 <syscall>
  80234b:	83 c4 18             	add    $0x18,%esp
}
  80234e:	c9                   	leave  
  80234f:	c3                   	ret    

00802350 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802350:	55                   	push   %ebp
  802351:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802353:	6a 00                	push   $0x0
  802355:	6a 00                	push   $0x0
  802357:	6a 00                	push   $0x0
  802359:	6a 00                	push   $0x0
  80235b:	6a 00                	push   $0x0
  80235d:	6a 0c                	push   $0xc
  80235f:	e8 cd fe ff ff       	call   802231 <syscall>
  802364:	83 c4 18             	add    $0x18,%esp
}
  802367:	c9                   	leave  
  802368:	c3                   	ret    

00802369 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802369:	55                   	push   %ebp
  80236a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80236c:	6a 00                	push   $0x0
  80236e:	6a 00                	push   $0x0
  802370:	6a 00                	push   $0x0
  802372:	6a 00                	push   $0x0
  802374:	6a 00                	push   $0x0
  802376:	6a 0d                	push   $0xd
  802378:	e8 b4 fe ff ff       	call   802231 <syscall>
  80237d:	83 c4 18             	add    $0x18,%esp
}
  802380:	c9                   	leave  
  802381:	c3                   	ret    

00802382 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802382:	55                   	push   %ebp
  802383:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802385:	6a 00                	push   $0x0
  802387:	6a 00                	push   $0x0
  802389:	6a 00                	push   $0x0
  80238b:	6a 00                	push   $0x0
  80238d:	6a 00                	push   $0x0
  80238f:	6a 0e                	push   $0xe
  802391:	e8 9b fe ff ff       	call   802231 <syscall>
  802396:	83 c4 18             	add    $0x18,%esp
}
  802399:	c9                   	leave  
  80239a:	c3                   	ret    

0080239b <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80239b:	55                   	push   %ebp
  80239c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  80239e:	6a 00                	push   $0x0
  8023a0:	6a 00                	push   $0x0
  8023a2:	6a 00                	push   $0x0
  8023a4:	6a 00                	push   $0x0
  8023a6:	6a 00                	push   $0x0
  8023a8:	6a 0f                	push   $0xf
  8023aa:	e8 82 fe ff ff       	call   802231 <syscall>
  8023af:	83 c4 18             	add    $0x18,%esp
}
  8023b2:	c9                   	leave  
  8023b3:	c3                   	ret    

008023b4 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8023b4:	55                   	push   %ebp
  8023b5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8023b7:	6a 00                	push   $0x0
  8023b9:	6a 00                	push   $0x0
  8023bb:	6a 00                	push   $0x0
  8023bd:	6a 00                	push   $0x0
  8023bf:	ff 75 08             	pushl  0x8(%ebp)
  8023c2:	6a 10                	push   $0x10
  8023c4:	e8 68 fe ff ff       	call   802231 <syscall>
  8023c9:	83 c4 18             	add    $0x18,%esp
}
  8023cc:	c9                   	leave  
  8023cd:	c3                   	ret    

008023ce <sys_scarce_memory>:

void sys_scarce_memory()
{
  8023ce:	55                   	push   %ebp
  8023cf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8023d1:	6a 00                	push   $0x0
  8023d3:	6a 00                	push   $0x0
  8023d5:	6a 00                	push   $0x0
  8023d7:	6a 00                	push   $0x0
  8023d9:	6a 00                	push   $0x0
  8023db:	6a 11                	push   $0x11
  8023dd:	e8 4f fe ff ff       	call   802231 <syscall>
  8023e2:	83 c4 18             	add    $0x18,%esp
}
  8023e5:	90                   	nop
  8023e6:	c9                   	leave  
  8023e7:	c3                   	ret    

008023e8 <sys_cputc>:

void
sys_cputc(const char c)
{
  8023e8:	55                   	push   %ebp
  8023e9:	89 e5                	mov    %esp,%ebp
  8023eb:	83 ec 04             	sub    $0x4,%esp
  8023ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f1:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8023f4:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8023f8:	6a 00                	push   $0x0
  8023fa:	6a 00                	push   $0x0
  8023fc:	6a 00                	push   $0x0
  8023fe:	6a 00                	push   $0x0
  802400:	50                   	push   %eax
  802401:	6a 01                	push   $0x1
  802403:	e8 29 fe ff ff       	call   802231 <syscall>
  802408:	83 c4 18             	add    $0x18,%esp
}
  80240b:	90                   	nop
  80240c:	c9                   	leave  
  80240d:	c3                   	ret    

0080240e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  80240e:	55                   	push   %ebp
  80240f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802411:	6a 00                	push   $0x0
  802413:	6a 00                	push   $0x0
  802415:	6a 00                	push   $0x0
  802417:	6a 00                	push   $0x0
  802419:	6a 00                	push   $0x0
  80241b:	6a 14                	push   $0x14
  80241d:	e8 0f fe ff ff       	call   802231 <syscall>
  802422:	83 c4 18             	add    $0x18,%esp
}
  802425:	90                   	nop
  802426:	c9                   	leave  
  802427:	c3                   	ret    

00802428 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  802428:	55                   	push   %ebp
  802429:	89 e5                	mov    %esp,%ebp
  80242b:	83 ec 04             	sub    $0x4,%esp
  80242e:	8b 45 10             	mov    0x10(%ebp),%eax
  802431:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  802434:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802437:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  80243b:	8b 45 08             	mov    0x8(%ebp),%eax
  80243e:	6a 00                	push   $0x0
  802440:	51                   	push   %ecx
  802441:	52                   	push   %edx
  802442:	ff 75 0c             	pushl  0xc(%ebp)
  802445:	50                   	push   %eax
  802446:	6a 15                	push   $0x15
  802448:	e8 e4 fd ff ff       	call   802231 <syscall>
  80244d:	83 c4 18             	add    $0x18,%esp
}
  802450:	c9                   	leave  
  802451:	c3                   	ret    

00802452 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802452:	55                   	push   %ebp
  802453:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802455:	8b 55 10             	mov    0x10(%ebp),%edx
  802458:	8b 45 0c             	mov    0xc(%ebp),%eax
  80245b:	6a 00                	push   $0x0
  80245d:	6a 00                	push   $0x0
  80245f:	52                   	push   %edx
  802460:	50                   	push   %eax
  802461:	ff 75 08             	pushl  0x8(%ebp)
  802464:	6a 16                	push   $0x16
  802466:	e8 c6 fd ff ff       	call   802231 <syscall>
  80246b:	83 c4 18             	add    $0x18,%esp
}
  80246e:	c9                   	leave  
  80246f:	c3                   	ret    

00802470 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802470:	55                   	push   %ebp
  802471:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802473:	8b 55 0c             	mov    0xc(%ebp),%edx
  802476:	8b 45 08             	mov    0x8(%ebp),%eax
  802479:	6a 00                	push   $0x0
  80247b:	6a 00                	push   $0x0
  80247d:	6a 00                	push   $0x0
  80247f:	52                   	push   %edx
  802480:	50                   	push   %eax
  802481:	6a 17                	push   $0x17
  802483:	e8 a9 fd ff ff       	call   802231 <syscall>
  802488:	83 c4 18             	add    $0x18,%esp
}
  80248b:	c9                   	leave  
  80248c:	c3                   	ret    

0080248d <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  80248d:	55                   	push   %ebp
  80248e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802490:	8b 55 0c             	mov    0xc(%ebp),%edx
  802493:	8b 45 08             	mov    0x8(%ebp),%eax
  802496:	6a 00                	push   $0x0
  802498:	6a 00                	push   $0x0
  80249a:	6a 00                	push   $0x0
  80249c:	52                   	push   %edx
  80249d:	50                   	push   %eax
  80249e:	6a 18                	push   $0x18
  8024a0:	e8 8c fd ff ff       	call   802231 <syscall>
  8024a5:	83 c4 18             	add    $0x18,%esp
}
  8024a8:	c9                   	leave  
  8024a9:	c3                   	ret    

008024aa <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8024aa:	55                   	push   %ebp
  8024ab:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8024ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b0:	6a 00                	push   $0x0
  8024b2:	ff 75 14             	pushl  0x14(%ebp)
  8024b5:	ff 75 10             	pushl  0x10(%ebp)
  8024b8:	ff 75 0c             	pushl  0xc(%ebp)
  8024bb:	50                   	push   %eax
  8024bc:	6a 19                	push   $0x19
  8024be:	e8 6e fd ff ff       	call   802231 <syscall>
  8024c3:	83 c4 18             	add    $0x18,%esp
}
  8024c6:	c9                   	leave  
  8024c7:	c3                   	ret    

008024c8 <sys_run_env>:

void sys_run_env(int32 envId)
{
  8024c8:	55                   	push   %ebp
  8024c9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8024cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ce:	6a 00                	push   $0x0
  8024d0:	6a 00                	push   $0x0
  8024d2:	6a 00                	push   $0x0
  8024d4:	6a 00                	push   $0x0
  8024d6:	50                   	push   %eax
  8024d7:	6a 1a                	push   $0x1a
  8024d9:	e8 53 fd ff ff       	call   802231 <syscall>
  8024de:	83 c4 18             	add    $0x18,%esp
}
  8024e1:	90                   	nop
  8024e2:	c9                   	leave  
  8024e3:	c3                   	ret    

008024e4 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8024e4:	55                   	push   %ebp
  8024e5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8024e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8024ea:	6a 00                	push   $0x0
  8024ec:	6a 00                	push   $0x0
  8024ee:	6a 00                	push   $0x0
  8024f0:	6a 00                	push   $0x0
  8024f2:	50                   	push   %eax
  8024f3:	6a 1b                	push   $0x1b
  8024f5:	e8 37 fd ff ff       	call   802231 <syscall>
  8024fa:	83 c4 18             	add    $0x18,%esp
}
  8024fd:	c9                   	leave  
  8024fe:	c3                   	ret    

008024ff <sys_getenvid>:

int32 sys_getenvid(void)
{
  8024ff:	55                   	push   %ebp
  802500:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802502:	6a 00                	push   $0x0
  802504:	6a 00                	push   $0x0
  802506:	6a 00                	push   $0x0
  802508:	6a 00                	push   $0x0
  80250a:	6a 00                	push   $0x0
  80250c:	6a 05                	push   $0x5
  80250e:	e8 1e fd ff ff       	call   802231 <syscall>
  802513:	83 c4 18             	add    $0x18,%esp
}
  802516:	c9                   	leave  
  802517:	c3                   	ret    

00802518 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  802518:	55                   	push   %ebp
  802519:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  80251b:	6a 00                	push   $0x0
  80251d:	6a 00                	push   $0x0
  80251f:	6a 00                	push   $0x0
  802521:	6a 00                	push   $0x0
  802523:	6a 00                	push   $0x0
  802525:	6a 06                	push   $0x6
  802527:	e8 05 fd ff ff       	call   802231 <syscall>
  80252c:	83 c4 18             	add    $0x18,%esp
}
  80252f:	c9                   	leave  
  802530:	c3                   	ret    

00802531 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802531:	55                   	push   %ebp
  802532:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  802534:	6a 00                	push   $0x0
  802536:	6a 00                	push   $0x0
  802538:	6a 00                	push   $0x0
  80253a:	6a 00                	push   $0x0
  80253c:	6a 00                	push   $0x0
  80253e:	6a 07                	push   $0x7
  802540:	e8 ec fc ff ff       	call   802231 <syscall>
  802545:	83 c4 18             	add    $0x18,%esp
}
  802548:	c9                   	leave  
  802549:	c3                   	ret    

0080254a <sys_exit_env>:


void sys_exit_env(void)
{
  80254a:	55                   	push   %ebp
  80254b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  80254d:	6a 00                	push   $0x0
  80254f:	6a 00                	push   $0x0
  802551:	6a 00                	push   $0x0
  802553:	6a 00                	push   $0x0
  802555:	6a 00                	push   $0x0
  802557:	6a 1c                	push   $0x1c
  802559:	e8 d3 fc ff ff       	call   802231 <syscall>
  80255e:	83 c4 18             	add    $0x18,%esp
}
  802561:	90                   	nop
  802562:	c9                   	leave  
  802563:	c3                   	ret    

00802564 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802564:	55                   	push   %ebp
  802565:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  802567:	6a 00                	push   $0x0
  802569:	6a 00                	push   $0x0
  80256b:	ff 75 10             	pushl  0x10(%ebp)
  80256e:	ff 75 0c             	pushl  0xc(%ebp)
  802571:	ff 75 08             	pushl  0x8(%ebp)
  802574:	6a 13                	push   $0x13
  802576:	e8 b6 fc ff ff       	call   802231 <syscall>
  80257b:	83 c4 18             	add    $0x18,%esp
	return ;
  80257e:	90                   	nop
}
  80257f:	c9                   	leave  
  802580:	c3                   	ret    

00802581 <sys_rcr2>:
uint32 sys_rcr2()
{
  802581:	55                   	push   %ebp
  802582:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802584:	6a 00                	push   $0x0
  802586:	6a 00                	push   $0x0
  802588:	6a 00                	push   $0x0
  80258a:	6a 00                	push   $0x0
  80258c:	6a 00                	push   $0x0
  80258e:	6a 1e                	push   $0x1e
  802590:	e8 9c fc ff ff       	call   802231 <syscall>
  802595:	83 c4 18             	add    $0x18,%esp
}
  802598:	c9                   	leave  
  802599:	c3                   	ret    

0080259a <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80259a:	55                   	push   %ebp
  80259b:	89 e5                	mov    %esp,%ebp
  80259d:	83 ec 04             	sub    $0x4,%esp
  8025a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8025a6:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8025aa:	6a 00                	push   $0x0
  8025ac:	6a 00                	push   $0x0
  8025ae:	6a 00                	push   $0x0
  8025b0:	6a 00                	push   $0x0
  8025b2:	50                   	push   %eax
  8025b3:	6a 1f                	push   $0x1f
  8025b5:	e8 77 fc ff ff       	call   802231 <syscall>
  8025ba:	83 c4 18             	add    $0x18,%esp
	return ;
  8025bd:	90                   	nop
}
  8025be:	c9                   	leave  
  8025bf:	c3                   	ret    

008025c0 <rsttst>:
void rsttst()
{
  8025c0:	55                   	push   %ebp
  8025c1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8025c3:	6a 00                	push   $0x0
  8025c5:	6a 00                	push   $0x0
  8025c7:	6a 00                	push   $0x0
  8025c9:	6a 00                	push   $0x0
  8025cb:	6a 00                	push   $0x0
  8025cd:	6a 21                	push   $0x21
  8025cf:	e8 5d fc ff ff       	call   802231 <syscall>
  8025d4:	83 c4 18             	add    $0x18,%esp
	return ;
  8025d7:	90                   	nop
}
  8025d8:	c9                   	leave  
  8025d9:	c3                   	ret    

008025da <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8025da:	55                   	push   %ebp
  8025db:	89 e5                	mov    %esp,%ebp
  8025dd:	83 ec 04             	sub    $0x4,%esp
  8025e0:	8b 45 14             	mov    0x14(%ebp),%eax
  8025e3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8025e6:	8b 55 18             	mov    0x18(%ebp),%edx
  8025e9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025ed:	52                   	push   %edx
  8025ee:	50                   	push   %eax
  8025ef:	ff 75 10             	pushl  0x10(%ebp)
  8025f2:	ff 75 0c             	pushl  0xc(%ebp)
  8025f5:	ff 75 08             	pushl  0x8(%ebp)
  8025f8:	6a 20                	push   $0x20
  8025fa:	e8 32 fc ff ff       	call   802231 <syscall>
  8025ff:	83 c4 18             	add    $0x18,%esp
	return ;
  802602:	90                   	nop
}
  802603:	c9                   	leave  
  802604:	c3                   	ret    

00802605 <chktst>:
void chktst(uint32 n)
{
  802605:	55                   	push   %ebp
  802606:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  802608:	6a 00                	push   $0x0
  80260a:	6a 00                	push   $0x0
  80260c:	6a 00                	push   $0x0
  80260e:	6a 00                	push   $0x0
  802610:	ff 75 08             	pushl  0x8(%ebp)
  802613:	6a 22                	push   $0x22
  802615:	e8 17 fc ff ff       	call   802231 <syscall>
  80261a:	83 c4 18             	add    $0x18,%esp
	return ;
  80261d:	90                   	nop
}
  80261e:	c9                   	leave  
  80261f:	c3                   	ret    

00802620 <inctst>:

void inctst()
{
  802620:	55                   	push   %ebp
  802621:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  802623:	6a 00                	push   $0x0
  802625:	6a 00                	push   $0x0
  802627:	6a 00                	push   $0x0
  802629:	6a 00                	push   $0x0
  80262b:	6a 00                	push   $0x0
  80262d:	6a 23                	push   $0x23
  80262f:	e8 fd fb ff ff       	call   802231 <syscall>
  802634:	83 c4 18             	add    $0x18,%esp
	return ;
  802637:	90                   	nop
}
  802638:	c9                   	leave  
  802639:	c3                   	ret    

0080263a <gettst>:
uint32 gettst()
{
  80263a:	55                   	push   %ebp
  80263b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  80263d:	6a 00                	push   $0x0
  80263f:	6a 00                	push   $0x0
  802641:	6a 00                	push   $0x0
  802643:	6a 00                	push   $0x0
  802645:	6a 00                	push   $0x0
  802647:	6a 24                	push   $0x24
  802649:	e8 e3 fb ff ff       	call   802231 <syscall>
  80264e:	83 c4 18             	add    $0x18,%esp
}
  802651:	c9                   	leave  
  802652:	c3                   	ret    

00802653 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802653:	55                   	push   %ebp
  802654:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802656:	6a 00                	push   $0x0
  802658:	6a 00                	push   $0x0
  80265a:	6a 00                	push   $0x0
  80265c:	6a 00                	push   $0x0
  80265e:	6a 00                	push   $0x0
  802660:	6a 25                	push   $0x25
  802662:	e8 ca fb ff ff       	call   802231 <syscall>
  802667:	83 c4 18             	add    $0x18,%esp
  80266a:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  80266f:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  802674:	c9                   	leave  
  802675:	c3                   	ret    

00802676 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802676:	55                   	push   %ebp
  802677:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802679:	8b 45 08             	mov    0x8(%ebp),%eax
  80267c:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802681:	6a 00                	push   $0x0
  802683:	6a 00                	push   $0x0
  802685:	6a 00                	push   $0x0
  802687:	6a 00                	push   $0x0
  802689:	ff 75 08             	pushl  0x8(%ebp)
  80268c:	6a 26                	push   $0x26
  80268e:	e8 9e fb ff ff       	call   802231 <syscall>
  802693:	83 c4 18             	add    $0x18,%esp
	return ;
  802696:	90                   	nop
}
  802697:	c9                   	leave  
  802698:	c3                   	ret    

00802699 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802699:	55                   	push   %ebp
  80269a:	89 e5                	mov    %esp,%ebp
  80269c:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  80269d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8026a0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8026a3:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8026a9:	6a 00                	push   $0x0
  8026ab:	53                   	push   %ebx
  8026ac:	51                   	push   %ecx
  8026ad:	52                   	push   %edx
  8026ae:	50                   	push   %eax
  8026af:	6a 27                	push   $0x27
  8026b1:	e8 7b fb ff ff       	call   802231 <syscall>
  8026b6:	83 c4 18             	add    $0x18,%esp
}
  8026b9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8026bc:	c9                   	leave  
  8026bd:	c3                   	ret    

008026be <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8026be:	55                   	push   %ebp
  8026bf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8026c1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8026c7:	6a 00                	push   $0x0
  8026c9:	6a 00                	push   $0x0
  8026cb:	6a 00                	push   $0x0
  8026cd:	52                   	push   %edx
  8026ce:	50                   	push   %eax
  8026cf:	6a 28                	push   $0x28
  8026d1:	e8 5b fb ff ff       	call   802231 <syscall>
  8026d6:	83 c4 18             	add    $0x18,%esp
}
  8026d9:	c9                   	leave  
  8026da:	c3                   	ret    

008026db <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8026db:	55                   	push   %ebp
  8026dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8026de:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8026e1:	8b 55 0c             	mov    0xc(%ebp),%edx
  8026e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8026e7:	6a 00                	push   $0x0
  8026e9:	51                   	push   %ecx
  8026ea:	ff 75 10             	pushl  0x10(%ebp)
  8026ed:	52                   	push   %edx
  8026ee:	50                   	push   %eax
  8026ef:	6a 29                	push   $0x29
  8026f1:	e8 3b fb ff ff       	call   802231 <syscall>
  8026f6:	83 c4 18             	add    $0x18,%esp
}
  8026f9:	c9                   	leave  
  8026fa:	c3                   	ret    

008026fb <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8026fb:	55                   	push   %ebp
  8026fc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8026fe:	6a 00                	push   $0x0
  802700:	6a 00                	push   $0x0
  802702:	ff 75 10             	pushl  0x10(%ebp)
  802705:	ff 75 0c             	pushl  0xc(%ebp)
  802708:	ff 75 08             	pushl  0x8(%ebp)
  80270b:	6a 12                	push   $0x12
  80270d:	e8 1f fb ff ff       	call   802231 <syscall>
  802712:	83 c4 18             	add    $0x18,%esp
	return ;
  802715:	90                   	nop
}
  802716:	c9                   	leave  
  802717:	c3                   	ret    

00802718 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802718:	55                   	push   %ebp
  802719:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80271b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80271e:	8b 45 08             	mov    0x8(%ebp),%eax
  802721:	6a 00                	push   $0x0
  802723:	6a 00                	push   $0x0
  802725:	6a 00                	push   $0x0
  802727:	52                   	push   %edx
  802728:	50                   	push   %eax
  802729:	6a 2a                	push   $0x2a
  80272b:	e8 01 fb ff ff       	call   802231 <syscall>
  802730:	83 c4 18             	add    $0x18,%esp
	return;
  802733:	90                   	nop
}
  802734:	c9                   	leave  
  802735:	c3                   	ret    

00802736 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802736:	55                   	push   %ebp
  802737:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802739:	6a 00                	push   $0x0
  80273b:	6a 00                	push   $0x0
  80273d:	6a 00                	push   $0x0
  80273f:	6a 00                	push   $0x0
  802741:	6a 00                	push   $0x0
  802743:	6a 2b                	push   $0x2b
  802745:	e8 e7 fa ff ff       	call   802231 <syscall>
  80274a:	83 c4 18             	add    $0x18,%esp
}
  80274d:	c9                   	leave  
  80274e:	c3                   	ret    

0080274f <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80274f:	55                   	push   %ebp
  802750:	89 e5                	mov    %esp,%ebp
  802752:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802755:	83 ec 04             	sub    $0x4,%esp
  802758:	68 04 3b 80 00       	push   $0x803b04
  80275d:	68 0a 01 00 00       	push   $0x10a
  802762:	68 14 3b 80 00       	push   $0x803b14
  802767:	e8 2f e2 ff ff       	call   80099b <_panic>

0080276c <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80276c:	55                   	push   %ebp
  80276d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80276f:	6a 00                	push   $0x0
  802771:	6a 00                	push   $0x0
  802773:	6a 00                	push   $0x0
  802775:	ff 75 0c             	pushl  0xc(%ebp)
  802778:	ff 75 08             	pushl  0x8(%ebp)
  80277b:	6a 33                	push   $0x33
  80277d:	e8 af fa ff ff       	call   802231 <syscall>
  802782:	83 c4 18             	add    $0x18,%esp
	return;
  802785:	90                   	nop
}
  802786:	c9                   	leave  
  802787:	c3                   	ret    

00802788 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802788:	55                   	push   %ebp
  802789:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80278b:	6a 00                	push   $0x0
  80278d:	6a 00                	push   $0x0
  80278f:	6a 00                	push   $0x0
  802791:	ff 75 0c             	pushl  0xc(%ebp)
  802794:	ff 75 08             	pushl  0x8(%ebp)
  802797:	6a 34                	push   $0x34
  802799:	e8 93 fa ff ff       	call   802231 <syscall>
  80279e:	83 c4 18             	add    $0x18,%esp
	return ;
  8027a1:	90                   	nop
}
  8027a2:	c9                   	leave  
  8027a3:	c3                   	ret    

008027a4 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8027a4:	55                   	push   %ebp
  8027a5:	89 e5                	mov    %esp,%ebp
  8027a7:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8027aa:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8027b1:	eb 36                	jmp    8027e9 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8027b3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027b6:	c1 e0 04             	shl    $0x4,%eax
  8027b9:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8027be:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8027c4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027c7:	c1 e0 04             	shl    $0x4,%eax
  8027ca:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  8027cf:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8027d5:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8027d8:	c1 e0 04             	shl    $0x4,%eax
  8027db:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8027e0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8027e6:	ff 45 fc             	incl   -0x4(%ebp)
  8027e9:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8027ed:	7e c4                	jle    8027b3 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8027ef:	90                   	nop
  8027f0:	c9                   	leave  
  8027f1:	c3                   	ret    

008027f2 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8027f2:	55                   	push   %ebp
  8027f3:	89 e5                	mov    %esp,%ebp
  8027f5:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8027f8:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8027ff:	eb 24                	jmp    802825 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802801:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802804:	c1 e0 04             	shl    $0x4,%eax
  802807:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  80280c:	8b 00                	mov    (%eax),%eax
  80280e:	83 ec 04             	sub    $0x4,%esp
  802811:	50                   	push   %eax
  802812:	ff 75 f4             	pushl  -0xc(%ebp)
  802815:	68 24 3b 80 00       	push   $0x803b24
  80281a:	e8 4a e4 ff ff       	call   800c69 <cprintf>
  80281f:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802822:	ff 45 f4             	incl   -0xc(%ebp)
  802825:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802829:	7e d6                	jle    802801 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  80282b:	90                   	nop
  80282c:	c9                   	leave  
  80282d:	c3                   	ret    

0080282e <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  80282e:	55                   	push   %ebp
  80282f:	89 e5                	mov    %esp,%ebp
  802831:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  802834:	8b 45 08             	mov    0x8(%ebp),%eax
  802837:	83 e8 0a             	sub    $0xa,%eax
  80283a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  80283d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802840:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  802843:	8b 45 f8             	mov    -0x8(%ebp),%eax
  802846:	8a 00                	mov    (%eax),%al
  802848:	0f b6 c0             	movzbl %al,%eax
  80284b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  80284e:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802851:	ba 01 00 00 00       	mov    $0x1,%edx
  802856:	88 c1                	mov    %al,%cl
  802858:	d3 e2                	shl    %cl,%edx
  80285a:	89 d0                	mov    %edx,%eax

}
  80285c:	c9                   	leave  
  80285d:	c3                   	ret    

0080285e <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  80285e:	55                   	push   %ebp
  80285f:	89 e5                	mov    %esp,%ebp
  802861:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802864:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802868:	75 0a                	jne    802874 <alloc_block+0x16>
  80286a:	b8 00 00 00 00       	mov    $0x0,%eax
  80286f:	e9 9e 04 00 00       	jmp    802d12 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802874:	8b 45 08             	mov    0x8(%ebp),%eax
  802877:	83 c0 0a             	add    $0xa,%eax
  80287a:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  80287d:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802884:	eb 1e                	jmp    8028a4 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802886:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802889:	ba 01 00 00 00       	mov    $0x1,%edx
  80288e:	88 c1                	mov    %al,%cl
  802890:	d3 e2                	shl    %cl,%edx
  802892:	89 d0                	mov    %edx,%eax
  802894:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802897:	72 08                	jb     8028a1 <alloc_block+0x43>
			level=i;
  802899:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80289c:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  80289f:	eb 09                	jmp    8028aa <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8028a1:	ff 45 f0             	incl   -0x10(%ebp)
  8028a4:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8028a8:	7e dc                	jle    802886 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8028aa:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8028b1:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028b4:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8028b7:	eb 23                	jmp    8028dc <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8028b9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028bc:	c1 e0 04             	shl    $0x4,%eax
  8028bf:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8028c4:	8b 00                	mov    (%eax),%eax
  8028c6:	85 c0                	test   %eax,%eax
  8028c8:	74 0f                	je     8028d9 <alloc_block+0x7b>
			found = 1;
  8028ca:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8028d1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8028d4:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8028d7:	eb 09                	jmp    8028e2 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8028d9:	ff 45 e4             	incl   -0x1c(%ebp)
  8028dc:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8028e0:	7e d7                	jle    8028b9 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8028e2:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8028e6:	0f 85 4e 03 00 00    	jne    802c3a <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8028ec:	e8 ed f3 ff ff       	call   801cde <create_buddy_space>
  8028f1:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8028f4:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8028f8:	75 0a                	jne    802904 <alloc_block+0xa6>
  8028fa:	b8 00 00 00 00       	mov    $0x0,%eax
  8028ff:	e9 0e 04 00 00       	jmp    802d12 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802904:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802907:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  80290a:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80290d:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802910:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802913:	05 00 08 00 00       	add    $0x800,%eax
  802918:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  80291b:	8b 45 d0             	mov    -0x30(%ebp),%eax
  80291e:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802921:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802924:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802928:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80292b:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  80292e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802931:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802935:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802938:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  80293b:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  80293f:	75 14                	jne    802955 <alloc_block+0xf7>
  802941:	83 ec 04             	sub    $0x4,%esp
  802944:	68 34 3b 80 00       	push   $0x803b34
  802949:	6a 5a                	push   $0x5a
  80294b:	68 57 3b 80 00       	push   $0x803b57
  802950:	e8 46 e0 ff ff       	call   80099b <_panic>
  802955:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  80295b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80295e:	89 50 02             	mov    %edx,0x2(%eax)
  802961:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802964:	8b 40 02             	mov    0x2(%eax),%eax
  802967:	85 c0                	test   %eax,%eax
  802969:	74 0d                	je     802978 <alloc_block+0x11a>
  80296b:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802970:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802973:	89 50 06             	mov    %edx,0x6(%eax)
  802976:	eb 08                	jmp    802980 <alloc_block+0x122>
  802978:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80297b:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802980:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802983:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802988:	8b 45 cc             	mov    -0x34(%ebp),%eax
  80298b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802992:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802997:	40                   	inc    %eax
  802998:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  80299d:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8029a1:	75 14                	jne    8029b7 <alloc_block+0x159>
  8029a3:	83 ec 04             	sub    $0x4,%esp
  8029a6:	68 34 3b 80 00       	push   $0x803b34
  8029ab:	6a 5b                	push   $0x5b
  8029ad:	68 57 3b 80 00       	push   $0x803b57
  8029b2:	e8 e4 df ff ff       	call   80099b <_panic>
  8029b7:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  8029bd:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029c0:	89 50 02             	mov    %edx,0x2(%eax)
  8029c3:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029c6:	8b 40 02             	mov    0x2(%eax),%eax
  8029c9:	85 c0                	test   %eax,%eax
  8029cb:	74 0d                	je     8029da <alloc_block+0x17c>
  8029cd:	a1 90 41 a0 00       	mov    0xa04190,%eax
  8029d2:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  8029d5:	89 50 06             	mov    %edx,0x6(%eax)
  8029d8:	eb 08                	jmp    8029e2 <alloc_block+0x184>
  8029da:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029dd:	a3 94 41 a0 00       	mov    %eax,0xa04194
  8029e2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029e5:	a3 90 41 a0 00       	mov    %eax,0xa04190
  8029ea:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8029ed:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8029f4:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  8029f9:	40                   	inc    %eax
  8029fa:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  8029ff:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802a06:	e9 2f 02 00 00       	jmp    802c3a <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802a0b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802a0e:	c1 e0 04             	shl    $0x4,%eax
  802a11:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802a16:	8b 00                	mov    (%eax),%eax
  802a18:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802a1b:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802a1f:	75 14                	jne    802a35 <alloc_block+0x1d7>
  802a21:	83 ec 04             	sub    $0x4,%esp
  802a24:	68 6f 3b 80 00       	push   $0x803b6f
  802a29:	6a 62                	push   $0x62
  802a2b:	68 57 3b 80 00       	push   $0x803b57
  802a30:	e8 66 df ff ff       	call   80099b <_panic>
  802a35:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a38:	8b 40 02             	mov    0x2(%eax),%eax
  802a3b:	85 c0                	test   %eax,%eax
  802a3d:	74 11                	je     802a50 <alloc_block+0x1f2>
  802a3f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a42:	8b 40 02             	mov    0x2(%eax),%eax
  802a45:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802a48:	8b 52 06             	mov    0x6(%edx),%edx
  802a4b:	89 50 06             	mov    %edx,0x6(%eax)
  802a4e:	eb 14                	jmp    802a64 <alloc_block+0x206>
  802a50:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a53:	8b 40 06             	mov    0x6(%eax),%eax
  802a56:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a59:	c1 e2 04             	shl    $0x4,%edx
  802a5c:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802a62:	89 02                	mov    %eax,(%edx)
  802a64:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a67:	8b 40 06             	mov    0x6(%eax),%eax
  802a6a:	85 c0                	test   %eax,%eax
  802a6c:	74 11                	je     802a7f <alloc_block+0x221>
  802a6e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a71:	8b 40 06             	mov    0x6(%eax),%eax
  802a74:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802a77:	8b 52 02             	mov    0x2(%edx),%edx
  802a7a:	89 50 02             	mov    %edx,0x2(%eax)
  802a7d:	eb 14                	jmp    802a93 <alloc_block+0x235>
  802a7f:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a82:	8b 40 02             	mov    0x2(%eax),%eax
  802a85:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802a88:	c1 e2 04             	shl    $0x4,%edx
  802a8b:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802a91:	89 02                	mov    %eax,(%edx)
  802a93:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802a96:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802a9d:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802aa0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802aa7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802aaa:	c1 e0 04             	shl    $0x4,%eax
  802aad:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ab2:	8b 00                	mov    (%eax),%eax
  802ab4:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ab7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802aba:	c1 e0 04             	shl    $0x4,%eax
  802abd:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ac2:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802ac4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ac7:	48                   	dec    %eax
  802ac8:	ba 01 00 00 00       	mov    $0x1,%edx
  802acd:	88 c1                	mov    %al,%cl
  802acf:	d3 e2                	shl    %cl,%edx
  802ad1:	89 d0                	mov    %edx,%eax
  802ad3:	89 c2                	mov    %eax,%edx
  802ad5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ad8:	31 d0                	xor    %edx,%eax
  802ada:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802add:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802ae0:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802ae3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ae6:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ae9:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802aec:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802aee:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802af1:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802af5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802af8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802afc:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802aff:	8d 50 ff             	lea    -0x1(%eax),%edx
  802b02:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b05:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802b07:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802b0b:	75 14                	jne    802b21 <alloc_block+0x2c3>
  802b0d:	83 ec 04             	sub    $0x4,%esp
  802b10:	68 34 3b 80 00       	push   $0x803b34
  802b15:	6a 69                	push   $0x69
  802b17:	68 57 3b 80 00       	push   $0x803b57
  802b1c:	e8 7a de ff ff       	call   80099b <_panic>
  802b21:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b24:	48                   	dec    %eax
  802b25:	c1 e0 04             	shl    $0x4,%eax
  802b28:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b2d:	8b 10                	mov    (%eax),%edx
  802b2f:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b32:	89 50 02             	mov    %edx,0x2(%eax)
  802b35:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b38:	8b 40 02             	mov    0x2(%eax),%eax
  802b3b:	85 c0                	test   %eax,%eax
  802b3d:	74 16                	je     802b55 <alloc_block+0x2f7>
  802b3f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b42:	48                   	dec    %eax
  802b43:	c1 e0 04             	shl    $0x4,%eax
  802b46:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b4b:	8b 00                	mov    (%eax),%eax
  802b4d:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802b50:	89 50 06             	mov    %edx,0x6(%eax)
  802b53:	eb 12                	jmp    802b67 <alloc_block+0x309>
  802b55:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b58:	48                   	dec    %eax
  802b59:	c1 e0 04             	shl    $0x4,%eax
  802b5c:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802b62:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b65:	89 02                	mov    %eax,(%edx)
  802b67:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b6a:	48                   	dec    %eax
  802b6b:	c1 e0 04             	shl    $0x4,%eax
  802b6e:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802b74:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b77:	89 02                	mov    %eax,(%edx)
  802b79:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802b7c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b83:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b86:	48                   	dec    %eax
  802b87:	89 c2                	mov    %eax,%edx
  802b89:	c1 e2 04             	shl    $0x4,%edx
  802b8c:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802b92:	8b 12                	mov    (%edx),%edx
  802b94:	42                   	inc    %edx
  802b95:	c1 e0 04             	shl    $0x4,%eax
  802b98:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802b9d:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802b9f:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802ba3:	75 14                	jne    802bb9 <alloc_block+0x35b>
  802ba5:	83 ec 04             	sub    $0x4,%esp
  802ba8:	68 34 3b 80 00       	push   $0x803b34
  802bad:	6a 6a                	push   $0x6a
  802baf:	68 57 3b 80 00       	push   $0x803b57
  802bb4:	e8 e2 dd ff ff       	call   80099b <_panic>
  802bb9:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bbc:	48                   	dec    %eax
  802bbd:	c1 e0 04             	shl    $0x4,%eax
  802bc0:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802bc5:	8b 10                	mov    (%eax),%edx
  802bc7:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bca:	89 50 02             	mov    %edx,0x2(%eax)
  802bcd:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bd0:	8b 40 02             	mov    0x2(%eax),%eax
  802bd3:	85 c0                	test   %eax,%eax
  802bd5:	74 16                	je     802bed <alloc_block+0x38f>
  802bd7:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bda:	48                   	dec    %eax
  802bdb:	c1 e0 04             	shl    $0x4,%eax
  802bde:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802be3:	8b 00                	mov    (%eax),%eax
  802be5:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802be8:	89 50 06             	mov    %edx,0x6(%eax)
  802beb:	eb 12                	jmp    802bff <alloc_block+0x3a1>
  802bed:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bf0:	48                   	dec    %eax
  802bf1:	c1 e0 04             	shl    $0x4,%eax
  802bf4:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802bfa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bfd:	89 02                	mov    %eax,(%edx)
  802bff:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c02:	48                   	dec    %eax
  802c03:	c1 e0 04             	shl    $0x4,%eax
  802c06:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802c0c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c0f:	89 02                	mov    %eax,(%edx)
  802c11:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c14:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c1b:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c1e:	48                   	dec    %eax
  802c1f:	89 c2                	mov    %eax,%edx
  802c21:	c1 e2 04             	shl    $0x4,%edx
  802c24:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802c2a:	8b 12                	mov    (%edx),%edx
  802c2c:	42                   	inc    %edx
  802c2d:	c1 e0 04             	shl    $0x4,%eax
  802c30:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c35:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802c37:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802c3a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c3d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802c40:	0f 87 c5 fd ff ff    	ja     802a0b <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802c46:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802c49:	c1 e0 04             	shl    $0x4,%eax
  802c4c:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c51:	8b 00                	mov    (%eax),%eax
  802c53:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802c56:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802c5a:	75 14                	jne    802c70 <alloc_block+0x412>
  802c5c:	83 ec 04             	sub    $0x4,%esp
  802c5f:	68 6f 3b 80 00       	push   $0x803b6f
  802c64:	6a 6e                	push   $0x6e
  802c66:	68 57 3b 80 00       	push   $0x803b57
  802c6b:	e8 2b dd ff ff       	call   80099b <_panic>
  802c70:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c73:	8b 40 02             	mov    0x2(%eax),%eax
  802c76:	85 c0                	test   %eax,%eax
  802c78:	74 11                	je     802c8b <alloc_block+0x42d>
  802c7a:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c7d:	8b 40 02             	mov    0x2(%eax),%eax
  802c80:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802c83:	8b 52 06             	mov    0x6(%edx),%edx
  802c86:	89 50 06             	mov    %edx,0x6(%eax)
  802c89:	eb 14                	jmp    802c9f <alloc_block+0x441>
  802c8b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802c8e:	8b 40 06             	mov    0x6(%eax),%eax
  802c91:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802c94:	c1 e2 04             	shl    $0x4,%edx
  802c97:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802c9d:	89 02                	mov    %eax,(%edx)
  802c9f:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ca2:	8b 40 06             	mov    0x6(%eax),%eax
  802ca5:	85 c0                	test   %eax,%eax
  802ca7:	74 11                	je     802cba <alloc_block+0x45c>
  802ca9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cac:	8b 40 06             	mov    0x6(%eax),%eax
  802caf:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802cb2:	8b 52 02             	mov    0x2(%edx),%edx
  802cb5:	89 50 02             	mov    %edx,0x2(%eax)
  802cb8:	eb 14                	jmp    802cce <alloc_block+0x470>
  802cba:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cbd:	8b 40 02             	mov    0x2(%eax),%eax
  802cc0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802cc3:	c1 e2 04             	shl    $0x4,%edx
  802cc6:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802ccc:	89 02                	mov    %eax,(%edx)
  802cce:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cd1:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802cd8:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802cdb:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ce2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ce5:	c1 e0 04             	shl    $0x4,%eax
  802ce8:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ced:	8b 00                	mov    (%eax),%eax
  802cef:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cf2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802cf5:	c1 e0 04             	shl    $0x4,%eax
  802cf8:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802cfd:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802cff:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d02:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802d06:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d09:	83 c0 0a             	add    $0xa,%eax
  802d0c:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802d0f:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802d12:	c9                   	leave  
  802d13:	c3                   	ret    

00802d14 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802d14:	55                   	push   %ebp
  802d15:	89 e5                	mov    %esp,%ebp
  802d17:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802d1a:	8b 45 08             	mov    0x8(%ebp),%eax
  802d1d:	83 e8 0a             	sub    $0xa,%eax
  802d20:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802d23:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d26:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802d29:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d2c:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802d30:	e9 1a 01 00 00       	jmp    802e4f <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802d35:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d38:	83 c0 0a             	add    $0xa,%eax
  802d3b:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802d3e:	ff 75 ec             	pushl  -0x14(%ebp)
  802d41:	e8 e8 fa ff ff       	call   80282e <get_block_size>
  802d46:	83 c4 04             	add    $0x4,%esp
  802d49:	33 45 f4             	xor    -0xc(%ebp),%eax
  802d4c:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802d4f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d52:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802d55:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d58:	8a 40 01             	mov    0x1(%eax),%al
  802d5b:	3c 01                	cmp    $0x1,%al
  802d5d:	0f 85 f9 00 00 00    	jne    802e5c <free_block+0x148>
  802d63:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802d66:	8a 10                	mov    (%eax),%dl
  802d68:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802d6b:	8a 00                	mov    (%eax),%al
  802d6d:	38 c2                	cmp    %al,%dl
  802d6f:	0f 85 e7 00 00 00    	jne    802e5c <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802d75:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d78:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d7b:	73 06                	jae    802d83 <free_block+0x6f>
  802d7d:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802d80:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802d83:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802d87:	75 17                	jne    802da0 <free_block+0x8c>
  802d89:	83 ec 04             	sub    $0x4,%esp
  802d8c:	68 6f 3b 80 00       	push   $0x803b6f
  802d91:	68 83 00 00 00       	push   $0x83
  802d96:	68 57 3b 80 00       	push   $0x803b57
  802d9b:	e8 fb db ff ff       	call   80099b <_panic>
  802da0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802da3:	8b 40 02             	mov    0x2(%eax),%eax
  802da6:	85 c0                	test   %eax,%eax
  802da8:	74 11                	je     802dbb <free_block+0xa7>
  802daa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dad:	8b 40 02             	mov    0x2(%eax),%eax
  802db0:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802db3:	8b 52 06             	mov    0x6(%edx),%edx
  802db6:	89 50 06             	mov    %edx,0x6(%eax)
  802db9:	eb 19                	jmp    802dd4 <free_block+0xc0>
  802dbb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dbe:	8a 00                	mov    (%eax),%al
  802dc0:	0f b6 d0             	movzbl %al,%edx
  802dc3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dc6:	8b 40 06             	mov    0x6(%eax),%eax
  802dc9:	c1 e2 04             	shl    $0x4,%edx
  802dcc:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802dd2:	89 02                	mov    %eax,(%edx)
  802dd4:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dd7:	8b 40 06             	mov    0x6(%eax),%eax
  802dda:	85 c0                	test   %eax,%eax
  802ddc:	74 11                	je     802def <free_block+0xdb>
  802dde:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802de1:	8b 40 06             	mov    0x6(%eax),%eax
  802de4:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802de7:	8b 52 02             	mov    0x2(%edx),%edx
  802dea:	89 50 02             	mov    %edx,0x2(%eax)
  802ded:	eb 19                	jmp    802e08 <free_block+0xf4>
  802def:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802df2:	8a 00                	mov    (%eax),%al
  802df4:	0f b6 d0             	movzbl %al,%edx
  802df7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802dfa:	8b 40 02             	mov    0x2(%eax),%eax
  802dfd:	c1 e2 04             	shl    $0x4,%edx
  802e00:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802e06:	89 02                	mov    %eax,(%edx)
  802e08:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e0b:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e12:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e15:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e1c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e1f:	8a 00                	mov    (%eax),%al
  802e21:	0f b6 c0             	movzbl %al,%eax
  802e24:	89 c2                	mov    %eax,%edx
  802e26:	c1 e2 04             	shl    $0x4,%edx
  802e29:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802e2f:	8b 12                	mov    (%edx),%edx
  802e31:	4a                   	dec    %edx
  802e32:	c1 e0 04             	shl    $0x4,%eax
  802e35:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802e3a:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802e3c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e3f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802e42:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e45:	8a 00                	mov    (%eax),%al
  802e47:	8d 50 01             	lea    0x1(%eax),%edx
  802e4a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e4d:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802e4f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e52:	8a 00                	mov    (%eax),%al
  802e54:	3c 0b                	cmp    $0xb,%al
  802e56:	0f 86 d9 fe ff ff    	jbe    802d35 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802e5c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e5f:	8a 00                	mov    (%eax),%al
  802e61:	3c 0b                	cmp    $0xb,%al
  802e63:	76 1c                	jbe    802e81 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802e65:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e68:	83 c0 0a             	add    $0xa,%eax
  802e6b:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802e6e:	83 ec 0c             	sub    $0xc,%esp
  802e71:	ff 75 e0             	pushl  -0x20(%ebp)
  802e74:	e8 af ee ff ff       	call   801d28 <delete_buddy_space>
  802e79:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802e7c:	e9 af 00 00 00       	jmp    802f30 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802e81:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802e85:	75 17                	jne    802e9e <free_block+0x18a>
  802e87:	83 ec 04             	sub    $0x4,%esp
  802e8a:	68 34 3b 80 00       	push   $0x803b34
  802e8f:	68 8d 00 00 00       	push   $0x8d
  802e94:	68 57 3b 80 00       	push   $0x803b57
  802e99:	e8 fd da ff ff       	call   80099b <_panic>
  802e9e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ea1:	8a 00                	mov    (%eax),%al
  802ea3:	0f b6 c0             	movzbl %al,%eax
  802ea6:	c1 e0 04             	shl    $0x4,%eax
  802ea9:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802eae:	8b 10                	mov    (%eax),%edx
  802eb0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eb3:	89 50 02             	mov    %edx,0x2(%eax)
  802eb6:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eb9:	8b 40 02             	mov    0x2(%eax),%eax
  802ebc:	85 c0                	test   %eax,%eax
  802ebe:	74 1a                	je     802eda <free_block+0x1c6>
  802ec0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ec3:	8a 00                	mov    (%eax),%al
  802ec5:	0f b6 c0             	movzbl %al,%eax
  802ec8:	c1 e0 04             	shl    $0x4,%eax
  802ecb:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802ed0:	8b 00                	mov    (%eax),%eax
  802ed2:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802ed5:	89 50 06             	mov    %edx,0x6(%eax)
  802ed8:	eb 16                	jmp    802ef0 <free_block+0x1dc>
  802eda:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802edd:	8a 00                	mov    (%eax),%al
  802edf:	0f b6 c0             	movzbl %al,%eax
  802ee2:	c1 e0 04             	shl    $0x4,%eax
  802ee5:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802eeb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802eee:	89 02                	mov    %eax,(%edx)
  802ef0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ef3:	8a 00                	mov    (%eax),%al
  802ef5:	0f b6 c0             	movzbl %al,%eax
  802ef8:	c1 e0 04             	shl    $0x4,%eax
  802efb:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802f01:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f04:	89 02                	mov    %eax,(%edx)
  802f06:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f09:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f10:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f13:	8a 00                	mov    (%eax),%al
  802f15:	0f b6 c0             	movzbl %al,%eax
  802f18:	89 c2                	mov    %eax,%edx
  802f1a:	c1 e2 04             	shl    $0x4,%edx
  802f1d:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802f23:	8b 12                	mov    (%edx),%edx
  802f25:	42                   	inc    %edx
  802f26:	c1 e0 04             	shl    $0x4,%eax
  802f29:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802f2e:	89 10                	mov    %edx,(%eax)
}
  802f30:	90                   	nop
  802f31:	c9                   	leave  
  802f32:	c3                   	ret    

00802f33 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  802f33:	55                   	push   %ebp
  802f34:	89 e5                	mov    %esp,%ebp
  802f36:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  802f39:	83 ec 04             	sub    $0x4,%esp
  802f3c:	68 90 3b 80 00       	push   $0x803b90
  802f41:	68 9c 00 00 00       	push   $0x9c
  802f46:	68 57 3b 80 00       	push   $0x803b57
  802f4b:	e8 4b da ff ff       	call   80099b <_panic>

00802f50 <__udivdi3>:
  802f50:	55                   	push   %ebp
  802f51:	57                   	push   %edi
  802f52:	56                   	push   %esi
  802f53:	53                   	push   %ebx
  802f54:	83 ec 1c             	sub    $0x1c,%esp
  802f57:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  802f5b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  802f5f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802f63:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  802f67:	89 ca                	mov    %ecx,%edx
  802f69:	89 f8                	mov    %edi,%eax
  802f6b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  802f6f:	85 f6                	test   %esi,%esi
  802f71:	75 2d                	jne    802fa0 <__udivdi3+0x50>
  802f73:	39 cf                	cmp    %ecx,%edi
  802f75:	77 65                	ja     802fdc <__udivdi3+0x8c>
  802f77:	89 fd                	mov    %edi,%ebp
  802f79:	85 ff                	test   %edi,%edi
  802f7b:	75 0b                	jne    802f88 <__udivdi3+0x38>
  802f7d:	b8 01 00 00 00       	mov    $0x1,%eax
  802f82:	31 d2                	xor    %edx,%edx
  802f84:	f7 f7                	div    %edi
  802f86:	89 c5                	mov    %eax,%ebp
  802f88:	31 d2                	xor    %edx,%edx
  802f8a:	89 c8                	mov    %ecx,%eax
  802f8c:	f7 f5                	div    %ebp
  802f8e:	89 c1                	mov    %eax,%ecx
  802f90:	89 d8                	mov    %ebx,%eax
  802f92:	f7 f5                	div    %ebp
  802f94:	89 cf                	mov    %ecx,%edi
  802f96:	89 fa                	mov    %edi,%edx
  802f98:	83 c4 1c             	add    $0x1c,%esp
  802f9b:	5b                   	pop    %ebx
  802f9c:	5e                   	pop    %esi
  802f9d:	5f                   	pop    %edi
  802f9e:	5d                   	pop    %ebp
  802f9f:	c3                   	ret    
  802fa0:	39 ce                	cmp    %ecx,%esi
  802fa2:	77 28                	ja     802fcc <__udivdi3+0x7c>
  802fa4:	0f bd fe             	bsr    %esi,%edi
  802fa7:	83 f7 1f             	xor    $0x1f,%edi
  802faa:	75 40                	jne    802fec <__udivdi3+0x9c>
  802fac:	39 ce                	cmp    %ecx,%esi
  802fae:	72 0a                	jb     802fba <__udivdi3+0x6a>
  802fb0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802fb4:	0f 87 9e 00 00 00    	ja     803058 <__udivdi3+0x108>
  802fba:	b8 01 00 00 00       	mov    $0x1,%eax
  802fbf:	89 fa                	mov    %edi,%edx
  802fc1:	83 c4 1c             	add    $0x1c,%esp
  802fc4:	5b                   	pop    %ebx
  802fc5:	5e                   	pop    %esi
  802fc6:	5f                   	pop    %edi
  802fc7:	5d                   	pop    %ebp
  802fc8:	c3                   	ret    
  802fc9:	8d 76 00             	lea    0x0(%esi),%esi
  802fcc:	31 ff                	xor    %edi,%edi
  802fce:	31 c0                	xor    %eax,%eax
  802fd0:	89 fa                	mov    %edi,%edx
  802fd2:	83 c4 1c             	add    $0x1c,%esp
  802fd5:	5b                   	pop    %ebx
  802fd6:	5e                   	pop    %esi
  802fd7:	5f                   	pop    %edi
  802fd8:	5d                   	pop    %ebp
  802fd9:	c3                   	ret    
  802fda:	66 90                	xchg   %ax,%ax
  802fdc:	89 d8                	mov    %ebx,%eax
  802fde:	f7 f7                	div    %edi
  802fe0:	31 ff                	xor    %edi,%edi
  802fe2:	89 fa                	mov    %edi,%edx
  802fe4:	83 c4 1c             	add    $0x1c,%esp
  802fe7:	5b                   	pop    %ebx
  802fe8:	5e                   	pop    %esi
  802fe9:	5f                   	pop    %edi
  802fea:	5d                   	pop    %ebp
  802feb:	c3                   	ret    
  802fec:	bd 20 00 00 00       	mov    $0x20,%ebp
  802ff1:	89 eb                	mov    %ebp,%ebx
  802ff3:	29 fb                	sub    %edi,%ebx
  802ff5:	89 f9                	mov    %edi,%ecx
  802ff7:	d3 e6                	shl    %cl,%esi
  802ff9:	89 c5                	mov    %eax,%ebp
  802ffb:	88 d9                	mov    %bl,%cl
  802ffd:	d3 ed                	shr    %cl,%ebp
  802fff:	89 e9                	mov    %ebp,%ecx
  803001:	09 f1                	or     %esi,%ecx
  803003:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803007:	89 f9                	mov    %edi,%ecx
  803009:	d3 e0                	shl    %cl,%eax
  80300b:	89 c5                	mov    %eax,%ebp
  80300d:	89 d6                	mov    %edx,%esi
  80300f:	88 d9                	mov    %bl,%cl
  803011:	d3 ee                	shr    %cl,%esi
  803013:	89 f9                	mov    %edi,%ecx
  803015:	d3 e2                	shl    %cl,%edx
  803017:	8b 44 24 08          	mov    0x8(%esp),%eax
  80301b:	88 d9                	mov    %bl,%cl
  80301d:	d3 e8                	shr    %cl,%eax
  80301f:	09 c2                	or     %eax,%edx
  803021:	89 d0                	mov    %edx,%eax
  803023:	89 f2                	mov    %esi,%edx
  803025:	f7 74 24 0c          	divl   0xc(%esp)
  803029:	89 d6                	mov    %edx,%esi
  80302b:	89 c3                	mov    %eax,%ebx
  80302d:	f7 e5                	mul    %ebp
  80302f:	39 d6                	cmp    %edx,%esi
  803031:	72 19                	jb     80304c <__udivdi3+0xfc>
  803033:	74 0b                	je     803040 <__udivdi3+0xf0>
  803035:	89 d8                	mov    %ebx,%eax
  803037:	31 ff                	xor    %edi,%edi
  803039:	e9 58 ff ff ff       	jmp    802f96 <__udivdi3+0x46>
  80303e:	66 90                	xchg   %ax,%ax
  803040:	8b 54 24 08          	mov    0x8(%esp),%edx
  803044:	89 f9                	mov    %edi,%ecx
  803046:	d3 e2                	shl    %cl,%edx
  803048:	39 c2                	cmp    %eax,%edx
  80304a:	73 e9                	jae    803035 <__udivdi3+0xe5>
  80304c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80304f:	31 ff                	xor    %edi,%edi
  803051:	e9 40 ff ff ff       	jmp    802f96 <__udivdi3+0x46>
  803056:	66 90                	xchg   %ax,%ax
  803058:	31 c0                	xor    %eax,%eax
  80305a:	e9 37 ff ff ff       	jmp    802f96 <__udivdi3+0x46>
  80305f:	90                   	nop

00803060 <__umoddi3>:
  803060:	55                   	push   %ebp
  803061:	57                   	push   %edi
  803062:	56                   	push   %esi
  803063:	53                   	push   %ebx
  803064:	83 ec 1c             	sub    $0x1c,%esp
  803067:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80306b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80306f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  803073:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  803077:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80307b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80307f:	89 f3                	mov    %esi,%ebx
  803081:	89 fa                	mov    %edi,%edx
  803083:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803087:	89 34 24             	mov    %esi,(%esp)
  80308a:	85 c0                	test   %eax,%eax
  80308c:	75 1a                	jne    8030a8 <__umoddi3+0x48>
  80308e:	39 f7                	cmp    %esi,%edi
  803090:	0f 86 a2 00 00 00    	jbe    803138 <__umoddi3+0xd8>
  803096:	89 c8                	mov    %ecx,%eax
  803098:	89 f2                	mov    %esi,%edx
  80309a:	f7 f7                	div    %edi
  80309c:	89 d0                	mov    %edx,%eax
  80309e:	31 d2                	xor    %edx,%edx
  8030a0:	83 c4 1c             	add    $0x1c,%esp
  8030a3:	5b                   	pop    %ebx
  8030a4:	5e                   	pop    %esi
  8030a5:	5f                   	pop    %edi
  8030a6:	5d                   	pop    %ebp
  8030a7:	c3                   	ret    
  8030a8:	39 f0                	cmp    %esi,%eax
  8030aa:	0f 87 ac 00 00 00    	ja     80315c <__umoddi3+0xfc>
  8030b0:	0f bd e8             	bsr    %eax,%ebp
  8030b3:	83 f5 1f             	xor    $0x1f,%ebp
  8030b6:	0f 84 ac 00 00 00    	je     803168 <__umoddi3+0x108>
  8030bc:	bf 20 00 00 00       	mov    $0x20,%edi
  8030c1:	29 ef                	sub    %ebp,%edi
  8030c3:	89 fe                	mov    %edi,%esi
  8030c5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8030c9:	89 e9                	mov    %ebp,%ecx
  8030cb:	d3 e0                	shl    %cl,%eax
  8030cd:	89 d7                	mov    %edx,%edi
  8030cf:	89 f1                	mov    %esi,%ecx
  8030d1:	d3 ef                	shr    %cl,%edi
  8030d3:	09 c7                	or     %eax,%edi
  8030d5:	89 e9                	mov    %ebp,%ecx
  8030d7:	d3 e2                	shl    %cl,%edx
  8030d9:	89 14 24             	mov    %edx,(%esp)
  8030dc:	89 d8                	mov    %ebx,%eax
  8030de:	d3 e0                	shl    %cl,%eax
  8030e0:	89 c2                	mov    %eax,%edx
  8030e2:	8b 44 24 08          	mov    0x8(%esp),%eax
  8030e6:	d3 e0                	shl    %cl,%eax
  8030e8:	89 44 24 04          	mov    %eax,0x4(%esp)
  8030ec:	8b 44 24 08          	mov    0x8(%esp),%eax
  8030f0:	89 f1                	mov    %esi,%ecx
  8030f2:	d3 e8                	shr    %cl,%eax
  8030f4:	09 d0                	or     %edx,%eax
  8030f6:	d3 eb                	shr    %cl,%ebx
  8030f8:	89 da                	mov    %ebx,%edx
  8030fa:	f7 f7                	div    %edi
  8030fc:	89 d3                	mov    %edx,%ebx
  8030fe:	f7 24 24             	mull   (%esp)
  803101:	89 c6                	mov    %eax,%esi
  803103:	89 d1                	mov    %edx,%ecx
  803105:	39 d3                	cmp    %edx,%ebx
  803107:	0f 82 87 00 00 00    	jb     803194 <__umoddi3+0x134>
  80310d:	0f 84 91 00 00 00    	je     8031a4 <__umoddi3+0x144>
  803113:	8b 54 24 04          	mov    0x4(%esp),%edx
  803117:	29 f2                	sub    %esi,%edx
  803119:	19 cb                	sbb    %ecx,%ebx
  80311b:	89 d8                	mov    %ebx,%eax
  80311d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803121:	d3 e0                	shl    %cl,%eax
  803123:	89 e9                	mov    %ebp,%ecx
  803125:	d3 ea                	shr    %cl,%edx
  803127:	09 d0                	or     %edx,%eax
  803129:	89 e9                	mov    %ebp,%ecx
  80312b:	d3 eb                	shr    %cl,%ebx
  80312d:	89 da                	mov    %ebx,%edx
  80312f:	83 c4 1c             	add    $0x1c,%esp
  803132:	5b                   	pop    %ebx
  803133:	5e                   	pop    %esi
  803134:	5f                   	pop    %edi
  803135:	5d                   	pop    %ebp
  803136:	c3                   	ret    
  803137:	90                   	nop
  803138:	89 fd                	mov    %edi,%ebp
  80313a:	85 ff                	test   %edi,%edi
  80313c:	75 0b                	jne    803149 <__umoddi3+0xe9>
  80313e:	b8 01 00 00 00       	mov    $0x1,%eax
  803143:	31 d2                	xor    %edx,%edx
  803145:	f7 f7                	div    %edi
  803147:	89 c5                	mov    %eax,%ebp
  803149:	89 f0                	mov    %esi,%eax
  80314b:	31 d2                	xor    %edx,%edx
  80314d:	f7 f5                	div    %ebp
  80314f:	89 c8                	mov    %ecx,%eax
  803151:	f7 f5                	div    %ebp
  803153:	89 d0                	mov    %edx,%eax
  803155:	e9 44 ff ff ff       	jmp    80309e <__umoddi3+0x3e>
  80315a:	66 90                	xchg   %ax,%ax
  80315c:	89 c8                	mov    %ecx,%eax
  80315e:	89 f2                	mov    %esi,%edx
  803160:	83 c4 1c             	add    $0x1c,%esp
  803163:	5b                   	pop    %ebx
  803164:	5e                   	pop    %esi
  803165:	5f                   	pop    %edi
  803166:	5d                   	pop    %ebp
  803167:	c3                   	ret    
  803168:	3b 04 24             	cmp    (%esp),%eax
  80316b:	72 06                	jb     803173 <__umoddi3+0x113>
  80316d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803171:	77 0f                	ja     803182 <__umoddi3+0x122>
  803173:	89 f2                	mov    %esi,%edx
  803175:	29 f9                	sub    %edi,%ecx
  803177:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80317b:	89 14 24             	mov    %edx,(%esp)
  80317e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  803182:	8b 44 24 04          	mov    0x4(%esp),%eax
  803186:	8b 14 24             	mov    (%esp),%edx
  803189:	83 c4 1c             	add    $0x1c,%esp
  80318c:	5b                   	pop    %ebx
  80318d:	5e                   	pop    %esi
  80318e:	5f                   	pop    %edi
  80318f:	5d                   	pop    %ebp
  803190:	c3                   	ret    
  803191:	8d 76 00             	lea    0x0(%esi),%esi
  803194:	2b 04 24             	sub    (%esp),%eax
  803197:	19 fa                	sbb    %edi,%edx
  803199:	89 d1                	mov    %edx,%ecx
  80319b:	89 c6                	mov    %eax,%esi
  80319d:	e9 71 ff ff ff       	jmp    803113 <__umoddi3+0xb3>
  8031a2:	66 90                	xchg   %ax,%ax
  8031a4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8031a8:	72 ea                	jb     803194 <__umoddi3+0x134>
  8031aa:	89 d9                	mov    %ebx,%ecx
  8031ac:	e9 62 ff ff ff       	jmp    803113 <__umoddi3+0xb3>
