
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
  80004b:	e8 03 24 00 00       	call   802453 <sys_lock_cons>

		cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 20 37 80 00       	push   $0x803720
  800058:	e8 29 0c 00 00       	call   800c86 <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 22 37 80 00       	push   $0x803722
  800068:	e8 19 0c 00 00       	call   800c86 <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 38 37 80 00       	push   $0x803738
  800078:	e8 09 0c 00 00       	call   800c86 <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 22 37 80 00       	push   $0x803722
  800088:	e8 f9 0b 00 00       	call   800c86 <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 20 37 80 00       	push   $0x803720
  800098:	e8 e9 0b 00 00       	call   800c86 <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
		int NumOfElements = 100000;
  8000a0:	c7 45 ec a0 86 01 00 	movl   $0x186a0,-0x14(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000a7:	83 ec 08             	sub    $0x8,%esp
  8000aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8000ad:	68 50 37 80 00       	push   $0x803750
  8000b2:	e8 cf 0b 00 00       	call   800c86 <cprintf>
  8000b7:	83 c4 10             	add    $0x10,%esp

		cprintf("Chose the initialization method:\n") ;
  8000ba:	83 ec 0c             	sub    $0xc,%esp
  8000bd:	68 74 37 80 00       	push   $0x803774
  8000c2:	e8 bf 0b 00 00       	call   800c86 <cprintf>
  8000c7:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000ca:	83 ec 0c             	sub    $0xc,%esp
  8000cd:	68 96 37 80 00       	push   $0x803796
  8000d2:	e8 af 0b 00 00       	call   800c86 <cprintf>
  8000d7:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000da:	83 ec 0c             	sub    $0xc,%esp
  8000dd:	68 a4 37 80 00       	push   $0x8037a4
  8000e2:	e8 9f 0b 00 00       	call   800c86 <cprintf>
  8000e7:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000ea:	83 ec 0c             	sub    $0xc,%esp
  8000ed:	68 b3 37 80 00       	push   $0x8037b3
  8000f2:	e8 8f 0b 00 00       	call   800c86 <cprintf>
  8000f7:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000fa:	83 ec 0c             	sub    $0xc,%esp
  8000fd:	68 c3 37 80 00       	push   $0x8037c3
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
  80013d:	e8 2b 23 00 00       	call   80246d <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800142:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800145:	c1 e0 02             	shl    $0x2,%eax
  800148:	83 ec 0c             	sub    $0xc,%esp
  80014b:	50                   	push   %eax
  80014c:	e8 27 1c 00 00       	call   801d78 <malloc>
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
  8001c7:	e8 87 22 00 00       	call   802453 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001cc:	83 ec 0c             	sub    $0xc,%esp
  8001cf:	68 cc 37 80 00       	push   $0x8037cc
  8001d4:	e8 ad 0a 00 00       	call   800c86 <cprintf>
  8001d9:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001dc:	e8 8c 22 00 00       	call   80246d <sys_unlock_cons>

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
  8001fe:	68 00 38 80 00       	push   $0x803800
  800203:	6a 4e                	push   $0x4e
  800205:	68 22 38 80 00       	push   $0x803822
  80020a:	e8 a9 07 00 00       	call   8009b8 <_panic>
		else
		{
			sys_lock_cons();
  80020f:	e8 3f 22 00 00       	call   802453 <sys_lock_cons>
			cprintf("===============================================\n") ;
  800214:	83 ec 0c             	sub    $0xc,%esp
  800217:	68 34 38 80 00       	push   $0x803834
  80021c:	e8 65 0a 00 00       	call   800c86 <cprintf>
  800221:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  800224:	83 ec 0c             	sub    $0xc,%esp
  800227:	68 68 38 80 00       	push   $0x803868
  80022c:	e8 55 0a 00 00       	call   800c86 <cprintf>
  800231:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  800234:	83 ec 0c             	sub    $0xc,%esp
  800237:	68 9c 38 80 00       	push   $0x80389c
  80023c:	e8 45 0a 00 00       	call   800c86 <cprintf>
  800241:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  800244:	e8 24 22 00 00       	call   80246d <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  800249:	e8 05 22 00 00       	call   802453 <sys_lock_cons>
		Chose = 0 ;
  80024e:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
		while (Chose != 'y' && Chose != 'n')
  800252:	eb 3e                	jmp    800292 <_main+0x25a>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  800254:	83 ec 0c             	sub    $0xc,%esp
  800257:	68 ce 38 80 00       	push   $0x8038ce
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
  80029e:	e8 ca 21 00 00       	call   80246d <sys_unlock_cons>

	} while (Chose == 'y');
  8002a3:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002a7:	0f 84 9b fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  8002ad:	e8 21 25 00 00       	call   8027d3 <inctst>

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
  800444:	68 20 37 80 00       	push   $0x803720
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
  800466:	68 ec 38 80 00       	push   $0x8038ec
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
  800494:	68 f1 38 80 00       	push   $0x8038f1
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
  80053a:	e8 39 18 00 00       	call   801d78 <malloc>
  80053f:	83 c4 10             	add    $0x10,%esp
  800542:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800545:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800548:	c1 e0 02             	shl    $0x2,%eax
  80054b:	83 ec 0c             	sub    $0xc,%esp
  80054e:	50                   	push   %eax
  80054f:	e8 24 18 00 00       	call   801d78 <malloc>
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
  80070d:	e8 89 1e 00 00       	call   80259b <sys_cputc>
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
  80071e:	e8 17 1d 00 00       	call   80243a <sys_cgetc>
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
  800747:	e8 7f 1f 00 00       	call   8026cb <sys_getenvindex>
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
  8007b8:	bb 73 3a 80 00       	mov    $0x803a73,%ebx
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
  8007f0:	e8 d6 20 00 00       	call   8028cb <sys_utilities>
  8007f5:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007f8:	e8 56 1c 00 00       	call   802453 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007fd:	83 ec 0c             	sub    $0xc,%esp
  800800:	68 10 39 80 00       	push   $0x803910
  800805:	e8 7c 04 00 00       	call   800c86 <cprintf>
  80080a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80080d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800810:	85 c0                	test   %eax,%eax
  800812:	74 58                	je     80086c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800814:	e8 d0 20 00 00       	call   8028e9 <sys_get_optimal_num_faults>
  800819:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80081c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800822:	bb d7 3a 80 00       	mov    $0x803ad7,%ebx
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
  80084f:	e8 77 20 00 00       	call   8028cb <sys_utilities>
  800854:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800857:	83 ec 08             	sub    $0x8,%esp
  80085a:	ff 75 dc             	pushl  -0x24(%ebp)
  80085d:	68 38 39 80 00       	push   $0x803938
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
  800887:	68 5c 39 80 00       	push   $0x80395c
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
  8008b8:	68 88 39 80 00       	push   $0x803988
  8008bd:	e8 c4 03 00 00       	call   800c86 <cprintf>
  8008c2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  8008c5:	a1 24 50 80 00       	mov    0x805024,%eax
  8008ca:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8008d0:	83 ec 08             	sub    $0x8,%esp
  8008d3:	50                   	push   %eax
  8008d4:	68 e5 39 80 00       	push   $0x8039e5
  8008d9:	e8 a8 03 00 00       	call   800c86 <cprintf>
  8008de:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8008e1:	83 ec 0c             	sub    $0xc,%esp
  8008e4:	68 fe 39 80 00       	push   $0x8039fe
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
  800913:	68 1a 3a 80 00       	push   $0x803a1a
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
  80092c:	68 29 3a 80 00       	push   $0x803a29
  800931:	e8 50 03 00 00       	call   800c86 <cprintf>
  800936:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  800939:	a1 24 50 80 00       	mov    0x805024,%eax
  80093e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800944:	83 ec 08             	sub    $0x8,%esp
  800947:	50                   	push   %eax
  800948:	68 30 3a 80 00       	push   $0x803a30
  80094d:	e8 34 03 00 00       	call   800c86 <cprintf>
  800952:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  800955:	a1 24 50 80 00       	mov    0x805024,%eax
  80095a:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800960:	83 ec 08             	sub    $0x8,%esp
  800963:	50                   	push   %eax
  800964:	68 50 3a 80 00       	push   $0x803a50
  800969:	e8 18 03 00 00       	call   800c86 <cprintf>
  80096e:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800971:	83 ec 0c             	sub    $0xc,%esp
  800974:	68 10 39 80 00       	push   $0x803910
  800979:	e8 08 03 00 00       	call   800c86 <cprintf>
  80097e:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800981:	e8 e7 1a 00 00       	call   80246d <sys_unlock_cons>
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
  80099f:	e8 f3 1c 00 00       	call   802697 <sys_destroy_env>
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
  8009b0:	e8 48 1d 00 00       	call   8026fd <sys_exit_env>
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
  8009d9:	68 3c 3b 80 00       	push   $0x803b3c
  8009de:	e8 a3 02 00 00       	call   800c86 <cprintf>
  8009e3:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009e6:	a1 04 50 80 00       	mov    0x805004,%eax
  8009eb:	83 ec 0c             	sub    $0xc,%esp
  8009ee:	ff 75 0c             	pushl  0xc(%ebp)
  8009f1:	ff 75 08             	pushl  0x8(%ebp)
  8009f4:	50                   	push   %eax
  8009f5:	68 44 3b 80 00       	push   $0x803b44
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
  800a1b:	68 6c 3b 80 00       	push   $0x803b6c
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
  800a4a:	68 70 3b 80 00       	push   $0x803b70
  800a4f:	6a 26                	push   $0x26
  800a51:	68 bc 3b 80 00       	push   $0x803bbc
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
  800b1f:	68 c8 3b 80 00       	push   $0x803bc8
  800b24:	6a 3a                	push   $0x3a
  800b26:	68 bc 3b 80 00       	push   $0x803bbc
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
  800b92:	68 1c 3c 80 00       	push   $0x803c1c
  800b97:	6a 44                	push   $0x44
  800b99:	68 bc 3b 80 00       	push   $0x803bbc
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
  800bf1:	e8 19 18 00 00       	call   80240f <sys_cputs>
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
  800c6f:	e8 9b 17 00 00       	call   80240f <sys_cputs>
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
  800cfe:	e8 50 17 00 00       	call   802453 <sys_lock_cons>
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
  800d1e:	e8 4a 17 00 00       	call   80246d <sys_unlock_cons>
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
  800d68:	e8 43 27 00 00       	call   8034b0 <__udivdi3>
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
  800db8:	e8 03 28 00 00       	call   8035c0 <__umoddi3>
  800dbd:	83 c4 10             	add    $0x10,%esp
  800dc0:	05 94 3e 80 00       	add    $0x803e94,%eax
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
  800f13:	8b 04 85 b8 3e 80 00 	mov    0x803eb8(,%eax,4),%eax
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
  800ff4:	8b 34 9d 00 3d 80 00 	mov    0x803d00(,%ebx,4),%esi
  800ffb:	85 f6                	test   %esi,%esi
  800ffd:	75 19                	jne    801018 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800fff:	53                   	push   %ebx
  801000:	68 a5 3e 80 00       	push   $0x803ea5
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
  801019:	68 ae 3e 80 00       	push   $0x803eae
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
  801046:	be b1 3e 80 00       	mov    $0x803eb1,%esi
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
  801b7a:	e8 d8 0d 00 00       	call   802957 <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b7f:	e8 82 0c 00 00       	call   802806 <sys_get_uheap_strategy>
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
  801d09:	e8 6a 00 00 00       	call   801d78 <malloc>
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
	uint32 index = ugetindex(va);
  801d4b:	ff 75 08             	pushl  0x8(%ebp)
  801d4e:	e8 57 fe ff ff       	call   801baa <ugetindex>
  801d53:	83 c4 04             	add    $0x4,%esp
  801d56:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801d59:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d5c:	c7 04 85 c0 51 a0 00 	movl   $0x0,0xa051c0(,%eax,4)
  801d63:	00 00 00 00 
	free(va);
  801d67:	83 ec 0c             	sub    $0xc,%esp
  801d6a:	ff 75 08             	pushl  0x8(%ebp)
  801d6d:	e8 50 02 00 00       	call   801fc2 <free>
  801d72:	83 c4 10             	add    $0x10,%esp
}
  801d75:	90                   	nop
  801d76:	c9                   	leave  
  801d77:	c3                   	ret    

00801d78 <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801d78:	55                   	push   %ebp
  801d79:	89 e5                	mov    %esp,%ebp
  801d7b:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d7e:	e8 e8 fd ff ff       	call   801b6b <uheap_init>
	if (size == 0) return NULL ;
  801d83:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d87:	75 0a                	jne    801d93 <malloc+0x1b>
  801d89:	b8 00 00 00 00       	mov    $0x0,%eax
  801d8e:	e9 2d 02 00 00       	jmp    801fc0 <malloc+0x248>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801d93:	8b 45 08             	mov    0x8(%ebp),%eax
  801d96:	83 c0 0a             	add    $0xa,%eax
  801d99:	3d 00 08 00 00       	cmp    $0x800,%eax
  801d9e:	77 13                	ja     801db3 <malloc+0x3b>
  801da0:	83 ec 0c             	sub    $0xc,%esp
  801da3:	ff 75 08             	pushl  0x8(%ebp)
  801da6:	e8 66 0c 00 00       	call   802a11 <alloc_block>
  801dab:	83 c4 10             	add    $0x10,%esp
  801dae:	e9 0d 02 00 00       	jmp    801fc0 <malloc+0x248>
	size = ROUNDUP(size, PAGE_SIZE);
  801db3:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801dba:	8b 55 08             	mov    0x8(%ebp),%edx
  801dbd:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801dc0:	01 d0                	add    %edx,%eax
  801dc2:	48                   	dec    %eax
  801dc3:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801dc6:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dc9:	ba 00 00 00 00       	mov    $0x0,%edx
  801dce:	f7 75 ec             	divl   -0x14(%ebp)
  801dd1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801dd4:	29 d0                	sub    %edx,%eax
  801dd6:	89 45 08             	mov    %eax,0x8(%ebp)
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801dd9:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801de0:	76 0a                	jbe    801dec <malloc+0x74>
  801de2:	b8 00 00 00 00       	mov    $0x0,%eax
  801de7:	e9 d4 01 00 00       	jmp    801fc0 <malloc+0x248>
	uint32 cur, mx = UMAXXING;
  801dec:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801df3:	a1 08 50 80 00       	mov    0x805008,%eax
  801df8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801dfb:	eb 4b                	jmp    801e48 <malloc+0xd0>
	{
		if(usz[cur] == size){
  801dfd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e00:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e07:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e0a:	75 08                	jne    801e14 <malloc+0x9c>
			mx = cur;
  801e0c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e0f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801e12:	eb 3d                	jmp    801e51 <malloc+0xd9>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801e14:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e1b:	74 18                	je     801e35 <malloc+0xbd>
  801e1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e20:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  801e27:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e2a:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e31:	39 c2                	cmp    %eax,%edx
  801e33:	73 06                	jae    801e3b <malloc+0xc3>
  801e35:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e38:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size+META_DATA_SIZE <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	size = ROUNDUP(size, PAGE_SIZE);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e3b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e3e:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  801e45:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e48:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801e4f:	75 ac                	jne    801dfd <malloc+0x85>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801e51:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e58:	0f 84 a3 00 00 00    	je     801f01 <malloc+0x189>
  801e5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e61:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e68:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e6b:	0f 86 90 00 00 00    	jbe    801f01 <malloc+0x189>
		uint32 ret = ugetaddr(mx);
  801e71:	83 ec 0c             	sub    $0xc,%esp
  801e74:	ff 75 f0             	pushl  -0x10(%ebp)
  801e77:	e8 4d fd ff ff       	call   801bc9 <ugetaddr>
  801e7c:	83 c4 10             	add    $0x10,%esp
  801e7f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801e82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e85:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801e8c:	2b 45 08             	sub    0x8(%ebp),%eax
  801e8f:	89 45 e0             	mov    %eax,-0x20(%ebp)
		uint32 newadd = mx+size/PAGE_SIZE;
  801e92:	8b 45 08             	mov    0x8(%ebp),%eax
  801e95:	c1 e8 0c             	shr    $0xc,%eax
  801e98:	89 c2                	mov    %eax,%edx
  801e9a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e9d:	01 d0                	add    %edx,%eax
  801e9f:	89 45 dc             	mov    %eax,-0x24(%ebp)
		uint32 prv = uprev[mx];
  801ea2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ea5:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  801eac:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801eaf:	83 ec 0c             	sub    $0xc,%esp
  801eb2:	ff 75 f0             	pushl  -0x10(%ebp)
  801eb5:	e8 1f fd ff ff       	call   801bd9 <uremgap>
  801eba:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801ebd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ec0:	8b 55 08             	mov    0x8(%ebp),%edx
  801ec3:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		usz[newadd] = newsz;
  801eca:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ecd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ed0:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uaddgap(prv, newadd);
  801ed7:	83 ec 08             	sub    $0x8,%esp
  801eda:	ff 75 dc             	pushl  -0x24(%ebp)
  801edd:	ff 75 d8             	pushl  -0x28(%ebp)
  801ee0:	e8 90 fd ff ff       	call   801c75 <uaddgap>
  801ee5:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801ee8:	83 ec 08             	sub    $0x8,%esp
  801eeb:	ff 75 08             	pushl  0x8(%ebp)
  801eee:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ef1:	e8 45 0a 00 00       	call   80293b <sys_allocate_user_mem>
  801ef6:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801ef9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801efc:	e9 bf 00 00 00       	jmp    801fc0 <malloc+0x248>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801f01:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f08:	74 51                	je     801f5b <malloc+0x1e3>
  801f0a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f0d:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  801f14:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f17:	75 42                	jne    801f5b <malloc+0x1e3>
		uint32 ret = ugetaddr(mx);
  801f19:	83 ec 0c             	sub    $0xc,%esp
  801f1c:	ff 75 f0             	pushl  -0x10(%ebp)
  801f1f:	e8 a5 fc ff ff       	call   801bc9 <ugetaddr>
  801f24:	83 c4 10             	add    $0x10,%esp
  801f27:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801f2a:	83 ec 0c             	sub    $0xc,%esp
  801f2d:	ff 75 f0             	pushl  -0x10(%ebp)
  801f30:	e8 a4 fc ff ff       	call   801bd9 <uremgap>
  801f35:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f38:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f3b:	8b 55 08             	mov    0x8(%ebp),%edx
  801f3e:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801f45:	83 ec 08             	sub    $0x8,%esp
  801f48:	ff 75 08             	pushl  0x8(%ebp)
  801f4b:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f4e:	e8 e8 09 00 00       	call   80293b <sys_allocate_user_mem>
  801f53:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f56:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f59:	eb 65                	jmp    801fc0 <malloc+0x248>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801f5b:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801f60:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f65:	29 c2                	sub    %eax,%edx
  801f67:	89 d0                	mov    %edx,%eax
  801f69:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f6c:	73 07                	jae    801f75 <malloc+0x1fd>
  801f6e:	b8 00 00 00 00       	mov    $0x0,%eax
  801f73:	eb 4b                	jmp    801fc0 <malloc+0x248>
		uint32 ret = uheapPageAllocBreak;
  801f75:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801f7a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801f7d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801f80:	83 ec 0c             	sub    $0xc,%esp
  801f83:	50                   	push   %eax
  801f84:	e8 21 fc ff ff       	call   801baa <ugetindex>
  801f89:	83 c4 10             	add    $0x10,%esp
  801f8c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801f8f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f92:	8b 55 08             	mov    0x8(%ebp),%edx
  801f95:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
		uheapPageAllocBreak += size;
  801f9c:	8b 15 4c 50 80 00    	mov    0x80504c,%edx
  801fa2:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa5:	01 d0                	add    %edx,%eax
  801fa7:	a3 4c 50 80 00       	mov    %eax,0x80504c
		sys_allocate_user_mem(ret, size);
  801fac:	83 ec 08             	sub    $0x8,%esp
  801faf:	ff 75 08             	pushl  0x8(%ebp)
  801fb2:	ff 75 d0             	pushl  -0x30(%ebp)
  801fb5:	e8 81 09 00 00       	call   80293b <sys_allocate_user_mem>
  801fba:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801fbd:	8b 45 d0             	mov    -0x30(%ebp),%eax
	}
}
  801fc0:	c9                   	leave  
  801fc1:	c3                   	ret    

00801fc2 <free>:

//=================================
// [4] FREE SPACE FROM USER HEAP:
//=================================
void free(void* virtual_address)
{
  801fc2:	55                   	push   %ebp
  801fc3:	89 e5                	mov    %esp,%ebp
  801fc5:	83 ec 38             	sub    $0x38,%esp
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
  801fc8:	8b 45 08             	mov    0x8(%ebp),%eax
  801fcb:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  801fce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801fd1:	85 c0                	test   %eax,%eax
  801fd3:	0f 89 fd 01 00 00    	jns    8021d6 <free+0x214>
  801fd9:	a1 4c 50 80 00       	mov    0x80504c,%eax
  801fde:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801fe1:	0f 83 ef 01 00 00    	jae    8021d6 <free+0x214>
  801fe7:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801feb:	0f 84 e5 01 00 00    	je     8021d6 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801ff1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ff4:	50                   	push   %eax
  801ff5:	e8 b0 fb ff ff       	call   801baa <ugetindex>
  801ffa:	83 c4 04             	add    $0x4,%esp
  801ffd:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802000:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802003:	8b 04 85 c0 51 a0 00 	mov    0xa051c0(,%eax,4),%eax
  80200a:	85 c0                	test   %eax,%eax
  80200c:	74 13                	je     802021 <free+0x5f>
		free_block(virtual_address);
  80200e:	83 ec 0c             	sub    $0xc,%esp
  802011:	ff 75 08             	pushl  0x8(%ebp)
  802014:	e8 ae 0e 00 00       	call   802ec7 <free_block>
  802019:	83 c4 10             	add    $0x10,%esp
		return;
  80201c:	e9 b9 01 00 00       	jmp    8021da <free+0x218>
	}
	uint32 size = usz[index];
  802021:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802024:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80202b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80202e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802031:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802034:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80203b:	a1 08 50 80 00       	mov    0x805008,%eax
  802040:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802043:	eb 1b                	jmp    802060 <free+0x9e>
		if(forcur < cur) insertidx = forcur;
  802045:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802048:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80204b:	73 1e                	jae    80206b <free+0xa9>
  80204d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802050:	89 45 f0             	mov    %eax,-0x10(%ebp)
		return;
	}
	uint32 size = usz[index];
	uint32 cur = index;
	uint32 forcur, insertidx = UMAXXING;
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  802053:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802056:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  80205d:	89 45 f4             	mov    %eax,-0xc(%ebp)
  802060:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  802067:	75 dc                	jne    802045 <free+0x83>
  802069:	eb 01                	jmp    80206c <free+0xaa>
		if(forcur < cur) insertidx = forcur;
		else break;
  80206b:	90                   	nop
	}
	uaddgap(insertidx, cur);
  80206c:	83 ec 08             	sub    $0x8,%esp
  80206f:	ff 75 e0             	pushl  -0x20(%ebp)
  802072:	ff 75 f0             	pushl  -0x10(%ebp)
  802075:	e8 fb fb ff ff       	call   801c75 <uaddgap>
  80207a:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80207d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802080:	8b 04 85 80 51 90 00 	mov    0x905180(,%eax,4),%eax
  802087:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80208a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80208d:	8b 04 85 a0 51 98 00 	mov    0x9851a0(,%eax,4),%eax
  802094:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802097:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80209e:	74 55                	je     8020f5 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8020a0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020a3:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020aa:	c1 e8 0c             	shr    $0xc,%eax
  8020ad:	89 c2                	mov    %eax,%edx
  8020af:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020b2:	01 d0                	add    %edx,%eax
  8020b4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8020b7:	75 3c                	jne    8020f5 <free+0x133>
			usz[cur] += usz[nxt];
  8020b9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020bc:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  8020c3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020c6:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  8020cd:	01 c2                	add    %eax,%edx
  8020cf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020d2:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[nxt] = 0;
  8020d9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020dc:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8020e3:	00 00 00 00 
			uremgap(nxt);
  8020e7:	83 ec 0c             	sub    $0xc,%esp
  8020ea:	ff 75 dc             	pushl  -0x24(%ebp)
  8020ed:	e8 e7 fa ff ff       	call   801bd9 <uremgap>
  8020f2:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8020f5:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8020fc:	74 5b                	je     802159 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8020fe:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802101:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  802108:	c1 e8 0c             	shr    $0xc,%eax
  80210b:	89 c2                	mov    %eax,%edx
  80210d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802110:	01 d0                	add    %edx,%eax
  802112:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802115:	75 42                	jne    802159 <free+0x197>
			usz[prv] += usz[cur];
  802117:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80211a:	8b 14 85 60 51 88 00 	mov    0x885160(,%eax,4),%edx
  802121:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802124:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80212b:	01 c2                	add    %eax,%edx
  80212d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802130:	89 14 85 60 51 88 00 	mov    %edx,0x885160(,%eax,4)
			usz[cur] = 0;
  802137:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80213a:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  802141:	00 00 00 00 
			uremgap(cur);
  802145:	83 ec 0c             	sub    $0xc,%esp
  802148:	ff 75 e0             	pushl  -0x20(%ebp)
  80214b:	e8 89 fa ff ff       	call   801bd9 <uremgap>
  802150:	83 c4 10             	add    $0x10,%esp
			cur = prv;
  802153:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802156:	89 45 e0             	mov    %eax,-0x20(%ebp)
		}
	}
	sys_free_user_mem(va, size);
  802159:	83 ec 08             	sub    $0x8,%esp
  80215c:	ff 75 e4             	pushl  -0x1c(%ebp)
  80215f:	ff 75 ec             	pushl  -0x14(%ebp)
  802162:	e8 b8 07 00 00       	call   80291f <sys_free_user_mem>
  802167:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80216a:	eb 5c                	jmp    8021c8 <free+0x206>
		uint32 tmp = ULastGap;
  80216c:	a1 0c 50 80 00       	mov    0x80500c,%eax
  802171:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802174:	83 ec 0c             	sub    $0xc,%esp
  802177:	ff 75 d4             	pushl  -0x2c(%ebp)
  80217a:	e8 4a fa ff ff       	call   801bc9 <ugetaddr>
  80217f:	83 c4 10             	add    $0x10,%esp
  802182:	89 c2                	mov    %eax,%edx
  802184:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802187:	8b 04 85 60 51 88 00 	mov    0x885160(,%eax,4),%eax
  80218e:	01 c2                	add    %eax,%edx
  802190:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802195:	39 c2                	cmp    %eax,%edx
  802197:	75 40                	jne    8021d9 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802199:	83 ec 0c             	sub    $0xc,%esp
  80219c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80219f:	e8 25 fa ff ff       	call   801bc9 <ugetaddr>
  8021a4:	83 c4 10             	add    $0x10,%esp
  8021a7:	a3 4c 50 80 00       	mov    %eax,0x80504c
		uremgap(tmp);
  8021ac:	83 ec 0c             	sub    $0xc,%esp
  8021af:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021b2:	e8 22 fa ff ff       	call   801bd9 <uremgap>
  8021b7:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8021ba:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021bd:	c7 04 85 60 51 88 00 	movl   $0x0,0x885160(,%eax,4)
  8021c4:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8021c8:	a1 0c 50 80 00       	mov    0x80500c,%eax
  8021cd:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  8021d2:	75 98                	jne    80216c <free+0x1aa>
  8021d4:	eb 04                	jmp    8021da <free+0x218>
	//TODO: [PROJECT'26.IM#2] USER HEAP - [5] free
	//Your code is here
	//Comment the following line
	//panic("free() is not implemented yet...!!");
	uint32 va = (uint32)virtual_address;
	if(va < USER_HEAP_START || va >= uheapPageAllocBreak || va==0) return;
  8021d6:	90                   	nop
  8021d7:	eb 01                	jmp    8021da <free+0x218>
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
		uint32 tmp = ULastGap;
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  8021d9:	90                   	nop
		uheapPageAllocBreak = ugetaddr(tmp);
		uremgap(tmp);
		usz[tmp] = 0;
	}
}
  8021da:	c9                   	leave  
  8021db:	c3                   	ret    

008021dc <smalloc>:

//=================================
// [5] ALLOCATE SHARED VARIABLE:
//=================================
void* smalloc(char *sharedVarName, uint32 size, uint8 isWritable)
{
  8021dc:	55                   	push   %ebp
  8021dd:	89 e5                	mov    %esp,%ebp
  8021df:	83 ec 38             	sub    $0x38,%esp
  8021e2:	8b 45 10             	mov    0x10(%ebp),%eax
  8021e5:	88 45 d4             	mov    %al,-0x2c(%ebp)
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  8021e8:	e8 7e f9 ff ff       	call   801b6b <uheap_init>
	if (size == 0) return NULL ;
  8021ed:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8021f1:	75 0a                	jne    8021fd <smalloc+0x21>
  8021f3:	b8 00 00 00 00       	mov    $0x0,%eax
  8021f8:	e9 93 00 00 00       	jmp    802290 <smalloc+0xb4>
	//==============================================================
	uint32 sz = ROUNDUP(size, PAGE_SIZE);
  8021fd:	c7 45 f4 00 10 00 00 	movl   $0x1000,-0xc(%ebp)
  802204:	8b 55 0c             	mov    0xc(%ebp),%edx
  802207:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80220a:	01 d0                	add    %edx,%eax
  80220c:	48                   	dec    %eax
  80220d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  802210:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802213:	ba 00 00 00 00       	mov    $0x0,%edx
  802218:	f7 75 f4             	divl   -0xc(%ebp)
  80221b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80221e:	29 d0                	sub    %edx,%eax
  802220:	89 45 ec             	mov    %eax,-0x14(%ebp)
	void* va = malloc(sz);
  802223:	83 ec 0c             	sub    $0xc,%esp
  802226:	ff 75 ec             	pushl  -0x14(%ebp)
  802229:	e8 4a fb ff ff       	call   801d78 <malloc>
  80222e:	83 c4 10             	add    $0x10,%esp
  802231:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802234:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802238:	75 07                	jne    802241 <smalloc+0x65>
  80223a:	b8 00 00 00 00       	mov    $0x0,%eax
  80223f:	eb 4f                	jmp    802290 <smalloc+0xb4>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802241:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802245:	ff 75 e8             	pushl  -0x18(%ebp)
  802248:	50                   	push   %eax
  802249:	ff 75 0c             	pushl  0xc(%ebp)
  80224c:	ff 75 08             	pushl  0x8(%ebp)
  80224f:	e8 87 03 00 00       	call   8025db <sys_create_shared_object>
  802254:	83 c4 10             	add    $0x10,%esp
  802257:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret<=0){
  80225a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80225e:	7f 15                	jg     802275 <smalloc+0x99>
		free(va);
  802260:	83 ec 0c             	sub    $0xc,%esp
  802263:	ff 75 e8             	pushl  -0x18(%ebp)
  802266:	e8 57 fd ff ff       	call   801fc2 <free>
  80226b:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80226e:	b8 00 00 00 00       	mov    $0x0,%eax
  802273:	eb 1b                	jmp    802290 <smalloc+0xb4>
	}
	Shared_ID[ugetindex(va)]=ret;
  802275:	83 ec 0c             	sub    $0xc,%esp
  802278:	ff 75 e8             	pushl  -0x18(%ebp)
  80227b:	e8 2a f9 ff ff       	call   801baa <ugetindex>
  802280:	83 c4 10             	add    $0x10,%esp
  802283:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802286:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  80228d:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802290:	c9                   	leave  
  802291:	c3                   	ret    

00802292 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802292:	55                   	push   %ebp
  802293:	89 e5                	mov    %esp,%ebp
  802295:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  802298:	e8 ce f8 ff ff       	call   801b6b <uheap_init>
	//==============================================================
	int size = 0;
  80229d:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int id = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  8022a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8022a7:	83 ec 04             	sub    $0x4,%esp
  8022aa:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8022ad:	52                   	push   %edx
  8022ae:	ff 75 0c             	pushl  0xc(%ebp)
  8022b1:	50                   	push   %eax
  8022b2:	e8 4e 03 00 00       	call   802605 <sys_get_share_info>
  8022b7:	83 c4 10             	add    $0x10,%esp
  8022ba:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(id<=0) return NULL;
  8022bd:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8022c1:	7f 0a                	jg     8022cd <sget+0x3b>
  8022c3:	b8 00 00 00 00       	mov    $0x0,%eax
  8022c8:	e9 91 00 00 00       	jmp    80235e <sget+0xcc>
	size = ROUNDUP(size, PAGE_SIZE);
  8022cd:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8022d4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022d7:	89 c2                	mov    %eax,%edx
  8022d9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022dc:	01 d0                	add    %edx,%eax
  8022de:	48                   	dec    %eax
  8022df:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8022e2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022e5:	ba 00 00 00 00       	mov    $0x0,%edx
  8022ea:	f7 75 f0             	divl   -0x10(%ebp)
  8022ed:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022f0:	29 d0                	sub    %edx,%eax
  8022f2:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8022f5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022f8:	83 ec 0c             	sub    $0xc,%esp
  8022fb:	50                   	push   %eax
  8022fc:	e8 77 fa ff ff       	call   801d78 <malloc>
  802301:	83 c4 10             	add    $0x10,%esp
  802304:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802307:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  80230b:	75 07                	jne    802314 <sget+0x82>
  80230d:	b8 00 00 00 00       	mov    $0x0,%eax
  802312:	eb 4a                	jmp    80235e <sget+0xcc>
	int ret = sys_get_shared_object(id, va);
  802314:	83 ec 08             	sub    $0x8,%esp
  802317:	ff 75 e8             	pushl  -0x18(%ebp)
  80231a:	ff 75 f4             	pushl  -0xc(%ebp)
  80231d:	e8 01 03 00 00       	call   802623 <sys_get_shared_object>
  802322:	83 c4 10             	add    $0x10,%esp
  802325:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret){
  802328:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80232c:	74 15                	je     802343 <sget+0xb1>
		free(va);
  80232e:	83 ec 0c             	sub    $0xc,%esp
  802331:	ff 75 e8             	pushl  -0x18(%ebp)
  802334:	e8 89 fc ff ff       	call   801fc2 <free>
  802339:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80233c:	b8 00 00 00 00       	mov    $0x0,%eax
  802341:	eb 1b                	jmp    80235e <sget+0xcc>
	}
	Shared_ID[ugetindex(va)]=id;
  802343:	83 ec 0c             	sub    $0xc,%esp
  802346:	ff 75 e8             	pushl  -0x18(%ebp)
  802349:	e8 5c f8 ff ff       	call   801baa <ugetindex>
  80234e:	83 c4 10             	add    $0x10,%esp
  802351:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802354:	89 14 85 40 51 80 00 	mov    %edx,0x805140(,%eax,4)
	return va;
  80235b:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  80235e:	c9                   	leave  
  80235f:	c3                   	ret    

00802360 <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  802360:	55                   	push   %ebp
  802361:	89 e5                	mov    %esp,%ebp
  802363:	83 ec 18             	sub    $0x18,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
  802366:	8b 45 08             	mov    0x8(%ebp),%eax
  802369:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  80236c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80236f:	85 c0                	test   %eax,%eax
  802371:	79 6b                	jns    8023de <sfree+0x7e>
  802373:	a1 4c 50 80 00       	mov    0x80504c,%eax
  802378:	39 45 f4             	cmp    %eax,-0xc(%ebp)
  80237b:	73 61                	jae    8023de <sfree+0x7e>
  80237d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802380:	25 ff 0f 00 00       	and    $0xfff,%eax
  802385:	85 c0                	test   %eax,%eax
  802387:	75 55                	jne    8023de <sfree+0x7e>
	uint32 i = ugetindex(virtual_address);
  802389:	ff 75 08             	pushl  0x8(%ebp)
  80238c:	e8 19 f8 ff ff       	call   801baa <ugetindex>
  802391:	83 c4 04             	add    $0x4,%esp
  802394:	89 45 f0             	mov    %eax,-0x10(%ebp)
	uint32 id = Shared_ID[i];
  802397:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80239a:	8b 04 85 40 51 80 00 	mov    0x805140(,%eax,4),%eax
  8023a1:	89 45 ec             	mov    %eax,-0x14(%ebp)
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8023a4:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8023a8:	74 37                	je     8023e1 <sfree+0x81>
  8023aa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8023ad:	83 ec 08             	sub    $0x8,%esp
  8023b0:	ff 75 08             	pushl  0x8(%ebp)
  8023b3:	50                   	push   %eax
  8023b4:	e8 87 02 00 00       	call   802640 <sys_delete_shared_object>
  8023b9:	83 c4 10             	add    $0x10,%esp
  8023bc:	85 c0                	test   %eax,%eax
  8023be:	75 21                	jne    8023e1 <sfree+0x81>
	Shared_ID[i]=0;
  8023c0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8023c3:	c7 04 85 40 51 80 00 	movl   $0x0,0x805140(,%eax,4)
  8023ca:	00 00 00 00 
	free(virtual_address);
  8023ce:	83 ec 0c             	sub    $0xc,%esp
  8023d1:	ff 75 08             	pushl  0x8(%ebp)
  8023d4:	e8 e9 fb ff ff       	call   801fc2 <free>
  8023d9:	83 c4 10             	add    $0x10,%esp
  8023dc:	eb 04                	jmp    8023e2 <sfree+0x82>
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	//panic("sfree() is not implemented yet...!!");
	uint32 va = (uint32) virtual_address;
	if (va<USER_HEAP_START || va>=uheapPageAllocBreak || (va % PAGE_SIZE)) return;
  8023de:	90                   	nop
  8023df:	eb 01                	jmp    8023e2 <sfree+0x82>
	uint32 i = ugetindex(virtual_address);
	uint32 id = Shared_ID[i];
	if(!id || sys_delete_shared_object(id, virtual_address)) return;
  8023e1:	90                   	nop
	Shared_ID[i]=0;
	free(virtual_address);
}
  8023e2:	c9                   	leave  
  8023e3:	c3                   	ret    

008023e4 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8023e4:	55                   	push   %ebp
  8023e5:	89 e5                	mov    %esp,%ebp
  8023e7:	57                   	push   %edi
  8023e8:	56                   	push   %esi
  8023e9:	53                   	push   %ebx
  8023ea:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8023ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023f3:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8023f6:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8023f9:	8b 7d 18             	mov    0x18(%ebp),%edi
  8023fc:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8023ff:	cd 30                	int    $0x30
  802401:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802404:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  802407:	83 c4 10             	add    $0x10,%esp
  80240a:	5b                   	pop    %ebx
  80240b:	5e                   	pop    %esi
  80240c:	5f                   	pop    %edi
  80240d:	5d                   	pop    %ebp
  80240e:	c3                   	ret    

0080240f <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  80240f:	55                   	push   %ebp
  802410:	89 e5                	mov    %esp,%ebp
  802412:	83 ec 04             	sub    $0x4,%esp
  802415:	8b 45 10             	mov    0x10(%ebp),%eax
  802418:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80241b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80241e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802422:	8b 45 08             	mov    0x8(%ebp),%eax
  802425:	6a 00                	push   $0x0
  802427:	51                   	push   %ecx
  802428:	52                   	push   %edx
  802429:	ff 75 0c             	pushl  0xc(%ebp)
  80242c:	50                   	push   %eax
  80242d:	6a 00                	push   $0x0
  80242f:	e8 b0 ff ff ff       	call   8023e4 <syscall>
  802434:	83 c4 18             	add    $0x18,%esp
}
  802437:	90                   	nop
  802438:	c9                   	leave  
  802439:	c3                   	ret    

0080243a <sys_cgetc>:

int
sys_cgetc(void)
{
  80243a:	55                   	push   %ebp
  80243b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  80243d:	6a 00                	push   $0x0
  80243f:	6a 00                	push   $0x0
  802441:	6a 00                	push   $0x0
  802443:	6a 00                	push   $0x0
  802445:	6a 00                	push   $0x0
  802447:	6a 02                	push   $0x2
  802449:	e8 96 ff ff ff       	call   8023e4 <syscall>
  80244e:	83 c4 18             	add    $0x18,%esp
}
  802451:	c9                   	leave  
  802452:	c3                   	ret    

00802453 <sys_lock_cons>:

void sys_lock_cons(void)
{
  802453:	55                   	push   %ebp
  802454:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  802456:	6a 00                	push   $0x0
  802458:	6a 00                	push   $0x0
  80245a:	6a 00                	push   $0x0
  80245c:	6a 00                	push   $0x0
  80245e:	6a 00                	push   $0x0
  802460:	6a 03                	push   $0x3
  802462:	e8 7d ff ff ff       	call   8023e4 <syscall>
  802467:	83 c4 18             	add    $0x18,%esp
}
  80246a:	90                   	nop
  80246b:	c9                   	leave  
  80246c:	c3                   	ret    

0080246d <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  80246d:	55                   	push   %ebp
  80246e:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  802470:	6a 00                	push   $0x0
  802472:	6a 00                	push   $0x0
  802474:	6a 00                	push   $0x0
  802476:	6a 00                	push   $0x0
  802478:	6a 00                	push   $0x0
  80247a:	6a 04                	push   $0x4
  80247c:	e8 63 ff ff ff       	call   8023e4 <syscall>
  802481:	83 c4 18             	add    $0x18,%esp
}
  802484:	90                   	nop
  802485:	c9                   	leave  
  802486:	c3                   	ret    

00802487 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  802487:	55                   	push   %ebp
  802488:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  80248a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80248d:	8b 45 08             	mov    0x8(%ebp),%eax
  802490:	6a 00                	push   $0x0
  802492:	6a 00                	push   $0x0
  802494:	6a 00                	push   $0x0
  802496:	52                   	push   %edx
  802497:	50                   	push   %eax
  802498:	6a 08                	push   $0x8
  80249a:	e8 45 ff ff ff       	call   8023e4 <syscall>
  80249f:	83 c4 18             	add    $0x18,%esp
}
  8024a2:	c9                   	leave  
  8024a3:	c3                   	ret    

008024a4 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  8024a4:	55                   	push   %ebp
  8024a5:	89 e5                	mov    %esp,%ebp
  8024a7:	56                   	push   %esi
  8024a8:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  8024a9:	8b 75 18             	mov    0x18(%ebp),%esi
  8024ac:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8024af:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8024b2:	8b 55 0c             	mov    0xc(%ebp),%edx
  8024b5:	8b 45 08             	mov    0x8(%ebp),%eax
  8024b8:	56                   	push   %esi
  8024b9:	53                   	push   %ebx
  8024ba:	51                   	push   %ecx
  8024bb:	52                   	push   %edx
  8024bc:	50                   	push   %eax
  8024bd:	6a 09                	push   $0x9
  8024bf:	e8 20 ff ff ff       	call   8023e4 <syscall>
  8024c4:	83 c4 18             	add    $0x18,%esp
}
  8024c7:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8024ca:	5b                   	pop    %ebx
  8024cb:	5e                   	pop    %esi
  8024cc:	5d                   	pop    %ebp
  8024cd:	c3                   	ret    

008024ce <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  8024ce:	55                   	push   %ebp
  8024cf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  8024d1:	6a 00                	push   $0x0
  8024d3:	6a 00                	push   $0x0
  8024d5:	6a 00                	push   $0x0
  8024d7:	6a 00                	push   $0x0
  8024d9:	ff 75 08             	pushl  0x8(%ebp)
  8024dc:	6a 0a                	push   $0xa
  8024de:	e8 01 ff ff ff       	call   8023e4 <syscall>
  8024e3:	83 c4 18             	add    $0x18,%esp
}
  8024e6:	c9                   	leave  
  8024e7:	c3                   	ret    

008024e8 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  8024e8:	55                   	push   %ebp
  8024e9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  8024eb:	6a 00                	push   $0x0
  8024ed:	6a 00                	push   $0x0
  8024ef:	6a 00                	push   $0x0
  8024f1:	ff 75 0c             	pushl  0xc(%ebp)
  8024f4:	ff 75 08             	pushl  0x8(%ebp)
  8024f7:	6a 0b                	push   $0xb
  8024f9:	e8 e6 fe ff ff       	call   8023e4 <syscall>
  8024fe:	83 c4 18             	add    $0x18,%esp
}
  802501:	c9                   	leave  
  802502:	c3                   	ret    

00802503 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802503:	55                   	push   %ebp
  802504:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  802506:	6a 00                	push   $0x0
  802508:	6a 00                	push   $0x0
  80250a:	6a 00                	push   $0x0
  80250c:	6a 00                	push   $0x0
  80250e:	6a 00                	push   $0x0
  802510:	6a 0c                	push   $0xc
  802512:	e8 cd fe ff ff       	call   8023e4 <syscall>
  802517:	83 c4 18             	add    $0x18,%esp
}
  80251a:	c9                   	leave  
  80251b:	c3                   	ret    

0080251c <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  80251c:	55                   	push   %ebp
  80251d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  80251f:	6a 00                	push   $0x0
  802521:	6a 00                	push   $0x0
  802523:	6a 00                	push   $0x0
  802525:	6a 00                	push   $0x0
  802527:	6a 00                	push   $0x0
  802529:	6a 0d                	push   $0xd
  80252b:	e8 b4 fe ff ff       	call   8023e4 <syscall>
  802530:	83 c4 18             	add    $0x18,%esp
}
  802533:	c9                   	leave  
  802534:	c3                   	ret    

00802535 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802535:	55                   	push   %ebp
  802536:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  802538:	6a 00                	push   $0x0
  80253a:	6a 00                	push   $0x0
  80253c:	6a 00                	push   $0x0
  80253e:	6a 00                	push   $0x0
  802540:	6a 00                	push   $0x0
  802542:	6a 0e                	push   $0xe
  802544:	e8 9b fe ff ff       	call   8023e4 <syscall>
  802549:	83 c4 18             	add    $0x18,%esp
}
  80254c:	c9                   	leave  
  80254d:	c3                   	ret    

0080254e <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  80254e:	55                   	push   %ebp
  80254f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  802551:	6a 00                	push   $0x0
  802553:	6a 00                	push   $0x0
  802555:	6a 00                	push   $0x0
  802557:	6a 00                	push   $0x0
  802559:	6a 00                	push   $0x0
  80255b:	6a 0f                	push   $0xf
  80255d:	e8 82 fe ff ff       	call   8023e4 <syscall>
  802562:	83 c4 18             	add    $0x18,%esp
}
  802565:	c9                   	leave  
  802566:	c3                   	ret    

00802567 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  802567:	55                   	push   %ebp
  802568:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  80256a:	6a 00                	push   $0x0
  80256c:	6a 00                	push   $0x0
  80256e:	6a 00                	push   $0x0
  802570:	6a 00                	push   $0x0
  802572:	ff 75 08             	pushl  0x8(%ebp)
  802575:	6a 10                	push   $0x10
  802577:	e8 68 fe ff ff       	call   8023e4 <syscall>
  80257c:	83 c4 18             	add    $0x18,%esp
}
  80257f:	c9                   	leave  
  802580:	c3                   	ret    

00802581 <sys_scarce_memory>:

void sys_scarce_memory()
{
  802581:	55                   	push   %ebp
  802582:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  802584:	6a 00                	push   $0x0
  802586:	6a 00                	push   $0x0
  802588:	6a 00                	push   $0x0
  80258a:	6a 00                	push   $0x0
  80258c:	6a 00                	push   $0x0
  80258e:	6a 11                	push   $0x11
  802590:	e8 4f fe ff ff       	call   8023e4 <syscall>
  802595:	83 c4 18             	add    $0x18,%esp
}
  802598:	90                   	nop
  802599:	c9                   	leave  
  80259a:	c3                   	ret    

0080259b <sys_cputc>:

void
sys_cputc(const char c)
{
  80259b:	55                   	push   %ebp
  80259c:	89 e5                	mov    %esp,%ebp
  80259e:	83 ec 04             	sub    $0x4,%esp
  8025a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8025a4:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  8025a7:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8025ab:	6a 00                	push   $0x0
  8025ad:	6a 00                	push   $0x0
  8025af:	6a 00                	push   $0x0
  8025b1:	6a 00                	push   $0x0
  8025b3:	50                   	push   %eax
  8025b4:	6a 01                	push   $0x1
  8025b6:	e8 29 fe ff ff       	call   8023e4 <syscall>
  8025bb:	83 c4 18             	add    $0x18,%esp
}
  8025be:	90                   	nop
  8025bf:	c9                   	leave  
  8025c0:	c3                   	ret    

008025c1 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  8025c1:	55                   	push   %ebp
  8025c2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  8025c4:	6a 00                	push   $0x0
  8025c6:	6a 00                	push   $0x0
  8025c8:	6a 00                	push   $0x0
  8025ca:	6a 00                	push   $0x0
  8025cc:	6a 00                	push   $0x0
  8025ce:	6a 14                	push   $0x14
  8025d0:	e8 0f fe ff ff       	call   8023e4 <syscall>
  8025d5:	83 c4 18             	add    $0x18,%esp
}
  8025d8:	90                   	nop
  8025d9:	c9                   	leave  
  8025da:	c3                   	ret    

008025db <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  8025db:	55                   	push   %ebp
  8025dc:	89 e5                	mov    %esp,%ebp
  8025de:	83 ec 04             	sub    $0x4,%esp
  8025e1:	8b 45 10             	mov    0x10(%ebp),%eax
  8025e4:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  8025e7:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8025ea:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  8025ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8025f1:	6a 00                	push   $0x0
  8025f3:	51                   	push   %ecx
  8025f4:	52                   	push   %edx
  8025f5:	ff 75 0c             	pushl  0xc(%ebp)
  8025f8:	50                   	push   %eax
  8025f9:	6a 15                	push   $0x15
  8025fb:	e8 e4 fd ff ff       	call   8023e4 <syscall>
  802600:	83 c4 18             	add    $0x18,%esp
}
  802603:	c9                   	leave  
  802604:	c3                   	ret    

00802605 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802605:	55                   	push   %ebp
  802606:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  802608:	8b 55 10             	mov    0x10(%ebp),%edx
  80260b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80260e:	6a 00                	push   $0x0
  802610:	6a 00                	push   $0x0
  802612:	52                   	push   %edx
  802613:	50                   	push   %eax
  802614:	ff 75 08             	pushl  0x8(%ebp)
  802617:	6a 16                	push   $0x16
  802619:	e8 c6 fd ff ff       	call   8023e4 <syscall>
  80261e:	83 c4 18             	add    $0x18,%esp
}
  802621:	c9                   	leave  
  802622:	c3                   	ret    

00802623 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802623:	55                   	push   %ebp
  802624:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802626:	8b 55 0c             	mov    0xc(%ebp),%edx
  802629:	8b 45 08             	mov    0x8(%ebp),%eax
  80262c:	6a 00                	push   $0x0
  80262e:	6a 00                	push   $0x0
  802630:	6a 00                	push   $0x0
  802632:	52                   	push   %edx
  802633:	50                   	push   %eax
  802634:	6a 17                	push   $0x17
  802636:	e8 a9 fd ff ff       	call   8023e4 <syscall>
  80263b:	83 c4 18             	add    $0x18,%esp
}
  80263e:	c9                   	leave  
  80263f:	c3                   	ret    

00802640 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  802640:	55                   	push   %ebp
  802641:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  802643:	8b 55 0c             	mov    0xc(%ebp),%edx
  802646:	8b 45 08             	mov    0x8(%ebp),%eax
  802649:	6a 00                	push   $0x0
  80264b:	6a 00                	push   $0x0
  80264d:	6a 00                	push   $0x0
  80264f:	52                   	push   %edx
  802650:	50                   	push   %eax
  802651:	6a 18                	push   $0x18
  802653:	e8 8c fd ff ff       	call   8023e4 <syscall>
  802658:	83 c4 18             	add    $0x18,%esp
}
  80265b:	c9                   	leave  
  80265c:	c3                   	ret    

0080265d <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  80265d:	55                   	push   %ebp
  80265e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  802660:	8b 45 08             	mov    0x8(%ebp),%eax
  802663:	6a 00                	push   $0x0
  802665:	ff 75 14             	pushl  0x14(%ebp)
  802668:	ff 75 10             	pushl  0x10(%ebp)
  80266b:	ff 75 0c             	pushl  0xc(%ebp)
  80266e:	50                   	push   %eax
  80266f:	6a 19                	push   $0x19
  802671:	e8 6e fd ff ff       	call   8023e4 <syscall>
  802676:	83 c4 18             	add    $0x18,%esp
}
  802679:	c9                   	leave  
  80267a:	c3                   	ret    

0080267b <sys_run_env>:

void sys_run_env(int32 envId)
{
  80267b:	55                   	push   %ebp
  80267c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  80267e:	8b 45 08             	mov    0x8(%ebp),%eax
  802681:	6a 00                	push   $0x0
  802683:	6a 00                	push   $0x0
  802685:	6a 00                	push   $0x0
  802687:	6a 00                	push   $0x0
  802689:	50                   	push   %eax
  80268a:	6a 1a                	push   $0x1a
  80268c:	e8 53 fd ff ff       	call   8023e4 <syscall>
  802691:	83 c4 18             	add    $0x18,%esp
}
  802694:	90                   	nop
  802695:	c9                   	leave  
  802696:	c3                   	ret    

00802697 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  802697:	55                   	push   %ebp
  802698:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  80269a:	8b 45 08             	mov    0x8(%ebp),%eax
  80269d:	6a 00                	push   $0x0
  80269f:	6a 00                	push   $0x0
  8026a1:	6a 00                	push   $0x0
  8026a3:	6a 00                	push   $0x0
  8026a5:	50                   	push   %eax
  8026a6:	6a 1b                	push   $0x1b
  8026a8:	e8 37 fd ff ff       	call   8023e4 <syscall>
  8026ad:	83 c4 18             	add    $0x18,%esp
}
  8026b0:	c9                   	leave  
  8026b1:	c3                   	ret    

008026b2 <sys_getenvid>:

int32 sys_getenvid(void)
{
  8026b2:	55                   	push   %ebp
  8026b3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  8026b5:	6a 00                	push   $0x0
  8026b7:	6a 00                	push   $0x0
  8026b9:	6a 00                	push   $0x0
  8026bb:	6a 00                	push   $0x0
  8026bd:	6a 00                	push   $0x0
  8026bf:	6a 05                	push   $0x5
  8026c1:	e8 1e fd ff ff       	call   8023e4 <syscall>
  8026c6:	83 c4 18             	add    $0x18,%esp
}
  8026c9:	c9                   	leave  
  8026ca:	c3                   	ret    

008026cb <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  8026cb:	55                   	push   %ebp
  8026cc:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  8026ce:	6a 00                	push   $0x0
  8026d0:	6a 00                	push   $0x0
  8026d2:	6a 00                	push   $0x0
  8026d4:	6a 00                	push   $0x0
  8026d6:	6a 00                	push   $0x0
  8026d8:	6a 06                	push   $0x6
  8026da:	e8 05 fd ff ff       	call   8023e4 <syscall>
  8026df:	83 c4 18             	add    $0x18,%esp
}
  8026e2:	c9                   	leave  
  8026e3:	c3                   	ret    

008026e4 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  8026e4:	55                   	push   %ebp
  8026e5:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  8026e7:	6a 00                	push   $0x0
  8026e9:	6a 00                	push   $0x0
  8026eb:	6a 00                	push   $0x0
  8026ed:	6a 00                	push   $0x0
  8026ef:	6a 00                	push   $0x0
  8026f1:	6a 07                	push   $0x7
  8026f3:	e8 ec fc ff ff       	call   8023e4 <syscall>
  8026f8:	83 c4 18             	add    $0x18,%esp
}
  8026fb:	c9                   	leave  
  8026fc:	c3                   	ret    

008026fd <sys_exit_env>:


void sys_exit_env(void)
{
  8026fd:	55                   	push   %ebp
  8026fe:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802700:	6a 00                	push   $0x0
  802702:	6a 00                	push   $0x0
  802704:	6a 00                	push   $0x0
  802706:	6a 00                	push   $0x0
  802708:	6a 00                	push   $0x0
  80270a:	6a 1c                	push   $0x1c
  80270c:	e8 d3 fc ff ff       	call   8023e4 <syscall>
  802711:	83 c4 18             	add    $0x18,%esp
}
  802714:	90                   	nop
  802715:	c9                   	leave  
  802716:	c3                   	ret    

00802717 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  802717:	55                   	push   %ebp
  802718:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80271a:	6a 00                	push   $0x0
  80271c:	6a 00                	push   $0x0
  80271e:	ff 75 10             	pushl  0x10(%ebp)
  802721:	ff 75 0c             	pushl  0xc(%ebp)
  802724:	ff 75 08             	pushl  0x8(%ebp)
  802727:	6a 13                	push   $0x13
  802729:	e8 b6 fc ff ff       	call   8023e4 <syscall>
  80272e:	83 c4 18             	add    $0x18,%esp
	return ;
  802731:	90                   	nop
}
  802732:	c9                   	leave  
  802733:	c3                   	ret    

00802734 <sys_rcr2>:
uint32 sys_rcr2()
{
  802734:	55                   	push   %ebp
  802735:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  802737:	6a 00                	push   $0x0
  802739:	6a 00                	push   $0x0
  80273b:	6a 00                	push   $0x0
  80273d:	6a 00                	push   $0x0
  80273f:	6a 00                	push   $0x0
  802741:	6a 1e                	push   $0x1e
  802743:	e8 9c fc ff ff       	call   8023e4 <syscall>
  802748:	83 c4 18             	add    $0x18,%esp
}
  80274b:	c9                   	leave  
  80274c:	c3                   	ret    

0080274d <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  80274d:	55                   	push   %ebp
  80274e:	89 e5                	mov    %esp,%ebp
  802750:	83 ec 04             	sub    $0x4,%esp
  802753:	8b 45 08             	mov    0x8(%ebp),%eax
  802756:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  802759:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  80275d:	6a 00                	push   $0x0
  80275f:	6a 00                	push   $0x0
  802761:	6a 00                	push   $0x0
  802763:	6a 00                	push   $0x0
  802765:	50                   	push   %eax
  802766:	6a 1f                	push   $0x1f
  802768:	e8 77 fc ff ff       	call   8023e4 <syscall>
  80276d:	83 c4 18             	add    $0x18,%esp
	return ;
  802770:	90                   	nop
}
  802771:	c9                   	leave  
  802772:	c3                   	ret    

00802773 <rsttst>:
void rsttst()
{
  802773:	55                   	push   %ebp
  802774:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  802776:	6a 00                	push   $0x0
  802778:	6a 00                	push   $0x0
  80277a:	6a 00                	push   $0x0
  80277c:	6a 00                	push   $0x0
  80277e:	6a 00                	push   $0x0
  802780:	6a 21                	push   $0x21
  802782:	e8 5d fc ff ff       	call   8023e4 <syscall>
  802787:	83 c4 18             	add    $0x18,%esp
	return ;
  80278a:	90                   	nop
}
  80278b:	c9                   	leave  
  80278c:	c3                   	ret    

0080278d <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  80278d:	55                   	push   %ebp
  80278e:	89 e5                	mov    %esp,%ebp
  802790:	83 ec 04             	sub    $0x4,%esp
  802793:	8b 45 14             	mov    0x14(%ebp),%eax
  802796:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  802799:	8b 55 18             	mov    0x18(%ebp),%edx
  80279c:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  8027a0:	52                   	push   %edx
  8027a1:	50                   	push   %eax
  8027a2:	ff 75 10             	pushl  0x10(%ebp)
  8027a5:	ff 75 0c             	pushl  0xc(%ebp)
  8027a8:	ff 75 08             	pushl  0x8(%ebp)
  8027ab:	6a 20                	push   $0x20
  8027ad:	e8 32 fc ff ff       	call   8023e4 <syscall>
  8027b2:	83 c4 18             	add    $0x18,%esp
	return ;
  8027b5:	90                   	nop
}
  8027b6:	c9                   	leave  
  8027b7:	c3                   	ret    

008027b8 <chktst>:
void chktst(uint32 n)
{
  8027b8:	55                   	push   %ebp
  8027b9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  8027bb:	6a 00                	push   $0x0
  8027bd:	6a 00                	push   $0x0
  8027bf:	6a 00                	push   $0x0
  8027c1:	6a 00                	push   $0x0
  8027c3:	ff 75 08             	pushl  0x8(%ebp)
  8027c6:	6a 22                	push   $0x22
  8027c8:	e8 17 fc ff ff       	call   8023e4 <syscall>
  8027cd:	83 c4 18             	add    $0x18,%esp
	return ;
  8027d0:	90                   	nop
}
  8027d1:	c9                   	leave  
  8027d2:	c3                   	ret    

008027d3 <inctst>:

void inctst()
{
  8027d3:	55                   	push   %ebp
  8027d4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  8027d6:	6a 00                	push   $0x0
  8027d8:	6a 00                	push   $0x0
  8027da:	6a 00                	push   $0x0
  8027dc:	6a 00                	push   $0x0
  8027de:	6a 00                	push   $0x0
  8027e0:	6a 23                	push   $0x23
  8027e2:	e8 fd fb ff ff       	call   8023e4 <syscall>
  8027e7:	83 c4 18             	add    $0x18,%esp
	return ;
  8027ea:	90                   	nop
}
  8027eb:	c9                   	leave  
  8027ec:	c3                   	ret    

008027ed <gettst>:
uint32 gettst()
{
  8027ed:	55                   	push   %ebp
  8027ee:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  8027f0:	6a 00                	push   $0x0
  8027f2:	6a 00                	push   $0x0
  8027f4:	6a 00                	push   $0x0
  8027f6:	6a 00                	push   $0x0
  8027f8:	6a 00                	push   $0x0
  8027fa:	6a 24                	push   $0x24
  8027fc:	e8 e3 fb ff ff       	call   8023e4 <syscall>
  802801:	83 c4 18             	add    $0x18,%esp
}
  802804:	c9                   	leave  
  802805:	c3                   	ret    

00802806 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  802806:	55                   	push   %ebp
  802807:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  802809:	6a 00                	push   $0x0
  80280b:	6a 00                	push   $0x0
  80280d:	6a 00                	push   $0x0
  80280f:	6a 00                	push   $0x0
  802811:	6a 00                	push   $0x0
  802813:	6a 25                	push   $0x25
  802815:	e8 ca fb ff ff       	call   8023e4 <syscall>
  80281a:	83 c4 18             	add    $0x18,%esp
  80281d:	a3 48 50 80 00       	mov    %eax,0x805048
	return uheapPlaceStrategy ;
  802822:	a1 48 50 80 00       	mov    0x805048,%eax
}
  802827:	c9                   	leave  
  802828:	c3                   	ret    

00802829 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  802829:	55                   	push   %ebp
  80282a:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  80282c:	8b 45 08             	mov    0x8(%ebp),%eax
  80282f:	a3 48 50 80 00       	mov    %eax,0x805048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802834:	6a 00                	push   $0x0
  802836:	6a 00                	push   $0x0
  802838:	6a 00                	push   $0x0
  80283a:	6a 00                	push   $0x0
  80283c:	ff 75 08             	pushl  0x8(%ebp)
  80283f:	6a 26                	push   $0x26
  802841:	e8 9e fb ff ff       	call   8023e4 <syscall>
  802846:	83 c4 18             	add    $0x18,%esp
	return ;
  802849:	90                   	nop
}
  80284a:	c9                   	leave  
  80284b:	c3                   	ret    

0080284c <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  80284c:	55                   	push   %ebp
  80284d:	89 e5                	mov    %esp,%ebp
  80284f:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  802850:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802853:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802856:	8b 55 0c             	mov    0xc(%ebp),%edx
  802859:	8b 45 08             	mov    0x8(%ebp),%eax
  80285c:	6a 00                	push   $0x0
  80285e:	53                   	push   %ebx
  80285f:	51                   	push   %ecx
  802860:	52                   	push   %edx
  802861:	50                   	push   %eax
  802862:	6a 27                	push   $0x27
  802864:	e8 7b fb ff ff       	call   8023e4 <syscall>
  802869:	83 c4 18             	add    $0x18,%esp
}
  80286c:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  80286f:	c9                   	leave  
  802870:	c3                   	ret    

00802871 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  802871:	55                   	push   %ebp
  802872:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  802874:	8b 55 0c             	mov    0xc(%ebp),%edx
  802877:	8b 45 08             	mov    0x8(%ebp),%eax
  80287a:	6a 00                	push   $0x0
  80287c:	6a 00                	push   $0x0
  80287e:	6a 00                	push   $0x0
  802880:	52                   	push   %edx
  802881:	50                   	push   %eax
  802882:	6a 28                	push   $0x28
  802884:	e8 5b fb ff ff       	call   8023e4 <syscall>
  802889:	83 c4 18             	add    $0x18,%esp
}
  80288c:	c9                   	leave  
  80288d:	c3                   	ret    

0080288e <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  80288e:	55                   	push   %ebp
  80288f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  802891:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802894:	8b 55 0c             	mov    0xc(%ebp),%edx
  802897:	8b 45 08             	mov    0x8(%ebp),%eax
  80289a:	6a 00                	push   $0x0
  80289c:	51                   	push   %ecx
  80289d:	ff 75 10             	pushl  0x10(%ebp)
  8028a0:	52                   	push   %edx
  8028a1:	50                   	push   %eax
  8028a2:	6a 29                	push   $0x29
  8028a4:	e8 3b fb ff ff       	call   8023e4 <syscall>
  8028a9:	83 c4 18             	add    $0x18,%esp
}
  8028ac:	c9                   	leave  
  8028ad:	c3                   	ret    

008028ae <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  8028ae:	55                   	push   %ebp
  8028af:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  8028b1:	6a 00                	push   $0x0
  8028b3:	6a 00                	push   $0x0
  8028b5:	ff 75 10             	pushl  0x10(%ebp)
  8028b8:	ff 75 0c             	pushl  0xc(%ebp)
  8028bb:	ff 75 08             	pushl  0x8(%ebp)
  8028be:	6a 12                	push   $0x12
  8028c0:	e8 1f fb ff ff       	call   8023e4 <syscall>
  8028c5:	83 c4 18             	add    $0x18,%esp
	return ;
  8028c8:	90                   	nop
}
  8028c9:	c9                   	leave  
  8028ca:	c3                   	ret    

008028cb <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  8028cb:	55                   	push   %ebp
  8028cc:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  8028ce:	8b 55 0c             	mov    0xc(%ebp),%edx
  8028d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8028d4:	6a 00                	push   $0x0
  8028d6:	6a 00                	push   $0x0
  8028d8:	6a 00                	push   $0x0
  8028da:	52                   	push   %edx
  8028db:	50                   	push   %eax
  8028dc:	6a 2a                	push   $0x2a
  8028de:	e8 01 fb ff ff       	call   8023e4 <syscall>
  8028e3:	83 c4 18             	add    $0x18,%esp
	return;
  8028e6:	90                   	nop
}
  8028e7:	c9                   	leave  
  8028e8:	c3                   	ret    

008028e9 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  8028e9:	55                   	push   %ebp
  8028ea:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  8028ec:	6a 00                	push   $0x0
  8028ee:	6a 00                	push   $0x0
  8028f0:	6a 00                	push   $0x0
  8028f2:	6a 00                	push   $0x0
  8028f4:	6a 00                	push   $0x0
  8028f6:	6a 2b                	push   $0x2b
  8028f8:	e8 e7 fa ff ff       	call   8023e4 <syscall>
  8028fd:	83 c4 18             	add    $0x18,%esp
}
  802900:	c9                   	leave  
  802901:	c3                   	ret    

00802902 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802902:	55                   	push   %ebp
  802903:	89 e5                	mov    %esp,%ebp
  802905:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802908:	83 ec 04             	sub    $0x4,%esp
  80290b:	68 28 40 80 00       	push   $0x804028
  802910:	68 0a 01 00 00       	push   $0x10a
  802915:	68 38 40 80 00       	push   $0x804038
  80291a:	e8 99 e0 ff ff       	call   8009b8 <_panic>

0080291f <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80291f:	55                   	push   %ebp
  802920:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802922:	6a 00                	push   $0x0
  802924:	6a 00                	push   $0x0
  802926:	6a 00                	push   $0x0
  802928:	ff 75 0c             	pushl  0xc(%ebp)
  80292b:	ff 75 08             	pushl  0x8(%ebp)
  80292e:	6a 33                	push   $0x33
  802930:	e8 af fa ff ff       	call   8023e4 <syscall>
  802935:	83 c4 18             	add    $0x18,%esp
	return;
  802938:	90                   	nop
}
  802939:	c9                   	leave  
  80293a:	c3                   	ret    

0080293b <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80293b:	55                   	push   %ebp
  80293c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80293e:	6a 00                	push   $0x0
  802940:	6a 00                	push   $0x0
  802942:	6a 00                	push   $0x0
  802944:	ff 75 0c             	pushl  0xc(%ebp)
  802947:	ff 75 08             	pushl  0x8(%ebp)
  80294a:	6a 34                	push   $0x34
  80294c:	e8 93 fa ff ff       	call   8023e4 <syscall>
  802951:	83 c4 18             	add    $0x18,%esp
	return ;
  802954:	90                   	nop
}
  802955:	c9                   	leave  
  802956:	c3                   	ret    

00802957 <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  802957:	55                   	push   %ebp
  802958:	89 e5                	mov    %esp,%ebp
  80295a:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  80295d:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  802964:	eb 36                	jmp    80299c <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  802966:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802969:	c1 e0 04             	shl    $0x4,%eax
  80296c:	05 60 50 80 00       	add    $0x805060,%eax
  802971:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802977:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80297a:	c1 e0 04             	shl    $0x4,%eax
  80297d:	05 64 50 80 00       	add    $0x805064,%eax
  802982:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  802988:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80298b:	c1 e0 04             	shl    $0x4,%eax
  80298e:	05 6c 50 80 00       	add    $0x80506c,%eax
  802993:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  802999:	ff 45 fc             	incl   -0x4(%ebp)
  80299c:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  8029a0:	7e c4                	jle    802966 <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  8029a2:	90                   	nop
  8029a3:	c9                   	leave  
  8029a4:	c3                   	ret    

008029a5 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  8029a5:	55                   	push   %ebp
  8029a6:	89 e5                	mov    %esp,%ebp
  8029a8:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029ab:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  8029b2:	eb 24                	jmp    8029d8 <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  8029b4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029b7:	c1 e0 04             	shl    $0x4,%eax
  8029ba:	05 6c 50 80 00       	add    $0x80506c,%eax
  8029bf:	8b 00                	mov    (%eax),%eax
  8029c1:	83 ec 04             	sub    $0x4,%esp
  8029c4:	50                   	push   %eax
  8029c5:	ff 75 f4             	pushl  -0xc(%ebp)
  8029c8:	68 48 40 80 00       	push   $0x804048
  8029cd:	e8 b4 e2 ff ff       	call   800c86 <cprintf>
  8029d2:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  8029d5:	ff 45 f4             	incl   -0xc(%ebp)
  8029d8:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  8029dc:	7e d6                	jle    8029b4 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  8029de:	90                   	nop
  8029df:	c9                   	leave  
  8029e0:	c3                   	ret    

008029e1 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  8029e1:	55                   	push   %ebp
  8029e2:	89 e5                	mov    %esp,%ebp
  8029e4:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  8029e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8029ea:	83 e8 0a             	sub    $0xa,%eax
  8029ed:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  8029f0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8029f3:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  8029f6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8029f9:	8a 00                	mov    (%eax),%al
  8029fb:	0f b6 c0             	movzbl %al,%eax
  8029fe:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802a01:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a04:	ba 01 00 00 00       	mov    $0x1,%edx
  802a09:	88 c1                	mov    %al,%cl
  802a0b:	d3 e2                	shl    %cl,%edx
  802a0d:	89 d0                	mov    %edx,%eax

}
  802a0f:	c9                   	leave  
  802a10:	c3                   	ret    

00802a11 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802a11:	55                   	push   %ebp
  802a12:	89 e5                	mov    %esp,%ebp
  802a14:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  802a17:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  802a1b:	75 0a                	jne    802a27 <alloc_block+0x16>
  802a1d:	b8 00 00 00 00       	mov    $0x0,%eax
  802a22:	e9 9e 04 00 00       	jmp    802ec5 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  802a27:	8b 45 08             	mov    0x8(%ebp),%eax
  802a2a:	83 c0 0a             	add    $0xa,%eax
  802a2d:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a30:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  802a37:	eb 1e                	jmp    802a57 <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  802a39:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a3c:	ba 01 00 00 00       	mov    $0x1,%edx
  802a41:	88 c1                	mov    %al,%cl
  802a43:	d3 e2                	shl    %cl,%edx
  802a45:	89 d0                	mov    %edx,%eax
  802a47:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802a4a:	72 08                	jb     802a54 <alloc_block+0x43>
			level=i;
  802a4c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802a4f:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  802a52:	eb 09                	jmp    802a5d <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802a54:	ff 45 f0             	incl   -0x10(%ebp)
  802a57:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  802a5b:	7e dc                	jle    802a39 <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  802a5d:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a64:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802a67:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  802a6a:	eb 23                	jmp    802a8f <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  802a6c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a6f:	c1 e0 04             	shl    $0x4,%eax
  802a72:	05 6c 50 80 00       	add    $0x80506c,%eax
  802a77:	8b 00                	mov    (%eax),%eax
  802a79:	85 c0                	test   %eax,%eax
  802a7b:	74 0f                	je     802a8c <alloc_block+0x7b>
			found = 1;
  802a7d:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  802a84:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802a87:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  802a8a:	eb 09                	jmp    802a95 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  802a8c:	ff 45 e4             	incl   -0x1c(%ebp)
  802a8f:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  802a93:	7e d7                	jle    802a6c <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  802a95:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802a99:	0f 85 4e 03 00 00    	jne    802ded <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802a9f:	e8 57 f2 ff ff       	call   801cfb <create_buddy_space>
  802aa4:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802aa7:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802aab:	75 0a                	jne    802ab7 <alloc_block+0xa6>
  802aad:	b8 00 00 00 00       	mov    $0x0,%eax
  802ab2:	e9 0e 04 00 00       	jmp    802ec5 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802ab7:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802aba:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802abd:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802ac0:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802ac3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802ac6:	05 00 08 00 00       	add    $0x800,%eax
  802acb:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802ace:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802ad1:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802ad4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ad7:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802adb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ade:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802ae1:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802ae4:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802ae8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802aeb:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802aee:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802af2:	75 14                	jne    802b08 <alloc_block+0xf7>
  802af4:	83 ec 04             	sub    $0x4,%esp
  802af7:	68 58 40 80 00       	push   $0x804058
  802afc:	6a 5a                	push   $0x5a
  802afe:	68 7b 40 80 00       	push   $0x80407b
  802b03:	e8 b0 de ff ff       	call   8009b8 <_panic>
  802b08:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802b0e:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b11:	89 50 02             	mov    %edx,0x2(%eax)
  802b14:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b17:	8b 40 02             	mov    0x2(%eax),%eax
  802b1a:	85 c0                	test   %eax,%eax
  802b1c:	74 0d                	je     802b2b <alloc_block+0x11a>
  802b1e:	a1 10 51 80 00       	mov    0x805110,%eax
  802b23:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802b26:	89 50 06             	mov    %edx,0x6(%eax)
  802b29:	eb 08                	jmp    802b33 <alloc_block+0x122>
  802b2b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b2e:	a3 14 51 80 00       	mov    %eax,0x805114
  802b33:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b36:	a3 10 51 80 00       	mov    %eax,0x805110
  802b3b:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802b3e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b45:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802b4a:	40                   	inc    %eax
  802b4b:	a3 1c 51 80 00       	mov    %eax,0x80511c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802b50:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802b54:	75 14                	jne    802b6a <alloc_block+0x159>
  802b56:	83 ec 04             	sub    $0x4,%esp
  802b59:	68 58 40 80 00       	push   $0x804058
  802b5e:	6a 5b                	push   $0x5b
  802b60:	68 7b 40 80 00       	push   $0x80407b
  802b65:	e8 4e de ff ff       	call   8009b8 <_panic>
  802b6a:	8b 15 10 51 80 00    	mov    0x805110,%edx
  802b70:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b73:	89 50 02             	mov    %edx,0x2(%eax)
  802b76:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b79:	8b 40 02             	mov    0x2(%eax),%eax
  802b7c:	85 c0                	test   %eax,%eax
  802b7e:	74 0d                	je     802b8d <alloc_block+0x17c>
  802b80:	a1 10 51 80 00       	mov    0x805110,%eax
  802b85:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802b88:	89 50 06             	mov    %edx,0x6(%eax)
  802b8b:	eb 08                	jmp    802b95 <alloc_block+0x184>
  802b8d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b90:	a3 14 51 80 00       	mov    %eax,0x805114
  802b95:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b98:	a3 10 51 80 00       	mov    %eax,0x805110
  802b9d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ba0:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802ba7:	a1 1c 51 80 00       	mov    0x80511c,%eax
  802bac:	40                   	inc    %eax
  802bad:	a3 1c 51 80 00       	mov    %eax,0x80511c
		first_free_level=BUDDY_UPPER_LEVEL;
  802bb2:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802bb9:	e9 2f 02 00 00       	jmp    802ded <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802bbe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bc1:	c1 e0 04             	shl    $0x4,%eax
  802bc4:	05 60 50 80 00       	add    $0x805060,%eax
  802bc9:	8b 00                	mov    (%eax),%eax
  802bcb:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802bce:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802bd2:	75 14                	jne    802be8 <alloc_block+0x1d7>
  802bd4:	83 ec 04             	sub    $0x4,%esp
  802bd7:	68 93 40 80 00       	push   $0x804093
  802bdc:	6a 62                	push   $0x62
  802bde:	68 7b 40 80 00       	push   $0x80407b
  802be3:	e8 d0 dd ff ff       	call   8009b8 <_panic>
  802be8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802beb:	8b 40 02             	mov    0x2(%eax),%eax
  802bee:	85 c0                	test   %eax,%eax
  802bf0:	74 11                	je     802c03 <alloc_block+0x1f2>
  802bf2:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bf5:	8b 40 02             	mov    0x2(%eax),%eax
  802bf8:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802bfb:	8b 52 06             	mov    0x6(%edx),%edx
  802bfe:	89 50 06             	mov    %edx,0x6(%eax)
  802c01:	eb 14                	jmp    802c17 <alloc_block+0x206>
  802c03:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c06:	8b 40 06             	mov    0x6(%eax),%eax
  802c09:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c0c:	c1 e2 04             	shl    $0x4,%edx
  802c0f:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802c15:	89 02                	mov    %eax,(%edx)
  802c17:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c1a:	8b 40 06             	mov    0x6(%eax),%eax
  802c1d:	85 c0                	test   %eax,%eax
  802c1f:	74 11                	je     802c32 <alloc_block+0x221>
  802c21:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c24:	8b 40 06             	mov    0x6(%eax),%eax
  802c27:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802c2a:	8b 52 02             	mov    0x2(%edx),%edx
  802c2d:	89 50 02             	mov    %edx,0x2(%eax)
  802c30:	eb 14                	jmp    802c46 <alloc_block+0x235>
  802c32:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c35:	8b 40 02             	mov    0x2(%eax),%eax
  802c38:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802c3b:	c1 e2 04             	shl    $0x4,%edx
  802c3e:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802c44:	89 02                	mov    %eax,(%edx)
  802c46:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c49:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802c50:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c53:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c5a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c5d:	c1 e0 04             	shl    $0x4,%eax
  802c60:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c65:	8b 00                	mov    (%eax),%eax
  802c67:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c6a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c6d:	c1 e0 04             	shl    $0x4,%eax
  802c70:	05 6c 50 80 00       	add    $0x80506c,%eax
  802c75:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802c77:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c7a:	48                   	dec    %eax
  802c7b:	ba 01 00 00 00       	mov    $0x1,%edx
  802c80:	88 c1                	mov    %al,%cl
  802c82:	d3 e2                	shl    %cl,%edx
  802c84:	89 d0                	mov    %edx,%eax
  802c86:	89 c2                	mov    %eax,%edx
  802c88:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c8b:	31 d0                	xor    %edx,%eax
  802c8d:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802c90:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802c93:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802c96:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c99:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c9c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c9f:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802ca1:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ca4:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802ca8:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cab:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802caf:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cb2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802cb5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802cb8:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802cba:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802cbe:	75 14                	jne    802cd4 <alloc_block+0x2c3>
  802cc0:	83 ec 04             	sub    $0x4,%esp
  802cc3:	68 58 40 80 00       	push   $0x804058
  802cc8:	6a 69                	push   $0x69
  802cca:	68 7b 40 80 00       	push   $0x80407b
  802ccf:	e8 e4 dc ff ff       	call   8009b8 <_panic>
  802cd4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cd7:	48                   	dec    %eax
  802cd8:	c1 e0 04             	shl    $0x4,%eax
  802cdb:	05 60 50 80 00       	add    $0x805060,%eax
  802ce0:	8b 10                	mov    (%eax),%edx
  802ce2:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ce5:	89 50 02             	mov    %edx,0x2(%eax)
  802ce8:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802ceb:	8b 40 02             	mov    0x2(%eax),%eax
  802cee:	85 c0                	test   %eax,%eax
  802cf0:	74 16                	je     802d08 <alloc_block+0x2f7>
  802cf2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cf5:	48                   	dec    %eax
  802cf6:	c1 e0 04             	shl    $0x4,%eax
  802cf9:	05 60 50 80 00       	add    $0x805060,%eax
  802cfe:	8b 00                	mov    (%eax),%eax
  802d00:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802d03:	89 50 06             	mov    %edx,0x6(%eax)
  802d06:	eb 12                	jmp    802d1a <alloc_block+0x309>
  802d08:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d0b:	48                   	dec    %eax
  802d0c:	c1 e0 04             	shl    $0x4,%eax
  802d0f:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802d15:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d18:	89 02                	mov    %eax,(%edx)
  802d1a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d1d:	48                   	dec    %eax
  802d1e:	c1 e0 04             	shl    $0x4,%eax
  802d21:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802d27:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d2a:	89 02                	mov    %eax,(%edx)
  802d2c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802d2f:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d36:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d39:	48                   	dec    %eax
  802d3a:	89 c2                	mov    %eax,%edx
  802d3c:	c1 e2 04             	shl    $0x4,%edx
  802d3f:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802d45:	8b 12                	mov    (%edx),%edx
  802d47:	42                   	inc    %edx
  802d48:	c1 e0 04             	shl    $0x4,%eax
  802d4b:	05 6c 50 80 00       	add    $0x80506c,%eax
  802d50:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802d52:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802d56:	75 14                	jne    802d6c <alloc_block+0x35b>
  802d58:	83 ec 04             	sub    $0x4,%esp
  802d5b:	68 58 40 80 00       	push   $0x804058
  802d60:	6a 6a                	push   $0x6a
  802d62:	68 7b 40 80 00       	push   $0x80407b
  802d67:	e8 4c dc ff ff       	call   8009b8 <_panic>
  802d6c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d6f:	48                   	dec    %eax
  802d70:	c1 e0 04             	shl    $0x4,%eax
  802d73:	05 60 50 80 00       	add    $0x805060,%eax
  802d78:	8b 10                	mov    (%eax),%edx
  802d7a:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d7d:	89 50 02             	mov    %edx,0x2(%eax)
  802d80:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d83:	8b 40 02             	mov    0x2(%eax),%eax
  802d86:	85 c0                	test   %eax,%eax
  802d88:	74 16                	je     802da0 <alloc_block+0x38f>
  802d8a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d8d:	48                   	dec    %eax
  802d8e:	c1 e0 04             	shl    $0x4,%eax
  802d91:	05 60 50 80 00       	add    $0x805060,%eax
  802d96:	8b 00                	mov    (%eax),%eax
  802d98:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802d9b:	89 50 06             	mov    %edx,0x6(%eax)
  802d9e:	eb 12                	jmp    802db2 <alloc_block+0x3a1>
  802da0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802da3:	48                   	dec    %eax
  802da4:	c1 e0 04             	shl    $0x4,%eax
  802da7:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  802dad:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802db0:	89 02                	mov    %eax,(%edx)
  802db2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802db5:	48                   	dec    %eax
  802db6:	c1 e0 04             	shl    $0x4,%eax
  802db9:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  802dbf:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dc2:	89 02                	mov    %eax,(%edx)
  802dc4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802dc7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802dce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802dd1:	48                   	dec    %eax
  802dd2:	89 c2                	mov    %eax,%edx
  802dd4:	c1 e2 04             	shl    $0x4,%edx
  802dd7:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802ddd:	8b 12                	mov    (%edx),%edx
  802ddf:	42                   	inc    %edx
  802de0:	c1 e0 04             	shl    $0x4,%eax
  802de3:	05 6c 50 80 00       	add    $0x80506c,%eax
  802de8:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802dea:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802ded:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802df0:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802df3:	0f 87 c5 fd ff ff    	ja     802bbe <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802df9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dfc:	c1 e0 04             	shl    $0x4,%eax
  802dff:	05 60 50 80 00       	add    $0x805060,%eax
  802e04:	8b 00                	mov    (%eax),%eax
  802e06:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802e09:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802e0d:	75 14                	jne    802e23 <alloc_block+0x412>
  802e0f:	83 ec 04             	sub    $0x4,%esp
  802e12:	68 93 40 80 00       	push   $0x804093
  802e17:	6a 6e                	push   $0x6e
  802e19:	68 7b 40 80 00       	push   $0x80407b
  802e1e:	e8 95 db ff ff       	call   8009b8 <_panic>
  802e23:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e26:	8b 40 02             	mov    0x2(%eax),%eax
  802e29:	85 c0                	test   %eax,%eax
  802e2b:	74 11                	je     802e3e <alloc_block+0x42d>
  802e2d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e30:	8b 40 02             	mov    0x2(%eax),%eax
  802e33:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e36:	8b 52 06             	mov    0x6(%edx),%edx
  802e39:	89 50 06             	mov    %edx,0x6(%eax)
  802e3c:	eb 14                	jmp    802e52 <alloc_block+0x441>
  802e3e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e41:	8b 40 06             	mov    0x6(%eax),%eax
  802e44:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e47:	c1 e2 04             	shl    $0x4,%edx
  802e4a:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802e50:	89 02                	mov    %eax,(%edx)
  802e52:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e55:	8b 40 06             	mov    0x6(%eax),%eax
  802e58:	85 c0                	test   %eax,%eax
  802e5a:	74 11                	je     802e6d <alloc_block+0x45c>
  802e5c:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e5f:	8b 40 06             	mov    0x6(%eax),%eax
  802e62:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802e65:	8b 52 02             	mov    0x2(%edx),%edx
  802e68:	89 50 02             	mov    %edx,0x2(%eax)
  802e6b:	eb 14                	jmp    802e81 <alloc_block+0x470>
  802e6d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e70:	8b 40 02             	mov    0x2(%eax),%eax
  802e73:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802e76:	c1 e2 04             	shl    $0x4,%edx
  802e79:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802e7f:	89 02                	mov    %eax,(%edx)
  802e81:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e84:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802e8b:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e8e:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802e95:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e98:	c1 e0 04             	shl    $0x4,%eax
  802e9b:	05 6c 50 80 00       	add    $0x80506c,%eax
  802ea0:	8b 00                	mov    (%eax),%eax
  802ea2:	8d 50 ff             	lea    -0x1(%eax),%edx
  802ea5:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ea8:	c1 e0 04             	shl    $0x4,%eax
  802eab:	05 6c 50 80 00       	add    $0x80506c,%eax
  802eb0:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802eb2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802eb5:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802eb9:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802ebc:	83 c0 0a             	add    $0xa,%eax
  802ebf:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802ec2:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802ec5:	c9                   	leave  
  802ec6:	c3                   	ret    

00802ec7 <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802ec7:	55                   	push   %ebp
  802ec8:	89 e5                	mov    %esp,%ebp
  802eca:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802ecd:	8b 45 08             	mov    0x8(%ebp),%eax
  802ed0:	83 e8 0a             	sub    $0xa,%eax
  802ed3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802ed6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ed9:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802edc:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802edf:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802ee3:	e9 1a 01 00 00       	jmp    803002 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802ee8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802eeb:	83 c0 0a             	add    $0xa,%eax
  802eee:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802ef1:	ff 75 ec             	pushl  -0x14(%ebp)
  802ef4:	e8 e8 fa ff ff       	call   8029e1 <get_block_size>
  802ef9:	83 c4 04             	add    $0x4,%esp
  802efc:	33 45 f4             	xor    -0xc(%ebp),%eax
  802eff:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802f02:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f05:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802f08:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f0b:	8a 40 01             	mov    0x1(%eax),%al
  802f0e:	3c 01                	cmp    $0x1,%al
  802f10:	0f 85 f9 00 00 00    	jne    80300f <free_block+0x148>
  802f16:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f19:	8a 10                	mov    (%eax),%dl
  802f1b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f1e:	8a 00                	mov    (%eax),%al
  802f20:	38 c2                	cmp    %al,%dl
  802f22:	0f 85 e7 00 00 00    	jne    80300f <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802f28:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f2b:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802f2e:	73 06                	jae    802f36 <free_block+0x6f>
  802f30:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802f33:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802f36:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802f3a:	75 17                	jne    802f53 <free_block+0x8c>
  802f3c:	83 ec 04             	sub    $0x4,%esp
  802f3f:	68 93 40 80 00       	push   $0x804093
  802f44:	68 83 00 00 00       	push   $0x83
  802f49:	68 7b 40 80 00       	push   $0x80407b
  802f4e:	e8 65 da ff ff       	call   8009b8 <_panic>
  802f53:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f56:	8b 40 02             	mov    0x2(%eax),%eax
  802f59:	85 c0                	test   %eax,%eax
  802f5b:	74 11                	je     802f6e <free_block+0xa7>
  802f5d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f60:	8b 40 02             	mov    0x2(%eax),%eax
  802f63:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f66:	8b 52 06             	mov    0x6(%edx),%edx
  802f69:	89 50 06             	mov    %edx,0x6(%eax)
  802f6c:	eb 19                	jmp    802f87 <free_block+0xc0>
  802f6e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f71:	8a 00                	mov    (%eax),%al
  802f73:	0f b6 d0             	movzbl %al,%edx
  802f76:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f79:	8b 40 06             	mov    0x6(%eax),%eax
  802f7c:	c1 e2 04             	shl    $0x4,%edx
  802f7f:	81 c2 64 50 80 00    	add    $0x805064,%edx
  802f85:	89 02                	mov    %eax,(%edx)
  802f87:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f8a:	8b 40 06             	mov    0x6(%eax),%eax
  802f8d:	85 c0                	test   %eax,%eax
  802f8f:	74 11                	je     802fa2 <free_block+0xdb>
  802f91:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f94:	8b 40 06             	mov    0x6(%eax),%eax
  802f97:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802f9a:	8b 52 02             	mov    0x2(%edx),%edx
  802f9d:	89 50 02             	mov    %edx,0x2(%eax)
  802fa0:	eb 19                	jmp    802fbb <free_block+0xf4>
  802fa2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fa5:	8a 00                	mov    (%eax),%al
  802fa7:	0f b6 d0             	movzbl %al,%edx
  802faa:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fad:	8b 40 02             	mov    0x2(%eax),%eax
  802fb0:	c1 e2 04             	shl    $0x4,%edx
  802fb3:	81 c2 60 50 80 00    	add    $0x805060,%edx
  802fb9:	89 02                	mov    %eax,(%edx)
  802fbb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fbe:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802fc5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fc8:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802fcf:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802fd2:	8a 00                	mov    (%eax),%al
  802fd4:	0f b6 c0             	movzbl %al,%eax
  802fd7:	89 c2                	mov    %eax,%edx
  802fd9:	c1 e2 04             	shl    $0x4,%edx
  802fdc:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  802fe2:	8b 12                	mov    (%edx),%edx
  802fe4:	4a                   	dec    %edx
  802fe5:	c1 e0 04             	shl    $0x4,%eax
  802fe8:	05 6c 50 80 00       	add    $0x80506c,%eax
  802fed:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802fef:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802ff2:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802ff5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ff8:	8a 00                	mov    (%eax),%al
  802ffa:	8d 50 01             	lea    0x1(%eax),%edx
  802ffd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803000:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  803002:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803005:	8a 00                	mov    (%eax),%al
  803007:	3c 0b                	cmp    $0xb,%al
  803009:	0f 86 d9 fe ff ff    	jbe    802ee8 <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  80300f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803012:	8a 00                	mov    (%eax),%al
  803014:	3c 0b                	cmp    $0xb,%al
  803016:	76 1c                	jbe    803034 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  803018:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80301b:	83 c0 0a             	add    $0xa,%eax
  80301e:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  803021:	83 ec 0c             	sub    $0xc,%esp
  803024:	ff 75 e0             	pushl  -0x20(%ebp)
  803027:	e8 19 ed ff ff       	call   801d45 <delete_buddy_space>
  80302c:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  80302f:	e9 af 00 00 00       	jmp    8030e3 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  803034:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  803038:	75 17                	jne    803051 <free_block+0x18a>
  80303a:	83 ec 04             	sub    $0x4,%esp
  80303d:	68 58 40 80 00       	push   $0x804058
  803042:	68 8d 00 00 00       	push   $0x8d
  803047:	68 7b 40 80 00       	push   $0x80407b
  80304c:	e8 67 d9 ff ff       	call   8009b8 <_panic>
  803051:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803054:	8a 00                	mov    (%eax),%al
  803056:	0f b6 c0             	movzbl %al,%eax
  803059:	c1 e0 04             	shl    $0x4,%eax
  80305c:	05 60 50 80 00       	add    $0x805060,%eax
  803061:	8b 10                	mov    (%eax),%edx
  803063:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803066:	89 50 02             	mov    %edx,0x2(%eax)
  803069:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80306c:	8b 40 02             	mov    0x2(%eax),%eax
  80306f:	85 c0                	test   %eax,%eax
  803071:	74 1a                	je     80308d <free_block+0x1c6>
  803073:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803076:	8a 00                	mov    (%eax),%al
  803078:	0f b6 c0             	movzbl %al,%eax
  80307b:	c1 e0 04             	shl    $0x4,%eax
  80307e:	05 60 50 80 00       	add    $0x805060,%eax
  803083:	8b 00                	mov    (%eax),%eax
  803085:	8b 55 f0             	mov    -0x10(%ebp),%edx
  803088:	89 50 06             	mov    %edx,0x6(%eax)
  80308b:	eb 16                	jmp    8030a3 <free_block+0x1dc>
  80308d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803090:	8a 00                	mov    (%eax),%al
  803092:	0f b6 c0             	movzbl %al,%eax
  803095:	c1 e0 04             	shl    $0x4,%eax
  803098:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80309e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a1:	89 02                	mov    %eax,(%edx)
  8030a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030a6:	8a 00                	mov    (%eax),%al
  8030a8:	0f b6 c0             	movzbl %al,%eax
  8030ab:	c1 e0 04             	shl    $0x4,%eax
  8030ae:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  8030b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030b7:	89 02                	mov    %eax,(%edx)
  8030b9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030bc:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8030c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8030c6:	8a 00                	mov    (%eax),%al
  8030c8:	0f b6 c0             	movzbl %al,%eax
  8030cb:	89 c2                	mov    %eax,%edx
  8030cd:	c1 e2 04             	shl    $0x4,%edx
  8030d0:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8030d6:	8b 12                	mov    (%edx),%edx
  8030d8:	42                   	inc    %edx
  8030d9:	c1 e0 04             	shl    $0x4,%eax
  8030dc:	05 6c 50 80 00       	add    $0x80506c,%eax
  8030e1:	89 10                	mov    %edx,(%eax)
}
  8030e3:	90                   	nop
  8030e4:	c9                   	leave  
  8030e5:	c3                   	ret    

008030e6 <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  8030e6:	55                   	push   %ebp
  8030e7:	89 e5                	mov    %esp,%ebp
  8030e9:	83 ec 48             	sub    $0x48,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	//panic("realloc_block() Not implemented yet");
	if(va==NULL) return alloc_block(newSize);
  8030ec:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8030f0:	75 13                	jne    803105 <realloc_block+0x1f>
  8030f2:	83 ec 0c             	sub    $0xc,%esp
  8030f5:	ff 75 0c             	pushl  0xc(%ebp)
  8030f8:	e8 14 f9 ff ff       	call   802a11 <alloc_block>
  8030fd:	83 c4 10             	add    $0x10,%esp
  803100:	e9 a7 03 00 00       	jmp    8034ac <realloc_block+0x3c6>
	if(newSize==0){
  803105:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  803109:	75 18                	jne    803123 <realloc_block+0x3d>
		free_block(va);
  80310b:	83 ec 0c             	sub    $0xc,%esp
  80310e:	ff 75 08             	pushl  0x8(%ebp)
  803111:	e8 b1 fd ff ff       	call   802ec7 <free_block>
  803116:	83 c4 10             	add    $0x10,%esp
		return NULL;
  803119:	b8 00 00 00 00       	mov    $0x0,%eax
  80311e:	e9 89 03 00 00       	jmp    8034ac <realloc_block+0x3c6>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
  803123:	8b 45 08             	mov    0x8(%ebp),%eax
  803126:	83 e8 0a             	sub    $0xa,%eax
  803129:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
  80312c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80312f:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 real_size= newSize+META_DATA_SIZE;
  803132:	8b 45 0c             	mov    0xc(%ebp),%eax
  803135:	83 c0 0a             	add    $0xa,%eax
  803138:	89 45 dc             	mov    %eax,-0x24(%ebp)
	int needed_level=-1;
  80313b:	c7 45 f4 ff ff ff ff 	movl   $0xffffffff,-0xc(%ebp)
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803142:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  803149:	eb 1e                	jmp    803169 <realloc_block+0x83>
		if(BLOCK_SIZE(i)>=real_size){
  80314b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80314e:	ba 01 00 00 00       	mov    $0x1,%edx
  803153:	88 c1                	mov    %al,%cl
  803155:	d3 e2                	shl    %cl,%edx
  803157:	89 d0                	mov    %edx,%eax
  803159:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  80315c:	72 08                	jb     803166 <realloc_block+0x80>
			needed_level=i;
  80315e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803161:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  803164:	eb 09                	jmp    80316f <realloc_block+0x89>
	}
	uint32 address = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur =(struct BlockMetaData*) address;
	uint32 real_size= newSize+META_DATA_SIZE;
	int needed_level=-1;
	for(int i=BUDDY_LOWER_LEVEL;i<=BUDDY_UPPER_LEVEL;i++){
  803166:	ff 45 f0             	incl   -0x10(%ebp)
  803169:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  80316d:	7e dc                	jle    80314b <realloc_block+0x65>
		if(BLOCK_SIZE(i)>=real_size){
			needed_level=i;
			break;
		}
	}
	if(needed_level==-1) return NULL;
  80316f:	83 7d f4 ff          	cmpl   $0xffffffff,-0xc(%ebp)
  803173:	75 0a                	jne    80317f <realloc_block+0x99>
  803175:	b8 00 00 00 00       	mov    $0x0,%eax
  80317a:	e9 2d 03 00 00       	jmp    8034ac <realloc_block+0x3c6>
	if(needed_level<=cur->level){
  80317f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803182:	8a 00                	mov    (%eax),%al
  803184:	0f b6 c0             	movzbl %al,%eax
  803187:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80318a:	0f 8c 0b 01 00 00    	jl     80329b <realloc_block+0x1b5>
		while(cur->level>needed_level){
  803190:	e9 ed 00 00 00       	jmp    803282 <realloc_block+0x19c>
			uint32 baddress= (address^BLOCK_SIZE((cur->level-1)));
  803195:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803198:	8a 00                	mov    (%eax),%al
  80319a:	0f b6 c0             	movzbl %al,%eax
  80319d:	48                   	dec    %eax
  80319e:	ba 01 00 00 00       	mov    $0x1,%edx
  8031a3:	88 c1                	mov    %al,%cl
  8031a5:	d3 e2                	shl    %cl,%edx
  8031a7:	89 d0                	mov    %edx,%eax
  8031a9:	33 45 e4             	xor    -0x1c(%ebp),%eax
  8031ac:	89 45 d8             	mov    %eax,-0x28(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)baddress;
  8031af:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8031b2:	89 45 d4             	mov    %eax,-0x2c(%ebp)
			cur->level--;
  8031b5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031b8:	8a 00                	mov    (%eax),%al
  8031ba:	8d 50 ff             	lea    -0x1(%eax),%edx
  8031bd:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031c0:	88 10                	mov    %dl,(%eax)
			buddy->level=cur->level;
  8031c2:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8031c5:	8a 10                	mov    (%eax),%dl
  8031c7:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031ca:	88 10                	mov    %dl,(%eax)
			buddy->is_free=1;
  8031cc:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031cf:	c6 40 01 01          	movb   $0x1,0x1(%eax)
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
  8031d3:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  8031d7:	75 17                	jne    8031f0 <realloc_block+0x10a>
  8031d9:	83 ec 04             	sub    $0x4,%esp
  8031dc:	68 58 40 80 00       	push   $0x804058
  8031e1:	68 b4 00 00 00       	push   $0xb4
  8031e6:	68 7b 40 80 00       	push   $0x80407b
  8031eb:	e8 c8 d7 ff ff       	call   8009b8 <_panic>
  8031f0:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8031f3:	8a 00                	mov    (%eax),%al
  8031f5:	0f b6 c0             	movzbl %al,%eax
  8031f8:	c1 e0 04             	shl    $0x4,%eax
  8031fb:	05 60 50 80 00       	add    $0x805060,%eax
  803200:	8b 10                	mov    (%eax),%edx
  803202:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803205:	89 50 02             	mov    %edx,0x2(%eax)
  803208:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80320b:	8b 40 02             	mov    0x2(%eax),%eax
  80320e:	85 c0                	test   %eax,%eax
  803210:	74 1a                	je     80322c <realloc_block+0x146>
  803212:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803215:	8a 00                	mov    (%eax),%al
  803217:	0f b6 c0             	movzbl %al,%eax
  80321a:	c1 e0 04             	shl    $0x4,%eax
  80321d:	05 60 50 80 00       	add    $0x805060,%eax
  803222:	8b 00                	mov    (%eax),%eax
  803224:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  803227:	89 50 06             	mov    %edx,0x6(%eax)
  80322a:	eb 16                	jmp    803242 <realloc_block+0x15c>
  80322c:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80322f:	8a 00                	mov    (%eax),%al
  803231:	0f b6 c0             	movzbl %al,%eax
  803234:	c1 e0 04             	shl    $0x4,%eax
  803237:	8d 90 64 50 80 00    	lea    0x805064(%eax),%edx
  80323d:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803240:	89 02                	mov    %eax,(%edx)
  803242:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803245:	8a 00                	mov    (%eax),%al
  803247:	0f b6 c0             	movzbl %al,%eax
  80324a:	c1 e0 04             	shl    $0x4,%eax
  80324d:	8d 90 60 50 80 00    	lea    0x805060(%eax),%edx
  803253:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803256:	89 02                	mov    %eax,(%edx)
  803258:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80325b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803262:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  803265:	8a 00                	mov    (%eax),%al
  803267:	0f b6 c0             	movzbl %al,%eax
  80326a:	89 c2                	mov    %eax,%edx
  80326c:	c1 e2 04             	shl    $0x4,%edx
  80326f:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  803275:	8b 12                	mov    (%edx),%edx
  803277:	42                   	inc    %edx
  803278:	c1 e0 04             	shl    $0x4,%eax
  80327b:	05 6c 50 80 00       	add    $0x80506c,%eax
  803280:	89 10                	mov    %edx,(%eax)
			break;
		}
	}
	if(needed_level==-1) return NULL;
	if(needed_level<=cur->level){
		while(cur->level>needed_level){
  803282:	8b 45 e0             	mov    -0x20(%ebp),%eax
  803285:	8a 00                	mov    (%eax),%al
  803287:	0f b6 c0             	movzbl %al,%eax
  80328a:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80328d:	0f 8f 02 ff ff ff    	jg     803195 <realloc_block+0xaf>
			cur->level--;
			buddy->level=cur->level;
			buddy->is_free=1;
			LIST_INSERT_HEAD(&freeBlockLists[buddy->level],buddy);
		}
		return va;
  803293:	8b 45 08             	mov    0x8(%ebp),%eax
  803296:	e9 11 02 00 00       	jmp    8034ac <realloc_block+0x3c6>
	}
	uint32 check_address=address;
  80329b:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  80329e:	89 45 ec             	mov    %eax,-0x14(%ebp)
	int check_level=cur->level;
  8032a1:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8032a4:	8a 00                	mov    (%eax),%al
  8032a6:	0f b6 c0             	movzbl %al,%eax
  8032a9:	89 45 e8             	mov    %eax,-0x18(%ebp)
	while(check_level<needed_level){
  8032ac:	eb 42                	jmp    8032f0 <realloc_block+0x20a>
		uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  8032ae:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032b1:	ba 01 00 00 00       	mov    $0x1,%edx
  8032b6:	88 c1                	mov    %al,%cl
  8032b8:	d3 e2                	shl    %cl,%edx
  8032ba:	89 d0                	mov    %edx,%eax
  8032bc:	33 45 ec             	xor    -0x14(%ebp),%eax
  8032bf:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  8032c2:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032c5:	89 45 cc             	mov    %eax,-0x34(%ebp)
		if(buddy->is_free==1 && buddy->level==check_level){
  8032c8:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032cb:	8a 40 01             	mov    0x1(%eax),%al
  8032ce:	3c 01                	cmp    $0x1,%al
  8032d0:	75 26                	jne    8032f8 <realloc_block+0x212>
  8032d2:	8b 45 cc             	mov    -0x34(%ebp),%eax
  8032d5:	8a 00                	mov    (%eax),%al
  8032d7:	0f b6 c0             	movzbl %al,%eax
  8032da:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8032dd:	75 19                	jne    8032f8 <realloc_block+0x212>
			if(buddy_address<check_address) check_address=buddy_address;
  8032df:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032e2:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8032e5:	73 06                	jae    8032ed <realloc_block+0x207>
  8032e7:	8b 45 d0             	mov    -0x30(%ebp),%eax
  8032ea:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8032ed:	ff 45 e8             	incl   -0x18(%ebp)
		}
		return va;
	}
	uint32 check_address=address;
	int check_level=cur->level;
	while(check_level<needed_level){
  8032f0:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032f3:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032f6:	7c b6                	jl     8032ae <realloc_block+0x1c8>
			check_level++;
		}
		else break;

	}
	if(check_level==needed_level){
  8032f8:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8032fb:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8032fe:	0f 85 56 01 00 00    	jne    80345a <realloc_block+0x374>
		check_address=address;
  803304:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  803307:	89 45 ec             	mov    %eax,-0x14(%ebp)
		check_level=cur->level;
  80330a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80330d:	8a 00                	mov    (%eax),%al
  80330f:	0f b6 c0             	movzbl %al,%eax
  803312:	89 45 e8             	mov    %eax,-0x18(%ebp)
		while(check_level<needed_level){
  803315:	e9 e4 00 00 00       	jmp    8033fe <realloc_block+0x318>
			uint32 buddy_address= (check_address^BLOCK_SIZE(check_level));
  80331a:	8b 45 e8             	mov    -0x18(%ebp),%eax
  80331d:	ba 01 00 00 00       	mov    $0x1,%edx
  803322:	88 c1                	mov    %al,%cl
  803324:	d3 e2                	shl    %cl,%edx
  803326:	89 d0                	mov    %edx,%eax
  803328:	33 45 ec             	xor    -0x14(%ebp),%eax
  80332b:	89 45 c8             	mov    %eax,-0x38(%ebp)
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
  80332e:	8b 45 c8             	mov    -0x38(%ebp),%eax
  803331:	89 45 c4             	mov    %eax,-0x3c(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  803334:	83 7d c4 00          	cmpl   $0x0,-0x3c(%ebp)
  803338:	75 17                	jne    803351 <realloc_block+0x26b>
  80333a:	83 ec 04             	sub    $0x4,%esp
  80333d:	68 93 40 80 00       	push   $0x804093
  803342:	68 ca 00 00 00       	push   $0xca
  803347:	68 7b 40 80 00       	push   $0x80407b
  80334c:	e8 67 d6 ff ff       	call   8009b8 <_panic>
  803351:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803354:	8b 40 02             	mov    0x2(%eax),%eax
  803357:	85 c0                	test   %eax,%eax
  803359:	74 11                	je     80336c <realloc_block+0x286>
  80335b:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80335e:	8b 40 02             	mov    0x2(%eax),%eax
  803361:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803364:	8b 52 06             	mov    0x6(%edx),%edx
  803367:	89 50 06             	mov    %edx,0x6(%eax)
  80336a:	eb 19                	jmp    803385 <realloc_block+0x29f>
  80336c:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  80336f:	8a 00                	mov    (%eax),%al
  803371:	0f b6 d0             	movzbl %al,%edx
  803374:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803377:	8b 40 06             	mov    0x6(%eax),%eax
  80337a:	c1 e2 04             	shl    $0x4,%edx
  80337d:	81 c2 64 50 80 00    	add    $0x805064,%edx
  803383:	89 02                	mov    %eax,(%edx)
  803385:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803388:	8b 40 06             	mov    0x6(%eax),%eax
  80338b:	85 c0                	test   %eax,%eax
  80338d:	74 11                	je     8033a0 <realloc_block+0x2ba>
  80338f:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  803392:	8b 40 06             	mov    0x6(%eax),%eax
  803395:	8b 55 c4             	mov    -0x3c(%ebp),%edx
  803398:	8b 52 02             	mov    0x2(%edx),%edx
  80339b:	89 50 02             	mov    %edx,0x2(%eax)
  80339e:	eb 19                	jmp    8033b9 <realloc_block+0x2d3>
  8033a0:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033a3:	8a 00                	mov    (%eax),%al
  8033a5:	0f b6 d0             	movzbl %al,%edx
  8033a8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033ab:	8b 40 02             	mov    0x2(%eax),%eax
  8033ae:	c1 e2 04             	shl    $0x4,%edx
  8033b1:	81 c2 60 50 80 00    	add    $0x805060,%edx
  8033b7:	89 02                	mov    %eax,(%edx)
  8033b9:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033bc:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  8033c3:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033c6:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  8033cd:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  8033d0:	8a 00                	mov    (%eax),%al
  8033d2:	0f b6 c0             	movzbl %al,%eax
  8033d5:	89 c2                	mov    %eax,%edx
  8033d7:	c1 e2 04             	shl    $0x4,%edx
  8033da:	81 c2 6c 50 80 00    	add    $0x80506c,%edx
  8033e0:	8b 12                	mov    (%edx),%edx
  8033e2:	4a                   	dec    %edx
  8033e3:	c1 e0 04             	shl    $0x4,%eax
  8033e6:	05 6c 50 80 00       	add    $0x80506c,%eax
  8033eb:	89 10                	mov    %edx,(%eax)
			if(buddy_address<check_address) check_address=buddy_address;
  8033ed:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8033f0:	3b 45 ec             	cmp    -0x14(%ebp),%eax
  8033f3:	73 06                	jae    8033fb <realloc_block+0x315>
  8033f5:	8b 45 c8             	mov    -0x38(%ebp),%eax
  8033f8:	89 45 ec             	mov    %eax,-0x14(%ebp)
			check_level++;
  8033fb:	ff 45 e8             	incl   -0x18(%ebp)

	}
	if(check_level==needed_level){
		check_address=address;
		check_level=cur->level;
		while(check_level<needed_level){
  8033fe:	8b 45 e8             	mov    -0x18(%ebp),%eax
  803401:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  803404:	0f 8c 10 ff ff ff    	jl     80331a <realloc_block+0x234>
			struct BlockMetaData *buddy=(struct BlockMetaData *)buddy_address;
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
			if(buddy_address<check_address) check_address=buddy_address;
			check_level++;
		}
		void *ret_address= (void *)(check_address+META_DATA_SIZE);
  80340a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80340d:	83 c0 0a             	add    $0xa,%eax
  803410:	89 45 c0             	mov    %eax,-0x40(%ebp)
		if(va!=ret_address) memmove(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803413:	8b 45 08             	mov    0x8(%ebp),%eax
  803416:	3b 45 c0             	cmp    -0x40(%ebp),%eax
  803419:	74 23                	je     80343e <realloc_block+0x358>
  80341b:	83 ec 0c             	sub    $0xc,%esp
  80341e:	ff 75 08             	pushl  0x8(%ebp)
  803421:	e8 bb f5 ff ff       	call   8029e1 <get_block_size>
  803426:	83 c4 10             	add    $0x10,%esp
  803429:	83 e8 0a             	sub    $0xa,%eax
  80342c:	83 ec 04             	sub    $0x4,%esp
  80342f:	50                   	push   %eax
  803430:	ff 75 08             	pushl  0x8(%ebp)
  803433:	ff 75 c0             	pushl  -0x40(%ebp)
  803436:	e8 2d e2 ff ff       	call   801668 <memmove>
  80343b:	83 c4 10             	add    $0x10,%esp
		struct BlockMetaData *final = (struct BlockMetaData *) check_address;
  80343e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  803441:	89 45 bc             	mov    %eax,-0x44(%ebp)
		final->level=needed_level;
  803444:	8b 45 f4             	mov    -0xc(%ebp),%eax
  803447:	88 c2                	mov    %al,%dl
  803449:	8b 45 bc             	mov    -0x44(%ebp),%eax
  80344c:	88 10                	mov    %dl,(%eax)
		final->is_free=0;
  80344e:	8b 45 bc             	mov    -0x44(%ebp),%eax
  803451:	c6 40 01 00          	movb   $0x0,0x1(%eax)
		return ret_address;
  803455:	8b 45 c0             	mov    -0x40(%ebp),%eax
  803458:	eb 52                	jmp    8034ac <realloc_block+0x3c6>
	}
	void *ret_address=alloc_block(newSize);
  80345a:	83 ec 0c             	sub    $0xc,%esp
  80345d:	ff 75 0c             	pushl  0xc(%ebp)
  803460:	e8 ac f5 ff ff       	call   802a11 <alloc_block>
  803465:	83 c4 10             	add    $0x10,%esp
  803468:	89 45 b8             	mov    %eax,-0x48(%ebp)
	if(ret_address!=NULL){
  80346b:	83 7d b8 00          	cmpl   $0x0,-0x48(%ebp)
  80346f:	74 36                	je     8034a7 <realloc_block+0x3c1>
		memcpy(ret_address,va,get_block_size(va)-META_DATA_SIZE);
  803471:	83 ec 0c             	sub    $0xc,%esp
  803474:	ff 75 08             	pushl  0x8(%ebp)
  803477:	e8 65 f5 ff ff       	call   8029e1 <get_block_size>
  80347c:	83 c4 10             	add    $0x10,%esp
  80347f:	83 e8 0a             	sub    $0xa,%eax
  803482:	83 ec 04             	sub    $0x4,%esp
  803485:	50                   	push   %eax
  803486:	ff 75 08             	pushl  0x8(%ebp)
  803489:	ff 75 b8             	pushl  -0x48(%ebp)
  80348c:	e8 5f e1 ff ff       	call   8015f0 <memcpy>
  803491:	83 c4 10             	add    $0x10,%esp
		free_block(va);
  803494:	83 ec 0c             	sub    $0xc,%esp
  803497:	ff 75 08             	pushl  0x8(%ebp)
  80349a:	e8 28 fa ff ff       	call   802ec7 <free_block>
  80349f:	83 c4 10             	add    $0x10,%esp
		return ret_address;
  8034a2:	8b 45 b8             	mov    -0x48(%ebp),%eax
  8034a5:	eb 05                	jmp    8034ac <realloc_block+0x3c6>
	}
	return NULL;
  8034a7:	b8 00 00 00 00       	mov    $0x0,%eax

}
  8034ac:	c9                   	leave  
  8034ad:	c3                   	ret    
  8034ae:	66 90                	xchg   %ax,%ax

008034b0 <__udivdi3>:
  8034b0:	55                   	push   %ebp
  8034b1:	57                   	push   %edi
  8034b2:	56                   	push   %esi
  8034b3:	53                   	push   %ebx
  8034b4:	83 ec 1c             	sub    $0x1c,%esp
  8034b7:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8034bb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8034bf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8034c3:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8034c7:	89 ca                	mov    %ecx,%edx
  8034c9:	89 f8                	mov    %edi,%eax
  8034cb:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8034cf:	85 f6                	test   %esi,%esi
  8034d1:	75 2d                	jne    803500 <__udivdi3+0x50>
  8034d3:	39 cf                	cmp    %ecx,%edi
  8034d5:	77 65                	ja     80353c <__udivdi3+0x8c>
  8034d7:	89 fd                	mov    %edi,%ebp
  8034d9:	85 ff                	test   %edi,%edi
  8034db:	75 0b                	jne    8034e8 <__udivdi3+0x38>
  8034dd:	b8 01 00 00 00       	mov    $0x1,%eax
  8034e2:	31 d2                	xor    %edx,%edx
  8034e4:	f7 f7                	div    %edi
  8034e6:	89 c5                	mov    %eax,%ebp
  8034e8:	31 d2                	xor    %edx,%edx
  8034ea:	89 c8                	mov    %ecx,%eax
  8034ec:	f7 f5                	div    %ebp
  8034ee:	89 c1                	mov    %eax,%ecx
  8034f0:	89 d8                	mov    %ebx,%eax
  8034f2:	f7 f5                	div    %ebp
  8034f4:	89 cf                	mov    %ecx,%edi
  8034f6:	89 fa                	mov    %edi,%edx
  8034f8:	83 c4 1c             	add    $0x1c,%esp
  8034fb:	5b                   	pop    %ebx
  8034fc:	5e                   	pop    %esi
  8034fd:	5f                   	pop    %edi
  8034fe:	5d                   	pop    %ebp
  8034ff:	c3                   	ret    
  803500:	39 ce                	cmp    %ecx,%esi
  803502:	77 28                	ja     80352c <__udivdi3+0x7c>
  803504:	0f bd fe             	bsr    %esi,%edi
  803507:	83 f7 1f             	xor    $0x1f,%edi
  80350a:	75 40                	jne    80354c <__udivdi3+0x9c>
  80350c:	39 ce                	cmp    %ecx,%esi
  80350e:	72 0a                	jb     80351a <__udivdi3+0x6a>
  803510:	3b 44 24 08          	cmp    0x8(%esp),%eax
  803514:	0f 87 9e 00 00 00    	ja     8035b8 <__udivdi3+0x108>
  80351a:	b8 01 00 00 00       	mov    $0x1,%eax
  80351f:	89 fa                	mov    %edi,%edx
  803521:	83 c4 1c             	add    $0x1c,%esp
  803524:	5b                   	pop    %ebx
  803525:	5e                   	pop    %esi
  803526:	5f                   	pop    %edi
  803527:	5d                   	pop    %ebp
  803528:	c3                   	ret    
  803529:	8d 76 00             	lea    0x0(%esi),%esi
  80352c:	31 ff                	xor    %edi,%edi
  80352e:	31 c0                	xor    %eax,%eax
  803530:	89 fa                	mov    %edi,%edx
  803532:	83 c4 1c             	add    $0x1c,%esp
  803535:	5b                   	pop    %ebx
  803536:	5e                   	pop    %esi
  803537:	5f                   	pop    %edi
  803538:	5d                   	pop    %ebp
  803539:	c3                   	ret    
  80353a:	66 90                	xchg   %ax,%ax
  80353c:	89 d8                	mov    %ebx,%eax
  80353e:	f7 f7                	div    %edi
  803540:	31 ff                	xor    %edi,%edi
  803542:	89 fa                	mov    %edi,%edx
  803544:	83 c4 1c             	add    $0x1c,%esp
  803547:	5b                   	pop    %ebx
  803548:	5e                   	pop    %esi
  803549:	5f                   	pop    %edi
  80354a:	5d                   	pop    %ebp
  80354b:	c3                   	ret    
  80354c:	bd 20 00 00 00       	mov    $0x20,%ebp
  803551:	89 eb                	mov    %ebp,%ebx
  803553:	29 fb                	sub    %edi,%ebx
  803555:	89 f9                	mov    %edi,%ecx
  803557:	d3 e6                	shl    %cl,%esi
  803559:	89 c5                	mov    %eax,%ebp
  80355b:	88 d9                	mov    %bl,%cl
  80355d:	d3 ed                	shr    %cl,%ebp
  80355f:	89 e9                	mov    %ebp,%ecx
  803561:	09 f1                	or     %esi,%ecx
  803563:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  803567:	89 f9                	mov    %edi,%ecx
  803569:	d3 e0                	shl    %cl,%eax
  80356b:	89 c5                	mov    %eax,%ebp
  80356d:	89 d6                	mov    %edx,%esi
  80356f:	88 d9                	mov    %bl,%cl
  803571:	d3 ee                	shr    %cl,%esi
  803573:	89 f9                	mov    %edi,%ecx
  803575:	d3 e2                	shl    %cl,%edx
  803577:	8b 44 24 08          	mov    0x8(%esp),%eax
  80357b:	88 d9                	mov    %bl,%cl
  80357d:	d3 e8                	shr    %cl,%eax
  80357f:	09 c2                	or     %eax,%edx
  803581:	89 d0                	mov    %edx,%eax
  803583:	89 f2                	mov    %esi,%edx
  803585:	f7 74 24 0c          	divl   0xc(%esp)
  803589:	89 d6                	mov    %edx,%esi
  80358b:	89 c3                	mov    %eax,%ebx
  80358d:	f7 e5                	mul    %ebp
  80358f:	39 d6                	cmp    %edx,%esi
  803591:	72 19                	jb     8035ac <__udivdi3+0xfc>
  803593:	74 0b                	je     8035a0 <__udivdi3+0xf0>
  803595:	89 d8                	mov    %ebx,%eax
  803597:	31 ff                	xor    %edi,%edi
  803599:	e9 58 ff ff ff       	jmp    8034f6 <__udivdi3+0x46>
  80359e:	66 90                	xchg   %ax,%ax
  8035a0:	8b 54 24 08          	mov    0x8(%esp),%edx
  8035a4:	89 f9                	mov    %edi,%ecx
  8035a6:	d3 e2                	shl    %cl,%edx
  8035a8:	39 c2                	cmp    %eax,%edx
  8035aa:	73 e9                	jae    803595 <__udivdi3+0xe5>
  8035ac:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8035af:	31 ff                	xor    %edi,%edi
  8035b1:	e9 40 ff ff ff       	jmp    8034f6 <__udivdi3+0x46>
  8035b6:	66 90                	xchg   %ax,%ax
  8035b8:	31 c0                	xor    %eax,%eax
  8035ba:	e9 37 ff ff ff       	jmp    8034f6 <__udivdi3+0x46>
  8035bf:	90                   	nop

008035c0 <__umoddi3>:
  8035c0:	55                   	push   %ebp
  8035c1:	57                   	push   %edi
  8035c2:	56                   	push   %esi
  8035c3:	53                   	push   %ebx
  8035c4:	83 ec 1c             	sub    $0x1c,%esp
  8035c7:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8035cb:	8b 74 24 34          	mov    0x34(%esp),%esi
  8035cf:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8035d3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8035d7:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8035db:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8035df:	89 f3                	mov    %esi,%ebx
  8035e1:	89 fa                	mov    %edi,%edx
  8035e3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8035e7:	89 34 24             	mov    %esi,(%esp)
  8035ea:	85 c0                	test   %eax,%eax
  8035ec:	75 1a                	jne    803608 <__umoddi3+0x48>
  8035ee:	39 f7                	cmp    %esi,%edi
  8035f0:	0f 86 a2 00 00 00    	jbe    803698 <__umoddi3+0xd8>
  8035f6:	89 c8                	mov    %ecx,%eax
  8035f8:	89 f2                	mov    %esi,%edx
  8035fa:	f7 f7                	div    %edi
  8035fc:	89 d0                	mov    %edx,%eax
  8035fe:	31 d2                	xor    %edx,%edx
  803600:	83 c4 1c             	add    $0x1c,%esp
  803603:	5b                   	pop    %ebx
  803604:	5e                   	pop    %esi
  803605:	5f                   	pop    %edi
  803606:	5d                   	pop    %ebp
  803607:	c3                   	ret    
  803608:	39 f0                	cmp    %esi,%eax
  80360a:	0f 87 ac 00 00 00    	ja     8036bc <__umoddi3+0xfc>
  803610:	0f bd e8             	bsr    %eax,%ebp
  803613:	83 f5 1f             	xor    $0x1f,%ebp
  803616:	0f 84 ac 00 00 00    	je     8036c8 <__umoddi3+0x108>
  80361c:	bf 20 00 00 00       	mov    $0x20,%edi
  803621:	29 ef                	sub    %ebp,%edi
  803623:	89 fe                	mov    %edi,%esi
  803625:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  803629:	89 e9                	mov    %ebp,%ecx
  80362b:	d3 e0                	shl    %cl,%eax
  80362d:	89 d7                	mov    %edx,%edi
  80362f:	89 f1                	mov    %esi,%ecx
  803631:	d3 ef                	shr    %cl,%edi
  803633:	09 c7                	or     %eax,%edi
  803635:	89 e9                	mov    %ebp,%ecx
  803637:	d3 e2                	shl    %cl,%edx
  803639:	89 14 24             	mov    %edx,(%esp)
  80363c:	89 d8                	mov    %ebx,%eax
  80363e:	d3 e0                	shl    %cl,%eax
  803640:	89 c2                	mov    %eax,%edx
  803642:	8b 44 24 08          	mov    0x8(%esp),%eax
  803646:	d3 e0                	shl    %cl,%eax
  803648:	89 44 24 04          	mov    %eax,0x4(%esp)
  80364c:	8b 44 24 08          	mov    0x8(%esp),%eax
  803650:	89 f1                	mov    %esi,%ecx
  803652:	d3 e8                	shr    %cl,%eax
  803654:	09 d0                	or     %edx,%eax
  803656:	d3 eb                	shr    %cl,%ebx
  803658:	89 da                	mov    %ebx,%edx
  80365a:	f7 f7                	div    %edi
  80365c:	89 d3                	mov    %edx,%ebx
  80365e:	f7 24 24             	mull   (%esp)
  803661:	89 c6                	mov    %eax,%esi
  803663:	89 d1                	mov    %edx,%ecx
  803665:	39 d3                	cmp    %edx,%ebx
  803667:	0f 82 87 00 00 00    	jb     8036f4 <__umoddi3+0x134>
  80366d:	0f 84 91 00 00 00    	je     803704 <__umoddi3+0x144>
  803673:	8b 54 24 04          	mov    0x4(%esp),%edx
  803677:	29 f2                	sub    %esi,%edx
  803679:	19 cb                	sbb    %ecx,%ebx
  80367b:	89 d8                	mov    %ebx,%eax
  80367d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803681:	d3 e0                	shl    %cl,%eax
  803683:	89 e9                	mov    %ebp,%ecx
  803685:	d3 ea                	shr    %cl,%edx
  803687:	09 d0                	or     %edx,%eax
  803689:	89 e9                	mov    %ebp,%ecx
  80368b:	d3 eb                	shr    %cl,%ebx
  80368d:	89 da                	mov    %ebx,%edx
  80368f:	83 c4 1c             	add    $0x1c,%esp
  803692:	5b                   	pop    %ebx
  803693:	5e                   	pop    %esi
  803694:	5f                   	pop    %edi
  803695:	5d                   	pop    %ebp
  803696:	c3                   	ret    
  803697:	90                   	nop
  803698:	89 fd                	mov    %edi,%ebp
  80369a:	85 ff                	test   %edi,%edi
  80369c:	75 0b                	jne    8036a9 <__umoddi3+0xe9>
  80369e:	b8 01 00 00 00       	mov    $0x1,%eax
  8036a3:	31 d2                	xor    %edx,%edx
  8036a5:	f7 f7                	div    %edi
  8036a7:	89 c5                	mov    %eax,%ebp
  8036a9:	89 f0                	mov    %esi,%eax
  8036ab:	31 d2                	xor    %edx,%edx
  8036ad:	f7 f5                	div    %ebp
  8036af:	89 c8                	mov    %ecx,%eax
  8036b1:	f7 f5                	div    %ebp
  8036b3:	89 d0                	mov    %edx,%eax
  8036b5:	e9 44 ff ff ff       	jmp    8035fe <__umoddi3+0x3e>
  8036ba:	66 90                	xchg   %ax,%ax
  8036bc:	89 c8                	mov    %ecx,%eax
  8036be:	89 f2                	mov    %esi,%edx
  8036c0:	83 c4 1c             	add    $0x1c,%esp
  8036c3:	5b                   	pop    %ebx
  8036c4:	5e                   	pop    %esi
  8036c5:	5f                   	pop    %edi
  8036c6:	5d                   	pop    %ebp
  8036c7:	c3                   	ret    
  8036c8:	3b 04 24             	cmp    (%esp),%eax
  8036cb:	72 06                	jb     8036d3 <__umoddi3+0x113>
  8036cd:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8036d1:	77 0f                	ja     8036e2 <__umoddi3+0x122>
  8036d3:	89 f2                	mov    %esi,%edx
  8036d5:	29 f9                	sub    %edi,%ecx
  8036d7:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8036db:	89 14 24             	mov    %edx,(%esp)
  8036de:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8036e2:	8b 44 24 04          	mov    0x4(%esp),%eax
  8036e6:	8b 14 24             	mov    (%esp),%edx
  8036e9:	83 c4 1c             	add    $0x1c,%esp
  8036ec:	5b                   	pop    %ebx
  8036ed:	5e                   	pop    %esi
  8036ee:	5f                   	pop    %edi
  8036ef:	5d                   	pop    %ebp
  8036f0:	c3                   	ret    
  8036f1:	8d 76 00             	lea    0x0(%esi),%esi
  8036f4:	2b 04 24             	sub    (%esp),%eax
  8036f7:	19 fa                	sbb    %edi,%edx
  8036f9:	89 d1                	mov    %edx,%ecx
  8036fb:	89 c6                	mov    %eax,%esi
  8036fd:	e9 71 ff ff ff       	jmp    803673 <__umoddi3+0xb3>
  803702:	66 90                	xchg   %ax,%ax
  803704:	39 44 24 04          	cmp    %eax,0x4(%esp)
  803708:	72 ea                	jb     8036f4 <__umoddi3+0x134>
  80370a:	89 d9                	mov    %ebx,%ecx
  80370c:	e9 62 ff ff ff       	jmp    803673 <__umoddi3+0xb3>
