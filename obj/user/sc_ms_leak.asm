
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
  80004b:	e8 47 23 00 00       	call   802397 <sys_lock_cons>

		cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 c0 32 80 00       	push   $0x8032c0
  800058:	e8 0d 0c 00 00       	call   800c6a <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 c2 32 80 00       	push   $0x8032c2
  800068:	e8 fd 0b 00 00       	call   800c6a <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 d8 32 80 00       	push   $0x8032d8
  800078:	e8 ed 0b 00 00       	call   800c6a <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 c2 32 80 00       	push   $0x8032c2
  800088:	e8 dd 0b 00 00       	call   800c6a <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 c0 32 80 00       	push   $0x8032c0
  800098:	e8 cd 0b 00 00       	call   800c6a <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
		int NumOfElements = 100000;
  8000a0:	c7 45 ec a0 86 01 00 	movl   $0x186a0,-0x14(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000a7:	83 ec 08             	sub    $0x8,%esp
  8000aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8000ad:	68 f0 32 80 00       	push   $0x8032f0
  8000b2:	e8 b3 0b 00 00       	call   800c6a <cprintf>
  8000b7:	83 c4 10             	add    $0x10,%esp

		cprintf("Chose the initialization method:\n") ;
  8000ba:	83 ec 0c             	sub    $0xc,%esp
  8000bd:	68 14 33 80 00       	push   $0x803314
  8000c2:	e8 a3 0b 00 00       	call   800c6a <cprintf>
  8000c7:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000ca:	83 ec 0c             	sub    $0xc,%esp
  8000cd:	68 36 33 80 00       	push   $0x803336
  8000d2:	e8 93 0b 00 00       	call   800c6a <cprintf>
  8000d7:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000da:	83 ec 0c             	sub    $0xc,%esp
  8000dd:	68 44 33 80 00       	push   $0x803344
  8000e2:	e8 83 0b 00 00       	call   800c6a <cprintf>
  8000e7:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000ea:	83 ec 0c             	sub    $0xc,%esp
  8000ed:	68 53 33 80 00       	push   $0x803353
  8000f2:	e8 73 0b 00 00       	call   800c6a <cprintf>
  8000f7:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000fa:	83 ec 0c             	sub    $0xc,%esp
  8000fd:	68 63 33 80 00       	push   $0x803363
  800102:	e8 63 0b 00 00       	call   800c6a <cprintf>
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
  80013d:	e8 6f 22 00 00       	call   8023b1 <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800142:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800145:	c1 e0 02             	shl    $0x2,%eax
  800148:	83 ec 0c             	sub    $0xc,%esp
  80014b:	50                   	push   %eax
  80014c:	e8 0b 1c 00 00       	call   801d5c <malloc>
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
  8001c7:	e8 cb 21 00 00       	call   802397 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001cc:	83 ec 0c             	sub    $0xc,%esp
  8001cf:	68 6c 33 80 00       	push   $0x80336c
  8001d4:	e8 91 0a 00 00       	call   800c6a <cprintf>
  8001d9:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001dc:	e8 d0 21 00 00       	call   8023b1 <sys_unlock_cons>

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
  8001fe:	68 a0 33 80 00       	push   $0x8033a0
  800203:	6a 4e                	push   $0x4e
  800205:	68 c2 33 80 00       	push   $0x8033c2
  80020a:	e8 8d 07 00 00       	call   80099c <_panic>
		else
		{
			sys_lock_cons();
  80020f:	e8 83 21 00 00       	call   802397 <sys_lock_cons>
			cprintf("===============================================\n") ;
  800214:	83 ec 0c             	sub    $0xc,%esp
  800217:	68 d4 33 80 00       	push   $0x8033d4
  80021c:	e8 49 0a 00 00       	call   800c6a <cprintf>
  800221:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  800224:	83 ec 0c             	sub    $0xc,%esp
  800227:	68 08 34 80 00       	push   $0x803408
  80022c:	e8 39 0a 00 00       	call   800c6a <cprintf>
  800231:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  800234:	83 ec 0c             	sub    $0xc,%esp
  800237:	68 3c 34 80 00       	push   $0x80343c
  80023c:	e8 29 0a 00 00       	call   800c6a <cprintf>
  800241:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  800244:	e8 68 21 00 00       	call   8023b1 <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800249:	e8 49 21 00 00       	call   802397 <sys_lock_cons>
		Chose = 0 ;
  80024e:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
		while (Chose != 'y' && Chose != 'n')
  800252:	eb 3e                	jmp    800292 <_main+0x25a>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  800254:	83 ec 0c             	sub    $0xc,%esp
  800257:	68 6e 34 80 00       	push   $0x80346e
  80025c:	e8 09 0a 00 00       	call   800c6a <cprintf>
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
  80029e:	e8 0e 21 00 00       	call   8023b1 <sys_unlock_cons>

	} while (Chose == 'y');
  8002a3:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002a7:	0f 84 9b fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002ad:	e8 65 24 00 00       	call   802717 <inctst>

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
  800444:	68 c0 32 80 00       	push   $0x8032c0
  800449:	e8 1c 08 00 00       	call   800c6a <cprintf>
  80044e:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800451:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800454:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045b:	8b 45 08             	mov    0x8(%ebp),%eax
  80045e:	01 d0                	add    %edx,%eax
  800460:	8b 00                	mov    (%eax),%eax
  800462:	83 ec 08             	sub    $0x8,%esp
  800465:	50                   	push   %eax
  800466:	68 8c 34 80 00       	push   $0x80348c
  80046b:	e8 fa 07 00 00       	call   800c6a <cprintf>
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
  800494:	68 91 34 80 00       	push   $0x803491
  800499:	e8 cc 07 00 00       	call   800c6a <cprintf>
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
  80053a:	e8 1d 18 00 00       	call   801d5c <malloc>
  80053f:	83 c4 10             	add    $0x10,%esp
  800542:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800545:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800548:	c1 e0 02             	shl    $0x2,%eax
  80054b:	83 ec 0c             	sub    $0xc,%esp
  80054e:	50                   	push   %eax
  80054f:	e8 08 18 00 00       	call   801d5c <malloc>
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
  80070d:	e8 cd 1d 00 00       	call   8024df <sys_cputc>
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
  80071e:	e8 5b 1c 00 00       	call   80237e <sys_cgetc>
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
  800747:	e8 c3 1e 00 00       	call   80260f <sys_getenvindex>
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
  800766:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80076b:	a1 24 40 80 00       	mov    0x804024,%eax
  800770:	8a 40 18             	mov    0x18(%eax),%al
  800773:	84 c0                	test   %al,%al
  800775:	74 0d                	je     800784 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800777:	a1 24 40 80 00       	mov    0x804024,%eax
  80077c:	83 c0 18             	add    $0x18,%eax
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
  8007ac:	0f 84 b8 01 00 00    	je     80096a <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007b2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007b8:	bb d4 35 80 00       	mov    $0x8035d4,%ebx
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
  8007f0:	e8 1a 20 00 00       	call   80280f <sys_utilities>
  8007f5:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007f8:	e8 9a 1b 00 00       	call   802397 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007fd:	83 ec 0c             	sub    $0xc,%esp
  800800:	68 b0 34 80 00       	push   $0x8034b0
  800805:	e8 60 04 00 00       	call   800c6a <cprintf>
  80080a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80080d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800810:	85 c0                	test   %eax,%eax
  800812:	74 58                	je     80086c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800814:	e8 14 20 00 00       	call   80282d <sys_get_optimal_num_faults>
  800819:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80081c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800822:	bb 38 36 80 00       	mov    $0x803638,%ebx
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
  80084f:	e8 bb 1f 00 00       	call   80280f <sys_utilities>
  800854:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800857:	83 ec 08             	sub    $0x8,%esp
  80085a:	ff 75 dc             	pushl  -0x24(%ebp)
  80085d:	68 d8 34 80 00       	push   $0x8034d8
  800862:	e8 03 04 00 00       	call   800c6a <cprintf>
  800867:	83 c4 10             	add    $0x10,%esp
  80086a:	eb 59                	jmp    8008c5 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80086c:	a1 24 40 80 00       	mov    0x804024,%eax
  800871:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800877:	a1 24 40 80 00       	mov    0x804024,%eax
  80087c:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800882:	83 ec 04             	sub    $0x4,%esp
  800885:	52                   	push   %edx
  800886:	50                   	push   %eax
  800887:	68 fc 34 80 00       	push   $0x8034fc
  80088c:	e8 d9 03 00 00       	call   800c6a <cprintf>
  800891:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800894:	a1 24 40 80 00       	mov    0x804024,%eax
  800899:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80089f:	a1 24 40 80 00       	mov    0x804024,%eax
  8008a4:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8008aa:	a1 24 40 80 00       	mov    0x804024,%eax
  8008af:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008b5:	51                   	push   %ecx
  8008b6:	52                   	push   %edx
  8008b7:	50                   	push   %eax
  8008b8:	68 24 35 80 00       	push   $0x803524
  8008bd:	e8 a8 03 00 00       	call   800c6a <cprintf>
  8008c2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8008c5:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ca:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8008d0:	83 ec 08             	sub    $0x8,%esp
  8008d3:	50                   	push   %eax
  8008d4:	68 7c 35 80 00       	push   $0x80357c
  8008d9:	e8 8c 03 00 00       	call   800c6a <cprintf>
  8008de:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8008e1:	83 ec 0c             	sub    $0xc,%esp
  8008e4:	68 90 35 80 00       	push   $0x803590
  8008e9:	e8 7c 03 00 00       	call   800c6a <cprintf>
  8008ee:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008f1:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8008f8:	eb 29                	jmp    800923 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8008fa:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ff:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800902:	81 c2 74 04 00 00    	add    $0x474,%edx
  800908:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80090c:	83 ec 04             	sub    $0x4,%esp
  80090f:	50                   	push   %eax
  800910:	ff 75 e4             	pushl  -0x1c(%ebp)
  800913:	68 a7 35 80 00       	push   $0x8035a7
  800918:	e8 4d 03 00 00       	call   800c6a <cprintf>
  80091d:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800920:	ff 45 e4             	incl   -0x1c(%ebp)
  800923:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800927:	7e d1                	jle    8008fa <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800929:	83 ec 0c             	sub    $0xc,%esp
  80092c:	68 b6 35 80 00       	push   $0x8035b6
  800931:	e8 34 03 00 00       	call   800c6a <cprintf>
  800936:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800939:	a1 24 40 80 00       	mov    0x804024,%eax
  80093e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800944:	83 ec 08             	sub    $0x8,%esp
  800947:	50                   	push   %eax
  800948:	68 ba 35 80 00       	push   $0x8035ba
  80094d:	e8 18 03 00 00       	call   800c6a <cprintf>
  800952:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800955:	83 ec 0c             	sub    $0xc,%esp
  800958:	68 b0 34 80 00       	push   $0x8034b0
  80095d:	e8 08 03 00 00       	call   800c6a <cprintf>
  800962:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800965:	e8 47 1a 00 00       	call   8023b1 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80096a:	e8 1f 00 00 00       	call   80098e <exit>
}
  80096f:	90                   	nop
  800970:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800973:	5b                   	pop    %ebx
  800974:	5e                   	pop    %esi
  800975:	5f                   	pop    %edi
  800976:	5d                   	pop    %ebp
  800977:	c3                   	ret    

00800978 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800978:	55                   	push   %ebp
  800979:	89 e5                	mov    %esp,%ebp
  80097b:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80097e:	83 ec 0c             	sub    $0xc,%esp
  800981:	6a 00                	push   $0x0
  800983:	e8 53 1c 00 00       	call   8025db <sys_destroy_env>
  800988:	83 c4 10             	add    $0x10,%esp
}
  80098b:	90                   	nop
  80098c:	c9                   	leave  
  80098d:	c3                   	ret    

0080098e <exit>:

void
exit(void)
{
  80098e:	55                   	push   %ebp
  80098f:	89 e5                	mov    %esp,%ebp
  800991:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800994:	e8 a8 1c 00 00       	call   802641 <sys_exit_env>
}
  800999:	90                   	nop
  80099a:	c9                   	leave  
  80099b:	c3                   	ret    

0080099c <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80099c:	55                   	push   %ebp
  80099d:	89 e5                	mov    %esp,%ebp
  80099f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009a2:	8d 45 10             	lea    0x10(%ebp),%eax
  8009a5:	83 c0 04             	add    $0x4,%eax
  8009a8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009ab:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8009b0:	85 c0                	test   %eax,%eax
  8009b2:	74 16                	je     8009ca <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009b4:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8009b9:	83 ec 08             	sub    $0x8,%esp
  8009bc:	50                   	push   %eax
  8009bd:	68 9c 36 80 00       	push   $0x80369c
  8009c2:	e8 a3 02 00 00       	call   800c6a <cprintf>
  8009c7:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009ca:	a1 04 40 80 00       	mov    0x804004,%eax
  8009cf:	83 ec 0c             	sub    $0xc,%esp
  8009d2:	ff 75 0c             	pushl  0xc(%ebp)
  8009d5:	ff 75 08             	pushl  0x8(%ebp)
  8009d8:	50                   	push   %eax
  8009d9:	68 a4 36 80 00       	push   $0x8036a4
  8009de:	6a 74                	push   $0x74
  8009e0:	e8 b2 02 00 00       	call   800c97 <cprintf_colored>
  8009e5:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8009e8:	8b 45 10             	mov    0x10(%ebp),%eax
  8009eb:	83 ec 08             	sub    $0x8,%esp
  8009ee:	ff 75 f4             	pushl  -0xc(%ebp)
  8009f1:	50                   	push   %eax
  8009f2:	e8 04 02 00 00       	call   800bfb <vcprintf>
  8009f7:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8009fa:	83 ec 08             	sub    $0x8,%esp
  8009fd:	6a 00                	push   $0x0
  8009ff:	68 cc 36 80 00       	push   $0x8036cc
  800a04:	e8 f2 01 00 00       	call   800bfb <vcprintf>
  800a09:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a0c:	e8 7d ff ff ff       	call   80098e <exit>

	// should not return here
	while (1) ;
  800a11:	eb fe                	jmp    800a11 <_panic+0x75>

00800a13 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a13:	55                   	push   %ebp
  800a14:	89 e5                	mov    %esp,%ebp
  800a16:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a19:	a1 24 40 80 00       	mov    0x804024,%eax
  800a1e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a24:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a27:	39 c2                	cmp    %eax,%edx
  800a29:	74 14                	je     800a3f <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a2b:	83 ec 04             	sub    $0x4,%esp
  800a2e:	68 d0 36 80 00       	push   $0x8036d0
  800a33:	6a 26                	push   $0x26
  800a35:	68 1c 37 80 00       	push   $0x80371c
  800a3a:	e8 5d ff ff ff       	call   80099c <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a3f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a46:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a4d:	e9 c5 00 00 00       	jmp    800b17 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a52:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a55:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a5f:	01 d0                	add    %edx,%eax
  800a61:	8b 00                	mov    (%eax),%eax
  800a63:	85 c0                	test   %eax,%eax
  800a65:	75 08                	jne    800a6f <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a67:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a6a:	e9 a5 00 00 00       	jmp    800b14 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a6f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a76:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a7d:	eb 69                	jmp    800ae8 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a7f:	a1 24 40 80 00       	mov    0x804024,%eax
  800a84:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800a8a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800a8d:	89 d0                	mov    %edx,%eax
  800a8f:	01 c0                	add    %eax,%eax
  800a91:	01 d0                	add    %edx,%eax
  800a93:	c1 e0 03             	shl    $0x3,%eax
  800a96:	01 c8                	add    %ecx,%eax
  800a98:	8a 40 04             	mov    0x4(%eax),%al
  800a9b:	84 c0                	test   %al,%al
  800a9d:	75 46                	jne    800ae5 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800a9f:	a1 24 40 80 00       	mov    0x804024,%eax
  800aa4:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800aaa:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800aad:	89 d0                	mov    %edx,%eax
  800aaf:	01 c0                	add    %eax,%eax
  800ab1:	01 d0                	add    %edx,%eax
  800ab3:	c1 e0 03             	shl    $0x3,%eax
  800ab6:	01 c8                	add    %ecx,%eax
  800ab8:	8b 00                	mov    (%eax),%eax
  800aba:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800abd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800ac0:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800ac5:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800ac7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800aca:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800ad1:	8b 45 08             	mov    0x8(%ebp),%eax
  800ad4:	01 c8                	add    %ecx,%eax
  800ad6:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800ad8:	39 c2                	cmp    %eax,%edx
  800ada:	75 09                	jne    800ae5 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800adc:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800ae3:	eb 15                	jmp    800afa <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ae5:	ff 45 e8             	incl   -0x18(%ebp)
  800ae8:	a1 24 40 80 00       	mov    0x804024,%eax
  800aed:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800af3:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800af6:	39 c2                	cmp    %eax,%edx
  800af8:	77 85                	ja     800a7f <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800afa:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800afe:	75 14                	jne    800b14 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b00:	83 ec 04             	sub    $0x4,%esp
  800b03:	68 28 37 80 00       	push   $0x803728
  800b08:	6a 3a                	push   $0x3a
  800b0a:	68 1c 37 80 00       	push   $0x80371c
  800b0f:	e8 88 fe ff ff       	call   80099c <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b14:	ff 45 f0             	incl   -0x10(%ebp)
  800b17:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b1a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b1d:	0f 8c 2f ff ff ff    	jl     800a52 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b23:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b2a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b31:	eb 26                	jmp    800b59 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b33:	a1 24 40 80 00       	mov    0x804024,%eax
  800b38:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b3e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b41:	89 d0                	mov    %edx,%eax
  800b43:	01 c0                	add    %eax,%eax
  800b45:	01 d0                	add    %edx,%eax
  800b47:	c1 e0 03             	shl    $0x3,%eax
  800b4a:	01 c8                	add    %ecx,%eax
  800b4c:	8a 40 04             	mov    0x4(%eax),%al
  800b4f:	3c 01                	cmp    $0x1,%al
  800b51:	75 03                	jne    800b56 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b53:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b56:	ff 45 e0             	incl   -0x20(%ebp)
  800b59:	a1 24 40 80 00       	mov    0x804024,%eax
  800b5e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b64:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b67:	39 c2                	cmp    %eax,%edx
  800b69:	77 c8                	ja     800b33 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b6b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b6e:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b71:	74 14                	je     800b87 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b73:	83 ec 04             	sub    $0x4,%esp
  800b76:	68 7c 37 80 00       	push   $0x80377c
  800b7b:	6a 44                	push   $0x44
  800b7d:	68 1c 37 80 00       	push   $0x80371c
  800b82:	e8 15 fe ff ff       	call   80099c <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800b87:	90                   	nop
  800b88:	c9                   	leave  
  800b89:	c3                   	ret    

00800b8a <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800b8a:	55                   	push   %ebp
  800b8b:	89 e5                	mov    %esp,%ebp
  800b8d:	53                   	push   %ebx
  800b8e:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800b91:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b94:	8b 00                	mov    (%eax),%eax
  800b96:	8d 48 01             	lea    0x1(%eax),%ecx
  800b99:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b9c:	89 0a                	mov    %ecx,(%edx)
  800b9e:	8b 55 08             	mov    0x8(%ebp),%edx
  800ba1:	88 d1                	mov    %dl,%cl
  800ba3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800ba6:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800baa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bad:	8b 00                	mov    (%eax),%eax
  800baf:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bb4:	75 30                	jne    800be6 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bb6:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800bbc:	a0 40 40 80 00       	mov    0x804040,%al
  800bc1:	0f b6 c0             	movzbl %al,%eax
  800bc4:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bc7:	8b 09                	mov    (%ecx),%ecx
  800bc9:	89 cb                	mov    %ecx,%ebx
  800bcb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bce:	83 c1 08             	add    $0x8,%ecx
  800bd1:	52                   	push   %edx
  800bd2:	50                   	push   %eax
  800bd3:	53                   	push   %ebx
  800bd4:	51                   	push   %ecx
  800bd5:	e8 79 17 00 00       	call   802353 <sys_cputs>
  800bda:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bdd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800be6:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be9:	8b 40 04             	mov    0x4(%eax),%eax
  800bec:	8d 50 01             	lea    0x1(%eax),%edx
  800bef:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bf2:	89 50 04             	mov    %edx,0x4(%eax)
}
  800bf5:	90                   	nop
  800bf6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800bf9:	c9                   	leave  
  800bfa:	c3                   	ret    

00800bfb <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800bfb:	55                   	push   %ebp
  800bfc:	89 e5                	mov    %esp,%ebp
  800bfe:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c04:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c0b:	00 00 00 
	b.cnt = 0;
  800c0e:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c15:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c18:	ff 75 0c             	pushl  0xc(%ebp)
  800c1b:	ff 75 08             	pushl  0x8(%ebp)
  800c1e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c24:	50                   	push   %eax
  800c25:	68 8a 0b 80 00       	push   $0x800b8a
  800c2a:	e8 5a 02 00 00       	call   800e89 <vprintfmt>
  800c2f:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c32:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800c38:	a0 40 40 80 00       	mov    0x804040,%al
  800c3d:	0f b6 c0             	movzbl %al,%eax
  800c40:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c46:	52                   	push   %edx
  800c47:	50                   	push   %eax
  800c48:	51                   	push   %ecx
  800c49:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c4f:	83 c0 08             	add    $0x8,%eax
  800c52:	50                   	push   %eax
  800c53:	e8 fb 16 00 00       	call   802353 <sys_cputs>
  800c58:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c5b:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800c62:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c68:	c9                   	leave  
  800c69:	c3                   	ret    

00800c6a <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c6a:	55                   	push   %ebp
  800c6b:	89 e5                	mov    %esp,%ebp
  800c6d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c70:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800c77:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c7a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800c80:	83 ec 08             	sub    $0x8,%esp
  800c83:	ff 75 f4             	pushl  -0xc(%ebp)
  800c86:	50                   	push   %eax
  800c87:	e8 6f ff ff ff       	call   800bfb <vcprintf>
  800c8c:	83 c4 10             	add    $0x10,%esp
  800c8f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800c92:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800c95:	c9                   	leave  
  800c96:	c3                   	ret    

00800c97 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800c97:	55                   	push   %ebp
  800c98:	89 e5                	mov    %esp,%ebp
  800c9a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c9d:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800ca4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca7:	c1 e0 08             	shl    $0x8,%eax
  800caa:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800caf:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cb2:	83 c0 04             	add    $0x4,%eax
  800cb5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cb8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cbb:	83 ec 08             	sub    $0x8,%esp
  800cbe:	ff 75 f4             	pushl  -0xc(%ebp)
  800cc1:	50                   	push   %eax
  800cc2:	e8 34 ff ff ff       	call   800bfb <vcprintf>
  800cc7:	83 c4 10             	add    $0x10,%esp
  800cca:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800ccd:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800cd4:	07 00 00 

	return cnt;
  800cd7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cda:	c9                   	leave  
  800cdb:	c3                   	ret    

00800cdc <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800cdc:	55                   	push   %ebp
  800cdd:	89 e5                	mov    %esp,%ebp
  800cdf:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800ce2:	e8 b0 16 00 00       	call   802397 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800ce7:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cea:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800ced:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf0:	83 ec 08             	sub    $0x8,%esp
  800cf3:	ff 75 f4             	pushl  -0xc(%ebp)
  800cf6:	50                   	push   %eax
  800cf7:	e8 ff fe ff ff       	call   800bfb <vcprintf>
  800cfc:	83 c4 10             	add    $0x10,%esp
  800cff:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d02:	e8 aa 16 00 00       	call   8023b1 <sys_unlock_cons>
	return cnt;
  800d07:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d0a:	c9                   	leave  
  800d0b:	c3                   	ret    

00800d0c <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d0c:	55                   	push   %ebp
  800d0d:	89 e5                	mov    %esp,%ebp
  800d0f:	53                   	push   %ebx
  800d10:	83 ec 14             	sub    $0x14,%esp
  800d13:	8b 45 10             	mov    0x10(%ebp),%eax
  800d16:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d19:	8b 45 14             	mov    0x14(%ebp),%eax
  800d1c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d1f:	8b 45 18             	mov    0x18(%ebp),%eax
  800d22:	ba 00 00 00 00       	mov    $0x0,%edx
  800d27:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d2a:	77 55                	ja     800d81 <printnum+0x75>
  800d2c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d2f:	72 05                	jb     800d36 <printnum+0x2a>
  800d31:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d34:	77 4b                	ja     800d81 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d36:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d39:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d3c:	8b 45 18             	mov    0x18(%ebp),%eax
  800d3f:	ba 00 00 00 00       	mov    $0x0,%edx
  800d44:	52                   	push   %edx
  800d45:	50                   	push   %eax
  800d46:	ff 75 f4             	pushl  -0xc(%ebp)
  800d49:	ff 75 f0             	pushl  -0x10(%ebp)
  800d4c:	e8 f7 22 00 00       	call   803048 <__udivdi3>
  800d51:	83 c4 10             	add    $0x10,%esp
  800d54:	83 ec 04             	sub    $0x4,%esp
  800d57:	ff 75 20             	pushl  0x20(%ebp)
  800d5a:	53                   	push   %ebx
  800d5b:	ff 75 18             	pushl  0x18(%ebp)
  800d5e:	52                   	push   %edx
  800d5f:	50                   	push   %eax
  800d60:	ff 75 0c             	pushl  0xc(%ebp)
  800d63:	ff 75 08             	pushl  0x8(%ebp)
  800d66:	e8 a1 ff ff ff       	call   800d0c <printnum>
  800d6b:	83 c4 20             	add    $0x20,%esp
  800d6e:	eb 1a                	jmp    800d8a <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d70:	83 ec 08             	sub    $0x8,%esp
  800d73:	ff 75 0c             	pushl  0xc(%ebp)
  800d76:	ff 75 20             	pushl  0x20(%ebp)
  800d79:	8b 45 08             	mov    0x8(%ebp),%eax
  800d7c:	ff d0                	call   *%eax
  800d7e:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800d81:	ff 4d 1c             	decl   0x1c(%ebp)
  800d84:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800d88:	7f e6                	jg     800d70 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800d8a:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800d8d:	bb 00 00 00 00       	mov    $0x0,%ebx
  800d92:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d95:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d98:	53                   	push   %ebx
  800d99:	51                   	push   %ecx
  800d9a:	52                   	push   %edx
  800d9b:	50                   	push   %eax
  800d9c:	e8 b7 23 00 00       	call   803158 <__umoddi3>
  800da1:	83 c4 10             	add    $0x10,%esp
  800da4:	05 f4 39 80 00       	add    $0x8039f4,%eax
  800da9:	8a 00                	mov    (%eax),%al
  800dab:	0f be c0             	movsbl %al,%eax
  800dae:	83 ec 08             	sub    $0x8,%esp
  800db1:	ff 75 0c             	pushl  0xc(%ebp)
  800db4:	50                   	push   %eax
  800db5:	8b 45 08             	mov    0x8(%ebp),%eax
  800db8:	ff d0                	call   *%eax
  800dba:	83 c4 10             	add    $0x10,%esp
}
  800dbd:	90                   	nop
  800dbe:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800dc1:	c9                   	leave  
  800dc2:	c3                   	ret    

00800dc3 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800dc3:	55                   	push   %ebp
  800dc4:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800dc6:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800dca:	7e 1c                	jle    800de8 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800dcc:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcf:	8b 00                	mov    (%eax),%eax
  800dd1:	8d 50 08             	lea    0x8(%eax),%edx
  800dd4:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd7:	89 10                	mov    %edx,(%eax)
  800dd9:	8b 45 08             	mov    0x8(%ebp),%eax
  800ddc:	8b 00                	mov    (%eax),%eax
  800dde:	83 e8 08             	sub    $0x8,%eax
  800de1:	8b 50 04             	mov    0x4(%eax),%edx
  800de4:	8b 00                	mov    (%eax),%eax
  800de6:	eb 40                	jmp    800e28 <getuint+0x65>
	else if (lflag)
  800de8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dec:	74 1e                	je     800e0c <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800dee:	8b 45 08             	mov    0x8(%ebp),%eax
  800df1:	8b 00                	mov    (%eax),%eax
  800df3:	8d 50 04             	lea    0x4(%eax),%edx
  800df6:	8b 45 08             	mov    0x8(%ebp),%eax
  800df9:	89 10                	mov    %edx,(%eax)
  800dfb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfe:	8b 00                	mov    (%eax),%eax
  800e00:	83 e8 04             	sub    $0x4,%eax
  800e03:	8b 00                	mov    (%eax),%eax
  800e05:	ba 00 00 00 00       	mov    $0x0,%edx
  800e0a:	eb 1c                	jmp    800e28 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0f:	8b 00                	mov    (%eax),%eax
  800e11:	8d 50 04             	lea    0x4(%eax),%edx
  800e14:	8b 45 08             	mov    0x8(%ebp),%eax
  800e17:	89 10                	mov    %edx,(%eax)
  800e19:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1c:	8b 00                	mov    (%eax),%eax
  800e1e:	83 e8 04             	sub    $0x4,%eax
  800e21:	8b 00                	mov    (%eax),%eax
  800e23:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e28:	5d                   	pop    %ebp
  800e29:	c3                   	ret    

00800e2a <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e2a:	55                   	push   %ebp
  800e2b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e2d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e31:	7e 1c                	jle    800e4f <getint+0x25>
		return va_arg(*ap, long long);
  800e33:	8b 45 08             	mov    0x8(%ebp),%eax
  800e36:	8b 00                	mov    (%eax),%eax
  800e38:	8d 50 08             	lea    0x8(%eax),%edx
  800e3b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3e:	89 10                	mov    %edx,(%eax)
  800e40:	8b 45 08             	mov    0x8(%ebp),%eax
  800e43:	8b 00                	mov    (%eax),%eax
  800e45:	83 e8 08             	sub    $0x8,%eax
  800e48:	8b 50 04             	mov    0x4(%eax),%edx
  800e4b:	8b 00                	mov    (%eax),%eax
  800e4d:	eb 38                	jmp    800e87 <getint+0x5d>
	else if (lflag)
  800e4f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e53:	74 1a                	je     800e6f <getint+0x45>
		return va_arg(*ap, long);
  800e55:	8b 45 08             	mov    0x8(%ebp),%eax
  800e58:	8b 00                	mov    (%eax),%eax
  800e5a:	8d 50 04             	lea    0x4(%eax),%edx
  800e5d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e60:	89 10                	mov    %edx,(%eax)
  800e62:	8b 45 08             	mov    0x8(%ebp),%eax
  800e65:	8b 00                	mov    (%eax),%eax
  800e67:	83 e8 04             	sub    $0x4,%eax
  800e6a:	8b 00                	mov    (%eax),%eax
  800e6c:	99                   	cltd   
  800e6d:	eb 18                	jmp    800e87 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e72:	8b 00                	mov    (%eax),%eax
  800e74:	8d 50 04             	lea    0x4(%eax),%edx
  800e77:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7a:	89 10                	mov    %edx,(%eax)
  800e7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7f:	8b 00                	mov    (%eax),%eax
  800e81:	83 e8 04             	sub    $0x4,%eax
  800e84:	8b 00                	mov    (%eax),%eax
  800e86:	99                   	cltd   
}
  800e87:	5d                   	pop    %ebp
  800e88:	c3                   	ret    

00800e89 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800e89:	55                   	push   %ebp
  800e8a:	89 e5                	mov    %esp,%ebp
  800e8c:	56                   	push   %esi
  800e8d:	53                   	push   %ebx
  800e8e:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800e91:	eb 17                	jmp    800eaa <vprintfmt+0x21>
			if (ch == '\0')
  800e93:	85 db                	test   %ebx,%ebx
  800e95:	0f 84 c1 03 00 00    	je     80125c <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800e9b:	83 ec 08             	sub    $0x8,%esp
  800e9e:	ff 75 0c             	pushl  0xc(%ebp)
  800ea1:	53                   	push   %ebx
  800ea2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ea5:	ff d0                	call   *%eax
  800ea7:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800eaa:	8b 45 10             	mov    0x10(%ebp),%eax
  800ead:	8d 50 01             	lea    0x1(%eax),%edx
  800eb0:	89 55 10             	mov    %edx,0x10(%ebp)
  800eb3:	8a 00                	mov    (%eax),%al
  800eb5:	0f b6 d8             	movzbl %al,%ebx
  800eb8:	83 fb 25             	cmp    $0x25,%ebx
  800ebb:	75 d6                	jne    800e93 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800ebd:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800ec1:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800ec8:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800ecf:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ed6:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800edd:	8b 45 10             	mov    0x10(%ebp),%eax
  800ee0:	8d 50 01             	lea    0x1(%eax),%edx
  800ee3:	89 55 10             	mov    %edx,0x10(%ebp)
  800ee6:	8a 00                	mov    (%eax),%al
  800ee8:	0f b6 d8             	movzbl %al,%ebx
  800eeb:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800eee:	83 f8 5b             	cmp    $0x5b,%eax
  800ef1:	0f 87 3d 03 00 00    	ja     801234 <vprintfmt+0x3ab>
  800ef7:	8b 04 85 18 3a 80 00 	mov    0x803a18(,%eax,4),%eax
  800efe:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f00:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f04:	eb d7                	jmp    800edd <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f06:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f0a:	eb d1                	jmp    800edd <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f0c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f13:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f16:	89 d0                	mov    %edx,%eax
  800f18:	c1 e0 02             	shl    $0x2,%eax
  800f1b:	01 d0                	add    %edx,%eax
  800f1d:	01 c0                	add    %eax,%eax
  800f1f:	01 d8                	add    %ebx,%eax
  800f21:	83 e8 30             	sub    $0x30,%eax
  800f24:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f27:	8b 45 10             	mov    0x10(%ebp),%eax
  800f2a:	8a 00                	mov    (%eax),%al
  800f2c:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f2f:	83 fb 2f             	cmp    $0x2f,%ebx
  800f32:	7e 3e                	jle    800f72 <vprintfmt+0xe9>
  800f34:	83 fb 39             	cmp    $0x39,%ebx
  800f37:	7f 39                	jg     800f72 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f39:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f3c:	eb d5                	jmp    800f13 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f3e:	8b 45 14             	mov    0x14(%ebp),%eax
  800f41:	83 c0 04             	add    $0x4,%eax
  800f44:	89 45 14             	mov    %eax,0x14(%ebp)
  800f47:	8b 45 14             	mov    0x14(%ebp),%eax
  800f4a:	83 e8 04             	sub    $0x4,%eax
  800f4d:	8b 00                	mov    (%eax),%eax
  800f4f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f52:	eb 1f                	jmp    800f73 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f54:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f58:	79 83                	jns    800edd <vprintfmt+0x54>
				width = 0;
  800f5a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f61:	e9 77 ff ff ff       	jmp    800edd <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f66:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f6d:	e9 6b ff ff ff       	jmp    800edd <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f72:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f73:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f77:	0f 89 60 ff ff ff    	jns    800edd <vprintfmt+0x54>
				width = precision, precision = -1;
  800f7d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f80:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800f83:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800f8a:	e9 4e ff ff ff       	jmp    800edd <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800f8f:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800f92:	e9 46 ff ff ff       	jmp    800edd <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800f97:	8b 45 14             	mov    0x14(%ebp),%eax
  800f9a:	83 c0 04             	add    $0x4,%eax
  800f9d:	89 45 14             	mov    %eax,0x14(%ebp)
  800fa0:	8b 45 14             	mov    0x14(%ebp),%eax
  800fa3:	83 e8 04             	sub    $0x4,%eax
  800fa6:	8b 00                	mov    (%eax),%eax
  800fa8:	83 ec 08             	sub    $0x8,%esp
  800fab:	ff 75 0c             	pushl  0xc(%ebp)
  800fae:	50                   	push   %eax
  800faf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb2:	ff d0                	call   *%eax
  800fb4:	83 c4 10             	add    $0x10,%esp
			break;
  800fb7:	e9 9b 02 00 00       	jmp    801257 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fbc:	8b 45 14             	mov    0x14(%ebp),%eax
  800fbf:	83 c0 04             	add    $0x4,%eax
  800fc2:	89 45 14             	mov    %eax,0x14(%ebp)
  800fc5:	8b 45 14             	mov    0x14(%ebp),%eax
  800fc8:	83 e8 04             	sub    $0x4,%eax
  800fcb:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800fcd:	85 db                	test   %ebx,%ebx
  800fcf:	79 02                	jns    800fd3 <vprintfmt+0x14a>
				err = -err;
  800fd1:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800fd3:	83 fb 64             	cmp    $0x64,%ebx
  800fd6:	7f 0b                	jg     800fe3 <vprintfmt+0x15a>
  800fd8:	8b 34 9d 60 38 80 00 	mov    0x803860(,%ebx,4),%esi
  800fdf:	85 f6                	test   %esi,%esi
  800fe1:	75 19                	jne    800ffc <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800fe3:	53                   	push   %ebx
  800fe4:	68 05 3a 80 00       	push   $0x803a05
  800fe9:	ff 75 0c             	pushl  0xc(%ebp)
  800fec:	ff 75 08             	pushl  0x8(%ebp)
  800fef:	e8 70 02 00 00       	call   801264 <printfmt>
  800ff4:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ff7:	e9 5b 02 00 00       	jmp    801257 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ffc:	56                   	push   %esi
  800ffd:	68 0e 3a 80 00       	push   $0x803a0e
  801002:	ff 75 0c             	pushl  0xc(%ebp)
  801005:	ff 75 08             	pushl  0x8(%ebp)
  801008:	e8 57 02 00 00       	call   801264 <printfmt>
  80100d:	83 c4 10             	add    $0x10,%esp
			break;
  801010:	e9 42 02 00 00       	jmp    801257 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801015:	8b 45 14             	mov    0x14(%ebp),%eax
  801018:	83 c0 04             	add    $0x4,%eax
  80101b:	89 45 14             	mov    %eax,0x14(%ebp)
  80101e:	8b 45 14             	mov    0x14(%ebp),%eax
  801021:	83 e8 04             	sub    $0x4,%eax
  801024:	8b 30                	mov    (%eax),%esi
  801026:	85 f6                	test   %esi,%esi
  801028:	75 05                	jne    80102f <vprintfmt+0x1a6>
				p = "(null)";
  80102a:	be 11 3a 80 00       	mov    $0x803a11,%esi
			if (width > 0 && padc != '-')
  80102f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801033:	7e 6d                	jle    8010a2 <vprintfmt+0x219>
  801035:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801039:	74 67                	je     8010a2 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80103b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80103e:	83 ec 08             	sub    $0x8,%esp
  801041:	50                   	push   %eax
  801042:	56                   	push   %esi
  801043:	e8 1e 03 00 00       	call   801366 <strnlen>
  801048:	83 c4 10             	add    $0x10,%esp
  80104b:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80104e:	eb 16                	jmp    801066 <vprintfmt+0x1dd>
					putch(padc, putdat);
  801050:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801054:	83 ec 08             	sub    $0x8,%esp
  801057:	ff 75 0c             	pushl  0xc(%ebp)
  80105a:	50                   	push   %eax
  80105b:	8b 45 08             	mov    0x8(%ebp),%eax
  80105e:	ff d0                	call   *%eax
  801060:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801063:	ff 4d e4             	decl   -0x1c(%ebp)
  801066:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80106a:	7f e4                	jg     801050 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80106c:	eb 34                	jmp    8010a2 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80106e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801072:	74 1c                	je     801090 <vprintfmt+0x207>
  801074:	83 fb 1f             	cmp    $0x1f,%ebx
  801077:	7e 05                	jle    80107e <vprintfmt+0x1f5>
  801079:	83 fb 7e             	cmp    $0x7e,%ebx
  80107c:	7e 12                	jle    801090 <vprintfmt+0x207>
					putch('?', putdat);
  80107e:	83 ec 08             	sub    $0x8,%esp
  801081:	ff 75 0c             	pushl  0xc(%ebp)
  801084:	6a 3f                	push   $0x3f
  801086:	8b 45 08             	mov    0x8(%ebp),%eax
  801089:	ff d0                	call   *%eax
  80108b:	83 c4 10             	add    $0x10,%esp
  80108e:	eb 0f                	jmp    80109f <vprintfmt+0x216>
				else
					putch(ch, putdat);
  801090:	83 ec 08             	sub    $0x8,%esp
  801093:	ff 75 0c             	pushl  0xc(%ebp)
  801096:	53                   	push   %ebx
  801097:	8b 45 08             	mov    0x8(%ebp),%eax
  80109a:	ff d0                	call   *%eax
  80109c:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80109f:	ff 4d e4             	decl   -0x1c(%ebp)
  8010a2:	89 f0                	mov    %esi,%eax
  8010a4:	8d 70 01             	lea    0x1(%eax),%esi
  8010a7:	8a 00                	mov    (%eax),%al
  8010a9:	0f be d8             	movsbl %al,%ebx
  8010ac:	85 db                	test   %ebx,%ebx
  8010ae:	74 24                	je     8010d4 <vprintfmt+0x24b>
  8010b0:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010b4:	78 b8                	js     80106e <vprintfmt+0x1e5>
  8010b6:	ff 4d e0             	decl   -0x20(%ebp)
  8010b9:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010bd:	79 af                	jns    80106e <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010bf:	eb 13                	jmp    8010d4 <vprintfmt+0x24b>
				putch(' ', putdat);
  8010c1:	83 ec 08             	sub    $0x8,%esp
  8010c4:	ff 75 0c             	pushl  0xc(%ebp)
  8010c7:	6a 20                	push   $0x20
  8010c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010cc:	ff d0                	call   *%eax
  8010ce:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010d1:	ff 4d e4             	decl   -0x1c(%ebp)
  8010d4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010d8:	7f e7                	jg     8010c1 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010da:	e9 78 01 00 00       	jmp    801257 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010df:	83 ec 08             	sub    $0x8,%esp
  8010e2:	ff 75 e8             	pushl  -0x18(%ebp)
  8010e5:	8d 45 14             	lea    0x14(%ebp),%eax
  8010e8:	50                   	push   %eax
  8010e9:	e8 3c fd ff ff       	call   800e2a <getint>
  8010ee:	83 c4 10             	add    $0x10,%esp
  8010f1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010f4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8010f7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010fa:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010fd:	85 d2                	test   %edx,%edx
  8010ff:	79 23                	jns    801124 <vprintfmt+0x29b>
				putch('-', putdat);
  801101:	83 ec 08             	sub    $0x8,%esp
  801104:	ff 75 0c             	pushl  0xc(%ebp)
  801107:	6a 2d                	push   $0x2d
  801109:	8b 45 08             	mov    0x8(%ebp),%eax
  80110c:	ff d0                	call   *%eax
  80110e:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801111:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801114:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801117:	f7 d8                	neg    %eax
  801119:	83 d2 00             	adc    $0x0,%edx
  80111c:	f7 da                	neg    %edx
  80111e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801121:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801124:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80112b:	e9 bc 00 00 00       	jmp    8011ec <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801130:	83 ec 08             	sub    $0x8,%esp
  801133:	ff 75 e8             	pushl  -0x18(%ebp)
  801136:	8d 45 14             	lea    0x14(%ebp),%eax
  801139:	50                   	push   %eax
  80113a:	e8 84 fc ff ff       	call   800dc3 <getuint>
  80113f:	83 c4 10             	add    $0x10,%esp
  801142:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801145:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801148:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80114f:	e9 98 00 00 00       	jmp    8011ec <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801154:	83 ec 08             	sub    $0x8,%esp
  801157:	ff 75 0c             	pushl  0xc(%ebp)
  80115a:	6a 58                	push   $0x58
  80115c:	8b 45 08             	mov    0x8(%ebp),%eax
  80115f:	ff d0                	call   *%eax
  801161:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801164:	83 ec 08             	sub    $0x8,%esp
  801167:	ff 75 0c             	pushl  0xc(%ebp)
  80116a:	6a 58                	push   $0x58
  80116c:	8b 45 08             	mov    0x8(%ebp),%eax
  80116f:	ff d0                	call   *%eax
  801171:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801174:	83 ec 08             	sub    $0x8,%esp
  801177:	ff 75 0c             	pushl  0xc(%ebp)
  80117a:	6a 58                	push   $0x58
  80117c:	8b 45 08             	mov    0x8(%ebp),%eax
  80117f:	ff d0                	call   *%eax
  801181:	83 c4 10             	add    $0x10,%esp
			break;
  801184:	e9 ce 00 00 00       	jmp    801257 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801189:	83 ec 08             	sub    $0x8,%esp
  80118c:	ff 75 0c             	pushl  0xc(%ebp)
  80118f:	6a 30                	push   $0x30
  801191:	8b 45 08             	mov    0x8(%ebp),%eax
  801194:	ff d0                	call   *%eax
  801196:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801199:	83 ec 08             	sub    $0x8,%esp
  80119c:	ff 75 0c             	pushl  0xc(%ebp)
  80119f:	6a 78                	push   $0x78
  8011a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011a4:	ff d0                	call   *%eax
  8011a6:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011a9:	8b 45 14             	mov    0x14(%ebp),%eax
  8011ac:	83 c0 04             	add    $0x4,%eax
  8011af:	89 45 14             	mov    %eax,0x14(%ebp)
  8011b2:	8b 45 14             	mov    0x14(%ebp),%eax
  8011b5:	83 e8 04             	sub    $0x4,%eax
  8011b8:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011ba:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011bd:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011c4:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011cb:	eb 1f                	jmp    8011ec <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011cd:	83 ec 08             	sub    $0x8,%esp
  8011d0:	ff 75 e8             	pushl  -0x18(%ebp)
  8011d3:	8d 45 14             	lea    0x14(%ebp),%eax
  8011d6:	50                   	push   %eax
  8011d7:	e8 e7 fb ff ff       	call   800dc3 <getuint>
  8011dc:	83 c4 10             	add    $0x10,%esp
  8011df:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011e2:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8011e5:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8011ec:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8011f0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011f3:	83 ec 04             	sub    $0x4,%esp
  8011f6:	52                   	push   %edx
  8011f7:	ff 75 e4             	pushl  -0x1c(%ebp)
  8011fa:	50                   	push   %eax
  8011fb:	ff 75 f4             	pushl  -0xc(%ebp)
  8011fe:	ff 75 f0             	pushl  -0x10(%ebp)
  801201:	ff 75 0c             	pushl  0xc(%ebp)
  801204:	ff 75 08             	pushl  0x8(%ebp)
  801207:	e8 00 fb ff ff       	call   800d0c <printnum>
  80120c:	83 c4 20             	add    $0x20,%esp
			break;
  80120f:	eb 46                	jmp    801257 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801211:	83 ec 08             	sub    $0x8,%esp
  801214:	ff 75 0c             	pushl  0xc(%ebp)
  801217:	53                   	push   %ebx
  801218:	8b 45 08             	mov    0x8(%ebp),%eax
  80121b:	ff d0                	call   *%eax
  80121d:	83 c4 10             	add    $0x10,%esp
			break;
  801220:	eb 35                	jmp    801257 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801222:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801229:	eb 2c                	jmp    801257 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80122b:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801232:	eb 23                	jmp    801257 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801234:	83 ec 08             	sub    $0x8,%esp
  801237:	ff 75 0c             	pushl  0xc(%ebp)
  80123a:	6a 25                	push   $0x25
  80123c:	8b 45 08             	mov    0x8(%ebp),%eax
  80123f:	ff d0                	call   *%eax
  801241:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801244:	ff 4d 10             	decl   0x10(%ebp)
  801247:	eb 03                	jmp    80124c <vprintfmt+0x3c3>
  801249:	ff 4d 10             	decl   0x10(%ebp)
  80124c:	8b 45 10             	mov    0x10(%ebp),%eax
  80124f:	48                   	dec    %eax
  801250:	8a 00                	mov    (%eax),%al
  801252:	3c 25                	cmp    $0x25,%al
  801254:	75 f3                	jne    801249 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801256:	90                   	nop
		}
	}
  801257:	e9 35 fc ff ff       	jmp    800e91 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80125c:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80125d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801260:	5b                   	pop    %ebx
  801261:	5e                   	pop    %esi
  801262:	5d                   	pop    %ebp
  801263:	c3                   	ret    

00801264 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801264:	55                   	push   %ebp
  801265:	89 e5                	mov    %esp,%ebp
  801267:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80126a:	8d 45 10             	lea    0x10(%ebp),%eax
  80126d:	83 c0 04             	add    $0x4,%eax
  801270:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801273:	8b 45 10             	mov    0x10(%ebp),%eax
  801276:	ff 75 f4             	pushl  -0xc(%ebp)
  801279:	50                   	push   %eax
  80127a:	ff 75 0c             	pushl  0xc(%ebp)
  80127d:	ff 75 08             	pushl  0x8(%ebp)
  801280:	e8 04 fc ff ff       	call   800e89 <vprintfmt>
  801285:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801288:	90                   	nop
  801289:	c9                   	leave  
  80128a:	c3                   	ret    

0080128b <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80128b:	55                   	push   %ebp
  80128c:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80128e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801291:	8b 40 08             	mov    0x8(%eax),%eax
  801294:	8d 50 01             	lea    0x1(%eax),%edx
  801297:	8b 45 0c             	mov    0xc(%ebp),%eax
  80129a:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80129d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a0:	8b 10                	mov    (%eax),%edx
  8012a2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a5:	8b 40 04             	mov    0x4(%eax),%eax
  8012a8:	39 c2                	cmp    %eax,%edx
  8012aa:	73 12                	jae    8012be <sprintputch+0x33>
		*b->buf++ = ch;
  8012ac:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012af:	8b 00                	mov    (%eax),%eax
  8012b1:	8d 48 01             	lea    0x1(%eax),%ecx
  8012b4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012b7:	89 0a                	mov    %ecx,(%edx)
  8012b9:	8b 55 08             	mov    0x8(%ebp),%edx
  8012bc:	88 10                	mov    %dl,(%eax)
}
  8012be:	90                   	nop
  8012bf:	5d                   	pop    %ebp
  8012c0:	c3                   	ret    

008012c1 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012c1:	55                   	push   %ebp
  8012c2:	89 e5                	mov    %esp,%ebp
  8012c4:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ca:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012d0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d6:	01 d0                	add    %edx,%eax
  8012d8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012db:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8012e2:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012e6:	74 06                	je     8012ee <vsnprintf+0x2d>
  8012e8:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012ec:	7f 07                	jg     8012f5 <vsnprintf+0x34>
		return -E_INVAL;
  8012ee:	b8 03 00 00 00       	mov    $0x3,%eax
  8012f3:	eb 20                	jmp    801315 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8012f5:	ff 75 14             	pushl  0x14(%ebp)
  8012f8:	ff 75 10             	pushl  0x10(%ebp)
  8012fb:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8012fe:	50                   	push   %eax
  8012ff:	68 8b 12 80 00       	push   $0x80128b
  801304:	e8 80 fb ff ff       	call   800e89 <vprintfmt>
  801309:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80130c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80130f:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801312:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801315:	c9                   	leave  
  801316:	c3                   	ret    

00801317 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801317:	55                   	push   %ebp
  801318:	89 e5                	mov    %esp,%ebp
  80131a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80131d:	8d 45 10             	lea    0x10(%ebp),%eax
  801320:	83 c0 04             	add    $0x4,%eax
  801323:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801326:	8b 45 10             	mov    0x10(%ebp),%eax
  801329:	ff 75 f4             	pushl  -0xc(%ebp)
  80132c:	50                   	push   %eax
  80132d:	ff 75 0c             	pushl  0xc(%ebp)
  801330:	ff 75 08             	pushl  0x8(%ebp)
  801333:	e8 89 ff ff ff       	call   8012c1 <vsnprintf>
  801338:	83 c4 10             	add    $0x10,%esp
  80133b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80133e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801341:	c9                   	leave  
  801342:	c3                   	ret    

00801343 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801343:	55                   	push   %ebp
  801344:	89 e5                	mov    %esp,%ebp
  801346:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801349:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801350:	eb 06                	jmp    801358 <strlen+0x15>
		n++;
  801352:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801355:	ff 45 08             	incl   0x8(%ebp)
  801358:	8b 45 08             	mov    0x8(%ebp),%eax
  80135b:	8a 00                	mov    (%eax),%al
  80135d:	84 c0                	test   %al,%al
  80135f:	75 f1                	jne    801352 <strlen+0xf>
		n++;
	return n;
  801361:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801364:	c9                   	leave  
  801365:	c3                   	ret    

00801366 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801366:	55                   	push   %ebp
  801367:	89 e5                	mov    %esp,%ebp
  801369:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80136c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801373:	eb 09                	jmp    80137e <strnlen+0x18>
		n++;
  801375:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801378:	ff 45 08             	incl   0x8(%ebp)
  80137b:	ff 4d 0c             	decl   0xc(%ebp)
  80137e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801382:	74 09                	je     80138d <strnlen+0x27>
  801384:	8b 45 08             	mov    0x8(%ebp),%eax
  801387:	8a 00                	mov    (%eax),%al
  801389:	84 c0                	test   %al,%al
  80138b:	75 e8                	jne    801375 <strnlen+0xf>
		n++;
	return n;
  80138d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801390:	c9                   	leave  
  801391:	c3                   	ret    

00801392 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801392:	55                   	push   %ebp
  801393:	89 e5                	mov    %esp,%ebp
  801395:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801398:	8b 45 08             	mov    0x8(%ebp),%eax
  80139b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80139e:	90                   	nop
  80139f:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a2:	8d 50 01             	lea    0x1(%eax),%edx
  8013a5:	89 55 08             	mov    %edx,0x8(%ebp)
  8013a8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013ab:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013ae:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013b1:	8a 12                	mov    (%edx),%dl
  8013b3:	88 10                	mov    %dl,(%eax)
  8013b5:	8a 00                	mov    (%eax),%al
  8013b7:	84 c0                	test   %al,%al
  8013b9:	75 e4                	jne    80139f <strcpy+0xd>
		/* do nothing */;
	return ret;
  8013bb:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013be:	c9                   	leave  
  8013bf:	c3                   	ret    

008013c0 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8013c0:	55                   	push   %ebp
  8013c1:	89 e5                	mov    %esp,%ebp
  8013c3:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8013c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8013cc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013d3:	eb 1f                	jmp    8013f4 <strncpy+0x34>
		*dst++ = *src;
  8013d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013d8:	8d 50 01             	lea    0x1(%eax),%edx
  8013db:	89 55 08             	mov    %edx,0x8(%ebp)
  8013de:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013e1:	8a 12                	mov    (%edx),%dl
  8013e3:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8013e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013e8:	8a 00                	mov    (%eax),%al
  8013ea:	84 c0                	test   %al,%al
  8013ec:	74 03                	je     8013f1 <strncpy+0x31>
			src++;
  8013ee:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8013f1:	ff 45 fc             	incl   -0x4(%ebp)
  8013f4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013f7:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013fa:	72 d9                	jb     8013d5 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8013fc:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013ff:	c9                   	leave  
  801400:	c3                   	ret    

00801401 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801401:	55                   	push   %ebp
  801402:	89 e5                	mov    %esp,%ebp
  801404:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801407:	8b 45 08             	mov    0x8(%ebp),%eax
  80140a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80140d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801411:	74 30                	je     801443 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801413:	eb 16                	jmp    80142b <strlcpy+0x2a>
			*dst++ = *src++;
  801415:	8b 45 08             	mov    0x8(%ebp),%eax
  801418:	8d 50 01             	lea    0x1(%eax),%edx
  80141b:	89 55 08             	mov    %edx,0x8(%ebp)
  80141e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801421:	8d 4a 01             	lea    0x1(%edx),%ecx
  801424:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801427:	8a 12                	mov    (%edx),%dl
  801429:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80142b:	ff 4d 10             	decl   0x10(%ebp)
  80142e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801432:	74 09                	je     80143d <strlcpy+0x3c>
  801434:	8b 45 0c             	mov    0xc(%ebp),%eax
  801437:	8a 00                	mov    (%eax),%al
  801439:	84 c0                	test   %al,%al
  80143b:	75 d8                	jne    801415 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80143d:	8b 45 08             	mov    0x8(%ebp),%eax
  801440:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801443:	8b 55 08             	mov    0x8(%ebp),%edx
  801446:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801449:	29 c2                	sub    %eax,%edx
  80144b:	89 d0                	mov    %edx,%eax
}
  80144d:	c9                   	leave  
  80144e:	c3                   	ret    

0080144f <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80144f:	55                   	push   %ebp
  801450:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801452:	eb 06                	jmp    80145a <strcmp+0xb>
		p++, q++;
  801454:	ff 45 08             	incl   0x8(%ebp)
  801457:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80145a:	8b 45 08             	mov    0x8(%ebp),%eax
  80145d:	8a 00                	mov    (%eax),%al
  80145f:	84 c0                	test   %al,%al
  801461:	74 0e                	je     801471 <strcmp+0x22>
  801463:	8b 45 08             	mov    0x8(%ebp),%eax
  801466:	8a 10                	mov    (%eax),%dl
  801468:	8b 45 0c             	mov    0xc(%ebp),%eax
  80146b:	8a 00                	mov    (%eax),%al
  80146d:	38 c2                	cmp    %al,%dl
  80146f:	74 e3                	je     801454 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801471:	8b 45 08             	mov    0x8(%ebp),%eax
  801474:	8a 00                	mov    (%eax),%al
  801476:	0f b6 d0             	movzbl %al,%edx
  801479:	8b 45 0c             	mov    0xc(%ebp),%eax
  80147c:	8a 00                	mov    (%eax),%al
  80147e:	0f b6 c0             	movzbl %al,%eax
  801481:	29 c2                	sub    %eax,%edx
  801483:	89 d0                	mov    %edx,%eax
}
  801485:	5d                   	pop    %ebp
  801486:	c3                   	ret    

00801487 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801487:	55                   	push   %ebp
  801488:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80148a:	eb 09                	jmp    801495 <strncmp+0xe>
		n--, p++, q++;
  80148c:	ff 4d 10             	decl   0x10(%ebp)
  80148f:	ff 45 08             	incl   0x8(%ebp)
  801492:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801495:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801499:	74 17                	je     8014b2 <strncmp+0x2b>
  80149b:	8b 45 08             	mov    0x8(%ebp),%eax
  80149e:	8a 00                	mov    (%eax),%al
  8014a0:	84 c0                	test   %al,%al
  8014a2:	74 0e                	je     8014b2 <strncmp+0x2b>
  8014a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014a7:	8a 10                	mov    (%eax),%dl
  8014a9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ac:	8a 00                	mov    (%eax),%al
  8014ae:	38 c2                	cmp    %al,%dl
  8014b0:	74 da                	je     80148c <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014b2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014b6:	75 07                	jne    8014bf <strncmp+0x38>
		return 0;
  8014b8:	b8 00 00 00 00       	mov    $0x0,%eax
  8014bd:	eb 14                	jmp    8014d3 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8014bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c2:	8a 00                	mov    (%eax),%al
  8014c4:	0f b6 d0             	movzbl %al,%edx
  8014c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ca:	8a 00                	mov    (%eax),%al
  8014cc:	0f b6 c0             	movzbl %al,%eax
  8014cf:	29 c2                	sub    %eax,%edx
  8014d1:	89 d0                	mov    %edx,%eax
}
  8014d3:	5d                   	pop    %ebp
  8014d4:	c3                   	ret    

008014d5 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8014d5:	55                   	push   %ebp
  8014d6:	89 e5                	mov    %esp,%ebp
  8014d8:	83 ec 04             	sub    $0x4,%esp
  8014db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014de:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8014e1:	eb 12                	jmp    8014f5 <strchr+0x20>
		if (*s == c)
  8014e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e6:	8a 00                	mov    (%eax),%al
  8014e8:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8014eb:	75 05                	jne    8014f2 <strchr+0x1d>
			return (char *) s;
  8014ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f0:	eb 11                	jmp    801503 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8014f2:	ff 45 08             	incl   0x8(%ebp)
  8014f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f8:	8a 00                	mov    (%eax),%al
  8014fa:	84 c0                	test   %al,%al
  8014fc:	75 e5                	jne    8014e3 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8014fe:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801503:	c9                   	leave  
  801504:	c3                   	ret    

00801505 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801505:	55                   	push   %ebp
  801506:	89 e5                	mov    %esp,%ebp
  801508:	83 ec 04             	sub    $0x4,%esp
  80150b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80150e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801511:	eb 0d                	jmp    801520 <strfind+0x1b>
		if (*s == c)
  801513:	8b 45 08             	mov    0x8(%ebp),%eax
  801516:	8a 00                	mov    (%eax),%al
  801518:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80151b:	74 0e                	je     80152b <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80151d:	ff 45 08             	incl   0x8(%ebp)
  801520:	8b 45 08             	mov    0x8(%ebp),%eax
  801523:	8a 00                	mov    (%eax),%al
  801525:	84 c0                	test   %al,%al
  801527:	75 ea                	jne    801513 <strfind+0xe>
  801529:	eb 01                	jmp    80152c <strfind+0x27>
		if (*s == c)
			break;
  80152b:	90                   	nop
	return (char *) s;
  80152c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80152f:	c9                   	leave  
  801530:	c3                   	ret    

00801531 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801531:	55                   	push   %ebp
  801532:	89 e5                	mov    %esp,%ebp
  801534:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801537:	8b 45 08             	mov    0x8(%ebp),%eax
  80153a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80153d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801541:	76 63                	jbe    8015a6 <memset+0x75>
		uint64 data_block = c;
  801543:	8b 45 0c             	mov    0xc(%ebp),%eax
  801546:	99                   	cltd   
  801547:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80154a:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80154d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801550:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801553:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801557:	c1 e0 08             	shl    $0x8,%eax
  80155a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80155d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801560:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801563:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801566:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80156a:	c1 e0 10             	shl    $0x10,%eax
  80156d:	09 45 f0             	or     %eax,-0x10(%ebp)
  801570:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801573:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801576:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801579:	89 c2                	mov    %eax,%edx
  80157b:	b8 00 00 00 00       	mov    $0x0,%eax
  801580:	09 45 f0             	or     %eax,-0x10(%ebp)
  801583:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801586:	eb 18                	jmp    8015a0 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801588:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80158b:	8d 41 08             	lea    0x8(%ecx),%eax
  80158e:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801591:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801594:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801597:	89 01                	mov    %eax,(%ecx)
  801599:	89 51 04             	mov    %edx,0x4(%ecx)
  80159c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8015a0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015a4:	77 e2                	ja     801588 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015a6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015aa:	74 23                	je     8015cf <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015af:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015b2:	eb 0e                	jmp    8015c2 <memset+0x91>
			*p8++ = (uint8)c;
  8015b4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015b7:	8d 50 01             	lea    0x1(%eax),%edx
  8015ba:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8015bd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015c0:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8015c2:	8b 45 10             	mov    0x10(%ebp),%eax
  8015c5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015c8:	89 55 10             	mov    %edx,0x10(%ebp)
  8015cb:	85 c0                	test   %eax,%eax
  8015cd:	75 e5                	jne    8015b4 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8015cf:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015d2:	c9                   	leave  
  8015d3:	c3                   	ret    

008015d4 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8015d4:	55                   	push   %ebp
  8015d5:	89 e5                	mov    %esp,%ebp
  8015d7:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8015da:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015dd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8015e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8015e3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8015e6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015ea:	76 24                	jbe    801610 <memcpy+0x3c>
		while(n >= 8){
  8015ec:	eb 1c                	jmp    80160a <memcpy+0x36>
			*d64 = *s64;
  8015ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015f1:	8b 50 04             	mov    0x4(%eax),%edx
  8015f4:	8b 00                	mov    (%eax),%eax
  8015f6:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8015f9:	89 01                	mov    %eax,(%ecx)
  8015fb:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8015fe:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801602:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801606:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80160a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80160e:	77 de                	ja     8015ee <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801610:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801614:	74 31                	je     801647 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801616:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801619:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80161c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80161f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801622:	eb 16                	jmp    80163a <memcpy+0x66>
			*d8++ = *s8++;
  801624:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801627:	8d 50 01             	lea    0x1(%eax),%edx
  80162a:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80162d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801630:	8d 4a 01             	lea    0x1(%edx),%ecx
  801633:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801636:	8a 12                	mov    (%edx),%dl
  801638:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80163a:	8b 45 10             	mov    0x10(%ebp),%eax
  80163d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801640:	89 55 10             	mov    %edx,0x10(%ebp)
  801643:	85 c0                	test   %eax,%eax
  801645:	75 dd                	jne    801624 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801647:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80164a:	c9                   	leave  
  80164b:	c3                   	ret    

0080164c <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80164c:	55                   	push   %ebp
  80164d:	89 e5                	mov    %esp,%ebp
  80164f:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801652:	8b 45 0c             	mov    0xc(%ebp),%eax
  801655:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801658:	8b 45 08             	mov    0x8(%ebp),%eax
  80165b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80165e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801661:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801664:	73 50                	jae    8016b6 <memmove+0x6a>
  801666:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801669:	8b 45 10             	mov    0x10(%ebp),%eax
  80166c:	01 d0                	add    %edx,%eax
  80166e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801671:	76 43                	jbe    8016b6 <memmove+0x6a>
		s += n;
  801673:	8b 45 10             	mov    0x10(%ebp),%eax
  801676:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801679:	8b 45 10             	mov    0x10(%ebp),%eax
  80167c:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80167f:	eb 10                	jmp    801691 <memmove+0x45>
			*--d = *--s;
  801681:	ff 4d f8             	decl   -0x8(%ebp)
  801684:	ff 4d fc             	decl   -0x4(%ebp)
  801687:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80168a:	8a 10                	mov    (%eax),%dl
  80168c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80168f:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801691:	8b 45 10             	mov    0x10(%ebp),%eax
  801694:	8d 50 ff             	lea    -0x1(%eax),%edx
  801697:	89 55 10             	mov    %edx,0x10(%ebp)
  80169a:	85 c0                	test   %eax,%eax
  80169c:	75 e3                	jne    801681 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80169e:	eb 23                	jmp    8016c3 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8016a0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016a3:	8d 50 01             	lea    0x1(%eax),%edx
  8016a6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016a9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016ac:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016af:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016b2:	8a 12                	mov    (%edx),%dl
  8016b4:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016b6:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016bc:	89 55 10             	mov    %edx,0x10(%ebp)
  8016bf:	85 c0                	test   %eax,%eax
  8016c1:	75 dd                	jne    8016a0 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8016c3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016c6:	c9                   	leave  
  8016c7:	c3                   	ret    

008016c8 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8016c8:	55                   	push   %ebp
  8016c9:	89 e5                	mov    %esp,%ebp
  8016cb:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8016ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8016d4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016d7:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8016da:	eb 2a                	jmp    801706 <memcmp+0x3e>
		if (*s1 != *s2)
  8016dc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016df:	8a 10                	mov    (%eax),%dl
  8016e1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016e4:	8a 00                	mov    (%eax),%al
  8016e6:	38 c2                	cmp    %al,%dl
  8016e8:	74 16                	je     801700 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8016ea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016ed:	8a 00                	mov    (%eax),%al
  8016ef:	0f b6 d0             	movzbl %al,%edx
  8016f2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016f5:	8a 00                	mov    (%eax),%al
  8016f7:	0f b6 c0             	movzbl %al,%eax
  8016fa:	29 c2                	sub    %eax,%edx
  8016fc:	89 d0                	mov    %edx,%eax
  8016fe:	eb 18                	jmp    801718 <memcmp+0x50>
		s1++, s2++;
  801700:	ff 45 fc             	incl   -0x4(%ebp)
  801703:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801706:	8b 45 10             	mov    0x10(%ebp),%eax
  801709:	8d 50 ff             	lea    -0x1(%eax),%edx
  80170c:	89 55 10             	mov    %edx,0x10(%ebp)
  80170f:	85 c0                	test   %eax,%eax
  801711:	75 c9                	jne    8016dc <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801713:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801718:	c9                   	leave  
  801719:	c3                   	ret    

0080171a <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80171a:	55                   	push   %ebp
  80171b:	89 e5                	mov    %esp,%ebp
  80171d:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801720:	8b 55 08             	mov    0x8(%ebp),%edx
  801723:	8b 45 10             	mov    0x10(%ebp),%eax
  801726:	01 d0                	add    %edx,%eax
  801728:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80172b:	eb 15                	jmp    801742 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80172d:	8b 45 08             	mov    0x8(%ebp),%eax
  801730:	8a 00                	mov    (%eax),%al
  801732:	0f b6 d0             	movzbl %al,%edx
  801735:	8b 45 0c             	mov    0xc(%ebp),%eax
  801738:	0f b6 c0             	movzbl %al,%eax
  80173b:	39 c2                	cmp    %eax,%edx
  80173d:	74 0d                	je     80174c <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80173f:	ff 45 08             	incl   0x8(%ebp)
  801742:	8b 45 08             	mov    0x8(%ebp),%eax
  801745:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801748:	72 e3                	jb     80172d <memfind+0x13>
  80174a:	eb 01                	jmp    80174d <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80174c:	90                   	nop
	return (void *) s;
  80174d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801750:	c9                   	leave  
  801751:	c3                   	ret    

00801752 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801752:	55                   	push   %ebp
  801753:	89 e5                	mov    %esp,%ebp
  801755:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801758:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80175f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801766:	eb 03                	jmp    80176b <strtol+0x19>
		s++;
  801768:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80176b:	8b 45 08             	mov    0x8(%ebp),%eax
  80176e:	8a 00                	mov    (%eax),%al
  801770:	3c 20                	cmp    $0x20,%al
  801772:	74 f4                	je     801768 <strtol+0x16>
  801774:	8b 45 08             	mov    0x8(%ebp),%eax
  801777:	8a 00                	mov    (%eax),%al
  801779:	3c 09                	cmp    $0x9,%al
  80177b:	74 eb                	je     801768 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80177d:	8b 45 08             	mov    0x8(%ebp),%eax
  801780:	8a 00                	mov    (%eax),%al
  801782:	3c 2b                	cmp    $0x2b,%al
  801784:	75 05                	jne    80178b <strtol+0x39>
		s++;
  801786:	ff 45 08             	incl   0x8(%ebp)
  801789:	eb 13                	jmp    80179e <strtol+0x4c>
	else if (*s == '-')
  80178b:	8b 45 08             	mov    0x8(%ebp),%eax
  80178e:	8a 00                	mov    (%eax),%al
  801790:	3c 2d                	cmp    $0x2d,%al
  801792:	75 0a                	jne    80179e <strtol+0x4c>
		s++, neg = 1;
  801794:	ff 45 08             	incl   0x8(%ebp)
  801797:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80179e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017a2:	74 06                	je     8017aa <strtol+0x58>
  8017a4:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017a8:	75 20                	jne    8017ca <strtol+0x78>
  8017aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ad:	8a 00                	mov    (%eax),%al
  8017af:	3c 30                	cmp    $0x30,%al
  8017b1:	75 17                	jne    8017ca <strtol+0x78>
  8017b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017b6:	40                   	inc    %eax
  8017b7:	8a 00                	mov    (%eax),%al
  8017b9:	3c 78                	cmp    $0x78,%al
  8017bb:	75 0d                	jne    8017ca <strtol+0x78>
		s += 2, base = 16;
  8017bd:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8017c1:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8017c8:	eb 28                	jmp    8017f2 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8017ca:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017ce:	75 15                	jne    8017e5 <strtol+0x93>
  8017d0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d3:	8a 00                	mov    (%eax),%al
  8017d5:	3c 30                	cmp    $0x30,%al
  8017d7:	75 0c                	jne    8017e5 <strtol+0x93>
		s++, base = 8;
  8017d9:	ff 45 08             	incl   0x8(%ebp)
  8017dc:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8017e3:	eb 0d                	jmp    8017f2 <strtol+0xa0>
	else if (base == 0)
  8017e5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017e9:	75 07                	jne    8017f2 <strtol+0xa0>
		base = 10;
  8017eb:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8017f2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f5:	8a 00                	mov    (%eax),%al
  8017f7:	3c 2f                	cmp    $0x2f,%al
  8017f9:	7e 19                	jle    801814 <strtol+0xc2>
  8017fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8017fe:	8a 00                	mov    (%eax),%al
  801800:	3c 39                	cmp    $0x39,%al
  801802:	7f 10                	jg     801814 <strtol+0xc2>
			dig = *s - '0';
  801804:	8b 45 08             	mov    0x8(%ebp),%eax
  801807:	8a 00                	mov    (%eax),%al
  801809:	0f be c0             	movsbl %al,%eax
  80180c:	83 e8 30             	sub    $0x30,%eax
  80180f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801812:	eb 42                	jmp    801856 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801814:	8b 45 08             	mov    0x8(%ebp),%eax
  801817:	8a 00                	mov    (%eax),%al
  801819:	3c 60                	cmp    $0x60,%al
  80181b:	7e 19                	jle    801836 <strtol+0xe4>
  80181d:	8b 45 08             	mov    0x8(%ebp),%eax
  801820:	8a 00                	mov    (%eax),%al
  801822:	3c 7a                	cmp    $0x7a,%al
  801824:	7f 10                	jg     801836 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801826:	8b 45 08             	mov    0x8(%ebp),%eax
  801829:	8a 00                	mov    (%eax),%al
  80182b:	0f be c0             	movsbl %al,%eax
  80182e:	83 e8 57             	sub    $0x57,%eax
  801831:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801834:	eb 20                	jmp    801856 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801836:	8b 45 08             	mov    0x8(%ebp),%eax
  801839:	8a 00                	mov    (%eax),%al
  80183b:	3c 40                	cmp    $0x40,%al
  80183d:	7e 39                	jle    801878 <strtol+0x126>
  80183f:	8b 45 08             	mov    0x8(%ebp),%eax
  801842:	8a 00                	mov    (%eax),%al
  801844:	3c 5a                	cmp    $0x5a,%al
  801846:	7f 30                	jg     801878 <strtol+0x126>
			dig = *s - 'A' + 10;
  801848:	8b 45 08             	mov    0x8(%ebp),%eax
  80184b:	8a 00                	mov    (%eax),%al
  80184d:	0f be c0             	movsbl %al,%eax
  801850:	83 e8 37             	sub    $0x37,%eax
  801853:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801856:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801859:	3b 45 10             	cmp    0x10(%ebp),%eax
  80185c:	7d 19                	jge    801877 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80185e:	ff 45 08             	incl   0x8(%ebp)
  801861:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801864:	0f af 45 10          	imul   0x10(%ebp),%eax
  801868:	89 c2                	mov    %eax,%edx
  80186a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80186d:	01 d0                	add    %edx,%eax
  80186f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801872:	e9 7b ff ff ff       	jmp    8017f2 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801877:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801878:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80187c:	74 08                	je     801886 <strtol+0x134>
		*endptr = (char *) s;
  80187e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801881:	8b 55 08             	mov    0x8(%ebp),%edx
  801884:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801886:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80188a:	74 07                	je     801893 <strtol+0x141>
  80188c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80188f:	f7 d8                	neg    %eax
  801891:	eb 03                	jmp    801896 <strtol+0x144>
  801893:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801896:	c9                   	leave  
  801897:	c3                   	ret    

00801898 <ltostr>:

void
ltostr(long value, char *str)
{
  801898:	55                   	push   %ebp
  801899:	89 e5                	mov    %esp,%ebp
  80189b:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80189e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018a5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018ac:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018b0:	79 13                	jns    8018c5 <ltostr+0x2d>
	{
		neg = 1;
  8018b2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8018b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018bc:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8018bf:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8018c2:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8018c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018c8:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8018cd:	99                   	cltd   
  8018ce:	f7 f9                	idiv   %ecx
  8018d0:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8018d3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018d6:	8d 50 01             	lea    0x1(%eax),%edx
  8018d9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018dc:	89 c2                	mov    %eax,%edx
  8018de:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018e1:	01 d0                	add    %edx,%eax
  8018e3:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8018e6:	83 c2 30             	add    $0x30,%edx
  8018e9:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8018eb:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8018ee:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8018f3:	f7 e9                	imul   %ecx
  8018f5:	c1 fa 02             	sar    $0x2,%edx
  8018f8:	89 c8                	mov    %ecx,%eax
  8018fa:	c1 f8 1f             	sar    $0x1f,%eax
  8018fd:	29 c2                	sub    %eax,%edx
  8018ff:	89 d0                	mov    %edx,%eax
  801901:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801904:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801908:	75 bb                	jne    8018c5 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80190a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801911:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801914:	48                   	dec    %eax
  801915:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801918:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80191c:	74 3d                	je     80195b <ltostr+0xc3>
		start = 1 ;
  80191e:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801925:	eb 34                	jmp    80195b <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801927:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80192a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80192d:	01 d0                	add    %edx,%eax
  80192f:	8a 00                	mov    (%eax),%al
  801931:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801934:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801937:	8b 45 0c             	mov    0xc(%ebp),%eax
  80193a:	01 c2                	add    %eax,%edx
  80193c:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80193f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801942:	01 c8                	add    %ecx,%eax
  801944:	8a 00                	mov    (%eax),%al
  801946:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801948:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80194b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80194e:	01 c2                	add    %eax,%edx
  801950:	8a 45 eb             	mov    -0x15(%ebp),%al
  801953:	88 02                	mov    %al,(%edx)
		start++ ;
  801955:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801958:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80195b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80195e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801961:	7c c4                	jl     801927 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801963:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801966:	8b 45 0c             	mov    0xc(%ebp),%eax
  801969:	01 d0                	add    %edx,%eax
  80196b:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80196e:	90                   	nop
  80196f:	c9                   	leave  
  801970:	c3                   	ret    

00801971 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801971:	55                   	push   %ebp
  801972:	89 e5                	mov    %esp,%ebp
  801974:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801977:	ff 75 08             	pushl  0x8(%ebp)
  80197a:	e8 c4 f9 ff ff       	call   801343 <strlen>
  80197f:	83 c4 04             	add    $0x4,%esp
  801982:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801985:	ff 75 0c             	pushl  0xc(%ebp)
  801988:	e8 b6 f9 ff ff       	call   801343 <strlen>
  80198d:	83 c4 04             	add    $0x4,%esp
  801990:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801993:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80199a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019a1:	eb 17                	jmp    8019ba <strcconcat+0x49>
		final[s] = str1[s] ;
  8019a3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019a6:	8b 45 10             	mov    0x10(%ebp),%eax
  8019a9:	01 c2                	add    %eax,%edx
  8019ab:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019ae:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b1:	01 c8                	add    %ecx,%eax
  8019b3:	8a 00                	mov    (%eax),%al
  8019b5:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019b7:	ff 45 fc             	incl   -0x4(%ebp)
  8019ba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019bd:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019c0:	7c e1                	jl     8019a3 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8019c2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8019c9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8019d0:	eb 1f                	jmp    8019f1 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8019d2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019d5:	8d 50 01             	lea    0x1(%eax),%edx
  8019d8:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8019db:	89 c2                	mov    %eax,%edx
  8019dd:	8b 45 10             	mov    0x10(%ebp),%eax
  8019e0:	01 c2                	add    %eax,%edx
  8019e2:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8019e5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019e8:	01 c8                	add    %ecx,%eax
  8019ea:	8a 00                	mov    (%eax),%al
  8019ec:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8019ee:	ff 45 f8             	incl   -0x8(%ebp)
  8019f1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019f4:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8019f7:	7c d9                	jl     8019d2 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8019f9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8019ff:	01 d0                	add    %edx,%eax
  801a01:	c6 00 00             	movb   $0x0,(%eax)
}
  801a04:	90                   	nop
  801a05:	c9                   	leave  
  801a06:	c3                   	ret    

00801a07 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a07:	55                   	push   %ebp
  801a08:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a0a:	8b 45 14             	mov    0x14(%ebp),%eax
  801a0d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a13:	8b 45 14             	mov    0x14(%ebp),%eax
  801a16:	8b 00                	mov    (%eax),%eax
  801a18:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a1f:	8b 45 10             	mov    0x10(%ebp),%eax
  801a22:	01 d0                	add    %edx,%eax
  801a24:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a2a:	eb 0c                	jmp    801a38 <strsplit+0x31>
			*string++ = 0;
  801a2c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a2f:	8d 50 01             	lea    0x1(%eax),%edx
  801a32:	89 55 08             	mov    %edx,0x8(%ebp)
  801a35:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a38:	8b 45 08             	mov    0x8(%ebp),%eax
  801a3b:	8a 00                	mov    (%eax),%al
  801a3d:	84 c0                	test   %al,%al
  801a3f:	74 18                	je     801a59 <strsplit+0x52>
  801a41:	8b 45 08             	mov    0x8(%ebp),%eax
  801a44:	8a 00                	mov    (%eax),%al
  801a46:	0f be c0             	movsbl %al,%eax
  801a49:	50                   	push   %eax
  801a4a:	ff 75 0c             	pushl  0xc(%ebp)
  801a4d:	e8 83 fa ff ff       	call   8014d5 <strchr>
  801a52:	83 c4 08             	add    $0x8,%esp
  801a55:	85 c0                	test   %eax,%eax
  801a57:	75 d3                	jne    801a2c <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a59:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5c:	8a 00                	mov    (%eax),%al
  801a5e:	84 c0                	test   %al,%al
  801a60:	74 5a                	je     801abc <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a62:	8b 45 14             	mov    0x14(%ebp),%eax
  801a65:	8b 00                	mov    (%eax),%eax
  801a67:	83 f8 0f             	cmp    $0xf,%eax
  801a6a:	75 07                	jne    801a73 <strsplit+0x6c>
		{
			return 0;
  801a6c:	b8 00 00 00 00       	mov    $0x0,%eax
  801a71:	eb 66                	jmp    801ad9 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801a73:	8b 45 14             	mov    0x14(%ebp),%eax
  801a76:	8b 00                	mov    (%eax),%eax
  801a78:	8d 48 01             	lea    0x1(%eax),%ecx
  801a7b:	8b 55 14             	mov    0x14(%ebp),%edx
  801a7e:	89 0a                	mov    %ecx,(%edx)
  801a80:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a87:	8b 45 10             	mov    0x10(%ebp),%eax
  801a8a:	01 c2                	add    %eax,%edx
  801a8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8f:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801a91:	eb 03                	jmp    801a96 <strsplit+0x8f>
			string++;
  801a93:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801a96:	8b 45 08             	mov    0x8(%ebp),%eax
  801a99:	8a 00                	mov    (%eax),%al
  801a9b:	84 c0                	test   %al,%al
  801a9d:	74 8b                	je     801a2a <strsplit+0x23>
  801a9f:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa2:	8a 00                	mov    (%eax),%al
  801aa4:	0f be c0             	movsbl %al,%eax
  801aa7:	50                   	push   %eax
  801aa8:	ff 75 0c             	pushl  0xc(%ebp)
  801aab:	e8 25 fa ff ff       	call   8014d5 <strchr>
  801ab0:	83 c4 08             	add    $0x8,%esp
  801ab3:	85 c0                	test   %eax,%eax
  801ab5:	74 dc                	je     801a93 <strsplit+0x8c>
			string++;
	}
  801ab7:	e9 6e ff ff ff       	jmp    801a2a <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801abc:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801abd:	8b 45 14             	mov    0x14(%ebp),%eax
  801ac0:	8b 00                	mov    (%eax),%eax
  801ac2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ac9:	8b 45 10             	mov    0x10(%ebp),%eax
  801acc:	01 d0                	add    %edx,%eax
  801ace:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801ad4:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801ad9:	c9                   	leave  
  801ada:	c3                   	ret    

00801adb <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801adb:	55                   	push   %ebp
  801adc:	89 e5                	mov    %esp,%ebp
  801ade:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801ae1:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae4:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801ae7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801aee:	eb 4a                	jmp    801b3a <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801af0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801af3:	8b 45 08             	mov    0x8(%ebp),%eax
  801af6:	01 c2                	add    %eax,%edx
  801af8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801afb:	8b 45 0c             	mov    0xc(%ebp),%eax
  801afe:	01 c8                	add    %ecx,%eax
  801b00:	8a 00                	mov    (%eax),%al
  801b02:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b04:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b07:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b0a:	01 d0                	add    %edx,%eax
  801b0c:	8a 00                	mov    (%eax),%al
  801b0e:	3c 40                	cmp    $0x40,%al
  801b10:	7e 25                	jle    801b37 <str2lower+0x5c>
  801b12:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b15:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b18:	01 d0                	add    %edx,%eax
  801b1a:	8a 00                	mov    (%eax),%al
  801b1c:	3c 5a                	cmp    $0x5a,%al
  801b1e:	7f 17                	jg     801b37 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b20:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b23:	8b 45 08             	mov    0x8(%ebp),%eax
  801b26:	01 d0                	add    %edx,%eax
  801b28:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b2b:	8b 55 08             	mov    0x8(%ebp),%edx
  801b2e:	01 ca                	add    %ecx,%edx
  801b30:	8a 12                	mov    (%edx),%dl
  801b32:	83 c2 20             	add    $0x20,%edx
  801b35:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b37:	ff 45 fc             	incl   -0x4(%ebp)
  801b3a:	ff 75 0c             	pushl  0xc(%ebp)
  801b3d:	e8 01 f8 ff ff       	call   801343 <strlen>
  801b42:	83 c4 04             	add    $0x4,%esp
  801b45:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b48:	7f a6                	jg     801af0 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b4a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b4d:	c9                   	leave  
  801b4e:	c3                   	ret    

00801b4f <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b4f:	55                   	push   %ebp
  801b50:	89 e5                	mov    %esp,%ebp
  801b52:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801b55:	a1 10 40 80 00       	mov    0x804010,%eax
  801b5a:	85 c0                	test   %eax,%eax
  801b5c:	74 2d                	je     801b8b <uheap_init+0x3c>
	{
		buddy_init();
  801b5e:	e8 38 0d 00 00       	call   80289b <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b63:	e8 e2 0b 00 00       	call   80274a <sys_get_uheap_strategy>
  801b68:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801b6d:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801b74:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801b77:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801b7e:	00 00 80 
		__firstTimeFlag = 0;
  801b81:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801b88:	00 00 00 
	}
}
  801b8b:	90                   	nop
  801b8c:	c9                   	leave  
  801b8d:	c3                   	ret    

00801b8e <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801b8e:	55                   	push   %ebp
  801b8f:	89 e5                	mov    %esp,%ebp
  801b91:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801b94:	8b 45 08             	mov    0x8(%ebp),%eax
  801b97:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801b9a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801b9d:	05 00 00 00 80       	add    $0x80000000,%eax
  801ba2:	c1 e8 0c             	shr    $0xc,%eax
  801ba5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801ba8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801bab:	c9                   	leave  
  801bac:	c3                   	ret    

00801bad <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801bad:	55                   	push   %ebp
  801bae:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801bb0:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb3:	05 00 00 08 00       	add    $0x80000,%eax
  801bb8:	c1 e0 0c             	shl    $0xc,%eax
}
  801bbb:	5d                   	pop    %ebp
  801bbc:	c3                   	ret    

00801bbd <uremgap>:

void uremgap(uint32 curgap)
{
  801bbd:	55                   	push   %ebp
  801bbe:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801bc0:	8b 45 08             	mov    0x8(%ebp),%eax
  801bc3:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801bca:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801bcf:	74 1d                	je     801bee <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801bd1:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd4:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801bdb:	8b 55 08             	mov    0x8(%ebp),%edx
  801bde:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801be5:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801bec:	eb 0f                	jmp    801bfd <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801bee:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf1:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801bf8:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801bfd:	8b 45 08             	mov    0x8(%ebp),%eax
  801c00:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c07:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c0c:	74 1d                	je     801c2b <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801c0e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c11:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c18:	8b 55 08             	mov    0x8(%ebp),%edx
  801c1b:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801c22:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801c29:	eb 0f                	jmp    801c3a <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801c2b:	8b 45 08             	mov    0x8(%ebp),%eax
  801c2e:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801c35:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801c3a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c3d:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801c44:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801c48:	8b 45 08             	mov    0x8(%ebp),%eax
  801c4b:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801c52:	00 00 00 a0 
}
  801c56:	90                   	nop
  801c57:	5d                   	pop    %ebp
  801c58:	c3                   	ret    

00801c59 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801c59:	55                   	push   %ebp
  801c5a:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801c5c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c5f:	8b 55 08             	mov    0x8(%ebp),%edx
  801c62:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801c69:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801c70:	75 1a                	jne    801c8c <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801c72:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801c78:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c7b:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801c82:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c85:	a3 08 40 80 00       	mov    %eax,0x804008
  801c8a:	eb 21                	jmp    801cad <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801c8c:	8b 45 08             	mov    0x8(%ebp),%eax
  801c8f:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801c96:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c99:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801ca0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ca3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ca6:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801cad:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cb0:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cb7:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cbc:	74 16                	je     801cd4 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801cbe:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cc1:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cc8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ccb:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801cd2:	eb 08                	jmp    801cdc <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801cd4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cd7:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801cdc:	90                   	nop
  801cdd:	5d                   	pop    %ebp
  801cde:	c3                   	ret    

00801cdf <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801cdf:	55                   	push   %ebp
  801ce0:	89 e5                	mov    %esp,%ebp
  801ce2:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801ce5:	83 ec 0c             	sub    $0xc,%esp
  801ce8:	68 00 10 00 00       	push   $0x1000
  801ced:	e8 6a 00 00 00       	call   801d5c <malloc>
  801cf2:	83 c4 10             	add    $0x10,%esp
  801cf5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801cf8:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801cfc:	75 07                	jne    801d05 <create_buddy_space+0x26>
  801cfe:	b8 00 00 00 00       	mov    $0x0,%eax
  801d03:	eb 22                	jmp    801d27 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801d05:	83 ec 0c             	sub    $0xc,%esp
  801d08:	ff 75 f4             	pushl  -0xc(%ebp)
  801d0b:	e8 7e fe ff ff       	call   801b8e <ugetindex>
  801d10:	83 c4 10             	add    $0x10,%esp
  801d13:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801d16:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d19:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801d20:	01 00 00 00 
	return va;
  801d24:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d27:	c9                   	leave  
  801d28:	c3                   	ret    

00801d29 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801d29:	55                   	push   %ebp
  801d2a:	89 e5                	mov    %esp,%ebp
  801d2c:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801d2f:	ff 75 08             	pushl  0x8(%ebp)
  801d32:	e8 57 fe ff ff       	call   801b8e <ugetindex>
  801d37:	83 c4 04             	add    $0x4,%esp
  801d3a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801d3d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d40:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801d47:	00 00 00 00 
	free(va);
  801d4b:	83 ec 0c             	sub    $0xc,%esp
  801d4e:	ff 75 08             	pushl  0x8(%ebp)
  801d51:	e8 4c 02 00 00       	call   801fa2 <free>
  801d56:	83 c4 10             	add    $0x10,%esp
}
  801d59:	90                   	nop
  801d5a:	c9                   	leave  
  801d5b:	c3                   	ret    

00801d5c <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801d5c:	55                   	push   %ebp
  801d5d:	89 e5                	mov    %esp,%ebp
  801d5f:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d62:	e8 e8 fd ff ff       	call   801b4f <uheap_init>
	if (size == 0) return NULL ;
  801d67:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d6b:	75 0a                	jne    801d77 <malloc+0x1b>
  801d6d:	b8 00 00 00 00       	mov    $0x0,%eax
  801d72:	e9 29 02 00 00       	jmp    801fa0 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801d77:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801d7e:	77 13                	ja     801d93 <malloc+0x37>
  801d80:	83 ec 0c             	sub    $0xc,%esp
  801d83:	ff 75 08             	pushl  0x8(%ebp)
  801d86:	e8 ca 0b 00 00       	call   802955 <alloc_block>
  801d8b:	83 c4 10             	add    $0x10,%esp
  801d8e:	e9 0d 02 00 00       	jmp    801fa0 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801d93:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801d9a:	76 0a                	jbe    801da6 <malloc+0x4a>
  801d9c:	b8 00 00 00 00       	mov    $0x0,%eax
  801da1:	e9 fa 01 00 00       	jmp    801fa0 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801da6:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801dad:	8b 55 08             	mov    0x8(%ebp),%edx
  801db0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801db3:	01 d0                	add    %edx,%eax
  801db5:	48                   	dec    %eax
  801db6:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801db9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dbc:	ba 00 00 00 00       	mov    $0x0,%edx
  801dc1:	f7 75 ec             	divl   -0x14(%ebp)
  801dc4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dc7:	29 d0                	sub    %edx,%eax
  801dc9:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801dcc:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801dd3:	a1 08 40 80 00       	mov    0x804008,%eax
  801dd8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801ddb:	eb 4b                	jmp    801e28 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801ddd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801de0:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801de7:	3b 45 08             	cmp    0x8(%ebp),%eax
  801dea:	75 08                	jne    801df4 <malloc+0x98>
			mx = cur;
  801dec:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801def:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801df2:	eb 3d                	jmp    801e31 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801df4:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801dfb:	74 18                	je     801e15 <malloc+0xb9>
  801dfd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e00:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801e07:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e0a:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e11:	39 c2                	cmp    %eax,%edx
  801e13:	73 06                	jae    801e1b <malloc+0xbf>
  801e15:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e18:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e1b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e1e:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801e25:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e28:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801e2f:	75 ac                	jne    801ddd <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801e31:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e38:	0f 84 a3 00 00 00    	je     801ee1 <malloc+0x185>
  801e3e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e41:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e48:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e4b:	0f 86 90 00 00 00    	jbe    801ee1 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801e51:	83 ec 0c             	sub    $0xc,%esp
  801e54:	ff 75 f0             	pushl  -0x10(%ebp)
  801e57:	e8 51 fd ff ff       	call   801bad <ugetaddr>
  801e5c:	83 c4 10             	add    $0x10,%esp
  801e5f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801e62:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e65:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e6c:	2b 45 08             	sub    0x8(%ebp),%eax
  801e6f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801e72:	8b 45 08             	mov    0x8(%ebp),%eax
  801e75:	c1 e8 0c             	shr    $0xc,%eax
  801e78:	89 c2                	mov    %eax,%edx
  801e7a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e7d:	01 d0                	add    %edx,%eax
  801e7f:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801e82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e85:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801e8c:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801e8f:	83 ec 0c             	sub    $0xc,%esp
  801e92:	ff 75 f0             	pushl  -0x10(%ebp)
  801e95:	e8 23 fd ff ff       	call   801bbd <uremgap>
  801e9a:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801e9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ea0:	8b 55 08             	mov    0x8(%ebp),%edx
  801ea3:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801eaa:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ead:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801eb0:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801eb7:	83 ec 08             	sub    $0x8,%esp
  801eba:	ff 75 dc             	pushl  -0x24(%ebp)
  801ebd:	ff 75 d8             	pushl  -0x28(%ebp)
  801ec0:	e8 94 fd ff ff       	call   801c59 <uaddgap>
  801ec5:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801ec8:	83 ec 08             	sub    $0x8,%esp
  801ecb:	ff 75 08             	pushl  0x8(%ebp)
  801ece:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ed1:	e8 a9 09 00 00       	call   80287f <sys_allocate_user_mem>
  801ed6:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801ed9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801edc:	e9 bf 00 00 00       	jmp    801fa0 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801ee1:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801ee8:	74 51                	je     801f3b <malloc+0x1df>
  801eea:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801eed:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801ef4:	3b 45 08             	cmp    0x8(%ebp),%eax
  801ef7:	75 42                	jne    801f3b <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801ef9:	83 ec 0c             	sub    $0xc,%esp
  801efc:	ff 75 f0             	pushl  -0x10(%ebp)
  801eff:	e8 a9 fc ff ff       	call   801bad <ugetaddr>
  801f04:	83 c4 10             	add    $0x10,%esp
  801f07:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801f0a:	83 ec 0c             	sub    $0xc,%esp
  801f0d:	ff 75 f0             	pushl  -0x10(%ebp)
  801f10:	e8 a8 fc ff ff       	call   801bbd <uremgap>
  801f15:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f18:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f1b:	8b 55 08             	mov    0x8(%ebp),%edx
  801f1e:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801f25:	83 ec 08             	sub    $0x8,%esp
  801f28:	ff 75 08             	pushl  0x8(%ebp)
  801f2b:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f2e:	e8 4c 09 00 00       	call   80287f <sys_allocate_user_mem>
  801f33:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f36:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f39:	eb 65                	jmp    801fa0 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801f3b:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801f40:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f45:	29 c2                	sub    %eax,%edx
  801f47:	89 d0                	mov    %edx,%eax
  801f49:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f4c:	73 07                	jae    801f55 <malloc+0x1f9>
  801f4e:	b8 00 00 00 00       	mov    $0x0,%eax
  801f53:	eb 4b                	jmp    801fa0 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801f55:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801f5a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801f5d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801f60:	83 ec 0c             	sub    $0xc,%esp
  801f63:	50                   	push   %eax
  801f64:	e8 25 fc ff ff       	call   801b8e <ugetindex>
  801f69:	83 c4 10             	add    $0x10,%esp
  801f6c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801f6f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f72:	8b 55 08             	mov    0x8(%ebp),%edx
  801f75:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  801f7c:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  801f82:	8b 45 08             	mov    0x8(%ebp),%eax
  801f85:	01 d0                	add    %edx,%eax
  801f87:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801f8c:	83 ec 08             	sub    $0x8,%esp
  801f8f:	ff 75 08             	pushl  0x8(%ebp)
  801f92:	ff 75 d0             	pushl  -0x30(%ebp)
  801f95:	e8 e5 08 00 00       	call   80287f <sys_allocate_user_mem>
  801f9a:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f9d:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801fa0:	c9                   	leave  
  801fa1:	c3                   	ret    

00801fa2 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801fa2:	55                   	push   %ebp
  801fa3:	89 e5                	mov    %esp,%ebp
  801fa5:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801fa8:	8b 45 08             	mov    0x8(%ebp),%eax
  801fab:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801fae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fb1:	85 c0                	test   %eax,%eax
  801fb3:	0f 89 fd 01 00 00    	jns    8021b6 <free+0x214>
  801fb9:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801fbe:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801fc1:	0f 83 ef 01 00 00    	jae    8021b6 <free+0x214>
  801fc7:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801fcb:	0f 84 e5 01 00 00    	je     8021b6 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801fd1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fd4:	50                   	push   %eax
  801fd5:	e8 b4 fb ff ff       	call   801b8e <ugetindex>
  801fda:	83 c4 04             	add    $0x4,%esp
  801fdd:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  801fe0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801fe3:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  801fea:	85 c0                	test   %eax,%eax
  801fec:	74 13                	je     802001 <free+0x5f>
		free_block(virtual_address);
  801fee:	83 ec 0c             	sub    $0xc,%esp
  801ff1:	ff 75 08             	pushl  0x8(%ebp)
  801ff4:	e8 12 0e 00 00       	call   802e0b <free_block>
  801ff9:	83 c4 10             	add    $0x10,%esp
		return;
  801ffc:	e9 b9 01 00 00       	jmp    8021ba <free+0x218>
	}
	uint32 size = usz[index];
  802001:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802004:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80200b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80200e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802011:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802014:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80201b:	a1 08 40 80 00       	mov    0x804008,%eax
  802020:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802023:	eb 1b                	jmp    802040 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802025:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802028:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80202b:	73 1e                	jae    80204b <free+0xa9>
  80202d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802030:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802033:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802036:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  80203d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802040:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802047:	75 dc                	jne    802025 <free+0x83>
  802049:	eb 01                	jmp    80204c <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80204b:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80204c:	83 ec 08             	sub    $0x8,%esp
  80204f:	ff 75 e0             	pushl  -0x20(%ebp)
  802052:	ff 75 f0             	pushl  -0x10(%ebp)
  802055:	e8 ff fb ff ff       	call   801c59 <uaddgap>
  80205a:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80205d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802060:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802067:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80206a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80206d:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  802074:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802077:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80207e:	74 55                	je     8020d5 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  802080:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802083:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80208a:	c1 e8 0c             	shr    $0xc,%eax
  80208d:	89 c2                	mov    %eax,%edx
  80208f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802092:	01 d0                	add    %edx,%eax
  802094:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  802097:	75 3c                	jne    8020d5 <free+0x133>
			usz[cur] += usz[nxt];
  802099:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80209c:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8020a3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020a6:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020ad:	01 c2                	add    %eax,%edx
  8020af:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020b2:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  8020b9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020bc:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8020c3:	00 00 00 00 
			uremgap(nxt);
  8020c7:	83 ec 0c             	sub    $0xc,%esp
  8020ca:	ff 75 dc             	pushl  -0x24(%ebp)
  8020cd:	e8 eb fa ff ff       	call   801bbd <uremgap>
  8020d2:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8020d5:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8020dc:	74 5b                	je     802139 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8020de:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020e1:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020e8:	c1 e8 0c             	shr    $0xc,%eax
  8020eb:	89 c2                	mov    %eax,%edx
  8020ed:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020f0:	01 d0                	add    %edx,%eax
  8020f2:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8020f5:	75 42                	jne    802139 <free+0x197>
			usz[prv] += usz[cur];
  8020f7:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8020fa:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802101:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802104:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80210b:	01 c2                	add    %eax,%edx
  80210d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802110:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  802117:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80211a:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802121:	00 00 00 00 
			uremgap(cur);
  802125:	83 ec 0c             	sub    $0xc,%esp
  802128:	ff 75 e0             	pushl  -0x20(%ebp)
  80212b:	e8 8d fa ff ff       	call   801bbd <uremgap>
  802130:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802133:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802136:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802139:	83 ec 08             	sub    $0x8,%esp
  80213c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80213f:	ff 75 ec             	pushl  -0x14(%ebp)
  802142:	e8 1c 07 00 00       	call   802863 <sys_free_user_mem>
  802147:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80214a:	eb 5c                	jmp    8021a8 <free+0x206>
		uint32 tmp = ULastGap;
  80214c:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802151:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802154:	83 ec 0c             	sub    $0xc,%esp
  802157:	ff 75 d4             	pushl  -0x2c(%ebp)
  80215a:	e8 4e fa ff ff       	call   801bad <ugetaddr>
  80215f:	83 c4 10             	add    $0x10,%esp
  802162:	89 c2                	mov    %eax,%edx
  802164:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802167:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80216e:	01 c2                	add    %eax,%edx
  802170:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802175:	39 c2                	cmp    %eax,%edx
  802177:	75 40                	jne    8021b9 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802179:	83 ec 0c             	sub    $0xc,%esp
  80217c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80217f:	e8 29 fa ff ff       	call   801bad <ugetaddr>
  802184:	83 c4 10             	add    $0x10,%esp
  802187:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  80218c:	83 ec 0c             	sub    $0xc,%esp
  80218f:	ff 75 d4             	pushl  -0x2c(%ebp)
  802192:	e8 26 fa ff ff       	call   801bbd <uremgap>
  802197:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  80219a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80219d:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8021a4:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8021a8:	a1 0c 40 80 00       	mov    0x80400c,%eax
  8021ad:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8021b2:	75 98                	jne    80214c <free+0x1aa>
  8021b4:	eb 04                	jmp    8021ba <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8021b6:	90                   	nop
  8021b7:	eb 01                	jmp    8021ba <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8021b9:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8021ba:	c9                   	leave  
  8021bb:	c3                   	ret    

008021bc <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8021bc:	55                   	push   %ebp
  8021bd:	89 e5                	mov    %esp,%ebp
  8021bf:	83 ec 38             	sub    $0x38,%esp
  8021c2:	8b 45 10             	mov    0x10(%ebp),%eax
  8021c5:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8021c8:	e8 82 f9 ff ff       	call   801b4f <uheap_init>
	if (size == 0) return NULL ;
  8021cd:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8021d1:	75 0a                	jne    8021dd <smalloc+0x21>
  8021d3:	b8 00 00 00 00       	mov    $0x0,%eax
  8021d8:	e9 87 00 00 00       	jmp    802264 <smalloc+0xa8>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8021dd:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  8021e4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8021e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8021ea:	01 d0                	add    %edx,%eax
  8021ec:	48                   	dec    %eax
  8021ed:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8021f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021f3:	ba 00 00 00 00       	mov    $0x0,%edx
  8021f8:	f7 75 f4             	divl   -0xc(%ebp)
  8021fb:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8021fe:	29 d0                	sub    %edx,%eax
  802200:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802203:	83 ec 0c             	sub    $0xc,%esp
  802206:	ff 75 ec             	pushl  -0x14(%ebp)
  802209:	e8 4e fb ff ff       	call   801d5c <malloc>
  80220e:	83 c4 10             	add    $0x10,%esp
  802211:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802214:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802218:	75 07                	jne    802221 <smalloc+0x65>
  80221a:	b8 00 00 00 00       	mov    $0x0,%eax
  80221f:	eb 43                	jmp    802264 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802221:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802225:	ff 75 e8             	pushl  -0x18(%ebp)
  802228:	50                   	push   %eax
  802229:	ff 75 0c             	pushl  0xc(%ebp)
  80222c:	ff 75 08             	pushl  0x8(%ebp)
  80222f:	e8 eb 02 00 00       	call   80251f <sys_create_shared_object>
  802234:	83 c4 10             	add    $0x10,%esp
  802237:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  80223a:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  80223e:	74 0c                	je     80224c <smalloc+0x90>
  802240:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  802244:	74 06                	je     80224c <smalloc+0x90>
  802246:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  80224a:	75 15                	jne    802261 <smalloc+0xa5>
		free(va);
  80224c:	83 ec 0c             	sub    $0xc,%esp
  80224f:	ff 75 e8             	pushl  -0x18(%ebp)
  802252:	e8 4b fd ff ff       	call   801fa2 <free>
  802257:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80225a:	b8 00 00 00 00       	mov    $0x0,%eax
  80225f:	eb 03                	jmp    802264 <smalloc+0xa8>
	}
	return va;
  802261:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802264:	c9                   	leave  
  802265:	c3                   	ret    

00802266 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802266:	55                   	push   %ebp
  802267:	89 e5                	mov    %esp,%ebp
  802269:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80226c:	e8 de f8 ff ff       	call   801b4f <uheap_init>
	//==============================================================
	int size = 0;
  802271:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802278:	8b 45 08             	mov    0x8(%ebp),%eax
  80227b:	83 ec 04             	sub    $0x4,%esp
  80227e:	8d 55 e0             	lea    -0x20(%ebp),%edx
  802281:	52                   	push   %edx
  802282:	ff 75 0c             	pushl  0xc(%ebp)
  802285:	50                   	push   %eax
  802286:	e8 be 02 00 00       	call   802549 <sys_get_share_info>
  80228b:	83 c4 10             	add    $0x10,%esp
  80228e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  802291:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  802295:	75 07                	jne    80229e <sget+0x38>
  802297:	b8 00 00 00 00       	mov    $0x0,%eax
  80229c:	eb 6b                	jmp    802309 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  80229e:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8022a5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022a8:	89 c2                	mov    %eax,%edx
  8022aa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022ad:	01 d0                	add    %edx,%eax
  8022af:	48                   	dec    %eax
  8022b0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8022b3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022b6:	ba 00 00 00 00       	mov    $0x0,%edx
  8022bb:	f7 75 f0             	divl   -0x10(%ebp)
  8022be:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022c1:	29 d0                	sub    %edx,%eax
  8022c3:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8022c6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022c9:	83 ec 0c             	sub    $0xc,%esp
  8022cc:	50                   	push   %eax
  8022cd:	e8 8a fa ff ff       	call   801d5c <malloc>
  8022d2:	83 c4 10             	add    $0x10,%esp
  8022d5:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8022d8:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8022dc:	75 07                	jne    8022e5 <sget+0x7f>
  8022de:	b8 00 00 00 00       	mov    $0x0,%eax
  8022e3:	eb 24                	jmp    802309 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  8022e5:	83 ec 08             	sub    $0x8,%esp
  8022e8:	ff 75 e8             	pushl  -0x18(%ebp)
  8022eb:	ff 75 f4             	pushl  -0xc(%ebp)
  8022ee:	e8 74 02 00 00       	call   802567 <sys_get_shared_object>
  8022f3:	83 c4 10             	add    $0x10,%esp
  8022f6:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  8022f9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8022fd:	75 05                	jne    802304 <sget+0x9e>
  8022ff:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802302:	eb 05                	jmp    802309 <sget+0xa3>
	else return NULL;
  802304:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802309:	c9                   	leave  
  80230a:	c3                   	ret    

0080230b <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80230b:	55                   	push   %ebp
  80230c:	89 e5                	mov    %esp,%ebp
  80230e:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802311:	83 ec 04             	sub    $0x4,%esp
  802314:	68 88 3b 80 00       	push   $0x803b88
  802319:	68 0b 01 00 00       	push   $0x10b
  80231e:	68 ac 3b 80 00       	push   $0x803bac
  802323:	e8 74 e6 ff ff       	call   80099c <_panic>

00802328 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802328:	55                   	push   %ebp
  802329:	89 e5                	mov    %esp,%ebp
  80232b:	57                   	push   %edi
  80232c:	56                   	push   %esi
  80232d:	53                   	push   %ebx
  80232e:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802331:	8b 45 08             	mov    0x8(%ebp),%eax
  802334:	8b 55 0c             	mov    0xc(%ebp),%edx
  802337:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80233a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80233d:	8b 7d 18             	mov    0x18(%ebp),%edi
  802340:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802343:	cd 30                	int    $0x30
  802345:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802348:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80234b:	83 c4 10             	add    $0x10,%esp
  80234e:	5b                   	pop    %ebx
  80234f:	5e                   	pop    %esi
  802350:	5f                   	pop    %edi
  802351:	5d                   	pop    %ebp
  802352:	c3                   	ret    

00802353 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802353:	55                   	push   %ebp
  802354:	89 e5                	mov    %esp,%ebp
  802356:	83 ec 04             	sub    $0x4,%esp
  802359:	8b 45 10             	mov    0x10(%ebp),%eax
  80235c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80235f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802362:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802366:	8b 45 08             	mov    0x8(%ebp),%eax
  802369:	6a 00                	push   $0x0
  80236b:	51                   	push   %ecx
  80236c:	52                   	push   %edx
  80236d:	ff 75 0c             	pushl  0xc(%ebp)
  802370:	50                   	push   %eax
  802371:	6a 00                	push   $0x0
  802373:	e8 b0 ff ff ff       	call   802328 <syscall>
  802378:	83 c4 18             	add    $0x18,%esp
}
  80237b:	90                   	nop
  80237c:	c9                   	leave  
  80237d:	c3                   	ret    

0080237e <sys_cgetc>:

int
sys_cgetc(void)
{
  80237e:	55                   	push   %ebp
  80237f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  802381:	6a 00                	push   $0x0
  802383:	6a 00                	push   $0x0
  802385:	6a 00                	push   $0x0
  802387:	6a 00                	push   $0x0
  802389:	6a 00                	push   $0x0
  80238b:	6a 02                	push   $0x2
  80238d:	e8 96 ff ff ff       	call   802328 <syscall>
  802392:	83 c4 18             	add    $0x18,%esp
}
  802395:	c9                   	leave  
  802396:	c3                   	ret    

00802397 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802397:	55                   	push   %ebp
  802398:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  80239a:	6a 00                	push   $0x0
  80239c:	6a 00                	push   $0x0
  80239e:	6a 00                	push   $0x0
  8023a0:	6a 00                	push   $0x0
  8023a2:	6a 00                	push   $0x0
  8023a4:	6a 03                	push   $0x3
  8023a6:	e8 7d ff ff ff       	call   802328 <syscall>
  8023ab:	83 c4 18             	add    $0x18,%esp
}
  8023ae:	90                   	nop
  8023af:	c9                   	leave  
  8023b0:	c3                   	ret    

008023b1 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8023b1:	55                   	push   %ebp
  8023b2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8023b4:	6a 00                	push   $0x0
  8023b6:	6a 00                	push   $0x0
  8023b8:	6a 00                	push   $0x0
  8023ba:	6a 00                	push   $0x0
  8023bc:	6a 00                	push   $0x0
  8023be:	6a 04                	push   $0x4
  8023c0:	e8 63 ff ff ff       	call   802328 <syscall>
  8023c5:	83 c4 18             	add    $0x18,%esp
}
  8023c8:	90                   	nop
  8023c9:	c9                   	leave  
  8023ca:	c3                   	ret    

008023cb <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8023cb:	55                   	push   %ebp
  8023cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8023ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8023d4:	6a 00                	push   $0x0
  8023d6:	6a 00                	push   $0x0
  8023d8:	6a 00                	push   $0x0
  8023da:	52                   	push   %edx
  8023db:	50                   	push   %eax
  8023dc:	6a 08                	push   $0x8
  8023de:	e8 45 ff ff ff       	call   802328 <syscall>
  8023e3:	83 c4 18             	add    $0x18,%esp
}
  8023e6:	c9                   	leave  
  8023e7:	c3                   	ret    

008023e8 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8023e8:	55                   	push   %ebp
  8023e9:	89 e5                	mov    %esp,%ebp
  8023eb:	56                   	push   %esi
  8023ec:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8023ed:	8b 75 18             	mov    0x18(%ebp),%esi
  8023f0:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8023f3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8023f6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8023fc:	56                   	push   %esi
  8023fd:	53                   	push   %ebx
  8023fe:	51                   	push   %ecx
  8023ff:	52                   	push   %edx
  802400:	50                   	push   %eax
  802401:	6a 09                	push   $0x9
  802403:	e8 20 ff ff ff       	call   802328 <syscall>
  802408:	83 c4 18             	add    $0x18,%esp
}
  80240b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80240e:	5b                   	pop    %ebx
  80240f:	5e                   	pop    %esi
  802410:	5d                   	pop    %ebp
  802411:	c3                   	ret    

00802412 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802412:	55                   	push   %ebp
  802413:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802415:	6a 00                	push   $0x0
  802417:	6a 00                	push   $0x0
  802419:	6a 00                	push   $0x0
  80241b:	6a 00                	push   $0x0
  80241d:	ff 75 08             	pushl  0x8(%ebp)
  802420:	6a 0a                	push   $0xa
  802422:	e8 01 ff ff ff       	call   802328 <syscall>
  802427:	83 c4 18             	add    $0x18,%esp
}
  80242a:	c9                   	leave  
  80242b:	c3                   	ret    

0080242c <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80242c:	55                   	push   %ebp
  80242d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80242f:	6a 00                	push   $0x0
  802431:	6a 00                	push   $0x0
  802433:	6a 00                	push   $0x0
  802435:	ff 75 0c             	pushl  0xc(%ebp)
  802438:	ff 75 08             	pushl  0x8(%ebp)
  80243b:	6a 0b                	push   $0xb
  80243d:	e8 e6 fe ff ff       	call   802328 <syscall>
  802442:	83 c4 18             	add    $0x18,%esp
}
  802445:	c9                   	leave  
  802446:	c3                   	ret    

00802447 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802447:	55                   	push   %ebp
  802448:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80244a:	6a 00                	push   $0x0
  80244c:	6a 00                	push   $0x0
  80244e:	6a 00                	push   $0x0
  802450:	6a 00                	push   $0x0
  802452:	6a 00                	push   $0x0
  802454:	6a 0c                	push   $0xc
  802456:	e8 cd fe ff ff       	call   802328 <syscall>
  80245b:	83 c4 18             	add    $0x18,%esp
}
  80245e:	c9                   	leave  
  80245f:	c3                   	ret    

00802460 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802460:	55                   	push   %ebp
  802461:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802463:	6a 00                	push   $0x0
  802465:	6a 00                	push   $0x0
  802467:	6a 00                	push   $0x0
  802469:	6a 00                	push   $0x0
  80246b:	6a 00                	push   $0x0
  80246d:	6a 0d                	push   $0xd
  80246f:	e8 b4 fe ff ff       	call   802328 <syscall>
  802474:	83 c4 18             	add    $0x18,%esp
}
  802477:	c9                   	leave  
  802478:	c3                   	ret    

00802479 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802479:	55                   	push   %ebp
  80247a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80247c:	6a 00                	push   $0x0
  80247e:	6a 00                	push   $0x0
  802480:	6a 00                	push   $0x0
  802482:	6a 00                	push   $0x0
  802484:	6a 00                	push   $0x0
  802486:	6a 0e                	push   $0xe
  802488:	e8 9b fe ff ff       	call   802328 <syscall>
  80248d:	83 c4 18             	add    $0x18,%esp
}
  802490:	c9                   	leave  
  802491:	c3                   	ret    

00802492 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  802492:	55                   	push   %ebp
  802493:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802495:	6a 00                	push   $0x0
  802497:	6a 00                	push   $0x0
  802499:	6a 00                	push   $0x0
  80249b:	6a 00                	push   $0x0
  80249d:	6a 00                	push   $0x0
  80249f:	6a 0f                	push   $0xf
  8024a1:	e8 82 fe ff ff       	call   802328 <syscall>
  8024a6:	83 c4 18             	add    $0x18,%esp
}
  8024a9:	c9                   	leave  
  8024aa:	c3                   	ret    

008024ab <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8024ab:	55                   	push   %ebp
  8024ac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8024ae:	6a 00                	push   $0x0
  8024b0:	6a 00                	push   $0x0
  8024b2:	6a 00                	push   $0x0
  8024b4:	6a 00                	push   $0x0
  8024b6:	ff 75 08             	pushl  0x8(%ebp)
  8024b9:	6a 10                	push   $0x10
  8024bb:	e8 68 fe ff ff       	call   802328 <syscall>
  8024c0:	83 c4 18             	add    $0x18,%esp
}
  8024c3:	c9                   	leave  
  8024c4:	c3                   	ret    

008024c5 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8024c5:	55                   	push   %ebp
  8024c6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8024c8:	6a 00                	push   $0x0
  8024ca:	6a 00                	push   $0x0
  8024cc:	6a 00                	push   $0x0
  8024ce:	6a 00                	push   $0x0
  8024d0:	6a 00                	push   $0x0
  8024d2:	6a 11                	push   $0x11
  8024d4:	e8 4f fe ff ff       	call   802328 <syscall>
  8024d9:	83 c4 18             	add    $0x18,%esp
}
  8024dc:	90                   	nop
  8024dd:	c9                   	leave  
  8024de:	c3                   	ret    

008024df <sys_cputc>:

void
sys_cputc(const char c)
{
  8024df:	55                   	push   %ebp
  8024e0:	89 e5                	mov    %esp,%ebp
  8024e2:	83 ec 04             	sub    $0x4,%esp
  8024e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8024e8:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8024eb:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8024ef:	6a 00                	push   $0x0
  8024f1:	6a 00                	push   $0x0
  8024f3:	6a 00                	push   $0x0
  8024f5:	6a 00                	push   $0x0
  8024f7:	50                   	push   %eax
  8024f8:	6a 01                	push   $0x1
  8024fa:	e8 29 fe ff ff       	call   802328 <syscall>
  8024ff:	83 c4 18             	add    $0x18,%esp
}
  802502:	90                   	nop
  802503:	c9                   	leave  
  802504:	c3                   	ret    

00802505 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802505:	55                   	push   %ebp
  802506:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802508:	6a 00                	push   $0x0
  80250a:	6a 00                	push   $0x0
  80250c:	6a 00                	push   $0x0
  80250e:	6a 00                	push   $0x0
  802510:	6a 00                	push   $0x0
  802512:	6a 14                	push   $0x14
  802514:	e8 0f fe ff ff       	call   802328 <syscall>
  802519:	83 c4 18             	add    $0x18,%esp
}
  80251c:	90                   	nop
  80251d:	c9                   	leave  
  80251e:	c3                   	ret    

0080251f <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80251f:	55                   	push   %ebp
  802520:	89 e5                	mov    %esp,%ebp
  802522:	83 ec 04             	sub    $0x4,%esp
  802525:	8b 45 10             	mov    0x10(%ebp),%eax
  802528:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80252b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80252e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802532:	8b 45 08             	mov    0x8(%ebp),%eax
  802535:	6a 00                	push   $0x0
  802537:	51                   	push   %ecx
  802538:	52                   	push   %edx
  802539:	ff 75 0c             	pushl  0xc(%ebp)
  80253c:	50                   	push   %eax
  80253d:	6a 15                	push   $0x15
  80253f:	e8 e4 fd ff ff       	call   802328 <syscall>
  802544:	83 c4 18             	add    $0x18,%esp
}
  802547:	c9                   	leave  
  802548:	c3                   	ret    

00802549 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802549:	55                   	push   %ebp
  80254a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80254c:	8b 55 10             	mov    0x10(%ebp),%edx
  80254f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802552:	6a 00                	push   $0x0
  802554:	6a 00                	push   $0x0
  802556:	52                   	push   %edx
  802557:	50                   	push   %eax
  802558:	ff 75 08             	pushl  0x8(%ebp)
  80255b:	6a 16                	push   $0x16
  80255d:	e8 c6 fd ff ff       	call   802328 <syscall>
  802562:	83 c4 18             	add    $0x18,%esp
}
  802565:	c9                   	leave  
  802566:	c3                   	ret    

00802567 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802567:	55                   	push   %ebp
  802568:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80256a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80256d:	8b 45 08             	mov    0x8(%ebp),%eax
  802570:	6a 00                	push   $0x0
  802572:	6a 00                	push   $0x0
  802574:	6a 00                	push   $0x0
  802576:	52                   	push   %edx
  802577:	50                   	push   %eax
  802578:	6a 17                	push   $0x17
  80257a:	e8 a9 fd ff ff       	call   802328 <syscall>
  80257f:	83 c4 18             	add    $0x18,%esp
}
  802582:	c9                   	leave  
  802583:	c3                   	ret    

00802584 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802584:	55                   	push   %ebp
  802585:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802587:	8b 55 0c             	mov    0xc(%ebp),%edx
  80258a:	8b 45 08             	mov    0x8(%ebp),%eax
  80258d:	6a 00                	push   $0x0
  80258f:	6a 00                	push   $0x0
  802591:	6a 00                	push   $0x0
  802593:	52                   	push   %edx
  802594:	50                   	push   %eax
  802595:	6a 18                	push   $0x18
  802597:	e8 8c fd ff ff       	call   802328 <syscall>
  80259c:	83 c4 18             	add    $0x18,%esp
}
  80259f:	c9                   	leave  
  8025a0:	c3                   	ret    

008025a1 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8025a1:	55                   	push   %ebp
  8025a2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8025a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a7:	6a 00                	push   $0x0
  8025a9:	ff 75 14             	pushl  0x14(%ebp)
  8025ac:	ff 75 10             	pushl  0x10(%ebp)
  8025af:	ff 75 0c             	pushl  0xc(%ebp)
  8025b2:	50                   	push   %eax
  8025b3:	6a 19                	push   $0x19
  8025b5:	e8 6e fd ff ff       	call   802328 <syscall>
  8025ba:	83 c4 18             	add    $0x18,%esp
}
  8025bd:	c9                   	leave  
  8025be:	c3                   	ret    

008025bf <sys_run_env>:

void sys_run_env(int32 envId)
{
  8025bf:	55                   	push   %ebp
  8025c0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8025c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c5:	6a 00                	push   $0x0
  8025c7:	6a 00                	push   $0x0
  8025c9:	6a 00                	push   $0x0
  8025cb:	6a 00                	push   $0x0
  8025cd:	50                   	push   %eax
  8025ce:	6a 1a                	push   $0x1a
  8025d0:	e8 53 fd ff ff       	call   802328 <syscall>
  8025d5:	83 c4 18             	add    $0x18,%esp
}
  8025d8:	90                   	nop
  8025d9:	c9                   	leave  
  8025da:	c3                   	ret    

008025db <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8025db:	55                   	push   %ebp
  8025dc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8025de:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e1:	6a 00                	push   $0x0
  8025e3:	6a 00                	push   $0x0
  8025e5:	6a 00                	push   $0x0
  8025e7:	6a 00                	push   $0x0
  8025e9:	50                   	push   %eax
  8025ea:	6a 1b                	push   $0x1b
  8025ec:	e8 37 fd ff ff       	call   802328 <syscall>
  8025f1:	83 c4 18             	add    $0x18,%esp
}
  8025f4:	c9                   	leave  
  8025f5:	c3                   	ret    

008025f6 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8025f6:	55                   	push   %ebp
  8025f7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8025f9:	6a 00                	push   $0x0
  8025fb:	6a 00                	push   $0x0
  8025fd:	6a 00                	push   $0x0
  8025ff:	6a 00                	push   $0x0
  802601:	6a 00                	push   $0x0
  802603:	6a 05                	push   $0x5
  802605:	e8 1e fd ff ff       	call   802328 <syscall>
  80260a:	83 c4 18             	add    $0x18,%esp
}
  80260d:	c9                   	leave  
  80260e:	c3                   	ret    

0080260f <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80260f:	55                   	push   %ebp
  802610:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802612:	6a 00                	push   $0x0
  802614:	6a 00                	push   $0x0
  802616:	6a 00                	push   $0x0
  802618:	6a 00                	push   $0x0
  80261a:	6a 00                	push   $0x0
  80261c:	6a 06                	push   $0x6
  80261e:	e8 05 fd ff ff       	call   802328 <syscall>
  802623:	83 c4 18             	add    $0x18,%esp
}
  802626:	c9                   	leave  
  802627:	c3                   	ret    

00802628 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802628:	55                   	push   %ebp
  802629:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80262b:	6a 00                	push   $0x0
  80262d:	6a 00                	push   $0x0
  80262f:	6a 00                	push   $0x0
  802631:	6a 00                	push   $0x0
  802633:	6a 00                	push   $0x0
  802635:	6a 07                	push   $0x7
  802637:	e8 ec fc ff ff       	call   802328 <syscall>
  80263c:	83 c4 18             	add    $0x18,%esp
}
  80263f:	c9                   	leave  
  802640:	c3                   	ret    

00802641 <sys_exit_env>:


void sys_exit_env(void)
{
  802641:	55                   	push   %ebp
  802642:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802644:	6a 00                	push   $0x0
  802646:	6a 00                	push   $0x0
  802648:	6a 00                	push   $0x0
  80264a:	6a 00                	push   $0x0
  80264c:	6a 00                	push   $0x0
  80264e:	6a 1c                	push   $0x1c
  802650:	e8 d3 fc ff ff       	call   802328 <syscall>
  802655:	83 c4 18             	add    $0x18,%esp
}
  802658:	90                   	nop
  802659:	c9                   	leave  
  80265a:	c3                   	ret    

0080265b <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80265b:	55                   	push   %ebp
  80265c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80265e:	6a 00                	push   $0x0
  802660:	6a 00                	push   $0x0
  802662:	ff 75 10             	pushl  0x10(%ebp)
  802665:	ff 75 0c             	pushl  0xc(%ebp)
  802668:	ff 75 08             	pushl  0x8(%ebp)
  80266b:	6a 13                	push   $0x13
  80266d:	e8 b6 fc ff ff       	call   802328 <syscall>
  802672:	83 c4 18             	add    $0x18,%esp
	return ;
  802675:	90                   	nop
}
  802676:	c9                   	leave  
  802677:	c3                   	ret    

00802678 <sys_rcr2>:
uint32 sys_rcr2()
{
  802678:	55                   	push   %ebp
  802679:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80267b:	6a 00                	push   $0x0
  80267d:	6a 00                	push   $0x0
  80267f:	6a 00                	push   $0x0
  802681:	6a 00                	push   $0x0
  802683:	6a 00                	push   $0x0
  802685:	6a 1e                	push   $0x1e
  802687:	e8 9c fc ff ff       	call   802328 <syscall>
  80268c:	83 c4 18             	add    $0x18,%esp
}
  80268f:	c9                   	leave  
  802690:	c3                   	ret    

00802691 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  802691:	55                   	push   %ebp
  802692:	89 e5                	mov    %esp,%ebp
  802694:	83 ec 04             	sub    $0x4,%esp
  802697:	8b 45 08             	mov    0x8(%ebp),%eax
  80269a:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  80269d:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8026a1:	6a 00                	push   $0x0
  8026a3:	6a 00                	push   $0x0
  8026a5:	6a 00                	push   $0x0
  8026a7:	6a 00                	push   $0x0
  8026a9:	50                   	push   %eax
  8026aa:	6a 1f                	push   $0x1f
  8026ac:	e8 77 fc ff ff       	call   802328 <syscall>
  8026b1:	83 c4 18             	add    $0x18,%esp
	return ;
  8026b4:	90                   	nop
}
  8026b5:	c9                   	leave  
  8026b6:	c3                   	ret    

008026b7 <rsttst>:
void rsttst()
{
  8026b7:	55                   	push   %ebp
  8026b8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8026ba:	6a 00                	push   $0x0
  8026bc:	6a 00                	push   $0x0
  8026be:	6a 00                	push   $0x0
  8026c0:	6a 00                	push   $0x0
  8026c2:	6a 00                	push   $0x0
  8026c4:	6a 21                	push   $0x21
  8026c6:	e8 5d fc ff ff       	call   802328 <syscall>
  8026cb:	83 c4 18             	add    $0x18,%esp
	return ;
  8026ce:	90                   	nop
}
  8026cf:	c9                   	leave  
  8026d0:	c3                   	ret    

008026d1 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8026d1:	55                   	push   %ebp
  8026d2:	89 e5                	mov    %esp,%ebp
  8026d4:	83 ec 04             	sub    $0x4,%esp
  8026d7:	8b 45 14             	mov    0x14(%ebp),%eax
  8026da:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8026dd:	8b 55 18             	mov    0x18(%ebp),%edx
  8026e0:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8026e4:	52                   	push   %edx
  8026e5:	50                   	push   %eax
  8026e6:	ff 75 10             	pushl  0x10(%ebp)
  8026e9:	ff 75 0c             	pushl  0xc(%ebp)
  8026ec:	ff 75 08             	pushl  0x8(%ebp)
  8026ef:	6a 20                	push   $0x20
  8026f1:	e8 32 fc ff ff       	call   802328 <syscall>
  8026f6:	83 c4 18             	add    $0x18,%esp
	return ;
  8026f9:	90                   	nop
}
  8026fa:	c9                   	leave  
  8026fb:	c3                   	ret    

008026fc <chktst>:
void chktst(uint32 n)
{
  8026fc:	55                   	push   %ebp
  8026fd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8026ff:	6a 00                	push   $0x0
  802701:	6a 00                	push   $0x0
  802703:	6a 00                	push   $0x0
  802705:	6a 00                	push   $0x0
  802707:	ff 75 08             	pushl  0x8(%ebp)
  80270a:	6a 22                	push   $0x22
  80270c:	e8 17 fc ff ff       	call   802328 <syscall>
  802711:	83 c4 18             	add    $0x18,%esp
	return ;
  802714:	90                   	nop
}
  802715:	c9                   	leave  
  802716:	c3                   	ret    

00802717 <inctst>:

void inctst()
{
  802717:	55                   	push   %ebp
  802718:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80271a:	6a 00                	push   $0x0
  80271c:	6a 00                	push   $0x0
  80271e:	6a 00                	push   $0x0
  802720:	6a 00                	push   $0x0
  802722:	6a 00                	push   $0x0
  802724:	6a 23                	push   $0x23
  802726:	e8 fd fb ff ff       	call   802328 <syscall>
  80272b:	83 c4 18             	add    $0x18,%esp
	return ;
  80272e:	90                   	nop
}
  80272f:	c9                   	leave  
  802730:	c3                   	ret    

00802731 <gettst>:
uint32 gettst()
{
  802731:	55                   	push   %ebp
  802732:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802734:	6a 00                	push   $0x0
  802736:	6a 00                	push   $0x0
  802738:	6a 00                	push   $0x0
  80273a:	6a 00                	push   $0x0
  80273c:	6a 00                	push   $0x0
  80273e:	6a 24                	push   $0x24
  802740:	e8 e3 fb ff ff       	call   802328 <syscall>
  802745:	83 c4 18             	add    $0x18,%esp
}
  802748:	c9                   	leave  
  802749:	c3                   	ret    

0080274a <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80274a:	55                   	push   %ebp
  80274b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80274d:	6a 00                	push   $0x0
  80274f:	6a 00                	push   $0x0
  802751:	6a 00                	push   $0x0
  802753:	6a 00                	push   $0x0
  802755:	6a 00                	push   $0x0
  802757:	6a 25                	push   $0x25
  802759:	e8 ca fb ff ff       	call   802328 <syscall>
  80275e:	83 c4 18             	add    $0x18,%esp
  802761:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  802766:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  80276b:	c9                   	leave  
  80276c:	c3                   	ret    

0080276d <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80276d:	55                   	push   %ebp
  80276e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802770:	8b 45 08             	mov    0x8(%ebp),%eax
  802773:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802778:	6a 00                	push   $0x0
  80277a:	6a 00                	push   $0x0
  80277c:	6a 00                	push   $0x0
  80277e:	6a 00                	push   $0x0
  802780:	ff 75 08             	pushl  0x8(%ebp)
  802783:	6a 26                	push   $0x26
  802785:	e8 9e fb ff ff       	call   802328 <syscall>
  80278a:	83 c4 18             	add    $0x18,%esp
	return ;
  80278d:	90                   	nop
}
  80278e:	c9                   	leave  
  80278f:	c3                   	ret    

00802790 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  802790:	55                   	push   %ebp
  802791:	89 e5                	mov    %esp,%ebp
  802793:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802794:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802797:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80279a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80279d:	8b 45 08             	mov    0x8(%ebp),%eax
  8027a0:	6a 00                	push   $0x0
  8027a2:	53                   	push   %ebx
  8027a3:	51                   	push   %ecx
  8027a4:	52                   	push   %edx
  8027a5:	50                   	push   %eax
  8027a6:	6a 27                	push   $0x27
  8027a8:	e8 7b fb ff ff       	call   802328 <syscall>
  8027ad:	83 c4 18             	add    $0x18,%esp
}
  8027b0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8027b3:	c9                   	leave  
  8027b4:	c3                   	ret    

008027b5 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8027b5:	55                   	push   %ebp
  8027b6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8027b8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8027be:	6a 00                	push   $0x0
  8027c0:	6a 00                	push   $0x0
  8027c2:	6a 00                	push   $0x0
  8027c4:	52                   	push   %edx
  8027c5:	50                   	push   %eax
  8027c6:	6a 28                	push   $0x28
  8027c8:	e8 5b fb ff ff       	call   802328 <syscall>
  8027cd:	83 c4 18             	add    $0x18,%esp
}
  8027d0:	c9                   	leave  
  8027d1:	c3                   	ret    

008027d2 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8027d2:	55                   	push   %ebp
  8027d3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8027d5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8027d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027db:	8b 45 08             	mov    0x8(%ebp),%eax
  8027de:	6a 00                	push   $0x0
  8027e0:	51                   	push   %ecx
  8027e1:	ff 75 10             	pushl  0x10(%ebp)
  8027e4:	52                   	push   %edx
  8027e5:	50                   	push   %eax
  8027e6:	6a 29                	push   $0x29
  8027e8:	e8 3b fb ff ff       	call   802328 <syscall>
  8027ed:	83 c4 18             	add    $0x18,%esp
}
  8027f0:	c9                   	leave  
  8027f1:	c3                   	ret    

008027f2 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8027f2:	55                   	push   %ebp
  8027f3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8027f5:	6a 00                	push   $0x0
  8027f7:	6a 00                	push   $0x0
  8027f9:	ff 75 10             	pushl  0x10(%ebp)
  8027fc:	ff 75 0c             	pushl  0xc(%ebp)
  8027ff:	ff 75 08             	pushl  0x8(%ebp)
  802802:	6a 12                	push   $0x12
  802804:	e8 1f fb ff ff       	call   802328 <syscall>
  802809:	83 c4 18             	add    $0x18,%esp
	return ;
  80280c:	90                   	nop
}
  80280d:	c9                   	leave  
  80280e:	c3                   	ret    

0080280f <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80280f:	55                   	push   %ebp
  802810:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802812:	8b 55 0c             	mov    0xc(%ebp),%edx
  802815:	8b 45 08             	mov    0x8(%ebp),%eax
  802818:	6a 00                	push   $0x0
  80281a:	6a 00                	push   $0x0
  80281c:	6a 00                	push   $0x0
  80281e:	52                   	push   %edx
  80281f:	50                   	push   %eax
  802820:	6a 2a                	push   $0x2a
  802822:	e8 01 fb ff ff       	call   802328 <syscall>
  802827:	83 c4 18             	add    $0x18,%esp
	return;
  80282a:	90                   	nop
}
  80282b:	c9                   	leave  
  80282c:	c3                   	ret    

0080282d <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80282d:	55                   	push   %ebp
  80282e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802830:	6a 00                	push   $0x0
  802832:	6a 00                	push   $0x0
  802834:	6a 00                	push   $0x0
  802836:	6a 00                	push   $0x0
  802838:	6a 00                	push   $0x0
  80283a:	6a 2b                	push   $0x2b
  80283c:	e8 e7 fa ff ff       	call   802328 <syscall>
  802841:	83 c4 18             	add    $0x18,%esp
}
  802844:	c9                   	leave  
  802845:	c3                   	ret    

00802846 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802846:	55                   	push   %ebp
  802847:	89 e5                	mov    %esp,%ebp
  802849:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80284c:	83 ec 04             	sub    $0x4,%esp
  80284f:	68 b8 3b 80 00       	push   $0x803bb8
  802854:	68 0a 01 00 00       	push   $0x10a
  802859:	68 c8 3b 80 00       	push   $0x803bc8
  80285e:	e8 39 e1 ff ff       	call   80099c <_panic>

00802863 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802863:	55                   	push   %ebp
  802864:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802866:	6a 00                	push   $0x0
  802868:	6a 00                	push   $0x0
  80286a:	6a 00                	push   $0x0
  80286c:	ff 75 0c             	pushl  0xc(%ebp)
  80286f:	ff 75 08             	pushl  0x8(%ebp)
  802872:	6a 33                	push   $0x33
  802874:	e8 af fa ff ff       	call   802328 <syscall>
  802879:	83 c4 18             	add    $0x18,%esp
	return;
  80287c:	90                   	nop
}
  80287d:	c9                   	leave  
  80287e:	c3                   	ret    

0080287f <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80287f:	55                   	push   %ebp
  802880:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  802882:	6a 00                	push   $0x0
  802884:	6a 00                	push   $0x0
  802886:	6a 00                	push   $0x0
  802888:	ff 75 0c             	pushl  0xc(%ebp)
  80288b:	ff 75 08             	pushl  0x8(%ebp)
  80288e:	6a 34                	push   $0x34
  802890:	e8 93 fa ff ff       	call   802328 <syscall>
  802895:	83 c4 18             	add    $0x18,%esp
	return ;
  802898:	90                   	nop
}
  802899:	c9                   	leave  
  80289a:	c3                   	ret    

0080289b <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  80289b:	55                   	push   %ebp
  80289c:	89 e5                	mov    %esp,%ebp
  80289e:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028a1:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8028a8:	eb 36                	jmp    8028e0 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8028aa:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028ad:	c1 e0 04             	shl    $0x4,%eax
  8028b0:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8028b5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028bb:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028be:	c1 e0 04             	shl    $0x4,%eax
  8028c1:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  8028c6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028cc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028cf:	c1 e0 04             	shl    $0x4,%eax
  8028d2:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8028d7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028dd:	ff 45 fc             	incl   -0x4(%ebp)
  8028e0:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8028e4:	7e c4                	jle    8028aa <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8028e6:	90                   	nop
  8028e7:	c9                   	leave  
  8028e8:	c3                   	ret    

008028e9 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8028e9:	55                   	push   %ebp
  8028ea:	89 e5                	mov    %esp,%ebp
  8028ec:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8028ef:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8028f6:	eb 24                	jmp    80291c <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8028f8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8028fb:	c1 e0 04             	shl    $0x4,%eax
  8028fe:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802903:	8b 00                	mov    (%eax),%eax
  802905:	83 ec 04             	sub    $0x4,%esp
  802908:	50                   	push   %eax
  802909:	ff 75 f4             	pushl  -0xc(%ebp)
  80290c:	68 d8 3b 80 00       	push   $0x803bd8
  802911:	e8 54 e3 ff ff       	call   800c6a <cprintf>
  802916:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802919:	ff 45 f4             	incl   -0xc(%ebp)
  80291c:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802920:	7e d6                	jle    8028f8 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802922:	90                   	nop
  802923:	c9                   	leave  
  802924:	c3                   	ret    

00802925 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802925:	55                   	push   %ebp
  802926:	89 e5                	mov    %esp,%ebp
  802928:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80292b:	8b 45 08             	mov    0x8(%ebp),%eax
  80292e:	83 e8 0a             	sub    $0xa,%eax
  802931:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802934:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802937:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80293a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80293d:	8a 00                	mov    (%eax),%al
  80293f:	0f b6 c0             	movzbl %al,%eax
  802942:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802945:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802948:	ba 01 00 00 00       	mov    $0x1,%edx
  80294d:	88 c1                	mov    %al,%cl
  80294f:	d3 e2                	shl    %cl,%edx
  802951:	89 d0                	mov    %edx,%eax

}
  802953:	c9                   	leave  
  802954:	c3                   	ret    

00802955 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802955:	55                   	push   %ebp
  802956:	89 e5                	mov    %esp,%ebp
  802958:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  80295b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80295f:	75 0a                	jne    80296b <alloc_block+0x16>
  802961:	b8 00 00 00 00       	mov    $0x0,%eax
  802966:	e9 9e 04 00 00       	jmp    802e09 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  80296b:	8b 45 08             	mov    0x8(%ebp),%eax
  80296e:	83 c0 0a             	add    $0xa,%eax
  802971:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802974:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80297b:	eb 1e                	jmp    80299b <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  80297d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802980:	ba 01 00 00 00       	mov    $0x1,%edx
  802985:	88 c1                	mov    %al,%cl
  802987:	d3 e2                	shl    %cl,%edx
  802989:	89 d0                	mov    %edx,%eax
  80298b:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80298e:	72 08                	jb     802998 <alloc_block+0x43>
			level=i;
  802990:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802993:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802996:	eb 09                	jmp    8029a1 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802998:	ff 45 f0             	incl   -0x10(%ebp)
  80299b:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80299f:	7e dc                	jle    80297d <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8029a1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8029a8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029ab:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8029ae:	eb 23                	jmp    8029d3 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8029b0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029b3:	c1 e0 04             	shl    $0x4,%eax
  8029b6:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8029bb:	8b 00                	mov    (%eax),%eax
  8029bd:	85 c0                	test   %eax,%eax
  8029bf:	74 0f                	je     8029d0 <alloc_block+0x7b>
			found = 1;
  8029c1:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8029c8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029cb:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8029ce:	eb 09                	jmp    8029d9 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8029d0:	ff 45 e4             	incl   -0x1c(%ebp)
  8029d3:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8029d7:	7e d7                	jle    8029b0 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8029d9:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8029dd:	0f 85 4e 03 00 00    	jne    802d31 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  8029e3:	e8 f7 f2 ff ff       	call   801cdf <create_buddy_space>
  8029e8:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  8029eb:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  8029ef:	75 0a                	jne    8029fb <alloc_block+0xa6>
  8029f1:	b8 00 00 00 00       	mov    $0x0,%eax
  8029f6:	e9 0e 04 00 00       	jmp    802e09 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  8029fb:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8029fe:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802a01:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a04:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802a07:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a0a:	05 00 08 00 00       	add    $0x800,%eax
  802a0f:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802a12:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802a15:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802a18:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a1b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802a1f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a22:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802a25:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a28:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802a2c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a2f:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802a32:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802a36:	75 14                	jne    802a4c <alloc_block+0xf7>
  802a38:	83 ec 04             	sub    $0x4,%esp
  802a3b:	68 e8 3b 80 00       	push   $0x803be8
  802a40:	6a 5a                	push   $0x5a
  802a42:	68 0b 3c 80 00       	push   $0x803c0b
  802a47:	e8 50 df ff ff       	call   80099c <_panic>
  802a4c:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802a52:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a55:	89 50 02             	mov    %edx,0x2(%eax)
  802a58:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a5b:	8b 40 02             	mov    0x2(%eax),%eax
  802a5e:	85 c0                	test   %eax,%eax
  802a60:	74 0d                	je     802a6f <alloc_block+0x11a>
  802a62:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802a67:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802a6a:	89 50 06             	mov    %edx,0x6(%eax)
  802a6d:	eb 08                	jmp    802a77 <alloc_block+0x122>
  802a6f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a72:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802a77:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a7a:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802a7f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a82:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802a89:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802a8e:	40                   	inc    %eax
  802a8f:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802a94:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802a98:	75 14                	jne    802aae <alloc_block+0x159>
  802a9a:	83 ec 04             	sub    $0x4,%esp
  802a9d:	68 e8 3b 80 00       	push   $0x803be8
  802aa2:	6a 5b                	push   $0x5b
  802aa4:	68 0b 3c 80 00       	push   $0x803c0b
  802aa9:	e8 ee de ff ff       	call   80099c <_panic>
  802aae:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802ab4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ab7:	89 50 02             	mov    %edx,0x2(%eax)
  802aba:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802abd:	8b 40 02             	mov    0x2(%eax),%eax
  802ac0:	85 c0                	test   %eax,%eax
  802ac2:	74 0d                	je     802ad1 <alloc_block+0x17c>
  802ac4:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802ac9:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802acc:	89 50 06             	mov    %edx,0x6(%eax)
  802acf:	eb 08                	jmp    802ad9 <alloc_block+0x184>
  802ad1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ad4:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802ad9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802adc:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802ae1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ae4:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802aeb:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802af0:	40                   	inc    %eax
  802af1:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802af6:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802afd:	e9 2f 02 00 00       	jmp    802d31 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802b02:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b05:	c1 e0 04             	shl    $0x4,%eax
  802b08:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b0d:	8b 00                	mov    (%eax),%eax
  802b0f:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802b12:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802b16:	75 14                	jne    802b2c <alloc_block+0x1d7>
  802b18:	83 ec 04             	sub    $0x4,%esp
  802b1b:	68 23 3c 80 00       	push   $0x803c23
  802b20:	6a 62                	push   $0x62
  802b22:	68 0b 3c 80 00       	push   $0x803c0b
  802b27:	e8 70 de ff ff       	call   80099c <_panic>
  802b2c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b2f:	8b 40 02             	mov    0x2(%eax),%eax
  802b32:	85 c0                	test   %eax,%eax
  802b34:	74 11                	je     802b47 <alloc_block+0x1f2>
  802b36:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b39:	8b 40 02             	mov    0x2(%eax),%eax
  802b3c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b3f:	8b 52 06             	mov    0x6(%edx),%edx
  802b42:	89 50 06             	mov    %edx,0x6(%eax)
  802b45:	eb 14                	jmp    802b5b <alloc_block+0x206>
  802b47:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b4a:	8b 40 06             	mov    0x6(%eax),%eax
  802b4d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b50:	c1 e2 04             	shl    $0x4,%edx
  802b53:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802b59:	89 02                	mov    %eax,(%edx)
  802b5b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b5e:	8b 40 06             	mov    0x6(%eax),%eax
  802b61:	85 c0                	test   %eax,%eax
  802b63:	74 11                	je     802b76 <alloc_block+0x221>
  802b65:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b68:	8b 40 06             	mov    0x6(%eax),%eax
  802b6b:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b6e:	8b 52 02             	mov    0x2(%edx),%edx
  802b71:	89 50 02             	mov    %edx,0x2(%eax)
  802b74:	eb 14                	jmp    802b8a <alloc_block+0x235>
  802b76:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b79:	8b 40 02             	mov    0x2(%eax),%eax
  802b7c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b7f:	c1 e2 04             	shl    $0x4,%edx
  802b82:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802b88:	89 02                	mov    %eax,(%edx)
  802b8a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b8d:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802b94:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b97:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b9e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ba1:	c1 e0 04             	shl    $0x4,%eax
  802ba4:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802ba9:	8b 00                	mov    (%eax),%eax
  802bab:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bae:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bb1:	c1 e0 04             	shl    $0x4,%eax
  802bb4:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802bb9:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802bbb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bbe:	48                   	dec    %eax
  802bbf:	ba 01 00 00 00       	mov    $0x1,%edx
  802bc4:	88 c1                	mov    %al,%cl
  802bc6:	d3 e2                	shl    %cl,%edx
  802bc8:	89 d0                	mov    %edx,%eax
  802bca:	89 c2                	mov    %eax,%edx
  802bcc:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bcf:	31 d0                	xor    %edx,%eax
  802bd1:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802bd4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bd7:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802bda:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bdd:	8d 50 ff             	lea    -0x1(%eax),%edx
  802be0:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802be3:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802be5:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802be8:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802bec:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bef:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802bf3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bf6:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bf9:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bfc:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802bfe:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802c02:	75 14                	jne    802c18 <alloc_block+0x2c3>
  802c04:	83 ec 04             	sub    $0x4,%esp
  802c07:	68 e8 3b 80 00       	push   $0x803be8
  802c0c:	6a 69                	push   $0x69
  802c0e:	68 0b 3c 80 00       	push   $0x803c0b
  802c13:	e8 84 dd ff ff       	call   80099c <_panic>
  802c18:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c1b:	48                   	dec    %eax
  802c1c:	c1 e0 04             	shl    $0x4,%eax
  802c1f:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c24:	8b 10                	mov    (%eax),%edx
  802c26:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c29:	89 50 02             	mov    %edx,0x2(%eax)
  802c2c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c2f:	8b 40 02             	mov    0x2(%eax),%eax
  802c32:	85 c0                	test   %eax,%eax
  802c34:	74 16                	je     802c4c <alloc_block+0x2f7>
  802c36:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c39:	48                   	dec    %eax
  802c3a:	c1 e0 04             	shl    $0x4,%eax
  802c3d:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c42:	8b 00                	mov    (%eax),%eax
  802c44:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802c47:	89 50 06             	mov    %edx,0x6(%eax)
  802c4a:	eb 12                	jmp    802c5e <alloc_block+0x309>
  802c4c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c4f:	48                   	dec    %eax
  802c50:	c1 e0 04             	shl    $0x4,%eax
  802c53:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802c59:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c5c:	89 02                	mov    %eax,(%edx)
  802c5e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c61:	48                   	dec    %eax
  802c62:	c1 e0 04             	shl    $0x4,%eax
  802c65:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802c6b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c6e:	89 02                	mov    %eax,(%edx)
  802c70:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c73:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c7a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c7d:	48                   	dec    %eax
  802c7e:	89 c2                	mov    %eax,%edx
  802c80:	c1 e2 04             	shl    $0x4,%edx
  802c83:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802c89:	8b 12                	mov    (%edx),%edx
  802c8b:	42                   	inc    %edx
  802c8c:	c1 e0 04             	shl    $0x4,%eax
  802c8f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802c94:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802c96:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802c9a:	75 14                	jne    802cb0 <alloc_block+0x35b>
  802c9c:	83 ec 04             	sub    $0x4,%esp
  802c9f:	68 e8 3b 80 00       	push   $0x803be8
  802ca4:	6a 6a                	push   $0x6a
  802ca6:	68 0b 3c 80 00       	push   $0x803c0b
  802cab:	e8 ec dc ff ff       	call   80099c <_panic>
  802cb0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cb3:	48                   	dec    %eax
  802cb4:	c1 e0 04             	shl    $0x4,%eax
  802cb7:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802cbc:	8b 10                	mov    (%eax),%edx
  802cbe:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cc1:	89 50 02             	mov    %edx,0x2(%eax)
  802cc4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cc7:	8b 40 02             	mov    0x2(%eax),%eax
  802cca:	85 c0                	test   %eax,%eax
  802ccc:	74 16                	je     802ce4 <alloc_block+0x38f>
  802cce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cd1:	48                   	dec    %eax
  802cd2:	c1 e0 04             	shl    $0x4,%eax
  802cd5:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802cda:	8b 00                	mov    (%eax),%eax
  802cdc:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802cdf:	89 50 06             	mov    %edx,0x6(%eax)
  802ce2:	eb 12                	jmp    802cf6 <alloc_block+0x3a1>
  802ce4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802ce7:	48                   	dec    %eax
  802ce8:	c1 e0 04             	shl    $0x4,%eax
  802ceb:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802cf1:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cf4:	89 02                	mov    %eax,(%edx)
  802cf6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cf9:	48                   	dec    %eax
  802cfa:	c1 e0 04             	shl    $0x4,%eax
  802cfd:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802d03:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d06:	89 02                	mov    %eax,(%edx)
  802d08:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d0b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d12:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d15:	48                   	dec    %eax
  802d16:	89 c2                	mov    %eax,%edx
  802d18:	c1 e2 04             	shl    $0x4,%edx
  802d1b:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802d21:	8b 12                	mov    (%edx),%edx
  802d23:	42                   	inc    %edx
  802d24:	c1 e0 04             	shl    $0x4,%eax
  802d27:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802d2c:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802d2e:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802d31:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d34:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d37:	0f 87 c5 fd ff ff    	ja     802b02 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802d3d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d40:	c1 e0 04             	shl    $0x4,%eax
  802d43:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d48:	8b 00                	mov    (%eax),%eax
  802d4a:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802d4d:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802d51:	75 14                	jne    802d67 <alloc_block+0x412>
  802d53:	83 ec 04             	sub    $0x4,%esp
  802d56:	68 23 3c 80 00       	push   $0x803c23
  802d5b:	6a 6e                	push   $0x6e
  802d5d:	68 0b 3c 80 00       	push   $0x803c0b
  802d62:	e8 35 dc ff ff       	call   80099c <_panic>
  802d67:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d6a:	8b 40 02             	mov    0x2(%eax),%eax
  802d6d:	85 c0                	test   %eax,%eax
  802d6f:	74 11                	je     802d82 <alloc_block+0x42d>
  802d71:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d74:	8b 40 02             	mov    0x2(%eax),%eax
  802d77:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802d7a:	8b 52 06             	mov    0x6(%edx),%edx
  802d7d:	89 50 06             	mov    %edx,0x6(%eax)
  802d80:	eb 14                	jmp    802d96 <alloc_block+0x441>
  802d82:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d85:	8b 40 06             	mov    0x6(%eax),%eax
  802d88:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802d8b:	c1 e2 04             	shl    $0x4,%edx
  802d8e:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802d94:	89 02                	mov    %eax,(%edx)
  802d96:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d99:	8b 40 06             	mov    0x6(%eax),%eax
  802d9c:	85 c0                	test   %eax,%eax
  802d9e:	74 11                	je     802db1 <alloc_block+0x45c>
  802da0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802da3:	8b 40 06             	mov    0x6(%eax),%eax
  802da6:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802da9:	8b 52 02             	mov    0x2(%edx),%edx
  802dac:	89 50 02             	mov    %edx,0x2(%eax)
  802daf:	eb 14                	jmp    802dc5 <alloc_block+0x470>
  802db1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802db4:	8b 40 02             	mov    0x2(%eax),%eax
  802db7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802dba:	c1 e2 04             	shl    $0x4,%edx
  802dbd:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802dc3:	89 02                	mov    %eax,(%edx)
  802dc5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dc8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802dcf:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dd2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dd9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ddc:	c1 e0 04             	shl    $0x4,%eax
  802ddf:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802de4:	8b 00                	mov    (%eax),%eax
  802de6:	8d 50 ff             	lea    -0x1(%eax),%edx
  802de9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dec:	c1 e0 04             	shl    $0x4,%eax
  802def:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802df4:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802df6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802df9:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802dfd:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e00:	83 c0 0a             	add    $0xa,%eax
  802e03:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802e06:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802e09:	c9                   	leave  
  802e0a:	c3                   	ret    

00802e0b <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802e0b:	55                   	push   %ebp
  802e0c:	89 e5                	mov    %esp,%ebp
  802e0e:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802e11:	8b 45 08             	mov    0x8(%ebp),%eax
  802e14:	83 e8 0a             	sub    $0xa,%eax
  802e17:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802e1a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e1d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802e20:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e23:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802e27:	e9 1a 01 00 00       	jmp    802f46 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802e2c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e2f:	83 c0 0a             	add    $0xa,%eax
  802e32:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802e35:	ff 75 ec             	pushl  -0x14(%ebp)
  802e38:	e8 e8 fa ff ff       	call   802925 <get_block_size>
  802e3d:	83 c4 04             	add    $0x4,%esp
  802e40:	33 45 f4             	xor    -0xc(%ebp),%eax
  802e43:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802e46:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e49:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802e4c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e4f:	8a 40 01             	mov    0x1(%eax),%al
  802e52:	3c 01                	cmp    $0x1,%al
  802e54:	0f 85 f9 00 00 00    	jne    802f53 <free_block+0x148>
  802e5a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e5d:	8a 10                	mov    (%eax),%dl
  802e5f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e62:	8a 00                	mov    (%eax),%al
  802e64:	38 c2                	cmp    %al,%dl
  802e66:	0f 85 e7 00 00 00    	jne    802f53 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802e6c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e6f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e72:	73 06                	jae    802e7a <free_block+0x6f>
  802e74:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e77:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802e7a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802e7e:	75 17                	jne    802e97 <free_block+0x8c>
  802e80:	83 ec 04             	sub    $0x4,%esp
  802e83:	68 23 3c 80 00       	push   $0x803c23
  802e88:	68 83 00 00 00       	push   $0x83
  802e8d:	68 0b 3c 80 00       	push   $0x803c0b
  802e92:	e8 05 db ff ff       	call   80099c <_panic>
  802e97:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e9a:	8b 40 02             	mov    0x2(%eax),%eax
  802e9d:	85 c0                	test   %eax,%eax
  802e9f:	74 11                	je     802eb2 <free_block+0xa7>
  802ea1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ea4:	8b 40 02             	mov    0x2(%eax),%eax
  802ea7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802eaa:	8b 52 06             	mov    0x6(%edx),%edx
  802ead:	89 50 06             	mov    %edx,0x6(%eax)
  802eb0:	eb 19                	jmp    802ecb <free_block+0xc0>
  802eb2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eb5:	8a 00                	mov    (%eax),%al
  802eb7:	0f b6 d0             	movzbl %al,%edx
  802eba:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ebd:	8b 40 06             	mov    0x6(%eax),%eax
  802ec0:	c1 e2 04             	shl    $0x4,%edx
  802ec3:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802ec9:	89 02                	mov    %eax,(%edx)
  802ecb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ece:	8b 40 06             	mov    0x6(%eax),%eax
  802ed1:	85 c0                	test   %eax,%eax
  802ed3:	74 11                	je     802ee6 <free_block+0xdb>
  802ed5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ed8:	8b 40 06             	mov    0x6(%eax),%eax
  802edb:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802ede:	8b 52 02             	mov    0x2(%edx),%edx
  802ee1:	89 50 02             	mov    %edx,0x2(%eax)
  802ee4:	eb 19                	jmp    802eff <free_block+0xf4>
  802ee6:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ee9:	8a 00                	mov    (%eax),%al
  802eeb:	0f b6 d0             	movzbl %al,%edx
  802eee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ef1:	8b 40 02             	mov    0x2(%eax),%eax
  802ef4:	c1 e2 04             	shl    $0x4,%edx
  802ef7:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802efd:	89 02                	mov    %eax,(%edx)
  802eff:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f02:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f09:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f0c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f13:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f16:	8a 00                	mov    (%eax),%al
  802f18:	0f b6 c0             	movzbl %al,%eax
  802f1b:	89 c2                	mov    %eax,%edx
  802f1d:	c1 e2 04             	shl    $0x4,%edx
  802f20:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802f26:	8b 12                	mov    (%edx),%edx
  802f28:	4a                   	dec    %edx
  802f29:	c1 e0 04             	shl    $0x4,%eax
  802f2c:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802f31:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802f33:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f36:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802f39:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f3c:	8a 00                	mov    (%eax),%al
  802f3e:	8d 50 01             	lea    0x1(%eax),%edx
  802f41:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f44:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f46:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f49:	8a 00                	mov    (%eax),%al
  802f4b:	3c 0b                	cmp    $0xb,%al
  802f4d:	0f 86 d9 fe ff ff    	jbe    802e2c <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802f53:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f56:	8a 00                	mov    (%eax),%al
  802f58:	3c 0b                	cmp    $0xb,%al
  802f5a:	76 1c                	jbe    802f78 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802f5c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f5f:	83 c0 0a             	add    $0xa,%eax
  802f62:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802f65:	83 ec 0c             	sub    $0xc,%esp
  802f68:	ff 75 e0             	pushl  -0x20(%ebp)
  802f6b:	e8 b9 ed ff ff       	call   801d29 <delete_buddy_space>
  802f70:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802f73:	e9 af 00 00 00       	jmp    803027 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802f78:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802f7c:	75 17                	jne    802f95 <free_block+0x18a>
  802f7e:	83 ec 04             	sub    $0x4,%esp
  802f81:	68 e8 3b 80 00       	push   $0x803be8
  802f86:	68 8d 00 00 00       	push   $0x8d
  802f8b:	68 0b 3c 80 00       	push   $0x803c0b
  802f90:	e8 07 da ff ff       	call   80099c <_panic>
  802f95:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f98:	8a 00                	mov    (%eax),%al
  802f9a:	0f b6 c0             	movzbl %al,%eax
  802f9d:	c1 e0 04             	shl    $0x4,%eax
  802fa0:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802fa5:	8b 10                	mov    (%eax),%edx
  802fa7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802faa:	89 50 02             	mov    %edx,0x2(%eax)
  802fad:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fb0:	8b 40 02             	mov    0x2(%eax),%eax
  802fb3:	85 c0                	test   %eax,%eax
  802fb5:	74 1a                	je     802fd1 <free_block+0x1c6>
  802fb7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fba:	8a 00                	mov    (%eax),%al
  802fbc:	0f b6 c0             	movzbl %al,%eax
  802fbf:	c1 e0 04             	shl    $0x4,%eax
  802fc2:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802fc7:	8b 00                	mov    (%eax),%eax
  802fc9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802fcc:	89 50 06             	mov    %edx,0x6(%eax)
  802fcf:	eb 16                	jmp    802fe7 <free_block+0x1dc>
  802fd1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fd4:	8a 00                	mov    (%eax),%al
  802fd6:	0f b6 c0             	movzbl %al,%eax
  802fd9:	c1 e0 04             	shl    $0x4,%eax
  802fdc:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802fe2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fe5:	89 02                	mov    %eax,(%edx)
  802fe7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fea:	8a 00                	mov    (%eax),%al
  802fec:	0f b6 c0             	movzbl %al,%eax
  802fef:	c1 e0 04             	shl    $0x4,%eax
  802ff2:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802ff8:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ffb:	89 02                	mov    %eax,(%edx)
  802ffd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803000:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803007:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80300a:	8a 00                	mov    (%eax),%al
  80300c:	0f b6 c0             	movzbl %al,%eax
  80300f:	89 c2                	mov    %eax,%edx
  803011:	c1 e2 04             	shl    $0x4,%edx
  803014:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80301a:	8b 12                	mov    (%edx),%edx
  80301c:	42                   	inc    %edx
  80301d:	c1 e0 04             	shl    $0x4,%eax
  803020:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  803025:	89 10                	mov    %edx,(%eax)
}
  803027:	90                   	nop
  803028:	c9                   	leave  
  803029:	c3                   	ret    

0080302a <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80302a:	55                   	push   %ebp
  80302b:	89 e5                	mov    %esp,%ebp
  80302d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803030:	83 ec 04             	sub    $0x4,%esp
  803033:	68 44 3c 80 00       	push   $0x803c44
  803038:	68 9c 00 00 00       	push   $0x9c
  80303d:	68 0b 3c 80 00       	push   $0x803c0b
  803042:	e8 55 d9 ff ff       	call   80099c <_panic>
  803047:	90                   	nop

00803048 <__udivdi3>:
  803048:	55                   	push   %ebp
  803049:	57                   	push   %edi
  80304a:	56                   	push   %esi
  80304b:	53                   	push   %ebx
  80304c:	83 ec 1c             	sub    $0x1c,%esp
  80304f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803053:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803057:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80305b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80305f:	89 ca                	mov    %ecx,%edx
  803061:	89 f8                	mov    %edi,%eax
  803063:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803067:	85 f6                	test   %esi,%esi
  803069:	75 2d                	jne    803098 <__udivdi3+0x50>
  80306b:	39 cf                	cmp    %ecx,%edi
  80306d:	77 65                	ja     8030d4 <__udivdi3+0x8c>
  80306f:	89 fd                	mov    %edi,%ebp
  803071:	85 ff                	test   %edi,%edi
  803073:	75 0b                	jne    803080 <__udivdi3+0x38>
  803075:	b8 01 00 00 00       	mov    $0x1,%eax
  80307a:	31 d2                	xor    %edx,%edx
  80307c:	f7 f7                	div    %edi
  80307e:	89 c5                	mov    %eax,%ebp
  803080:	31 d2                	xor    %edx,%edx
  803082:	89 c8                	mov    %ecx,%eax
  803084:	f7 f5                	div    %ebp
  803086:	89 c1                	mov    %eax,%ecx
  803088:	89 d8                	mov    %ebx,%eax
  80308a:	f7 f5                	div    %ebp
  80308c:	89 cf                	mov    %ecx,%edi
  80308e:	89 fa                	mov    %edi,%edx
  803090:	83 c4 1c             	add    $0x1c,%esp
  803093:	5b                   	pop    %ebx
  803094:	5e                   	pop    %esi
  803095:	5f                   	pop    %edi
  803096:	5d                   	pop    %ebp
  803097:	c3                   	ret    
  803098:	39 ce                	cmp    %ecx,%esi
  80309a:	77 28                	ja     8030c4 <__udivdi3+0x7c>
  80309c:	0f bd fe             	bsr    %esi,%edi
  80309f:	83 f7 1f             	xor    $0x1f,%edi
  8030a2:	75 40                	jne    8030e4 <__udivdi3+0x9c>
  8030a4:	39 ce                	cmp    %ecx,%esi
  8030a6:	72 0a                	jb     8030b2 <__udivdi3+0x6a>
  8030a8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8030ac:	0f 87 9e 00 00 00    	ja     803150 <__udivdi3+0x108>
  8030b2:	b8 01 00 00 00       	mov    $0x1,%eax
  8030b7:	89 fa                	mov    %edi,%edx
  8030b9:	83 c4 1c             	add    $0x1c,%esp
  8030bc:	5b                   	pop    %ebx
  8030bd:	5e                   	pop    %esi
  8030be:	5f                   	pop    %edi
  8030bf:	5d                   	pop    %ebp
  8030c0:	c3                   	ret    
  8030c1:	8d 76 00             	lea    0x0(%esi),%esi
  8030c4:	31 ff                	xor    %edi,%edi
  8030c6:	31 c0                	xor    %eax,%eax
  8030c8:	89 fa                	mov    %edi,%edx
  8030ca:	83 c4 1c             	add    $0x1c,%esp
  8030cd:	5b                   	pop    %ebx
  8030ce:	5e                   	pop    %esi
  8030cf:	5f                   	pop    %edi
  8030d0:	5d                   	pop    %ebp
  8030d1:	c3                   	ret    
  8030d2:	66 90                	xchg   %ax,%ax
  8030d4:	89 d8                	mov    %ebx,%eax
  8030d6:	f7 f7                	div    %edi
  8030d8:	31 ff                	xor    %edi,%edi
  8030da:	89 fa                	mov    %edi,%edx
  8030dc:	83 c4 1c             	add    $0x1c,%esp
  8030df:	5b                   	pop    %ebx
  8030e0:	5e                   	pop    %esi
  8030e1:	5f                   	pop    %edi
  8030e2:	5d                   	pop    %ebp
  8030e3:	c3                   	ret    
  8030e4:	bd 20 00 00 00       	mov    $0x20,%ebp
  8030e9:	89 eb                	mov    %ebp,%ebx
  8030eb:	29 fb                	sub    %edi,%ebx
  8030ed:	89 f9                	mov    %edi,%ecx
  8030ef:	d3 e6                	shl    %cl,%esi
  8030f1:	89 c5                	mov    %eax,%ebp
  8030f3:	88 d9                	mov    %bl,%cl
  8030f5:	d3 ed                	shr    %cl,%ebp
  8030f7:	89 e9                	mov    %ebp,%ecx
  8030f9:	09 f1                	or     %esi,%ecx
  8030fb:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  8030ff:	89 f9                	mov    %edi,%ecx
  803101:	d3 e0                	shl    %cl,%eax
  803103:	89 c5                	mov    %eax,%ebp
  803105:	89 d6                	mov    %edx,%esi
  803107:	88 d9                	mov    %bl,%cl
  803109:	d3 ee                	shr    %cl,%esi
  80310b:	89 f9                	mov    %edi,%ecx
  80310d:	d3 e2                	shl    %cl,%edx
  80310f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803113:	88 d9                	mov    %bl,%cl
  803115:	d3 e8                	shr    %cl,%eax
  803117:	09 c2                	or     %eax,%edx
  803119:	89 d0                	mov    %edx,%eax
  80311b:	89 f2                	mov    %esi,%edx
  80311d:	f7 74 24 0c          	divl   0xc(%esp)
  803121:	89 d6                	mov    %edx,%esi
  803123:	89 c3                	mov    %eax,%ebx
  803125:	f7 e5                	mul    %ebp
  803127:	39 d6                	cmp    %edx,%esi
  803129:	72 19                	jb     803144 <__udivdi3+0xfc>
  80312b:	74 0b                	je     803138 <__udivdi3+0xf0>
  80312d:	89 d8                	mov    %ebx,%eax
  80312f:	31 ff                	xor    %edi,%edi
  803131:	e9 58 ff ff ff       	jmp    80308e <__udivdi3+0x46>
  803136:	66 90                	xchg   %ax,%ax
  803138:	8b 54 24 08          	mov    0x8(%esp),%edx
  80313c:	89 f9                	mov    %edi,%ecx
  80313e:	d3 e2                	shl    %cl,%edx
  803140:	39 c2                	cmp    %eax,%edx
  803142:	73 e9                	jae    80312d <__udivdi3+0xe5>
  803144:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803147:	31 ff                	xor    %edi,%edi
  803149:	e9 40 ff ff ff       	jmp    80308e <__udivdi3+0x46>
  80314e:	66 90                	xchg   %ax,%ax
  803150:	31 c0                	xor    %eax,%eax
  803152:	e9 37 ff ff ff       	jmp    80308e <__udivdi3+0x46>
  803157:	90                   	nop

00803158 <__umoddi3>:
  803158:	55                   	push   %ebp
  803159:	57                   	push   %edi
  80315a:	56                   	push   %esi
  80315b:	53                   	push   %ebx
  80315c:	83 ec 1c             	sub    $0x1c,%esp
  80315f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803163:	8b 74 24 34          	mov    0x34(%esp),%esi
  803167:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80316b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80316f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803173:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803177:	89 f3                	mov    %esi,%ebx
  803179:	89 fa                	mov    %edi,%edx
  80317b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80317f:	89 34 24             	mov    %esi,(%esp)
  803182:	85 c0                	test   %eax,%eax
  803184:	75 1a                	jne    8031a0 <__umoddi3+0x48>
  803186:	39 f7                	cmp    %esi,%edi
  803188:	0f 86 a2 00 00 00    	jbe    803230 <__umoddi3+0xd8>
  80318e:	89 c8                	mov    %ecx,%eax
  803190:	89 f2                	mov    %esi,%edx
  803192:	f7 f7                	div    %edi
  803194:	89 d0                	mov    %edx,%eax
  803196:	31 d2                	xor    %edx,%edx
  803198:	83 c4 1c             	add    $0x1c,%esp
  80319b:	5b                   	pop    %ebx
  80319c:	5e                   	pop    %esi
  80319d:	5f                   	pop    %edi
  80319e:	5d                   	pop    %ebp
  80319f:	c3                   	ret    
  8031a0:	39 f0                	cmp    %esi,%eax
  8031a2:	0f 87 ac 00 00 00    	ja     803254 <__umoddi3+0xfc>
  8031a8:	0f bd e8             	bsr    %eax,%ebp
  8031ab:	83 f5 1f             	xor    $0x1f,%ebp
  8031ae:	0f 84 ac 00 00 00    	je     803260 <__umoddi3+0x108>
  8031b4:	bf 20 00 00 00       	mov    $0x20,%edi
  8031b9:	29 ef                	sub    %ebp,%edi
  8031bb:	89 fe                	mov    %edi,%esi
  8031bd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8031c1:	89 e9                	mov    %ebp,%ecx
  8031c3:	d3 e0                	shl    %cl,%eax
  8031c5:	89 d7                	mov    %edx,%edi
  8031c7:	89 f1                	mov    %esi,%ecx
  8031c9:	d3 ef                	shr    %cl,%edi
  8031cb:	09 c7                	or     %eax,%edi
  8031cd:	89 e9                	mov    %ebp,%ecx
  8031cf:	d3 e2                	shl    %cl,%edx
  8031d1:	89 14 24             	mov    %edx,(%esp)
  8031d4:	89 d8                	mov    %ebx,%eax
  8031d6:	d3 e0                	shl    %cl,%eax
  8031d8:	89 c2                	mov    %eax,%edx
  8031da:	8b 44 24 08          	mov    0x8(%esp),%eax
  8031de:	d3 e0                	shl    %cl,%eax
  8031e0:	89 44 24 04          	mov    %eax,0x4(%esp)
  8031e4:	8b 44 24 08          	mov    0x8(%esp),%eax
  8031e8:	89 f1                	mov    %esi,%ecx
  8031ea:	d3 e8                	shr    %cl,%eax
  8031ec:	09 d0                	or     %edx,%eax
  8031ee:	d3 eb                	shr    %cl,%ebx
  8031f0:	89 da                	mov    %ebx,%edx
  8031f2:	f7 f7                	div    %edi
  8031f4:	89 d3                	mov    %edx,%ebx
  8031f6:	f7 24 24             	mull   (%esp)
  8031f9:	89 c6                	mov    %eax,%esi
  8031fb:	89 d1                	mov    %edx,%ecx
  8031fd:	39 d3                	cmp    %edx,%ebx
  8031ff:	0f 82 87 00 00 00    	jb     80328c <__umoddi3+0x134>
  803205:	0f 84 91 00 00 00    	je     80329c <__umoddi3+0x144>
  80320b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80320f:	29 f2                	sub    %esi,%edx
  803211:	19 cb                	sbb    %ecx,%ebx
  803213:	89 d8                	mov    %ebx,%eax
  803215:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803219:	d3 e0                	shl    %cl,%eax
  80321b:	89 e9                	mov    %ebp,%ecx
  80321d:	d3 ea                	shr    %cl,%edx
  80321f:	09 d0                	or     %edx,%eax
  803221:	89 e9                	mov    %ebp,%ecx
  803223:	d3 eb                	shr    %cl,%ebx
  803225:	89 da                	mov    %ebx,%edx
  803227:	83 c4 1c             	add    $0x1c,%esp
  80322a:	5b                   	pop    %ebx
  80322b:	5e                   	pop    %esi
  80322c:	5f                   	pop    %edi
  80322d:	5d                   	pop    %ebp
  80322e:	c3                   	ret    
  80322f:	90                   	nop
  803230:	89 fd                	mov    %edi,%ebp
  803232:	85 ff                	test   %edi,%edi
  803234:	75 0b                	jne    803241 <__umoddi3+0xe9>
  803236:	b8 01 00 00 00       	mov    $0x1,%eax
  80323b:	31 d2                	xor    %edx,%edx
  80323d:	f7 f7                	div    %edi
  80323f:	89 c5                	mov    %eax,%ebp
  803241:	89 f0                	mov    %esi,%eax
  803243:	31 d2                	xor    %edx,%edx
  803245:	f7 f5                	div    %ebp
  803247:	89 c8                	mov    %ecx,%eax
  803249:	f7 f5                	div    %ebp
  80324b:	89 d0                	mov    %edx,%eax
  80324d:	e9 44 ff ff ff       	jmp    803196 <__umoddi3+0x3e>
  803252:	66 90                	xchg   %ax,%ax
  803254:	89 c8                	mov    %ecx,%eax
  803256:	89 f2                	mov    %esi,%edx
  803258:	83 c4 1c             	add    $0x1c,%esp
  80325b:	5b                   	pop    %ebx
  80325c:	5e                   	pop    %esi
  80325d:	5f                   	pop    %edi
  80325e:	5d                   	pop    %ebp
  80325f:	c3                   	ret    
  803260:	3b 04 24             	cmp    (%esp),%eax
  803263:	72 06                	jb     80326b <__umoddi3+0x113>
  803265:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803269:	77 0f                	ja     80327a <__umoddi3+0x122>
  80326b:	89 f2                	mov    %esi,%edx
  80326d:	29 f9                	sub    %edi,%ecx
  80326f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803273:	89 14 24             	mov    %edx,(%esp)
  803276:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80327a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80327e:	8b 14 24             	mov    (%esp),%edx
  803281:	83 c4 1c             	add    $0x1c,%esp
  803284:	5b                   	pop    %ebx
  803285:	5e                   	pop    %esi
  803286:	5f                   	pop    %edi
  803287:	5d                   	pop    %ebp
  803288:	c3                   	ret    
  803289:	8d 76 00             	lea    0x0(%esi),%esi
  80328c:	2b 04 24             	sub    (%esp),%eax
  80328f:	19 fa                	sbb    %edi,%edx
  803291:	89 d1                	mov    %edx,%ecx
  803293:	89 c6                	mov    %eax,%esi
  803295:	e9 71 ff ff ff       	jmp    80320b <__umoddi3+0xb3>
  80329a:	66 90                	xchg   %ax,%ax
  80329c:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8032a0:	72 ea                	jb     80328c <__umoddi3+0x134>
  8032a2:	89 d9                	mov    %ebx,%ecx
  8032a4:	e9 62 ff ff ff       	jmp    80320b <__umoddi3+0xb3>
