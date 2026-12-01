
obj/user/sc_ms_static:     file format elf32-i386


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
  800031:	e8 db 06 00 00       	call   800711 <libmain>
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
  80004b:	e8 44 1b 00 00       	call   801b94 <sys_lock_cons>

		cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 00 23 80 00       	push   $0x802300
  800058:	e8 e3 0b 00 00       	call   800c40 <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 02 23 80 00       	push   $0x802302
  800068:	e8 d3 0b 00 00       	call   800c40 <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 18 23 80 00       	push   $0x802318
  800078:	e8 c3 0b 00 00       	call   800c40 <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 02 23 80 00       	push   $0x802302
  800088:	e8 b3 0b 00 00       	call   800c40 <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 00 23 80 00       	push   $0x802300
  800098:	e8 a3 0b 00 00       	call   800c40 <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
		int NumOfElements = 50000;
  8000a0:	c7 45 ec 50 c3 00 00 	movl   $0xc350,-0x14(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000a7:	83 ec 08             	sub    $0x8,%esp
  8000aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8000ad:	68 30 23 80 00       	push   $0x802330
  8000b2:	e8 89 0b 00 00       	call   800c40 <cprintf>
  8000b7:	83 c4 10             	add    $0x10,%esp

		cprintf("Chose the initialization method:\n") ;
  8000ba:	83 ec 0c             	sub    $0xc,%esp
  8000bd:	68 54 23 80 00       	push   $0x802354
  8000c2:	e8 79 0b 00 00       	call   800c40 <cprintf>
  8000c7:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000ca:	83 ec 0c             	sub    $0xc,%esp
  8000cd:	68 76 23 80 00       	push   $0x802376
  8000d2:	e8 69 0b 00 00       	call   800c40 <cprintf>
  8000d7:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000da:	83 ec 0c             	sub    $0xc,%esp
  8000dd:	68 84 23 80 00       	push   $0x802384
  8000e2:	e8 59 0b 00 00       	call   800c40 <cprintf>
  8000e7:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000ea:	83 ec 0c             	sub    $0xc,%esp
  8000ed:	68 93 23 80 00       	push   $0x802393
  8000f2:	e8 49 0b 00 00       	call   800c40 <cprintf>
  8000f7:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000fa:	83 ec 0c             	sub    $0xc,%esp
  8000fd:	68 a3 23 80 00       	push   $0x8023a3
  800102:	e8 39 0b 00 00       	call   800c40 <cprintf>
  800107:	83 c4 10             	add    $0x10,%esp
			Chose = 'c' ;
  80010a:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
			cputchar(Chose);
  80010e:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800112:	83 ec 0c             	sub    $0xc,%esp
  800115:	50                   	push   %eax
  800116:	e8 b4 05 00 00       	call   8006cf <cputchar>
  80011b:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  80011e:	83 ec 0c             	sub    $0xc,%esp
  800121:	6a 0a                	push   $0xa
  800123:	e8 a7 05 00 00       	call   8006cf <cputchar>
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
  80013d:	e8 6c 1a 00 00       	call   801bae <sys_unlock_cons>

		//int *Elements = malloc(sizeof(int) * NumOfElements) ;
		int *Elements = __Elements;
  800142:	c7 45 e8 c0 c1 70 04 	movl   $0x470c1c0,-0x18(%ebp)
		int  i ;
		switch (Chose)
  800149:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80014d:	83 f8 62             	cmp    $0x62,%eax
  800150:	74 1d                	je     80016f <_main+0x137>
  800152:	83 f8 63             	cmp    $0x63,%eax
  800155:	74 2b                	je     800182 <_main+0x14a>
  800157:	83 f8 61             	cmp    $0x61,%eax
  80015a:	75 39                	jne    800195 <_main+0x15d>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  80015c:	83 ec 08             	sub    $0x8,%esp
  80015f:	ff 75 ec             	pushl  -0x14(%ebp)
  800162:	ff 75 e8             	pushl  -0x18(%ebp)
  800165:	e8 e7 01 00 00       	call   800351 <InitializeAscending>
  80016a:	83 c4 10             	add    $0x10,%esp
			break ;
  80016d:	eb 37                	jmp    8001a6 <_main+0x16e>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  80016f:	83 ec 08             	sub    $0x8,%esp
  800172:	ff 75 ec             	pushl  -0x14(%ebp)
  800175:	ff 75 e8             	pushl  -0x18(%ebp)
  800178:	e8 05 02 00 00       	call   800382 <InitializeIdentical>
  80017d:	83 c4 10             	add    $0x10,%esp
			break ;
  800180:	eb 24                	jmp    8001a6 <_main+0x16e>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800182:	83 ec 08             	sub    $0x8,%esp
  800185:	ff 75 ec             	pushl  -0x14(%ebp)
  800188:	ff 75 e8             	pushl  -0x18(%ebp)
  80018b:	e8 27 02 00 00       	call   8003b7 <InitializeSemiRandom>
  800190:	83 c4 10             	add    $0x10,%esp
			break ;
  800193:	eb 11                	jmp    8001a6 <_main+0x16e>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  800195:	83 ec 08             	sub    $0x8,%esp
  800198:	ff 75 ec             	pushl  -0x14(%ebp)
  80019b:	ff 75 e8             	pushl  -0x18(%ebp)
  80019e:	e8 14 02 00 00       	call   8003b7 <InitializeSemiRandom>
  8001a3:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001a6:	83 ec 04             	sub    $0x4,%esp
  8001a9:	ff 75 ec             	pushl  -0x14(%ebp)
  8001ac:	6a 01                	push   $0x1
  8001ae:	ff 75 e8             	pushl  -0x18(%ebp)
  8001b1:	e8 e0 02 00 00       	call   800496 <MSort>
  8001b6:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001b9:	e8 d6 19 00 00       	call   801b94 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001be:	83 ec 0c             	sub    $0xc,%esp
  8001c1:	68 ac 23 80 00       	push   $0x8023ac
  8001c6:	e8 75 0a 00 00       	call   800c40 <cprintf>
  8001cb:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001ce:	e8 db 19 00 00       	call   801bae <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001d3:	83 ec 08             	sub    $0x8,%esp
  8001d6:	ff 75 ec             	pushl  -0x14(%ebp)
  8001d9:	ff 75 e8             	pushl  -0x18(%ebp)
  8001dc:	e8 c6 00 00 00       	call   8002a7 <CheckSorted>
  8001e1:	83 c4 10             	add    $0x10,%esp
  8001e4:	89 45 e4             	mov    %eax,-0x1c(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001e7:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8001eb:	75 14                	jne    800201 <_main+0x1c9>
  8001ed:	83 ec 04             	sub    $0x4,%esp
  8001f0:	68 e0 23 80 00       	push   $0x8023e0
  8001f5:	6a 51                	push   $0x51
  8001f7:	68 02 24 80 00       	push   $0x802402
  8001fc:	e8 71 07 00 00       	call   800972 <_panic>
		else
		{
			sys_lock_cons();
  800201:	e8 8e 19 00 00       	call   801b94 <sys_lock_cons>
			cprintf("===============================================\n") ;
  800206:	83 ec 0c             	sub    $0xc,%esp
  800209:	68 18 24 80 00       	push   $0x802418
  80020e:	e8 2d 0a 00 00       	call   800c40 <cprintf>
  800213:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  800216:	83 ec 0c             	sub    $0xc,%esp
  800219:	68 4c 24 80 00       	push   $0x80244c
  80021e:	e8 1d 0a 00 00       	call   800c40 <cprintf>
  800223:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  800226:	83 ec 0c             	sub    $0xc,%esp
  800229:	68 80 24 80 00       	push   $0x802480
  80022e:	e8 0d 0a 00 00       	call   800c40 <cprintf>
  800233:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  800236:	e8 73 19 00 00       	call   801bae <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  80023b:	e8 54 19 00 00       	call   801b94 <sys_lock_cons>
		Chose = 0 ;
  800240:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
		while (Chose != 'y' && Chose != 'n')
  800244:	eb 3e                	jmp    800284 <_main+0x24c>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  800246:	83 ec 0c             	sub    $0xc,%esp
  800249:	68 b2 24 80 00       	push   $0x8024b2
  80024e:	e8 ed 09 00 00       	call   800c40 <cprintf>
  800253:	83 c4 10             	add    $0x10,%esp
			Chose = 'n' ;
  800256:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
			cputchar(Chose);
  80025a:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  80025e:	83 ec 0c             	sub    $0xc,%esp
  800261:	50                   	push   %eax
  800262:	e8 68 04 00 00       	call   8006cf <cputchar>
  800267:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  80026a:	83 ec 0c             	sub    $0xc,%esp
  80026d:	6a 0a                	push   $0xa
  80026f:	e8 5b 04 00 00       	call   8006cf <cputchar>
  800274:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800277:	83 ec 0c             	sub    $0xc,%esp
  80027a:	6a 0a                	push   $0xa
  80027c:	e8 4e 04 00 00       	call   8006cf <cputchar>
  800281:	83 c4 10             	add    $0x10,%esp

		//free(Elements) ;

		sys_lock_cons();
		Chose = 0 ;
		while (Chose != 'y' && Chose != 'n')
  800284:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  800288:	74 06                	je     800290 <_main+0x258>
  80028a:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  80028e:	75 b6                	jne    800246 <_main+0x20e>
			Chose = 'n' ;
			cputchar(Chose);
			cputchar('\n');
			cputchar('\n');
		}
		sys_unlock_cons();
  800290:	e8 19 19 00 00       	call   801bae <sys_unlock_cons>

	} while (Chose == 'y');
  800295:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  800299:	0f 84 a9 fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  80029f:	e8 70 1c 00 00       	call   801f14 <inctst>

}
  8002a4:	90                   	nop
  8002a5:	c9                   	leave  
  8002a6:	c3                   	ret    

008002a7 <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002a7:	55                   	push   %ebp
  8002a8:	89 e5                	mov    %esp,%ebp
  8002aa:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8002ad:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002b4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8002bb:	eb 33                	jmp    8002f0 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8002bd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002c0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ca:	01 d0                	add    %edx,%eax
  8002cc:	8b 10                	mov    (%eax),%edx
  8002ce:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002d1:	40                   	inc    %eax
  8002d2:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8002dc:	01 c8                	add    %ecx,%eax
  8002de:	8b 00                	mov    (%eax),%eax
  8002e0:	39 c2                	cmp    %eax,%edx
  8002e2:	7e 09                	jle    8002ed <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8002e4:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8002eb:	eb 0c                	jmp    8002f9 <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002ed:	ff 45 f8             	incl   -0x8(%ebp)
  8002f0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8002f3:	48                   	dec    %eax
  8002f4:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8002f7:	7f c4                	jg     8002bd <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  8002f9:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8002fc:	c9                   	leave  
  8002fd:	c3                   	ret    

008002fe <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  8002fe:	55                   	push   %ebp
  8002ff:	89 e5                	mov    %esp,%ebp
  800301:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800304:	8b 45 0c             	mov    0xc(%ebp),%eax
  800307:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80030e:	8b 45 08             	mov    0x8(%ebp),%eax
  800311:	01 d0                	add    %edx,%eax
  800313:	8b 00                	mov    (%eax),%eax
  800315:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  800318:	8b 45 0c             	mov    0xc(%ebp),%eax
  80031b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800322:	8b 45 08             	mov    0x8(%ebp),%eax
  800325:	01 c2                	add    %eax,%edx
  800327:	8b 45 10             	mov    0x10(%ebp),%eax
  80032a:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800331:	8b 45 08             	mov    0x8(%ebp),%eax
  800334:	01 c8                	add    %ecx,%eax
  800336:	8b 00                	mov    (%eax),%eax
  800338:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  80033a:	8b 45 10             	mov    0x10(%ebp),%eax
  80033d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800344:	8b 45 08             	mov    0x8(%ebp),%eax
  800347:	01 c2                	add    %eax,%edx
  800349:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80034c:	89 02                	mov    %eax,(%edx)
}
  80034e:	90                   	nop
  80034f:	c9                   	leave  
  800350:	c3                   	ret    

00800351 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800351:	55                   	push   %ebp
  800352:	89 e5                	mov    %esp,%ebp
  800354:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800357:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80035e:	eb 17                	jmp    800377 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  800360:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800363:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80036a:	8b 45 08             	mov    0x8(%ebp),%eax
  80036d:	01 c2                	add    %eax,%edx
  80036f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800372:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800374:	ff 45 fc             	incl   -0x4(%ebp)
  800377:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80037a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80037d:	7c e1                	jl     800360 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  80037f:	90                   	nop
  800380:	c9                   	leave  
  800381:	c3                   	ret    

00800382 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800382:	55                   	push   %ebp
  800383:	89 e5                	mov    %esp,%ebp
  800385:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800388:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80038f:	eb 1b                	jmp    8003ac <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  800391:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800394:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80039b:	8b 45 08             	mov    0x8(%ebp),%eax
  80039e:	01 c2                	add    %eax,%edx
  8003a0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003a3:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003a6:	48                   	dec    %eax
  8003a7:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003a9:	ff 45 fc             	incl   -0x4(%ebp)
  8003ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003af:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003b2:	7c dd                	jl     800391 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8003b4:	90                   	nop
  8003b5:	c9                   	leave  
  8003b6:	c3                   	ret    

008003b7 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8003b7:	55                   	push   %ebp
  8003b8:	89 e5                	mov    %esp,%ebp
  8003ba:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8003bd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003c0:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8003c5:	f7 e9                	imul   %ecx
  8003c7:	c1 f9 1f             	sar    $0x1f,%ecx
  8003ca:	89 d0                	mov    %edx,%eax
  8003cc:	29 c8                	sub    %ecx,%eax
  8003ce:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8003d1:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8003d5:	75 07                	jne    8003de <InitializeSemiRandom+0x27>
			Repetition = 3;
  8003d7:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8003de:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003e5:	eb 1e                	jmp    800405 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8003e7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003ea:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8003f4:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8003f7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003fa:	99                   	cltd   
  8003fb:	f7 7d f8             	idivl  -0x8(%ebp)
  8003fe:	89 d0                	mov    %edx,%eax
  800400:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800402:	ff 45 fc             	incl   -0x4(%ebp)
  800405:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800408:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80040b:	7c da                	jl     8003e7 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80040d:	90                   	nop
  80040e:	c9                   	leave  
  80040f:	c3                   	ret    

00800410 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800410:	55                   	push   %ebp
  800411:	89 e5                	mov    %esp,%ebp
  800413:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800416:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80041d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800424:	eb 42                	jmp    800468 <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800426:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800429:	99                   	cltd   
  80042a:	f7 7d f0             	idivl  -0x10(%ebp)
  80042d:	89 d0                	mov    %edx,%eax
  80042f:	85 c0                	test   %eax,%eax
  800431:	75 10                	jne    800443 <PrintElements+0x33>
			cprintf("\n");
  800433:	83 ec 0c             	sub    $0xc,%esp
  800436:	68 00 23 80 00       	push   $0x802300
  80043b:	e8 00 08 00 00       	call   800c40 <cprintf>
  800440:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800443:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800446:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80044d:	8b 45 08             	mov    0x8(%ebp),%eax
  800450:	01 d0                	add    %edx,%eax
  800452:	8b 00                	mov    (%eax),%eax
  800454:	83 ec 08             	sub    $0x8,%esp
  800457:	50                   	push   %eax
  800458:	68 d0 24 80 00       	push   $0x8024d0
  80045d:	e8 de 07 00 00       	call   800c40 <cprintf>
  800462:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800465:	ff 45 f4             	incl   -0xc(%ebp)
  800468:	8b 45 0c             	mov    0xc(%ebp),%eax
  80046b:	48                   	dec    %eax
  80046c:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80046f:	7f b5                	jg     800426 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800471:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800474:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80047b:	8b 45 08             	mov    0x8(%ebp),%eax
  80047e:	01 d0                	add    %edx,%eax
  800480:	8b 00                	mov    (%eax),%eax
  800482:	83 ec 08             	sub    $0x8,%esp
  800485:	50                   	push   %eax
  800486:	68 d5 24 80 00       	push   $0x8024d5
  80048b:	e8 b0 07 00 00       	call   800c40 <cprintf>
  800490:	83 c4 10             	add    $0x10,%esp

}
  800493:	90                   	nop
  800494:	c9                   	leave  
  800495:	c3                   	ret    

00800496 <MSort>:


void MSort(int* A, int p, int r)
{
  800496:	55                   	push   %ebp
  800497:	89 e5                	mov    %esp,%ebp
  800499:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  80049c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80049f:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004a2:	7d 54                	jge    8004f8 <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004a4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004a7:	8b 45 10             	mov    0x10(%ebp),%eax
  8004aa:	01 d0                	add    %edx,%eax
  8004ac:	89 c2                	mov    %eax,%edx
  8004ae:	c1 ea 1f             	shr    $0x1f,%edx
  8004b1:	01 d0                	add    %edx,%eax
  8004b3:	d1 f8                	sar    %eax
  8004b5:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  8004b8:	83 ec 04             	sub    $0x4,%esp
  8004bb:	ff 75 f4             	pushl  -0xc(%ebp)
  8004be:	ff 75 0c             	pushl  0xc(%ebp)
  8004c1:	ff 75 08             	pushl  0x8(%ebp)
  8004c4:	e8 cd ff ff ff       	call   800496 <MSort>
  8004c9:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  8004cc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004cf:	40                   	inc    %eax
  8004d0:	83 ec 04             	sub    $0x4,%esp
  8004d3:	ff 75 10             	pushl  0x10(%ebp)
  8004d6:	50                   	push   %eax
  8004d7:	ff 75 08             	pushl  0x8(%ebp)
  8004da:	e8 b7 ff ff ff       	call   800496 <MSort>
  8004df:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  8004e2:	ff 75 10             	pushl  0x10(%ebp)
  8004e5:	ff 75 f4             	pushl  -0xc(%ebp)
  8004e8:	ff 75 0c             	pushl  0xc(%ebp)
  8004eb:	ff 75 08             	pushl  0x8(%ebp)
  8004ee:	e8 08 00 00 00       	call   8004fb <Merge>
  8004f3:	83 c4 10             	add    $0x10,%esp
  8004f6:	eb 01                	jmp    8004f9 <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  8004f8:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  8004f9:	c9                   	leave  
  8004fa:	c3                   	ret    

008004fb <Merge>:

void Merge(int* A, int p, int q, int r)
{
  8004fb:	55                   	push   %ebp
  8004fc:	89 e5                	mov    %esp,%ebp
  8004fe:	83 ec 30             	sub    $0x30,%esp
	int leftCapacity = q - p + 1;
  800501:	8b 45 10             	mov    0x10(%ebp),%eax
  800504:	2b 45 0c             	sub    0xc(%ebp),%eax
  800507:	40                   	inc    %eax
  800508:	89 45 e8             	mov    %eax,-0x18(%ebp)

	int rightCapacity = r - q;
  80050b:	8b 45 14             	mov    0x14(%ebp),%eax
  80050e:	2b 45 10             	sub    0x10(%ebp),%eax
  800511:	89 45 e4             	mov    %eax,-0x1c(%ebp)

	int leftIndex = 0;
  800514:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)

	int rightIndex = 0;
  80051b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	//int* Left = malloc(sizeof(int) * leftCapacity);
	int* Left = __Left ;
  800522:	c7 45 e0 40 30 80 00 	movl   $0x803040,-0x20(%ebp)
	int* Right = __Right;
  800529:	c7 45 dc c0 51 41 08 	movl   $0x84151c0,-0x24(%ebp)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800530:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800537:	eb 2f                	jmp    800568 <Merge+0x6d>
	{
		Left[i] = A[p + i - 1];
  800539:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80053c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800543:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800546:	01 c2                	add    %eax,%edx
  800548:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  80054b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80054e:	01 c8                	add    %ecx,%eax
  800550:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800555:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80055c:	8b 45 08             	mov    0x8(%ebp),%eax
  80055f:	01 c8                	add    %ecx,%eax
  800561:	8b 00                	mov    (%eax),%eax
  800563:	89 02                	mov    %eax,(%edx)

	//	int Left[5000] ;
	//	int Right[5000] ;

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800565:	ff 45 f4             	incl   -0xc(%ebp)
  800568:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80056b:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80056e:	7c c9                	jl     800539 <Merge+0x3e>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  800570:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800577:	eb 2a                	jmp    8005a3 <Merge+0xa8>
	{
		Right[j] = A[q + j];
  800579:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80057c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800583:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800586:	01 c2                	add    %eax,%edx
  800588:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80058b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80058e:	01 c8                	add    %ecx,%eax
  800590:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800597:	8b 45 08             	mov    0x8(%ebp),%eax
  80059a:	01 c8                	add    %ecx,%eax
  80059c:	8b 00                	mov    (%eax),%eax
  80059e:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005a0:	ff 45 f0             	incl   -0x10(%ebp)
  8005a3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005a6:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005a9:	7c ce                	jl     800579 <Merge+0x7e>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8005ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005ae:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8005b1:	e9 0a 01 00 00       	jmp    8006c0 <Merge+0x1c5>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  8005b6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8005b9:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  8005bc:	0f 8d 95 00 00 00    	jge    800657 <Merge+0x15c>
  8005c2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8005c5:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  8005c8:	0f 8d 89 00 00 00    	jge    800657 <Merge+0x15c>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8005ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8005d1:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005d8:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8005db:	01 d0                	add    %edx,%eax
  8005dd:	8b 10                	mov    (%eax),%edx
  8005df:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8005e2:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005e9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8005ec:	01 c8                	add    %ecx,%eax
  8005ee:	8b 00                	mov    (%eax),%eax
  8005f0:	39 c2                	cmp    %eax,%edx
  8005f2:	7d 33                	jge    800627 <Merge+0x12c>
			{
				A[k - 1] = Left[leftIndex++];
  8005f4:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8005f7:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8005fc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800603:	8b 45 08             	mov    0x8(%ebp),%eax
  800606:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800609:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80060c:	8d 50 01             	lea    0x1(%eax),%edx
  80060f:	89 55 fc             	mov    %edx,-0x4(%ebp)
  800612:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800619:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80061c:	01 d0                	add    %edx,%eax
  80061e:	8b 00                	mov    (%eax),%eax
  800620:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800622:	e9 96 00 00 00       	jmp    8006bd <Merge+0x1c2>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  800627:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80062a:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80062f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800636:	8b 45 08             	mov    0x8(%ebp),%eax
  800639:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80063c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80063f:	8d 50 01             	lea    0x1(%eax),%edx
  800642:	89 55 f8             	mov    %edx,-0x8(%ebp)
  800645:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80064c:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80064f:	01 d0                	add    %edx,%eax
  800651:	8b 00                	mov    (%eax),%eax
  800653:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800655:	eb 66                	jmp    8006bd <Merge+0x1c2>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  800657:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80065a:	3b 45 e8             	cmp    -0x18(%ebp),%eax
  80065d:	7d 30                	jge    80068f <Merge+0x194>
		{
			A[k - 1] = Left[leftIndex++];
  80065f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800662:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800667:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80066e:	8b 45 08             	mov    0x8(%ebp),%eax
  800671:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800674:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800677:	8d 50 01             	lea    0x1(%eax),%edx
  80067a:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80067d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800684:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800687:	01 d0                	add    %edx,%eax
  800689:	8b 00                	mov    (%eax),%eax
  80068b:	89 01                	mov    %eax,(%ecx)
  80068d:	eb 2e                	jmp    8006bd <Merge+0x1c2>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  80068f:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800692:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800697:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80069e:	8b 45 08             	mov    0x8(%ebp),%eax
  8006a1:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006a4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8006a7:	8d 50 01             	lea    0x1(%eax),%edx
  8006aa:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8006ad:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006b4:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8006b7:	01 d0                	add    %edx,%eax
  8006b9:	8b 00                	mov    (%eax),%eax
  8006bb:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8006bd:	ff 45 ec             	incl   -0x14(%ebp)
  8006c0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8006c3:	3b 45 14             	cmp    0x14(%ebp),%eax
  8006c6:	0f 8e ea fe ff ff    	jle    8005b6 <Merge+0xbb>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

}
  8006cc:	90                   	nop
  8006cd:	c9                   	leave  
  8006ce:	c3                   	ret    

008006cf <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  8006cf:	55                   	push   %ebp
  8006d0:	89 e5                	mov    %esp,%ebp
  8006d2:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  8006d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8006d8:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  8006db:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  8006df:	83 ec 0c             	sub    $0xc,%esp
  8006e2:	50                   	push   %eax
  8006e3:	e8 f4 15 00 00       	call   801cdc <sys_cputc>
  8006e8:	83 c4 10             	add    $0x10,%esp
}
  8006eb:	90                   	nop
  8006ec:	c9                   	leave  
  8006ed:	c3                   	ret    

008006ee <getchar>:


int
getchar(void)
{
  8006ee:	55                   	push   %ebp
  8006ef:	89 e5                	mov    %esp,%ebp
  8006f1:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8006f4:	e8 82 14 00 00       	call   801b7b <sys_cgetc>
  8006f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8006fc:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  800700:	74 f2                	je     8006f4 <getchar+0x6>
	return c;
  800702:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  800705:	c9                   	leave  
  800706:	c3                   	ret    

00800707 <iscons>:

int iscons(int fdnum)
{
  800707:	55                   	push   %ebp
  800708:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  80070a:	b8 01 00 00 00       	mov    $0x1,%eax
}
  80070f:	5d                   	pop    %ebp
  800710:	c3                   	ret    

00800711 <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  800711:	55                   	push   %ebp
  800712:	89 e5                	mov    %esp,%ebp
  800714:	57                   	push   %edi
  800715:	56                   	push   %esi
  800716:	53                   	push   %ebx
  800717:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  80071d:	e8 ea 16 00 00       	call   801e0c <sys_getenvindex>
  800722:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  800725:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800728:	89 d0                	mov    %edx,%eax
  80072a:	c1 e0 03             	shl    $0x3,%eax
  80072d:	01 d0                	add    %edx,%eax
  80072f:	c1 e0 07             	shl    $0x7,%eax
  800732:	01 d0                	add    %edx,%eax
  800734:	c1 e0 02             	shl    $0x2,%eax
  800737:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  80073c:	a3 20 30 80 00       	mov    %eax,0x803020

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  800741:	a1 20 30 80 00       	mov    0x803020,%eax
  800746:	8a 40 18             	mov    0x18(%eax),%al
  800749:	84 c0                	test   %al,%al
  80074b:	74 0d                	je     80075a <libmain+0x49>
		binaryname = myEnv->prog_name;
  80074d:	a1 20 30 80 00       	mov    0x803020,%eax
  800752:	83 c0 18             	add    $0x18,%eax
  800755:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  80075a:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80075e:	7e 0a                	jle    80076a <libmain+0x59>
		binaryname = argv[0];
  800760:	8b 45 0c             	mov    0xc(%ebp),%eax
  800763:	8b 00                	mov    (%eax),%eax
  800765:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  80076a:	83 ec 08             	sub    $0x8,%esp
  80076d:	ff 75 0c             	pushl  0xc(%ebp)
  800770:	ff 75 08             	pushl  0x8(%ebp)
  800773:	e8 c0 f8 ff ff       	call   800038 <_main>
  800778:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  80077b:	a1 00 30 80 00       	mov    0x803000,%eax
  800780:	85 c0                	test   %eax,%eax
  800782:	0f 84 b8 01 00 00    	je     800940 <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800788:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80078e:	bb 18 26 80 00       	mov    $0x802618,%ebx
  800793:	ba 0e 00 00 00       	mov    $0xe,%edx
  800798:	89 c7                	mov    %eax,%edi
  80079a:	89 de                	mov    %ebx,%esi
  80079c:	89 d1                	mov    %edx,%ecx
  80079e:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8007a0:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8007a6:	b9 56 00 00 00       	mov    $0x56,%ecx
  8007ab:	b0 00                	mov    $0x0,%al
  8007ad:	89 d7                	mov    %edx,%edi
  8007af:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8007b1:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  8007b8:	8d 45 d8             	lea    -0x28(%ebp),%eax
  8007bb:	83 ec 08             	sub    $0x8,%esp
  8007be:	50                   	push   %eax
  8007bf:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007c5:	50                   	push   %eax
  8007c6:	e8 41 18 00 00       	call   80200c <sys_utilities>
  8007cb:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007ce:	e8 c1 13 00 00       	call   801b94 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007d3:	83 ec 0c             	sub    $0xc,%esp
  8007d6:	68 f4 24 80 00       	push   $0x8024f4
  8007db:	e8 60 04 00 00       	call   800c40 <cprintf>
  8007e0:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8007e3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8007e6:	85 c0                	test   %eax,%eax
  8007e8:	74 58                	je     800842 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8007ea:	e8 3b 18 00 00       	call   80202a <sys_get_optimal_num_faults>
  8007ef:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8007f2:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8007f8:	bb 7c 26 80 00       	mov    $0x80267c,%ebx
  8007fd:	ba 11 00 00 00       	mov    $0x11,%edx
  800802:	89 c7                	mov    %eax,%edi
  800804:	89 de                	mov    %ebx,%esi
  800806:	89 d1                	mov    %edx,%ecx
  800808:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80080a:	8d 55 85             	lea    -0x7b(%ebp),%edx
  80080d:	b9 53 00 00 00       	mov    $0x53,%ecx
  800812:	b0 00                	mov    $0x0,%al
  800814:	89 d7                	mov    %edx,%edi
  800816:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800818:	83 ec 08             	sub    $0x8,%esp
  80081b:	ff 75 dc             	pushl  -0x24(%ebp)
  80081e:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800824:	50                   	push   %eax
  800825:	e8 e2 17 00 00       	call   80200c <sys_utilities>
  80082a:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80082d:	83 ec 08             	sub    $0x8,%esp
  800830:	ff 75 dc             	pushl  -0x24(%ebp)
  800833:	68 1c 25 80 00       	push   $0x80251c
  800838:	e8 03 04 00 00       	call   800c40 <cprintf>
  80083d:	83 c4 10             	add    $0x10,%esp
  800840:	eb 59                	jmp    80089b <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800842:	a1 20 30 80 00       	mov    0x803020,%eax
  800847:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80084d:	a1 20 30 80 00       	mov    0x803020,%eax
  800852:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800858:	83 ec 04             	sub    $0x4,%esp
  80085b:	52                   	push   %edx
  80085c:	50                   	push   %eax
  80085d:	68 40 25 80 00       	push   $0x802540
  800862:	e8 d9 03 00 00       	call   800c40 <cprintf>
  800867:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80086a:	a1 20 30 80 00       	mov    0x803020,%eax
  80086f:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800875:	a1 20 30 80 00       	mov    0x803020,%eax
  80087a:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800880:	a1 20 30 80 00       	mov    0x803020,%eax
  800885:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80088b:	51                   	push   %ecx
  80088c:	52                   	push   %edx
  80088d:	50                   	push   %eax
  80088e:	68 68 25 80 00       	push   $0x802568
  800893:	e8 a8 03 00 00       	call   800c40 <cprintf>
  800898:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  80089b:	a1 20 30 80 00       	mov    0x803020,%eax
  8008a0:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8008a6:	83 ec 08             	sub    $0x8,%esp
  8008a9:	50                   	push   %eax
  8008aa:	68 c0 25 80 00       	push   $0x8025c0
  8008af:	e8 8c 03 00 00       	call   800c40 <cprintf>
  8008b4:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  8008b7:	83 ec 0c             	sub    $0xc,%esp
  8008ba:	68 d4 25 80 00       	push   $0x8025d4
  8008bf:	e8 7c 03 00 00       	call   800c40 <cprintf>
  8008c4:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008c7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  8008ce:	eb 29                	jmp    8008f9 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  8008d0:	a1 20 30 80 00       	mov    0x803020,%eax
  8008d5:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  8008d8:	81 c2 74 04 00 00    	add    $0x474,%edx
  8008de:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  8008e2:	83 ec 04             	sub    $0x4,%esp
  8008e5:	50                   	push   %eax
  8008e6:	ff 75 e4             	pushl  -0x1c(%ebp)
  8008e9:	68 eb 25 80 00       	push   $0x8025eb
  8008ee:	e8 4d 03 00 00       	call   800c40 <cprintf>
  8008f3:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008f6:	ff 45 e4             	incl   -0x1c(%ebp)
  8008f9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008fd:	7e d1                	jle    8008d0 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8008ff:	83 ec 0c             	sub    $0xc,%esp
  800902:	68 fa 25 80 00       	push   $0x8025fa
  800907:	e8 34 03 00 00       	call   800c40 <cprintf>
  80090c:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  80090f:	a1 20 30 80 00       	mov    0x803020,%eax
  800914:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80091a:	83 ec 08             	sub    $0x8,%esp
  80091d:	50                   	push   %eax
  80091e:	68 fe 25 80 00       	push   $0x8025fe
  800923:	e8 18 03 00 00       	call   800c40 <cprintf>
  800928:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  80092b:	83 ec 0c             	sub    $0xc,%esp
  80092e:	68 f4 24 80 00       	push   $0x8024f4
  800933:	e8 08 03 00 00       	call   800c40 <cprintf>
  800938:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  80093b:	e8 6e 12 00 00       	call   801bae <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800940:	e8 1f 00 00 00       	call   800964 <exit>
}
  800945:	90                   	nop
  800946:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800949:	5b                   	pop    %ebx
  80094a:	5e                   	pop    %esi
  80094b:	5f                   	pop    %edi
  80094c:	5d                   	pop    %ebp
  80094d:	c3                   	ret    

0080094e <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80094e:	55                   	push   %ebp
  80094f:	89 e5                	mov    %esp,%ebp
  800951:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800954:	83 ec 0c             	sub    $0xc,%esp
  800957:	6a 00                	push   $0x0
  800959:	e8 7a 14 00 00       	call   801dd8 <sys_destroy_env>
  80095e:	83 c4 10             	add    $0x10,%esp
}
  800961:	90                   	nop
  800962:	c9                   	leave  
  800963:	c3                   	ret    

00800964 <exit>:

void
exit(void)
{
  800964:	55                   	push   %ebp
  800965:	89 e5                	mov    %esp,%ebp
  800967:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  80096a:	e8 cf 14 00 00       	call   801e3e <sys_exit_env>
}
  80096f:	90                   	nop
  800970:	c9                   	leave  
  800971:	c3                   	ret    

00800972 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800972:	55                   	push   %ebp
  800973:	89 e5                	mov    %esp,%ebp
  800975:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800978:	8d 45 10             	lea    0x10(%ebp),%eax
  80097b:	83 c0 04             	add    $0x4,%eax
  80097e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800981:	a1 c4 e1 11 0c       	mov    0xc11e1c4,%eax
  800986:	85 c0                	test   %eax,%eax
  800988:	74 16                	je     8009a0 <_panic+0x2e>
		cprintf("%s: ", argv0);
  80098a:	a1 c4 e1 11 0c       	mov    0xc11e1c4,%eax
  80098f:	83 ec 08             	sub    $0x8,%esp
  800992:	50                   	push   %eax
  800993:	68 e0 26 80 00       	push   $0x8026e0
  800998:	e8 a3 02 00 00       	call   800c40 <cprintf>
  80099d:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009a0:	a1 04 30 80 00       	mov    0x803004,%eax
  8009a5:	83 ec 0c             	sub    $0xc,%esp
  8009a8:	ff 75 0c             	pushl  0xc(%ebp)
  8009ab:	ff 75 08             	pushl  0x8(%ebp)
  8009ae:	50                   	push   %eax
  8009af:	68 e8 26 80 00       	push   $0x8026e8
  8009b4:	6a 74                	push   $0x74
  8009b6:	e8 b2 02 00 00       	call   800c6d <cprintf_colored>
  8009bb:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8009be:	8b 45 10             	mov    0x10(%ebp),%eax
  8009c1:	83 ec 08             	sub    $0x8,%esp
  8009c4:	ff 75 f4             	pushl  -0xc(%ebp)
  8009c7:	50                   	push   %eax
  8009c8:	e8 04 02 00 00       	call   800bd1 <vcprintf>
  8009cd:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8009d0:	83 ec 08             	sub    $0x8,%esp
  8009d3:	6a 00                	push   $0x0
  8009d5:	68 10 27 80 00       	push   $0x802710
  8009da:	e8 f2 01 00 00       	call   800bd1 <vcprintf>
  8009df:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8009e2:	e8 7d ff ff ff       	call   800964 <exit>

	// should not return here
	while (1) ;
  8009e7:	eb fe                	jmp    8009e7 <_panic+0x75>

008009e9 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8009e9:	55                   	push   %ebp
  8009ea:	89 e5                	mov    %esp,%ebp
  8009ec:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8009ef:	a1 20 30 80 00       	mov    0x803020,%eax
  8009f4:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8009fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8009fd:	39 c2                	cmp    %eax,%edx
  8009ff:	74 14                	je     800a15 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a01:	83 ec 04             	sub    $0x4,%esp
  800a04:	68 14 27 80 00       	push   $0x802714
  800a09:	6a 26                	push   $0x26
  800a0b:	68 60 27 80 00       	push   $0x802760
  800a10:	e8 5d ff ff ff       	call   800972 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a15:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a1c:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a23:	e9 c5 00 00 00       	jmp    800aed <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a28:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a2b:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a32:	8b 45 08             	mov    0x8(%ebp),%eax
  800a35:	01 d0                	add    %edx,%eax
  800a37:	8b 00                	mov    (%eax),%eax
  800a39:	85 c0                	test   %eax,%eax
  800a3b:	75 08                	jne    800a45 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a3d:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a40:	e9 a5 00 00 00       	jmp    800aea <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a45:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a4c:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a53:	eb 69                	jmp    800abe <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a55:	a1 20 30 80 00       	mov    0x803020,%eax
  800a5a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800a60:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800a63:	89 d0                	mov    %edx,%eax
  800a65:	01 c0                	add    %eax,%eax
  800a67:	01 d0                	add    %edx,%eax
  800a69:	c1 e0 03             	shl    $0x3,%eax
  800a6c:	01 c8                	add    %ecx,%eax
  800a6e:	8a 40 04             	mov    0x4(%eax),%al
  800a71:	84 c0                	test   %al,%al
  800a73:	75 46                	jne    800abb <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800a75:	a1 20 30 80 00       	mov    0x803020,%eax
  800a7a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800a80:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800a83:	89 d0                	mov    %edx,%eax
  800a85:	01 c0                	add    %eax,%eax
  800a87:	01 d0                	add    %edx,%eax
  800a89:	c1 e0 03             	shl    $0x3,%eax
  800a8c:	01 c8                	add    %ecx,%eax
  800a8e:	8b 00                	mov    (%eax),%eax
  800a90:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800a93:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800a96:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800a9b:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800a9d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800aa0:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800aa7:	8b 45 08             	mov    0x8(%ebp),%eax
  800aaa:	01 c8                	add    %ecx,%eax
  800aac:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800aae:	39 c2                	cmp    %eax,%edx
  800ab0:	75 09                	jne    800abb <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800ab2:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800ab9:	eb 15                	jmp    800ad0 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800abb:	ff 45 e8             	incl   -0x18(%ebp)
  800abe:	a1 20 30 80 00       	mov    0x803020,%eax
  800ac3:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800ac9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800acc:	39 c2                	cmp    %eax,%edx
  800ace:	77 85                	ja     800a55 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800ad0:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800ad4:	75 14                	jne    800aea <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800ad6:	83 ec 04             	sub    $0x4,%esp
  800ad9:	68 6c 27 80 00       	push   $0x80276c
  800ade:	6a 3a                	push   $0x3a
  800ae0:	68 60 27 80 00       	push   $0x802760
  800ae5:	e8 88 fe ff ff       	call   800972 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800aea:	ff 45 f0             	incl   -0x10(%ebp)
  800aed:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800af0:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800af3:	0f 8c 2f ff ff ff    	jl     800a28 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800af9:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b00:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b07:	eb 26                	jmp    800b2f <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b09:	a1 20 30 80 00       	mov    0x803020,%eax
  800b0e:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b14:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b17:	89 d0                	mov    %edx,%eax
  800b19:	01 c0                	add    %eax,%eax
  800b1b:	01 d0                	add    %edx,%eax
  800b1d:	c1 e0 03             	shl    $0x3,%eax
  800b20:	01 c8                	add    %ecx,%eax
  800b22:	8a 40 04             	mov    0x4(%eax),%al
  800b25:	3c 01                	cmp    $0x1,%al
  800b27:	75 03                	jne    800b2c <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b29:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b2c:	ff 45 e0             	incl   -0x20(%ebp)
  800b2f:	a1 20 30 80 00       	mov    0x803020,%eax
  800b34:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b3a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b3d:	39 c2                	cmp    %eax,%edx
  800b3f:	77 c8                	ja     800b09 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b41:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b44:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b47:	74 14                	je     800b5d <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b49:	83 ec 04             	sub    $0x4,%esp
  800b4c:	68 c0 27 80 00       	push   $0x8027c0
  800b51:	6a 44                	push   $0x44
  800b53:	68 60 27 80 00       	push   $0x802760
  800b58:	e8 15 fe ff ff       	call   800972 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800b5d:	90                   	nop
  800b5e:	c9                   	leave  
  800b5f:	c3                   	ret    

00800b60 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800b60:	55                   	push   %ebp
  800b61:	89 e5                	mov    %esp,%ebp
  800b63:	53                   	push   %ebx
  800b64:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800b67:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b6a:	8b 00                	mov    (%eax),%eax
  800b6c:	8d 48 01             	lea    0x1(%eax),%ecx
  800b6f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b72:	89 0a                	mov    %ecx,(%edx)
  800b74:	8b 55 08             	mov    0x8(%ebp),%edx
  800b77:	88 d1                	mov    %dl,%cl
  800b79:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b7c:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800b80:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b83:	8b 00                	mov    (%eax),%eax
  800b85:	3d ff 00 00 00       	cmp    $0xff,%eax
  800b8a:	75 30                	jne    800bbc <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800b8c:	8b 15 c8 e1 11 0c    	mov    0xc11e1c8,%edx
  800b92:	a0 40 c0 50 04       	mov    0x450c040,%al
  800b97:	0f b6 c0             	movzbl %al,%eax
  800b9a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800b9d:	8b 09                	mov    (%ecx),%ecx
  800b9f:	89 cb                	mov    %ecx,%ebx
  800ba1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800ba4:	83 c1 08             	add    $0x8,%ecx
  800ba7:	52                   	push   %edx
  800ba8:	50                   	push   %eax
  800ba9:	53                   	push   %ebx
  800baa:	51                   	push   %ecx
  800bab:	e8 a0 0f 00 00       	call   801b50 <sys_cputs>
  800bb0:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bb3:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800bbc:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bbf:	8b 40 04             	mov    0x4(%eax),%eax
  800bc2:	8d 50 01             	lea    0x1(%eax),%edx
  800bc5:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bc8:	89 50 04             	mov    %edx,0x4(%eax)
}
  800bcb:	90                   	nop
  800bcc:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800bcf:	c9                   	leave  
  800bd0:	c3                   	ret    

00800bd1 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800bd1:	55                   	push   %ebp
  800bd2:	89 e5                	mov    %esp,%ebp
  800bd4:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800bda:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800be1:	00 00 00 
	b.cnt = 0;
  800be4:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800beb:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800bee:	ff 75 0c             	pushl  0xc(%ebp)
  800bf1:	ff 75 08             	pushl  0x8(%ebp)
  800bf4:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800bfa:	50                   	push   %eax
  800bfb:	68 60 0b 80 00       	push   $0x800b60
  800c00:	e8 5a 02 00 00       	call   800e5f <vprintfmt>
  800c05:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c08:	8b 15 c8 e1 11 0c    	mov    0xc11e1c8,%edx
  800c0e:	a0 40 c0 50 04       	mov    0x450c040,%al
  800c13:	0f b6 c0             	movzbl %al,%eax
  800c16:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c1c:	52                   	push   %edx
  800c1d:	50                   	push   %eax
  800c1e:	51                   	push   %ecx
  800c1f:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c25:	83 c0 08             	add    $0x8,%eax
  800c28:	50                   	push   %eax
  800c29:	e8 22 0f 00 00       	call   801b50 <sys_cputs>
  800c2e:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c31:	c6 05 40 c0 50 04 00 	movb   $0x0,0x450c040
	return b.cnt;
  800c38:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c3e:	c9                   	leave  
  800c3f:	c3                   	ret    

00800c40 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c40:	55                   	push   %ebp
  800c41:	89 e5                	mov    %esp,%ebp
  800c43:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c46:	c6 05 40 c0 50 04 01 	movb   $0x1,0x450c040
	va_start(ap, fmt);
  800c4d:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c50:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c53:	8b 45 08             	mov    0x8(%ebp),%eax
  800c56:	83 ec 08             	sub    $0x8,%esp
  800c59:	ff 75 f4             	pushl  -0xc(%ebp)
  800c5c:	50                   	push   %eax
  800c5d:	e8 6f ff ff ff       	call   800bd1 <vcprintf>
  800c62:	83 c4 10             	add    $0x10,%esp
  800c65:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800c68:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800c6b:	c9                   	leave  
  800c6c:	c3                   	ret    

00800c6d <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800c6d:	55                   	push   %ebp
  800c6e:	89 e5                	mov    %esp,%ebp
  800c70:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c73:	c6 05 40 c0 50 04 01 	movb   $0x1,0x450c040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800c7a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7d:	c1 e0 08             	shl    $0x8,%eax
  800c80:	a3 c8 e1 11 0c       	mov    %eax,0xc11e1c8
	va_start(ap, fmt);
  800c85:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c88:	83 c0 04             	add    $0x4,%eax
  800c8b:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c8e:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c91:	83 ec 08             	sub    $0x8,%esp
  800c94:	ff 75 f4             	pushl  -0xc(%ebp)
  800c97:	50                   	push   %eax
  800c98:	e8 34 ff ff ff       	call   800bd1 <vcprintf>
  800c9d:	83 c4 10             	add    $0x10,%esp
  800ca0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800ca3:	c7 05 c8 e1 11 0c 00 	movl   $0x700,0xc11e1c8
  800caa:	07 00 00 

	return cnt;
  800cad:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cb0:	c9                   	leave  
  800cb1:	c3                   	ret    

00800cb2 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800cb2:	55                   	push   %ebp
  800cb3:	89 e5                	mov    %esp,%ebp
  800cb5:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800cb8:	e8 d7 0e 00 00       	call   801b94 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800cbd:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cc0:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800cc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc6:	83 ec 08             	sub    $0x8,%esp
  800cc9:	ff 75 f4             	pushl  -0xc(%ebp)
  800ccc:	50                   	push   %eax
  800ccd:	e8 ff fe ff ff       	call   800bd1 <vcprintf>
  800cd2:	83 c4 10             	add    $0x10,%esp
  800cd5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800cd8:	e8 d1 0e 00 00       	call   801bae <sys_unlock_cons>
	return cnt;
  800cdd:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ce0:	c9                   	leave  
  800ce1:	c3                   	ret    

00800ce2 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800ce2:	55                   	push   %ebp
  800ce3:	89 e5                	mov    %esp,%ebp
  800ce5:	53                   	push   %ebx
  800ce6:	83 ec 14             	sub    $0x14,%esp
  800ce9:	8b 45 10             	mov    0x10(%ebp),%eax
  800cec:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800cef:	8b 45 14             	mov    0x14(%ebp),%eax
  800cf2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800cf5:	8b 45 18             	mov    0x18(%ebp),%eax
  800cf8:	ba 00 00 00 00       	mov    $0x0,%edx
  800cfd:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d00:	77 55                	ja     800d57 <printnum+0x75>
  800d02:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d05:	72 05                	jb     800d0c <printnum+0x2a>
  800d07:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d0a:	77 4b                	ja     800d57 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d0c:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d0f:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d12:	8b 45 18             	mov    0x18(%ebp),%eax
  800d15:	ba 00 00 00 00       	mov    $0x0,%edx
  800d1a:	52                   	push   %edx
  800d1b:	50                   	push   %eax
  800d1c:	ff 75 f4             	pushl  -0xc(%ebp)
  800d1f:	ff 75 f0             	pushl  -0x10(%ebp)
  800d22:	e8 71 13 00 00       	call   802098 <__udivdi3>
  800d27:	83 c4 10             	add    $0x10,%esp
  800d2a:	83 ec 04             	sub    $0x4,%esp
  800d2d:	ff 75 20             	pushl  0x20(%ebp)
  800d30:	53                   	push   %ebx
  800d31:	ff 75 18             	pushl  0x18(%ebp)
  800d34:	52                   	push   %edx
  800d35:	50                   	push   %eax
  800d36:	ff 75 0c             	pushl  0xc(%ebp)
  800d39:	ff 75 08             	pushl  0x8(%ebp)
  800d3c:	e8 a1 ff ff ff       	call   800ce2 <printnum>
  800d41:	83 c4 20             	add    $0x20,%esp
  800d44:	eb 1a                	jmp    800d60 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d46:	83 ec 08             	sub    $0x8,%esp
  800d49:	ff 75 0c             	pushl  0xc(%ebp)
  800d4c:	ff 75 20             	pushl  0x20(%ebp)
  800d4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800d52:	ff d0                	call   *%eax
  800d54:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800d57:	ff 4d 1c             	decl   0x1c(%ebp)
  800d5a:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800d5e:	7f e6                	jg     800d46 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800d60:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800d63:	bb 00 00 00 00       	mov    $0x0,%ebx
  800d68:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d6b:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d6e:	53                   	push   %ebx
  800d6f:	51                   	push   %ecx
  800d70:	52                   	push   %edx
  800d71:	50                   	push   %eax
  800d72:	e8 31 14 00 00       	call   8021a8 <__umoddi3>
  800d77:	83 c4 10             	add    $0x10,%esp
  800d7a:	05 34 2a 80 00       	add    $0x802a34,%eax
  800d7f:	8a 00                	mov    (%eax),%al
  800d81:	0f be c0             	movsbl %al,%eax
  800d84:	83 ec 08             	sub    $0x8,%esp
  800d87:	ff 75 0c             	pushl  0xc(%ebp)
  800d8a:	50                   	push   %eax
  800d8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d8e:	ff d0                	call   *%eax
  800d90:	83 c4 10             	add    $0x10,%esp
}
  800d93:	90                   	nop
  800d94:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800d97:	c9                   	leave  
  800d98:	c3                   	ret    

00800d99 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800d99:	55                   	push   %ebp
  800d9a:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800d9c:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800da0:	7e 1c                	jle    800dbe <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800da2:	8b 45 08             	mov    0x8(%ebp),%eax
  800da5:	8b 00                	mov    (%eax),%eax
  800da7:	8d 50 08             	lea    0x8(%eax),%edx
  800daa:	8b 45 08             	mov    0x8(%ebp),%eax
  800dad:	89 10                	mov    %edx,(%eax)
  800daf:	8b 45 08             	mov    0x8(%ebp),%eax
  800db2:	8b 00                	mov    (%eax),%eax
  800db4:	83 e8 08             	sub    $0x8,%eax
  800db7:	8b 50 04             	mov    0x4(%eax),%edx
  800dba:	8b 00                	mov    (%eax),%eax
  800dbc:	eb 40                	jmp    800dfe <getuint+0x65>
	else if (lflag)
  800dbe:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dc2:	74 1e                	je     800de2 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800dc4:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc7:	8b 00                	mov    (%eax),%eax
  800dc9:	8d 50 04             	lea    0x4(%eax),%edx
  800dcc:	8b 45 08             	mov    0x8(%ebp),%eax
  800dcf:	89 10                	mov    %edx,(%eax)
  800dd1:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd4:	8b 00                	mov    (%eax),%eax
  800dd6:	83 e8 04             	sub    $0x4,%eax
  800dd9:	8b 00                	mov    (%eax),%eax
  800ddb:	ba 00 00 00 00       	mov    $0x0,%edx
  800de0:	eb 1c                	jmp    800dfe <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800de2:	8b 45 08             	mov    0x8(%ebp),%eax
  800de5:	8b 00                	mov    (%eax),%eax
  800de7:	8d 50 04             	lea    0x4(%eax),%edx
  800dea:	8b 45 08             	mov    0x8(%ebp),%eax
  800ded:	89 10                	mov    %edx,(%eax)
  800def:	8b 45 08             	mov    0x8(%ebp),%eax
  800df2:	8b 00                	mov    (%eax),%eax
  800df4:	83 e8 04             	sub    $0x4,%eax
  800df7:	8b 00                	mov    (%eax),%eax
  800df9:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800dfe:	5d                   	pop    %ebp
  800dff:	c3                   	ret    

00800e00 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e00:	55                   	push   %ebp
  800e01:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e03:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e07:	7e 1c                	jle    800e25 <getint+0x25>
		return va_arg(*ap, long long);
  800e09:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0c:	8b 00                	mov    (%eax),%eax
  800e0e:	8d 50 08             	lea    0x8(%eax),%edx
  800e11:	8b 45 08             	mov    0x8(%ebp),%eax
  800e14:	89 10                	mov    %edx,(%eax)
  800e16:	8b 45 08             	mov    0x8(%ebp),%eax
  800e19:	8b 00                	mov    (%eax),%eax
  800e1b:	83 e8 08             	sub    $0x8,%eax
  800e1e:	8b 50 04             	mov    0x4(%eax),%edx
  800e21:	8b 00                	mov    (%eax),%eax
  800e23:	eb 38                	jmp    800e5d <getint+0x5d>
	else if (lflag)
  800e25:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e29:	74 1a                	je     800e45 <getint+0x45>
		return va_arg(*ap, long);
  800e2b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2e:	8b 00                	mov    (%eax),%eax
  800e30:	8d 50 04             	lea    0x4(%eax),%edx
  800e33:	8b 45 08             	mov    0x8(%ebp),%eax
  800e36:	89 10                	mov    %edx,(%eax)
  800e38:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3b:	8b 00                	mov    (%eax),%eax
  800e3d:	83 e8 04             	sub    $0x4,%eax
  800e40:	8b 00                	mov    (%eax),%eax
  800e42:	99                   	cltd   
  800e43:	eb 18                	jmp    800e5d <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e45:	8b 45 08             	mov    0x8(%ebp),%eax
  800e48:	8b 00                	mov    (%eax),%eax
  800e4a:	8d 50 04             	lea    0x4(%eax),%edx
  800e4d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e50:	89 10                	mov    %edx,(%eax)
  800e52:	8b 45 08             	mov    0x8(%ebp),%eax
  800e55:	8b 00                	mov    (%eax),%eax
  800e57:	83 e8 04             	sub    $0x4,%eax
  800e5a:	8b 00                	mov    (%eax),%eax
  800e5c:	99                   	cltd   
}
  800e5d:	5d                   	pop    %ebp
  800e5e:	c3                   	ret    

00800e5f <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800e5f:	55                   	push   %ebp
  800e60:	89 e5                	mov    %esp,%ebp
  800e62:	56                   	push   %esi
  800e63:	53                   	push   %ebx
  800e64:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800e67:	eb 17                	jmp    800e80 <vprintfmt+0x21>
			if (ch == '\0')
  800e69:	85 db                	test   %ebx,%ebx
  800e6b:	0f 84 c1 03 00 00    	je     801232 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800e71:	83 ec 08             	sub    $0x8,%esp
  800e74:	ff 75 0c             	pushl  0xc(%ebp)
  800e77:	53                   	push   %ebx
  800e78:	8b 45 08             	mov    0x8(%ebp),%eax
  800e7b:	ff d0                	call   *%eax
  800e7d:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800e80:	8b 45 10             	mov    0x10(%ebp),%eax
  800e83:	8d 50 01             	lea    0x1(%eax),%edx
  800e86:	89 55 10             	mov    %edx,0x10(%ebp)
  800e89:	8a 00                	mov    (%eax),%al
  800e8b:	0f b6 d8             	movzbl %al,%ebx
  800e8e:	83 fb 25             	cmp    $0x25,%ebx
  800e91:	75 d6                	jne    800e69 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800e93:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800e97:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800e9e:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800ea5:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800eac:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800eb3:	8b 45 10             	mov    0x10(%ebp),%eax
  800eb6:	8d 50 01             	lea    0x1(%eax),%edx
  800eb9:	89 55 10             	mov    %edx,0x10(%ebp)
  800ebc:	8a 00                	mov    (%eax),%al
  800ebe:	0f b6 d8             	movzbl %al,%ebx
  800ec1:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800ec4:	83 f8 5b             	cmp    $0x5b,%eax
  800ec7:	0f 87 3d 03 00 00    	ja     80120a <vprintfmt+0x3ab>
  800ecd:	8b 04 85 58 2a 80 00 	mov    0x802a58(,%eax,4),%eax
  800ed4:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800ed6:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800eda:	eb d7                	jmp    800eb3 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800edc:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800ee0:	eb d1                	jmp    800eb3 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800ee2:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800ee9:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800eec:	89 d0                	mov    %edx,%eax
  800eee:	c1 e0 02             	shl    $0x2,%eax
  800ef1:	01 d0                	add    %edx,%eax
  800ef3:	01 c0                	add    %eax,%eax
  800ef5:	01 d8                	add    %ebx,%eax
  800ef7:	83 e8 30             	sub    $0x30,%eax
  800efa:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800efd:	8b 45 10             	mov    0x10(%ebp),%eax
  800f00:	8a 00                	mov    (%eax),%al
  800f02:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f05:	83 fb 2f             	cmp    $0x2f,%ebx
  800f08:	7e 3e                	jle    800f48 <vprintfmt+0xe9>
  800f0a:	83 fb 39             	cmp    $0x39,%ebx
  800f0d:	7f 39                	jg     800f48 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f0f:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f12:	eb d5                	jmp    800ee9 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f14:	8b 45 14             	mov    0x14(%ebp),%eax
  800f17:	83 c0 04             	add    $0x4,%eax
  800f1a:	89 45 14             	mov    %eax,0x14(%ebp)
  800f1d:	8b 45 14             	mov    0x14(%ebp),%eax
  800f20:	83 e8 04             	sub    $0x4,%eax
  800f23:	8b 00                	mov    (%eax),%eax
  800f25:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f28:	eb 1f                	jmp    800f49 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f2a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f2e:	79 83                	jns    800eb3 <vprintfmt+0x54>
				width = 0;
  800f30:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f37:	e9 77 ff ff ff       	jmp    800eb3 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f3c:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f43:	e9 6b ff ff ff       	jmp    800eb3 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f48:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f49:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f4d:	0f 89 60 ff ff ff    	jns    800eb3 <vprintfmt+0x54>
				width = precision, precision = -1;
  800f53:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f56:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800f59:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800f60:	e9 4e ff ff ff       	jmp    800eb3 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800f65:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800f68:	e9 46 ff ff ff       	jmp    800eb3 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800f6d:	8b 45 14             	mov    0x14(%ebp),%eax
  800f70:	83 c0 04             	add    $0x4,%eax
  800f73:	89 45 14             	mov    %eax,0x14(%ebp)
  800f76:	8b 45 14             	mov    0x14(%ebp),%eax
  800f79:	83 e8 04             	sub    $0x4,%eax
  800f7c:	8b 00                	mov    (%eax),%eax
  800f7e:	83 ec 08             	sub    $0x8,%esp
  800f81:	ff 75 0c             	pushl  0xc(%ebp)
  800f84:	50                   	push   %eax
  800f85:	8b 45 08             	mov    0x8(%ebp),%eax
  800f88:	ff d0                	call   *%eax
  800f8a:	83 c4 10             	add    $0x10,%esp
			break;
  800f8d:	e9 9b 02 00 00       	jmp    80122d <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800f92:	8b 45 14             	mov    0x14(%ebp),%eax
  800f95:	83 c0 04             	add    $0x4,%eax
  800f98:	89 45 14             	mov    %eax,0x14(%ebp)
  800f9b:	8b 45 14             	mov    0x14(%ebp),%eax
  800f9e:	83 e8 04             	sub    $0x4,%eax
  800fa1:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800fa3:	85 db                	test   %ebx,%ebx
  800fa5:	79 02                	jns    800fa9 <vprintfmt+0x14a>
				err = -err;
  800fa7:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800fa9:	83 fb 64             	cmp    $0x64,%ebx
  800fac:	7f 0b                	jg     800fb9 <vprintfmt+0x15a>
  800fae:	8b 34 9d a0 28 80 00 	mov    0x8028a0(,%ebx,4),%esi
  800fb5:	85 f6                	test   %esi,%esi
  800fb7:	75 19                	jne    800fd2 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800fb9:	53                   	push   %ebx
  800fba:	68 45 2a 80 00       	push   $0x802a45
  800fbf:	ff 75 0c             	pushl  0xc(%ebp)
  800fc2:	ff 75 08             	pushl  0x8(%ebp)
  800fc5:	e8 70 02 00 00       	call   80123a <printfmt>
  800fca:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800fcd:	e9 5b 02 00 00       	jmp    80122d <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800fd2:	56                   	push   %esi
  800fd3:	68 4e 2a 80 00       	push   $0x802a4e
  800fd8:	ff 75 0c             	pushl  0xc(%ebp)
  800fdb:	ff 75 08             	pushl  0x8(%ebp)
  800fde:	e8 57 02 00 00       	call   80123a <printfmt>
  800fe3:	83 c4 10             	add    $0x10,%esp
			break;
  800fe6:	e9 42 02 00 00       	jmp    80122d <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800feb:	8b 45 14             	mov    0x14(%ebp),%eax
  800fee:	83 c0 04             	add    $0x4,%eax
  800ff1:	89 45 14             	mov    %eax,0x14(%ebp)
  800ff4:	8b 45 14             	mov    0x14(%ebp),%eax
  800ff7:	83 e8 04             	sub    $0x4,%eax
  800ffa:	8b 30                	mov    (%eax),%esi
  800ffc:	85 f6                	test   %esi,%esi
  800ffe:	75 05                	jne    801005 <vprintfmt+0x1a6>
				p = "(null)";
  801000:	be 51 2a 80 00       	mov    $0x802a51,%esi
			if (width > 0 && padc != '-')
  801005:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801009:	7e 6d                	jle    801078 <vprintfmt+0x219>
  80100b:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80100f:	74 67                	je     801078 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  801011:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801014:	83 ec 08             	sub    $0x8,%esp
  801017:	50                   	push   %eax
  801018:	56                   	push   %esi
  801019:	e8 1e 03 00 00       	call   80133c <strnlen>
  80101e:	83 c4 10             	add    $0x10,%esp
  801021:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801024:	eb 16                	jmp    80103c <vprintfmt+0x1dd>
					putch(padc, putdat);
  801026:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  80102a:	83 ec 08             	sub    $0x8,%esp
  80102d:	ff 75 0c             	pushl  0xc(%ebp)
  801030:	50                   	push   %eax
  801031:	8b 45 08             	mov    0x8(%ebp),%eax
  801034:	ff d0                	call   *%eax
  801036:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801039:	ff 4d e4             	decl   -0x1c(%ebp)
  80103c:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801040:	7f e4                	jg     801026 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801042:	eb 34                	jmp    801078 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  801044:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801048:	74 1c                	je     801066 <vprintfmt+0x207>
  80104a:	83 fb 1f             	cmp    $0x1f,%ebx
  80104d:	7e 05                	jle    801054 <vprintfmt+0x1f5>
  80104f:	83 fb 7e             	cmp    $0x7e,%ebx
  801052:	7e 12                	jle    801066 <vprintfmt+0x207>
					putch('?', putdat);
  801054:	83 ec 08             	sub    $0x8,%esp
  801057:	ff 75 0c             	pushl  0xc(%ebp)
  80105a:	6a 3f                	push   $0x3f
  80105c:	8b 45 08             	mov    0x8(%ebp),%eax
  80105f:	ff d0                	call   *%eax
  801061:	83 c4 10             	add    $0x10,%esp
  801064:	eb 0f                	jmp    801075 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  801066:	83 ec 08             	sub    $0x8,%esp
  801069:	ff 75 0c             	pushl  0xc(%ebp)
  80106c:	53                   	push   %ebx
  80106d:	8b 45 08             	mov    0x8(%ebp),%eax
  801070:	ff d0                	call   *%eax
  801072:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801075:	ff 4d e4             	decl   -0x1c(%ebp)
  801078:	89 f0                	mov    %esi,%eax
  80107a:	8d 70 01             	lea    0x1(%eax),%esi
  80107d:	8a 00                	mov    (%eax),%al
  80107f:	0f be d8             	movsbl %al,%ebx
  801082:	85 db                	test   %ebx,%ebx
  801084:	74 24                	je     8010aa <vprintfmt+0x24b>
  801086:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  80108a:	78 b8                	js     801044 <vprintfmt+0x1e5>
  80108c:	ff 4d e0             	decl   -0x20(%ebp)
  80108f:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  801093:	79 af                	jns    801044 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  801095:	eb 13                	jmp    8010aa <vprintfmt+0x24b>
				putch(' ', putdat);
  801097:	83 ec 08             	sub    $0x8,%esp
  80109a:	ff 75 0c             	pushl  0xc(%ebp)
  80109d:	6a 20                	push   $0x20
  80109f:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a2:	ff d0                	call   *%eax
  8010a4:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010a7:	ff 4d e4             	decl   -0x1c(%ebp)
  8010aa:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010ae:	7f e7                	jg     801097 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010b0:	e9 78 01 00 00       	jmp    80122d <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010b5:	83 ec 08             	sub    $0x8,%esp
  8010b8:	ff 75 e8             	pushl  -0x18(%ebp)
  8010bb:	8d 45 14             	lea    0x14(%ebp),%eax
  8010be:	50                   	push   %eax
  8010bf:	e8 3c fd ff ff       	call   800e00 <getint>
  8010c4:	83 c4 10             	add    $0x10,%esp
  8010c7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010ca:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8010cd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010d0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010d3:	85 d2                	test   %edx,%edx
  8010d5:	79 23                	jns    8010fa <vprintfmt+0x29b>
				putch('-', putdat);
  8010d7:	83 ec 08             	sub    $0x8,%esp
  8010da:	ff 75 0c             	pushl  0xc(%ebp)
  8010dd:	6a 2d                	push   $0x2d
  8010df:	8b 45 08             	mov    0x8(%ebp),%eax
  8010e2:	ff d0                	call   *%eax
  8010e4:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  8010e7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010ea:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010ed:	f7 d8                	neg    %eax
  8010ef:	83 d2 00             	adc    $0x0,%edx
  8010f2:	f7 da                	neg    %edx
  8010f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010f7:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  8010fa:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801101:	e9 bc 00 00 00       	jmp    8011c2 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801106:	83 ec 08             	sub    $0x8,%esp
  801109:	ff 75 e8             	pushl  -0x18(%ebp)
  80110c:	8d 45 14             	lea    0x14(%ebp),%eax
  80110f:	50                   	push   %eax
  801110:	e8 84 fc ff ff       	call   800d99 <getuint>
  801115:	83 c4 10             	add    $0x10,%esp
  801118:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80111b:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80111e:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801125:	e9 98 00 00 00       	jmp    8011c2 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  80112a:	83 ec 08             	sub    $0x8,%esp
  80112d:	ff 75 0c             	pushl  0xc(%ebp)
  801130:	6a 58                	push   $0x58
  801132:	8b 45 08             	mov    0x8(%ebp),%eax
  801135:	ff d0                	call   *%eax
  801137:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80113a:	83 ec 08             	sub    $0x8,%esp
  80113d:	ff 75 0c             	pushl  0xc(%ebp)
  801140:	6a 58                	push   $0x58
  801142:	8b 45 08             	mov    0x8(%ebp),%eax
  801145:	ff d0                	call   *%eax
  801147:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  80114a:	83 ec 08             	sub    $0x8,%esp
  80114d:	ff 75 0c             	pushl  0xc(%ebp)
  801150:	6a 58                	push   $0x58
  801152:	8b 45 08             	mov    0x8(%ebp),%eax
  801155:	ff d0                	call   *%eax
  801157:	83 c4 10             	add    $0x10,%esp
			break;
  80115a:	e9 ce 00 00 00       	jmp    80122d <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80115f:	83 ec 08             	sub    $0x8,%esp
  801162:	ff 75 0c             	pushl  0xc(%ebp)
  801165:	6a 30                	push   $0x30
  801167:	8b 45 08             	mov    0x8(%ebp),%eax
  80116a:	ff d0                	call   *%eax
  80116c:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80116f:	83 ec 08             	sub    $0x8,%esp
  801172:	ff 75 0c             	pushl  0xc(%ebp)
  801175:	6a 78                	push   $0x78
  801177:	8b 45 08             	mov    0x8(%ebp),%eax
  80117a:	ff d0                	call   *%eax
  80117c:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80117f:	8b 45 14             	mov    0x14(%ebp),%eax
  801182:	83 c0 04             	add    $0x4,%eax
  801185:	89 45 14             	mov    %eax,0x14(%ebp)
  801188:	8b 45 14             	mov    0x14(%ebp),%eax
  80118b:	83 e8 04             	sub    $0x4,%eax
  80118e:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801190:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801193:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  80119a:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011a1:	eb 1f                	jmp    8011c2 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011a3:	83 ec 08             	sub    $0x8,%esp
  8011a6:	ff 75 e8             	pushl  -0x18(%ebp)
  8011a9:	8d 45 14             	lea    0x14(%ebp),%eax
  8011ac:	50                   	push   %eax
  8011ad:	e8 e7 fb ff ff       	call   800d99 <getuint>
  8011b2:	83 c4 10             	add    $0x10,%esp
  8011b5:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011b8:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8011bb:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8011c2:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8011c6:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011c9:	83 ec 04             	sub    $0x4,%esp
  8011cc:	52                   	push   %edx
  8011cd:	ff 75 e4             	pushl  -0x1c(%ebp)
  8011d0:	50                   	push   %eax
  8011d1:	ff 75 f4             	pushl  -0xc(%ebp)
  8011d4:	ff 75 f0             	pushl  -0x10(%ebp)
  8011d7:	ff 75 0c             	pushl  0xc(%ebp)
  8011da:	ff 75 08             	pushl  0x8(%ebp)
  8011dd:	e8 00 fb ff ff       	call   800ce2 <printnum>
  8011e2:	83 c4 20             	add    $0x20,%esp
			break;
  8011e5:	eb 46                	jmp    80122d <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8011e7:	83 ec 08             	sub    $0x8,%esp
  8011ea:	ff 75 0c             	pushl  0xc(%ebp)
  8011ed:	53                   	push   %ebx
  8011ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8011f1:	ff d0                	call   *%eax
  8011f3:	83 c4 10             	add    $0x10,%esp
			break;
  8011f6:	eb 35                	jmp    80122d <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8011f8:	c6 05 40 c0 50 04 00 	movb   $0x0,0x450c040
			break;
  8011ff:	eb 2c                	jmp    80122d <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  801201:	c6 05 40 c0 50 04 01 	movb   $0x1,0x450c040
			break;
  801208:	eb 23                	jmp    80122d <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  80120a:	83 ec 08             	sub    $0x8,%esp
  80120d:	ff 75 0c             	pushl  0xc(%ebp)
  801210:	6a 25                	push   $0x25
  801212:	8b 45 08             	mov    0x8(%ebp),%eax
  801215:	ff d0                	call   *%eax
  801217:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  80121a:	ff 4d 10             	decl   0x10(%ebp)
  80121d:	eb 03                	jmp    801222 <vprintfmt+0x3c3>
  80121f:	ff 4d 10             	decl   0x10(%ebp)
  801222:	8b 45 10             	mov    0x10(%ebp),%eax
  801225:	48                   	dec    %eax
  801226:	8a 00                	mov    (%eax),%al
  801228:	3c 25                	cmp    $0x25,%al
  80122a:	75 f3                	jne    80121f <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  80122c:	90                   	nop
		}
	}
  80122d:	e9 35 fc ff ff       	jmp    800e67 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801232:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801233:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801236:	5b                   	pop    %ebx
  801237:	5e                   	pop    %esi
  801238:	5d                   	pop    %ebp
  801239:	c3                   	ret    

0080123a <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  80123a:	55                   	push   %ebp
  80123b:	89 e5                	mov    %esp,%ebp
  80123d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801240:	8d 45 10             	lea    0x10(%ebp),%eax
  801243:	83 c0 04             	add    $0x4,%eax
  801246:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801249:	8b 45 10             	mov    0x10(%ebp),%eax
  80124c:	ff 75 f4             	pushl  -0xc(%ebp)
  80124f:	50                   	push   %eax
  801250:	ff 75 0c             	pushl  0xc(%ebp)
  801253:	ff 75 08             	pushl  0x8(%ebp)
  801256:	e8 04 fc ff ff       	call   800e5f <vprintfmt>
  80125b:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80125e:	90                   	nop
  80125f:	c9                   	leave  
  801260:	c3                   	ret    

00801261 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801261:	55                   	push   %ebp
  801262:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801264:	8b 45 0c             	mov    0xc(%ebp),%eax
  801267:	8b 40 08             	mov    0x8(%eax),%eax
  80126a:	8d 50 01             	lea    0x1(%eax),%edx
  80126d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801270:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801273:	8b 45 0c             	mov    0xc(%ebp),%eax
  801276:	8b 10                	mov    (%eax),%edx
  801278:	8b 45 0c             	mov    0xc(%ebp),%eax
  80127b:	8b 40 04             	mov    0x4(%eax),%eax
  80127e:	39 c2                	cmp    %eax,%edx
  801280:	73 12                	jae    801294 <sprintputch+0x33>
		*b->buf++ = ch;
  801282:	8b 45 0c             	mov    0xc(%ebp),%eax
  801285:	8b 00                	mov    (%eax),%eax
  801287:	8d 48 01             	lea    0x1(%eax),%ecx
  80128a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80128d:	89 0a                	mov    %ecx,(%edx)
  80128f:	8b 55 08             	mov    0x8(%ebp),%edx
  801292:	88 10                	mov    %dl,(%eax)
}
  801294:	90                   	nop
  801295:	5d                   	pop    %ebp
  801296:	c3                   	ret    

00801297 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801297:	55                   	push   %ebp
  801298:	89 e5                	mov    %esp,%ebp
  80129a:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  80129d:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012a3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a6:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012a9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ac:	01 d0                	add    %edx,%eax
  8012ae:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012b1:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8012b8:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012bc:	74 06                	je     8012c4 <vsnprintf+0x2d>
  8012be:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012c2:	7f 07                	jg     8012cb <vsnprintf+0x34>
		return -E_INVAL;
  8012c4:	b8 03 00 00 00       	mov    $0x3,%eax
  8012c9:	eb 20                	jmp    8012eb <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8012cb:	ff 75 14             	pushl  0x14(%ebp)
  8012ce:	ff 75 10             	pushl  0x10(%ebp)
  8012d1:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8012d4:	50                   	push   %eax
  8012d5:	68 61 12 80 00       	push   $0x801261
  8012da:	e8 80 fb ff ff       	call   800e5f <vprintfmt>
  8012df:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8012e2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8012e5:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8012e8:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8012eb:	c9                   	leave  
  8012ec:	c3                   	ret    

008012ed <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8012ed:	55                   	push   %ebp
  8012ee:	89 e5                	mov    %esp,%ebp
  8012f0:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8012f3:	8d 45 10             	lea    0x10(%ebp),%eax
  8012f6:	83 c0 04             	add    $0x4,%eax
  8012f9:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8012fc:	8b 45 10             	mov    0x10(%ebp),%eax
  8012ff:	ff 75 f4             	pushl  -0xc(%ebp)
  801302:	50                   	push   %eax
  801303:	ff 75 0c             	pushl  0xc(%ebp)
  801306:	ff 75 08             	pushl  0x8(%ebp)
  801309:	e8 89 ff ff ff       	call   801297 <vsnprintf>
  80130e:	83 c4 10             	add    $0x10,%esp
  801311:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801314:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801317:	c9                   	leave  
  801318:	c3                   	ret    

00801319 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801319:	55                   	push   %ebp
  80131a:	89 e5                	mov    %esp,%ebp
  80131c:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80131f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801326:	eb 06                	jmp    80132e <strlen+0x15>
		n++;
  801328:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  80132b:	ff 45 08             	incl   0x8(%ebp)
  80132e:	8b 45 08             	mov    0x8(%ebp),%eax
  801331:	8a 00                	mov    (%eax),%al
  801333:	84 c0                	test   %al,%al
  801335:	75 f1                	jne    801328 <strlen+0xf>
		n++;
	return n;
  801337:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80133a:	c9                   	leave  
  80133b:	c3                   	ret    

0080133c <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  80133c:	55                   	push   %ebp
  80133d:	89 e5                	mov    %esp,%ebp
  80133f:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801342:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801349:	eb 09                	jmp    801354 <strnlen+0x18>
		n++;
  80134b:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80134e:	ff 45 08             	incl   0x8(%ebp)
  801351:	ff 4d 0c             	decl   0xc(%ebp)
  801354:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801358:	74 09                	je     801363 <strnlen+0x27>
  80135a:	8b 45 08             	mov    0x8(%ebp),%eax
  80135d:	8a 00                	mov    (%eax),%al
  80135f:	84 c0                	test   %al,%al
  801361:	75 e8                	jne    80134b <strnlen+0xf>
		n++;
	return n;
  801363:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801366:	c9                   	leave  
  801367:	c3                   	ret    

00801368 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801368:	55                   	push   %ebp
  801369:	89 e5                	mov    %esp,%ebp
  80136b:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  80136e:	8b 45 08             	mov    0x8(%ebp),%eax
  801371:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801374:	90                   	nop
  801375:	8b 45 08             	mov    0x8(%ebp),%eax
  801378:	8d 50 01             	lea    0x1(%eax),%edx
  80137b:	89 55 08             	mov    %edx,0x8(%ebp)
  80137e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801381:	8d 4a 01             	lea    0x1(%edx),%ecx
  801384:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801387:	8a 12                	mov    (%edx),%dl
  801389:	88 10                	mov    %dl,(%eax)
  80138b:	8a 00                	mov    (%eax),%al
  80138d:	84 c0                	test   %al,%al
  80138f:	75 e4                	jne    801375 <strcpy+0xd>
		/* do nothing */;
	return ret;
  801391:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801394:	c9                   	leave  
  801395:	c3                   	ret    

00801396 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801396:	55                   	push   %ebp
  801397:	89 e5                	mov    %esp,%ebp
  801399:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  80139c:	8b 45 08             	mov    0x8(%ebp),%eax
  80139f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8013a2:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013a9:	eb 1f                	jmp    8013ca <strncpy+0x34>
		*dst++ = *src;
  8013ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ae:	8d 50 01             	lea    0x1(%eax),%edx
  8013b1:	89 55 08             	mov    %edx,0x8(%ebp)
  8013b4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013b7:	8a 12                	mov    (%edx),%dl
  8013b9:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8013bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013be:	8a 00                	mov    (%eax),%al
  8013c0:	84 c0                	test   %al,%al
  8013c2:	74 03                	je     8013c7 <strncpy+0x31>
			src++;
  8013c4:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8013c7:	ff 45 fc             	incl   -0x4(%ebp)
  8013ca:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013cd:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013d0:	72 d9                	jb     8013ab <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8013d2:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013d5:	c9                   	leave  
  8013d6:	c3                   	ret    

008013d7 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8013d7:	55                   	push   %ebp
  8013d8:	89 e5                	mov    %esp,%ebp
  8013da:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8013dd:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e0:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8013e3:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8013e7:	74 30                	je     801419 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8013e9:	eb 16                	jmp    801401 <strlcpy+0x2a>
			*dst++ = *src++;
  8013eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ee:	8d 50 01             	lea    0x1(%eax),%edx
  8013f1:	89 55 08             	mov    %edx,0x8(%ebp)
  8013f4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013f7:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013fa:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013fd:	8a 12                	mov    (%edx),%dl
  8013ff:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  801401:	ff 4d 10             	decl   0x10(%ebp)
  801404:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801408:	74 09                	je     801413 <strlcpy+0x3c>
  80140a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80140d:	8a 00                	mov    (%eax),%al
  80140f:	84 c0                	test   %al,%al
  801411:	75 d8                	jne    8013eb <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  801413:	8b 45 08             	mov    0x8(%ebp),%eax
  801416:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801419:	8b 55 08             	mov    0x8(%ebp),%edx
  80141c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80141f:	29 c2                	sub    %eax,%edx
  801421:	89 d0                	mov    %edx,%eax
}
  801423:	c9                   	leave  
  801424:	c3                   	ret    

00801425 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801425:	55                   	push   %ebp
  801426:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801428:	eb 06                	jmp    801430 <strcmp+0xb>
		p++, q++;
  80142a:	ff 45 08             	incl   0x8(%ebp)
  80142d:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801430:	8b 45 08             	mov    0x8(%ebp),%eax
  801433:	8a 00                	mov    (%eax),%al
  801435:	84 c0                	test   %al,%al
  801437:	74 0e                	je     801447 <strcmp+0x22>
  801439:	8b 45 08             	mov    0x8(%ebp),%eax
  80143c:	8a 10                	mov    (%eax),%dl
  80143e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801441:	8a 00                	mov    (%eax),%al
  801443:	38 c2                	cmp    %al,%dl
  801445:	74 e3                	je     80142a <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801447:	8b 45 08             	mov    0x8(%ebp),%eax
  80144a:	8a 00                	mov    (%eax),%al
  80144c:	0f b6 d0             	movzbl %al,%edx
  80144f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801452:	8a 00                	mov    (%eax),%al
  801454:	0f b6 c0             	movzbl %al,%eax
  801457:	29 c2                	sub    %eax,%edx
  801459:	89 d0                	mov    %edx,%eax
}
  80145b:	5d                   	pop    %ebp
  80145c:	c3                   	ret    

0080145d <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  80145d:	55                   	push   %ebp
  80145e:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801460:	eb 09                	jmp    80146b <strncmp+0xe>
		n--, p++, q++;
  801462:	ff 4d 10             	decl   0x10(%ebp)
  801465:	ff 45 08             	incl   0x8(%ebp)
  801468:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  80146b:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80146f:	74 17                	je     801488 <strncmp+0x2b>
  801471:	8b 45 08             	mov    0x8(%ebp),%eax
  801474:	8a 00                	mov    (%eax),%al
  801476:	84 c0                	test   %al,%al
  801478:	74 0e                	je     801488 <strncmp+0x2b>
  80147a:	8b 45 08             	mov    0x8(%ebp),%eax
  80147d:	8a 10                	mov    (%eax),%dl
  80147f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801482:	8a 00                	mov    (%eax),%al
  801484:	38 c2                	cmp    %al,%dl
  801486:	74 da                	je     801462 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801488:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80148c:	75 07                	jne    801495 <strncmp+0x38>
		return 0;
  80148e:	b8 00 00 00 00       	mov    $0x0,%eax
  801493:	eb 14                	jmp    8014a9 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  801495:	8b 45 08             	mov    0x8(%ebp),%eax
  801498:	8a 00                	mov    (%eax),%al
  80149a:	0f b6 d0             	movzbl %al,%edx
  80149d:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014a0:	8a 00                	mov    (%eax),%al
  8014a2:	0f b6 c0             	movzbl %al,%eax
  8014a5:	29 c2                	sub    %eax,%edx
  8014a7:	89 d0                	mov    %edx,%eax
}
  8014a9:	5d                   	pop    %ebp
  8014aa:	c3                   	ret    

008014ab <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8014ab:	55                   	push   %ebp
  8014ac:	89 e5                	mov    %esp,%ebp
  8014ae:	83 ec 04             	sub    $0x4,%esp
  8014b1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014b4:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8014b7:	eb 12                	jmp    8014cb <strchr+0x20>
		if (*s == c)
  8014b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014bc:	8a 00                	mov    (%eax),%al
  8014be:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8014c1:	75 05                	jne    8014c8 <strchr+0x1d>
			return (char *) s;
  8014c3:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c6:	eb 11                	jmp    8014d9 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8014c8:	ff 45 08             	incl   0x8(%ebp)
  8014cb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ce:	8a 00                	mov    (%eax),%al
  8014d0:	84 c0                	test   %al,%al
  8014d2:	75 e5                	jne    8014b9 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8014d4:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8014d9:	c9                   	leave  
  8014da:	c3                   	ret    

008014db <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8014db:	55                   	push   %ebp
  8014dc:	89 e5                	mov    %esp,%ebp
  8014de:	83 ec 04             	sub    $0x4,%esp
  8014e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e4:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8014e7:	eb 0d                	jmp    8014f6 <strfind+0x1b>
		if (*s == c)
  8014e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ec:	8a 00                	mov    (%eax),%al
  8014ee:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8014f1:	74 0e                	je     801501 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8014f3:	ff 45 08             	incl   0x8(%ebp)
  8014f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8014f9:	8a 00                	mov    (%eax),%al
  8014fb:	84 c0                	test   %al,%al
  8014fd:	75 ea                	jne    8014e9 <strfind+0xe>
  8014ff:	eb 01                	jmp    801502 <strfind+0x27>
		if (*s == c)
			break;
  801501:	90                   	nop
	return (char *) s;
  801502:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801505:	c9                   	leave  
  801506:	c3                   	ret    

00801507 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801507:	55                   	push   %ebp
  801508:	89 e5                	mov    %esp,%ebp
  80150a:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  80150d:	8b 45 08             	mov    0x8(%ebp),%eax
  801510:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  801513:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801517:	76 63                	jbe    80157c <memset+0x75>
		uint64 data_block = c;
  801519:	8b 45 0c             	mov    0xc(%ebp),%eax
  80151c:	99                   	cltd   
  80151d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801520:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  801523:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801526:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801529:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  80152d:	c1 e0 08             	shl    $0x8,%eax
  801530:	09 45 f0             	or     %eax,-0x10(%ebp)
  801533:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801536:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801539:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80153c:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801540:	c1 e0 10             	shl    $0x10,%eax
  801543:	09 45 f0             	or     %eax,-0x10(%ebp)
  801546:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801549:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80154c:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80154f:	89 c2                	mov    %eax,%edx
  801551:	b8 00 00 00 00       	mov    $0x0,%eax
  801556:	09 45 f0             	or     %eax,-0x10(%ebp)
  801559:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  80155c:	eb 18                	jmp    801576 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80155e:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801561:	8d 41 08             	lea    0x8(%ecx),%eax
  801564:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801567:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80156a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80156d:	89 01                	mov    %eax,(%ecx)
  80156f:	89 51 04             	mov    %edx,0x4(%ecx)
  801572:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801576:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80157a:	77 e2                	ja     80155e <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  80157c:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801580:	74 23                	je     8015a5 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801582:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801585:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801588:	eb 0e                	jmp    801598 <memset+0x91>
			*p8++ = (uint8)c;
  80158a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80158d:	8d 50 01             	lea    0x1(%eax),%edx
  801590:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801593:	8b 55 0c             	mov    0xc(%ebp),%edx
  801596:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801598:	8b 45 10             	mov    0x10(%ebp),%eax
  80159b:	8d 50 ff             	lea    -0x1(%eax),%edx
  80159e:	89 55 10             	mov    %edx,0x10(%ebp)
  8015a1:	85 c0                	test   %eax,%eax
  8015a3:	75 e5                	jne    80158a <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8015a5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015a8:	c9                   	leave  
  8015a9:	c3                   	ret    

008015aa <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8015aa:	55                   	push   %ebp
  8015ab:	89 e5                	mov    %esp,%ebp
  8015ad:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8015b0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015b3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8015b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8015b9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8015bc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015c0:	76 24                	jbe    8015e6 <memcpy+0x3c>
		while(n >= 8){
  8015c2:	eb 1c                	jmp    8015e0 <memcpy+0x36>
			*d64 = *s64;
  8015c4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015c7:	8b 50 04             	mov    0x4(%eax),%edx
  8015ca:	8b 00                	mov    (%eax),%eax
  8015cc:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8015cf:	89 01                	mov    %eax,(%ecx)
  8015d1:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8015d4:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8015d8:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8015dc:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8015e0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015e4:	77 de                	ja     8015c4 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8015e6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015ea:	74 31                	je     80161d <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8015ec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015ef:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8015f2:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015f5:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8015f8:	eb 16                	jmp    801610 <memcpy+0x66>
			*d8++ = *s8++;
  8015fa:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015fd:	8d 50 01             	lea    0x1(%eax),%edx
  801600:	89 55 f0             	mov    %edx,-0x10(%ebp)
  801603:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801606:	8d 4a 01             	lea    0x1(%edx),%ecx
  801609:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  80160c:	8a 12                	mov    (%edx),%dl
  80160e:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  801610:	8b 45 10             	mov    0x10(%ebp),%eax
  801613:	8d 50 ff             	lea    -0x1(%eax),%edx
  801616:	89 55 10             	mov    %edx,0x10(%ebp)
  801619:	85 c0                	test   %eax,%eax
  80161b:	75 dd                	jne    8015fa <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  80161d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801620:	c9                   	leave  
  801621:	c3                   	ret    

00801622 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  801622:	55                   	push   %ebp
  801623:	89 e5                	mov    %esp,%ebp
  801625:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801628:	8b 45 0c             	mov    0xc(%ebp),%eax
  80162b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80162e:	8b 45 08             	mov    0x8(%ebp),%eax
  801631:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801634:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801637:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80163a:	73 50                	jae    80168c <memmove+0x6a>
  80163c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80163f:	8b 45 10             	mov    0x10(%ebp),%eax
  801642:	01 d0                	add    %edx,%eax
  801644:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801647:	76 43                	jbe    80168c <memmove+0x6a>
		s += n;
  801649:	8b 45 10             	mov    0x10(%ebp),%eax
  80164c:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80164f:	8b 45 10             	mov    0x10(%ebp),%eax
  801652:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801655:	eb 10                	jmp    801667 <memmove+0x45>
			*--d = *--s;
  801657:	ff 4d f8             	decl   -0x8(%ebp)
  80165a:	ff 4d fc             	decl   -0x4(%ebp)
  80165d:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801660:	8a 10                	mov    (%eax),%dl
  801662:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801665:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801667:	8b 45 10             	mov    0x10(%ebp),%eax
  80166a:	8d 50 ff             	lea    -0x1(%eax),%edx
  80166d:	89 55 10             	mov    %edx,0x10(%ebp)
  801670:	85 c0                	test   %eax,%eax
  801672:	75 e3                	jne    801657 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801674:	eb 23                	jmp    801699 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801676:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801679:	8d 50 01             	lea    0x1(%eax),%edx
  80167c:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80167f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801682:	8d 4a 01             	lea    0x1(%edx),%ecx
  801685:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801688:	8a 12                	mov    (%edx),%dl
  80168a:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  80168c:	8b 45 10             	mov    0x10(%ebp),%eax
  80168f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801692:	89 55 10             	mov    %edx,0x10(%ebp)
  801695:	85 c0                	test   %eax,%eax
  801697:	75 dd                	jne    801676 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801699:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80169c:	c9                   	leave  
  80169d:	c3                   	ret    

0080169e <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  80169e:	55                   	push   %ebp
  80169f:	89 e5                	mov    %esp,%ebp
  8016a1:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8016a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8016aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016ad:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8016b0:	eb 2a                	jmp    8016dc <memcmp+0x3e>
		if (*s1 != *s2)
  8016b2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016b5:	8a 10                	mov    (%eax),%dl
  8016b7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016ba:	8a 00                	mov    (%eax),%al
  8016bc:	38 c2                	cmp    %al,%dl
  8016be:	74 16                	je     8016d6 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8016c0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016c3:	8a 00                	mov    (%eax),%al
  8016c5:	0f b6 d0             	movzbl %al,%edx
  8016c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016cb:	8a 00                	mov    (%eax),%al
  8016cd:	0f b6 c0             	movzbl %al,%eax
  8016d0:	29 c2                	sub    %eax,%edx
  8016d2:	89 d0                	mov    %edx,%eax
  8016d4:	eb 18                	jmp    8016ee <memcmp+0x50>
		s1++, s2++;
  8016d6:	ff 45 fc             	incl   -0x4(%ebp)
  8016d9:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8016dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8016df:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016e2:	89 55 10             	mov    %edx,0x10(%ebp)
  8016e5:	85 c0                	test   %eax,%eax
  8016e7:	75 c9                	jne    8016b2 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8016e9:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8016ee:	c9                   	leave  
  8016ef:	c3                   	ret    

008016f0 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8016f0:	55                   	push   %ebp
  8016f1:	89 e5                	mov    %esp,%ebp
  8016f3:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8016f6:	8b 55 08             	mov    0x8(%ebp),%edx
  8016f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8016fc:	01 d0                	add    %edx,%eax
  8016fe:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  801701:	eb 15                	jmp    801718 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  801703:	8b 45 08             	mov    0x8(%ebp),%eax
  801706:	8a 00                	mov    (%eax),%al
  801708:	0f b6 d0             	movzbl %al,%edx
  80170b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80170e:	0f b6 c0             	movzbl %al,%eax
  801711:	39 c2                	cmp    %eax,%edx
  801713:	74 0d                	je     801722 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801715:	ff 45 08             	incl   0x8(%ebp)
  801718:	8b 45 08             	mov    0x8(%ebp),%eax
  80171b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80171e:	72 e3                	jb     801703 <memfind+0x13>
  801720:	eb 01                	jmp    801723 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  801722:	90                   	nop
	return (void *) s;
  801723:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801726:	c9                   	leave  
  801727:	c3                   	ret    

00801728 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801728:	55                   	push   %ebp
  801729:	89 e5                	mov    %esp,%ebp
  80172b:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80172e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801735:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80173c:	eb 03                	jmp    801741 <strtol+0x19>
		s++;
  80173e:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801741:	8b 45 08             	mov    0x8(%ebp),%eax
  801744:	8a 00                	mov    (%eax),%al
  801746:	3c 20                	cmp    $0x20,%al
  801748:	74 f4                	je     80173e <strtol+0x16>
  80174a:	8b 45 08             	mov    0x8(%ebp),%eax
  80174d:	8a 00                	mov    (%eax),%al
  80174f:	3c 09                	cmp    $0x9,%al
  801751:	74 eb                	je     80173e <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801753:	8b 45 08             	mov    0x8(%ebp),%eax
  801756:	8a 00                	mov    (%eax),%al
  801758:	3c 2b                	cmp    $0x2b,%al
  80175a:	75 05                	jne    801761 <strtol+0x39>
		s++;
  80175c:	ff 45 08             	incl   0x8(%ebp)
  80175f:	eb 13                	jmp    801774 <strtol+0x4c>
	else if (*s == '-')
  801761:	8b 45 08             	mov    0x8(%ebp),%eax
  801764:	8a 00                	mov    (%eax),%al
  801766:	3c 2d                	cmp    $0x2d,%al
  801768:	75 0a                	jne    801774 <strtol+0x4c>
		s++, neg = 1;
  80176a:	ff 45 08             	incl   0x8(%ebp)
  80176d:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801774:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801778:	74 06                	je     801780 <strtol+0x58>
  80177a:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80177e:	75 20                	jne    8017a0 <strtol+0x78>
  801780:	8b 45 08             	mov    0x8(%ebp),%eax
  801783:	8a 00                	mov    (%eax),%al
  801785:	3c 30                	cmp    $0x30,%al
  801787:	75 17                	jne    8017a0 <strtol+0x78>
  801789:	8b 45 08             	mov    0x8(%ebp),%eax
  80178c:	40                   	inc    %eax
  80178d:	8a 00                	mov    (%eax),%al
  80178f:	3c 78                	cmp    $0x78,%al
  801791:	75 0d                	jne    8017a0 <strtol+0x78>
		s += 2, base = 16;
  801793:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801797:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  80179e:	eb 28                	jmp    8017c8 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8017a0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017a4:	75 15                	jne    8017bb <strtol+0x93>
  8017a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a9:	8a 00                	mov    (%eax),%al
  8017ab:	3c 30                	cmp    $0x30,%al
  8017ad:	75 0c                	jne    8017bb <strtol+0x93>
		s++, base = 8;
  8017af:	ff 45 08             	incl   0x8(%ebp)
  8017b2:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8017b9:	eb 0d                	jmp    8017c8 <strtol+0xa0>
	else if (base == 0)
  8017bb:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017bf:	75 07                	jne    8017c8 <strtol+0xa0>
		base = 10;
  8017c1:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8017c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cb:	8a 00                	mov    (%eax),%al
  8017cd:	3c 2f                	cmp    $0x2f,%al
  8017cf:	7e 19                	jle    8017ea <strtol+0xc2>
  8017d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d4:	8a 00                	mov    (%eax),%al
  8017d6:	3c 39                	cmp    $0x39,%al
  8017d8:	7f 10                	jg     8017ea <strtol+0xc2>
			dig = *s - '0';
  8017da:	8b 45 08             	mov    0x8(%ebp),%eax
  8017dd:	8a 00                	mov    (%eax),%al
  8017df:	0f be c0             	movsbl %al,%eax
  8017e2:	83 e8 30             	sub    $0x30,%eax
  8017e5:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8017e8:	eb 42                	jmp    80182c <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8017ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ed:	8a 00                	mov    (%eax),%al
  8017ef:	3c 60                	cmp    $0x60,%al
  8017f1:	7e 19                	jle    80180c <strtol+0xe4>
  8017f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f6:	8a 00                	mov    (%eax),%al
  8017f8:	3c 7a                	cmp    $0x7a,%al
  8017fa:	7f 10                	jg     80180c <strtol+0xe4>
			dig = *s - 'a' + 10;
  8017fc:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ff:	8a 00                	mov    (%eax),%al
  801801:	0f be c0             	movsbl %al,%eax
  801804:	83 e8 57             	sub    $0x57,%eax
  801807:	89 45 f4             	mov    %eax,-0xc(%ebp)
  80180a:	eb 20                	jmp    80182c <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  80180c:	8b 45 08             	mov    0x8(%ebp),%eax
  80180f:	8a 00                	mov    (%eax),%al
  801811:	3c 40                	cmp    $0x40,%al
  801813:	7e 39                	jle    80184e <strtol+0x126>
  801815:	8b 45 08             	mov    0x8(%ebp),%eax
  801818:	8a 00                	mov    (%eax),%al
  80181a:	3c 5a                	cmp    $0x5a,%al
  80181c:	7f 30                	jg     80184e <strtol+0x126>
			dig = *s - 'A' + 10;
  80181e:	8b 45 08             	mov    0x8(%ebp),%eax
  801821:	8a 00                	mov    (%eax),%al
  801823:	0f be c0             	movsbl %al,%eax
  801826:	83 e8 37             	sub    $0x37,%eax
  801829:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  80182c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80182f:	3b 45 10             	cmp    0x10(%ebp),%eax
  801832:	7d 19                	jge    80184d <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801834:	ff 45 08             	incl   0x8(%ebp)
  801837:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80183a:	0f af 45 10          	imul   0x10(%ebp),%eax
  80183e:	89 c2                	mov    %eax,%edx
  801840:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801843:	01 d0                	add    %edx,%eax
  801845:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801848:	e9 7b ff ff ff       	jmp    8017c8 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  80184d:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80184e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801852:	74 08                	je     80185c <strtol+0x134>
		*endptr = (char *) s;
  801854:	8b 45 0c             	mov    0xc(%ebp),%eax
  801857:	8b 55 08             	mov    0x8(%ebp),%edx
  80185a:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  80185c:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801860:	74 07                	je     801869 <strtol+0x141>
  801862:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801865:	f7 d8                	neg    %eax
  801867:	eb 03                	jmp    80186c <strtol+0x144>
  801869:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80186c:	c9                   	leave  
  80186d:	c3                   	ret    

0080186e <ltostr>:

void
ltostr(long value, char *str)
{
  80186e:	55                   	push   %ebp
  80186f:	89 e5                	mov    %esp,%ebp
  801871:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801874:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  80187b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801882:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801886:	79 13                	jns    80189b <ltostr+0x2d>
	{
		neg = 1;
  801888:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  80188f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801892:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  801895:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801898:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  80189b:	8b 45 08             	mov    0x8(%ebp),%eax
  80189e:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8018a3:	99                   	cltd   
  8018a4:	f7 f9                	idiv   %ecx
  8018a6:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8018a9:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ac:	8d 50 01             	lea    0x1(%eax),%edx
  8018af:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018b2:	89 c2                	mov    %eax,%edx
  8018b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018b7:	01 d0                	add    %edx,%eax
  8018b9:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8018bc:	83 c2 30             	add    $0x30,%edx
  8018bf:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8018c1:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8018c4:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8018c9:	f7 e9                	imul   %ecx
  8018cb:	c1 fa 02             	sar    $0x2,%edx
  8018ce:	89 c8                	mov    %ecx,%eax
  8018d0:	c1 f8 1f             	sar    $0x1f,%eax
  8018d3:	29 c2                	sub    %eax,%edx
  8018d5:	89 d0                	mov    %edx,%eax
  8018d7:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8018da:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018de:	75 bb                	jne    80189b <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8018e0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8018e7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018ea:	48                   	dec    %eax
  8018eb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8018ee:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8018f2:	74 3d                	je     801931 <ltostr+0xc3>
		start = 1 ;
  8018f4:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8018fb:	eb 34                	jmp    801931 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8018fd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801900:	8b 45 0c             	mov    0xc(%ebp),%eax
  801903:	01 d0                	add    %edx,%eax
  801905:	8a 00                	mov    (%eax),%al
  801907:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  80190a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80190d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801910:	01 c2                	add    %eax,%edx
  801912:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801915:	8b 45 0c             	mov    0xc(%ebp),%eax
  801918:	01 c8                	add    %ecx,%eax
  80191a:	8a 00                	mov    (%eax),%al
  80191c:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80191e:	8b 55 f0             	mov    -0x10(%ebp),%edx
  801921:	8b 45 0c             	mov    0xc(%ebp),%eax
  801924:	01 c2                	add    %eax,%edx
  801926:	8a 45 eb             	mov    -0x15(%ebp),%al
  801929:	88 02                	mov    %al,(%edx)
		start++ ;
  80192b:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80192e:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801931:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801934:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801937:	7c c4                	jl     8018fd <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801939:	8b 55 f8             	mov    -0x8(%ebp),%edx
  80193c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80193f:	01 d0                	add    %edx,%eax
  801941:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801944:	90                   	nop
  801945:	c9                   	leave  
  801946:	c3                   	ret    

00801947 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801947:	55                   	push   %ebp
  801948:	89 e5                	mov    %esp,%ebp
  80194a:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  80194d:	ff 75 08             	pushl  0x8(%ebp)
  801950:	e8 c4 f9 ff ff       	call   801319 <strlen>
  801955:	83 c4 04             	add    $0x4,%esp
  801958:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  80195b:	ff 75 0c             	pushl  0xc(%ebp)
  80195e:	e8 b6 f9 ff ff       	call   801319 <strlen>
  801963:	83 c4 04             	add    $0x4,%esp
  801966:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801969:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801970:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801977:	eb 17                	jmp    801990 <strcconcat+0x49>
		final[s] = str1[s] ;
  801979:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80197c:	8b 45 10             	mov    0x10(%ebp),%eax
  80197f:	01 c2                	add    %eax,%edx
  801981:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801984:	8b 45 08             	mov    0x8(%ebp),%eax
  801987:	01 c8                	add    %ecx,%eax
  801989:	8a 00                	mov    (%eax),%al
  80198b:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  80198d:	ff 45 fc             	incl   -0x4(%ebp)
  801990:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801993:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801996:	7c e1                	jl     801979 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801998:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  80199f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8019a6:	eb 1f                	jmp    8019c7 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8019a8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019ab:	8d 50 01             	lea    0x1(%eax),%edx
  8019ae:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8019b1:	89 c2                	mov    %eax,%edx
  8019b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8019b6:	01 c2                	add    %eax,%edx
  8019b8:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8019bb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019be:	01 c8                	add    %ecx,%eax
  8019c0:	8a 00                	mov    (%eax),%al
  8019c2:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8019c4:	ff 45 f8             	incl   -0x8(%ebp)
  8019c7:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019ca:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8019cd:	7c d9                	jl     8019a8 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8019cf:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8019d5:	01 d0                	add    %edx,%eax
  8019d7:	c6 00 00             	movb   $0x0,(%eax)
}
  8019da:	90                   	nop
  8019db:	c9                   	leave  
  8019dc:	c3                   	ret    

008019dd <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8019dd:	55                   	push   %ebp
  8019de:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8019e0:	8b 45 14             	mov    0x14(%ebp),%eax
  8019e3:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8019e9:	8b 45 14             	mov    0x14(%ebp),%eax
  8019ec:	8b 00                	mov    (%eax),%eax
  8019ee:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8019f5:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f8:	01 d0                	add    %edx,%eax
  8019fa:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a00:	eb 0c                	jmp    801a0e <strsplit+0x31>
			*string++ = 0;
  801a02:	8b 45 08             	mov    0x8(%ebp),%eax
  801a05:	8d 50 01             	lea    0x1(%eax),%edx
  801a08:	89 55 08             	mov    %edx,0x8(%ebp)
  801a0b:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a0e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a11:	8a 00                	mov    (%eax),%al
  801a13:	84 c0                	test   %al,%al
  801a15:	74 18                	je     801a2f <strsplit+0x52>
  801a17:	8b 45 08             	mov    0x8(%ebp),%eax
  801a1a:	8a 00                	mov    (%eax),%al
  801a1c:	0f be c0             	movsbl %al,%eax
  801a1f:	50                   	push   %eax
  801a20:	ff 75 0c             	pushl  0xc(%ebp)
  801a23:	e8 83 fa ff ff       	call   8014ab <strchr>
  801a28:	83 c4 08             	add    $0x8,%esp
  801a2b:	85 c0                	test   %eax,%eax
  801a2d:	75 d3                	jne    801a02 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a2f:	8b 45 08             	mov    0x8(%ebp),%eax
  801a32:	8a 00                	mov    (%eax),%al
  801a34:	84 c0                	test   %al,%al
  801a36:	74 5a                	je     801a92 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a38:	8b 45 14             	mov    0x14(%ebp),%eax
  801a3b:	8b 00                	mov    (%eax),%eax
  801a3d:	83 f8 0f             	cmp    $0xf,%eax
  801a40:	75 07                	jne    801a49 <strsplit+0x6c>
		{
			return 0;
  801a42:	b8 00 00 00 00       	mov    $0x0,%eax
  801a47:	eb 66                	jmp    801aaf <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801a49:	8b 45 14             	mov    0x14(%ebp),%eax
  801a4c:	8b 00                	mov    (%eax),%eax
  801a4e:	8d 48 01             	lea    0x1(%eax),%ecx
  801a51:	8b 55 14             	mov    0x14(%ebp),%edx
  801a54:	89 0a                	mov    %ecx,(%edx)
  801a56:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a5d:	8b 45 10             	mov    0x10(%ebp),%eax
  801a60:	01 c2                	add    %eax,%edx
  801a62:	8b 45 08             	mov    0x8(%ebp),%eax
  801a65:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801a67:	eb 03                	jmp    801a6c <strsplit+0x8f>
			string++;
  801a69:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801a6c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a6f:	8a 00                	mov    (%eax),%al
  801a71:	84 c0                	test   %al,%al
  801a73:	74 8b                	je     801a00 <strsplit+0x23>
  801a75:	8b 45 08             	mov    0x8(%ebp),%eax
  801a78:	8a 00                	mov    (%eax),%al
  801a7a:	0f be c0             	movsbl %al,%eax
  801a7d:	50                   	push   %eax
  801a7e:	ff 75 0c             	pushl  0xc(%ebp)
  801a81:	e8 25 fa ff ff       	call   8014ab <strchr>
  801a86:	83 c4 08             	add    $0x8,%esp
  801a89:	85 c0                	test   %eax,%eax
  801a8b:	74 dc                	je     801a69 <strsplit+0x8c>
			string++;
	}
  801a8d:	e9 6e ff ff ff       	jmp    801a00 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801a92:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801a93:	8b 45 14             	mov    0x14(%ebp),%eax
  801a96:	8b 00                	mov    (%eax),%eax
  801a98:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a9f:	8b 45 10             	mov    0x10(%ebp),%eax
  801aa2:	01 d0                	add    %edx,%eax
  801aa4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801aaa:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801aaf:	c9                   	leave  
  801ab0:	c3                   	ret    

00801ab1 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801ab1:	55                   	push   %ebp
  801ab2:	89 e5                	mov    %esp,%ebp
  801ab4:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801ab7:	8b 45 08             	mov    0x8(%ebp),%eax
  801aba:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801abd:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801ac4:	eb 4a                	jmp    801b10 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801ac6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ac9:	8b 45 08             	mov    0x8(%ebp),%eax
  801acc:	01 c2                	add    %eax,%edx
  801ace:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801ad1:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ad4:	01 c8                	add    %ecx,%eax
  801ad6:	8a 00                	mov    (%eax),%al
  801ad8:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801ada:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801add:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ae0:	01 d0                	add    %edx,%eax
  801ae2:	8a 00                	mov    (%eax),%al
  801ae4:	3c 40                	cmp    $0x40,%al
  801ae6:	7e 25                	jle    801b0d <str2lower+0x5c>
  801ae8:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801aeb:	8b 45 0c             	mov    0xc(%ebp),%eax
  801aee:	01 d0                	add    %edx,%eax
  801af0:	8a 00                	mov    (%eax),%al
  801af2:	3c 5a                	cmp    $0x5a,%al
  801af4:	7f 17                	jg     801b0d <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801af6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801af9:	8b 45 08             	mov    0x8(%ebp),%eax
  801afc:	01 d0                	add    %edx,%eax
  801afe:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b01:	8b 55 08             	mov    0x8(%ebp),%edx
  801b04:	01 ca                	add    %ecx,%edx
  801b06:	8a 12                	mov    (%edx),%dl
  801b08:	83 c2 20             	add    $0x20,%edx
  801b0b:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b0d:	ff 45 fc             	incl   -0x4(%ebp)
  801b10:	ff 75 0c             	pushl  0xc(%ebp)
  801b13:	e8 01 f8 ff ff       	call   801319 <strlen>
  801b18:	83 c4 04             	add    $0x4,%esp
  801b1b:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b1e:	7f a6                	jg     801ac6 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b20:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b23:	c9                   	leave  
  801b24:	c3                   	ret    

00801b25 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801b25:	55                   	push   %ebp
  801b26:	89 e5                	mov    %esp,%ebp
  801b28:	57                   	push   %edi
  801b29:	56                   	push   %esi
  801b2a:	53                   	push   %ebx
  801b2b:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801b2e:	8b 45 08             	mov    0x8(%ebp),%eax
  801b31:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b34:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b37:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b3a:	8b 7d 18             	mov    0x18(%ebp),%edi
  801b3d:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801b40:	cd 30                	int    $0x30
  801b42:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801b45:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801b48:	83 c4 10             	add    $0x10,%esp
  801b4b:	5b                   	pop    %ebx
  801b4c:	5e                   	pop    %esi
  801b4d:	5f                   	pop    %edi
  801b4e:	5d                   	pop    %ebp
  801b4f:	c3                   	ret    

00801b50 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801b50:	55                   	push   %ebp
  801b51:	89 e5                	mov    %esp,%ebp
  801b53:	83 ec 04             	sub    $0x4,%esp
  801b56:	8b 45 10             	mov    0x10(%ebp),%eax
  801b59:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801b5c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b5f:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801b63:	8b 45 08             	mov    0x8(%ebp),%eax
  801b66:	6a 00                	push   $0x0
  801b68:	51                   	push   %ecx
  801b69:	52                   	push   %edx
  801b6a:	ff 75 0c             	pushl  0xc(%ebp)
  801b6d:	50                   	push   %eax
  801b6e:	6a 00                	push   $0x0
  801b70:	e8 b0 ff ff ff       	call   801b25 <syscall>
  801b75:	83 c4 18             	add    $0x18,%esp
}
  801b78:	90                   	nop
  801b79:	c9                   	leave  
  801b7a:	c3                   	ret    

00801b7b <sys_cgetc>:

int
sys_cgetc(void)
{
  801b7b:	55                   	push   %ebp
  801b7c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801b7e:	6a 00                	push   $0x0
  801b80:	6a 00                	push   $0x0
  801b82:	6a 00                	push   $0x0
  801b84:	6a 00                	push   $0x0
  801b86:	6a 00                	push   $0x0
  801b88:	6a 02                	push   $0x2
  801b8a:	e8 96 ff ff ff       	call   801b25 <syscall>
  801b8f:	83 c4 18             	add    $0x18,%esp
}
  801b92:	c9                   	leave  
  801b93:	c3                   	ret    

00801b94 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801b94:	55                   	push   %ebp
  801b95:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801b97:	6a 00                	push   $0x0
  801b99:	6a 00                	push   $0x0
  801b9b:	6a 00                	push   $0x0
  801b9d:	6a 00                	push   $0x0
  801b9f:	6a 00                	push   $0x0
  801ba1:	6a 03                	push   $0x3
  801ba3:	e8 7d ff ff ff       	call   801b25 <syscall>
  801ba8:	83 c4 18             	add    $0x18,%esp
}
  801bab:	90                   	nop
  801bac:	c9                   	leave  
  801bad:	c3                   	ret    

00801bae <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801bae:	55                   	push   %ebp
  801baf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801bb1:	6a 00                	push   $0x0
  801bb3:	6a 00                	push   $0x0
  801bb5:	6a 00                	push   $0x0
  801bb7:	6a 00                	push   $0x0
  801bb9:	6a 00                	push   $0x0
  801bbb:	6a 04                	push   $0x4
  801bbd:	e8 63 ff ff ff       	call   801b25 <syscall>
  801bc2:	83 c4 18             	add    $0x18,%esp
}
  801bc5:	90                   	nop
  801bc6:	c9                   	leave  
  801bc7:	c3                   	ret    

00801bc8 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801bc8:	55                   	push   %ebp
  801bc9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801bcb:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bce:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd1:	6a 00                	push   $0x0
  801bd3:	6a 00                	push   $0x0
  801bd5:	6a 00                	push   $0x0
  801bd7:	52                   	push   %edx
  801bd8:	50                   	push   %eax
  801bd9:	6a 08                	push   $0x8
  801bdb:	e8 45 ff ff ff       	call   801b25 <syscall>
  801be0:	83 c4 18             	add    $0x18,%esp
}
  801be3:	c9                   	leave  
  801be4:	c3                   	ret    

00801be5 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801be5:	55                   	push   %ebp
  801be6:	89 e5                	mov    %esp,%ebp
  801be8:	56                   	push   %esi
  801be9:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801bea:	8b 75 18             	mov    0x18(%ebp),%esi
  801bed:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801bf0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801bf3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bf6:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf9:	56                   	push   %esi
  801bfa:	53                   	push   %ebx
  801bfb:	51                   	push   %ecx
  801bfc:	52                   	push   %edx
  801bfd:	50                   	push   %eax
  801bfe:	6a 09                	push   $0x9
  801c00:	e8 20 ff ff ff       	call   801b25 <syscall>
  801c05:	83 c4 18             	add    $0x18,%esp
}
  801c08:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801c0b:	5b                   	pop    %ebx
  801c0c:	5e                   	pop    %esi
  801c0d:	5d                   	pop    %ebp
  801c0e:	c3                   	ret    

00801c0f <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801c0f:	55                   	push   %ebp
  801c10:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801c12:	6a 00                	push   $0x0
  801c14:	6a 00                	push   $0x0
  801c16:	6a 00                	push   $0x0
  801c18:	6a 00                	push   $0x0
  801c1a:	ff 75 08             	pushl  0x8(%ebp)
  801c1d:	6a 0a                	push   $0xa
  801c1f:	e8 01 ff ff ff       	call   801b25 <syscall>
  801c24:	83 c4 18             	add    $0x18,%esp
}
  801c27:	c9                   	leave  
  801c28:	c3                   	ret    

00801c29 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801c29:	55                   	push   %ebp
  801c2a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801c2c:	6a 00                	push   $0x0
  801c2e:	6a 00                	push   $0x0
  801c30:	6a 00                	push   $0x0
  801c32:	ff 75 0c             	pushl  0xc(%ebp)
  801c35:	ff 75 08             	pushl  0x8(%ebp)
  801c38:	6a 0b                	push   $0xb
  801c3a:	e8 e6 fe ff ff       	call   801b25 <syscall>
  801c3f:	83 c4 18             	add    $0x18,%esp
}
  801c42:	c9                   	leave  
  801c43:	c3                   	ret    

00801c44 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801c44:	55                   	push   %ebp
  801c45:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801c47:	6a 00                	push   $0x0
  801c49:	6a 00                	push   $0x0
  801c4b:	6a 00                	push   $0x0
  801c4d:	6a 00                	push   $0x0
  801c4f:	6a 00                	push   $0x0
  801c51:	6a 0c                	push   $0xc
  801c53:	e8 cd fe ff ff       	call   801b25 <syscall>
  801c58:	83 c4 18             	add    $0x18,%esp
}
  801c5b:	c9                   	leave  
  801c5c:	c3                   	ret    

00801c5d <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801c5d:	55                   	push   %ebp
  801c5e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801c60:	6a 00                	push   $0x0
  801c62:	6a 00                	push   $0x0
  801c64:	6a 00                	push   $0x0
  801c66:	6a 00                	push   $0x0
  801c68:	6a 00                	push   $0x0
  801c6a:	6a 0d                	push   $0xd
  801c6c:	e8 b4 fe ff ff       	call   801b25 <syscall>
  801c71:	83 c4 18             	add    $0x18,%esp
}
  801c74:	c9                   	leave  
  801c75:	c3                   	ret    

00801c76 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801c76:	55                   	push   %ebp
  801c77:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801c79:	6a 00                	push   $0x0
  801c7b:	6a 00                	push   $0x0
  801c7d:	6a 00                	push   $0x0
  801c7f:	6a 00                	push   $0x0
  801c81:	6a 00                	push   $0x0
  801c83:	6a 0e                	push   $0xe
  801c85:	e8 9b fe ff ff       	call   801b25 <syscall>
  801c8a:	83 c4 18             	add    $0x18,%esp
}
  801c8d:	c9                   	leave  
  801c8e:	c3                   	ret    

00801c8f <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801c8f:	55                   	push   %ebp
  801c90:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801c92:	6a 00                	push   $0x0
  801c94:	6a 00                	push   $0x0
  801c96:	6a 00                	push   $0x0
  801c98:	6a 00                	push   $0x0
  801c9a:	6a 00                	push   $0x0
  801c9c:	6a 0f                	push   $0xf
  801c9e:	e8 82 fe ff ff       	call   801b25 <syscall>
  801ca3:	83 c4 18             	add    $0x18,%esp
}
  801ca6:	c9                   	leave  
  801ca7:	c3                   	ret    

00801ca8 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801ca8:	55                   	push   %ebp
  801ca9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801cab:	6a 00                	push   $0x0
  801cad:	6a 00                	push   $0x0
  801caf:	6a 00                	push   $0x0
  801cb1:	6a 00                	push   $0x0
  801cb3:	ff 75 08             	pushl  0x8(%ebp)
  801cb6:	6a 10                	push   $0x10
  801cb8:	e8 68 fe ff ff       	call   801b25 <syscall>
  801cbd:	83 c4 18             	add    $0x18,%esp
}
  801cc0:	c9                   	leave  
  801cc1:	c3                   	ret    

00801cc2 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801cc2:	55                   	push   %ebp
  801cc3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801cc5:	6a 00                	push   $0x0
  801cc7:	6a 00                	push   $0x0
  801cc9:	6a 00                	push   $0x0
  801ccb:	6a 00                	push   $0x0
  801ccd:	6a 00                	push   $0x0
  801ccf:	6a 11                	push   $0x11
  801cd1:	e8 4f fe ff ff       	call   801b25 <syscall>
  801cd6:	83 c4 18             	add    $0x18,%esp
}
  801cd9:	90                   	nop
  801cda:	c9                   	leave  
  801cdb:	c3                   	ret    

00801cdc <sys_cputc>:

void
sys_cputc(const char c)
{
  801cdc:	55                   	push   %ebp
  801cdd:	89 e5                	mov    %esp,%ebp
  801cdf:	83 ec 04             	sub    $0x4,%esp
  801ce2:	8b 45 08             	mov    0x8(%ebp),%eax
  801ce5:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801ce8:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801cec:	6a 00                	push   $0x0
  801cee:	6a 00                	push   $0x0
  801cf0:	6a 00                	push   $0x0
  801cf2:	6a 00                	push   $0x0
  801cf4:	50                   	push   %eax
  801cf5:	6a 01                	push   $0x1
  801cf7:	e8 29 fe ff ff       	call   801b25 <syscall>
  801cfc:	83 c4 18             	add    $0x18,%esp
}
  801cff:	90                   	nop
  801d00:	c9                   	leave  
  801d01:	c3                   	ret    

00801d02 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801d02:	55                   	push   %ebp
  801d03:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801d05:	6a 00                	push   $0x0
  801d07:	6a 00                	push   $0x0
  801d09:	6a 00                	push   $0x0
  801d0b:	6a 00                	push   $0x0
  801d0d:	6a 00                	push   $0x0
  801d0f:	6a 14                	push   $0x14
  801d11:	e8 0f fe ff ff       	call   801b25 <syscall>
  801d16:	83 c4 18             	add    $0x18,%esp
}
  801d19:	90                   	nop
  801d1a:	c9                   	leave  
  801d1b:	c3                   	ret    

00801d1c <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801d1c:	55                   	push   %ebp
  801d1d:	89 e5                	mov    %esp,%ebp
  801d1f:	83 ec 04             	sub    $0x4,%esp
  801d22:	8b 45 10             	mov    0x10(%ebp),%eax
  801d25:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801d28:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d2b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d2f:	8b 45 08             	mov    0x8(%ebp),%eax
  801d32:	6a 00                	push   $0x0
  801d34:	51                   	push   %ecx
  801d35:	52                   	push   %edx
  801d36:	ff 75 0c             	pushl  0xc(%ebp)
  801d39:	50                   	push   %eax
  801d3a:	6a 15                	push   $0x15
  801d3c:	e8 e4 fd ff ff       	call   801b25 <syscall>
  801d41:	83 c4 18             	add    $0x18,%esp
}
  801d44:	c9                   	leave  
  801d45:	c3                   	ret    

00801d46 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801d46:	55                   	push   %ebp
  801d47:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801d49:	8b 55 10             	mov    0x10(%ebp),%edx
  801d4c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d4f:	6a 00                	push   $0x0
  801d51:	6a 00                	push   $0x0
  801d53:	52                   	push   %edx
  801d54:	50                   	push   %eax
  801d55:	ff 75 08             	pushl  0x8(%ebp)
  801d58:	6a 16                	push   $0x16
  801d5a:	e8 c6 fd ff ff       	call   801b25 <syscall>
  801d5f:	83 c4 18             	add    $0x18,%esp
}
  801d62:	c9                   	leave  
  801d63:	c3                   	ret    

00801d64 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801d64:	55                   	push   %ebp
  801d65:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801d67:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d6a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d6d:	6a 00                	push   $0x0
  801d6f:	6a 00                	push   $0x0
  801d71:	6a 00                	push   $0x0
  801d73:	52                   	push   %edx
  801d74:	50                   	push   %eax
  801d75:	6a 17                	push   $0x17
  801d77:	e8 a9 fd ff ff       	call   801b25 <syscall>
  801d7c:	83 c4 18             	add    $0x18,%esp
}
  801d7f:	c9                   	leave  
  801d80:	c3                   	ret    

00801d81 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801d81:	55                   	push   %ebp
  801d82:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801d84:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d87:	8b 45 08             	mov    0x8(%ebp),%eax
  801d8a:	6a 00                	push   $0x0
  801d8c:	6a 00                	push   $0x0
  801d8e:	6a 00                	push   $0x0
  801d90:	52                   	push   %edx
  801d91:	50                   	push   %eax
  801d92:	6a 18                	push   $0x18
  801d94:	e8 8c fd ff ff       	call   801b25 <syscall>
  801d99:	83 c4 18             	add    $0x18,%esp
}
  801d9c:	c9                   	leave  
  801d9d:	c3                   	ret    

00801d9e <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801d9e:	55                   	push   %ebp
  801d9f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801da1:	8b 45 08             	mov    0x8(%ebp),%eax
  801da4:	6a 00                	push   $0x0
  801da6:	ff 75 14             	pushl  0x14(%ebp)
  801da9:	ff 75 10             	pushl  0x10(%ebp)
  801dac:	ff 75 0c             	pushl  0xc(%ebp)
  801daf:	50                   	push   %eax
  801db0:	6a 19                	push   $0x19
  801db2:	e8 6e fd ff ff       	call   801b25 <syscall>
  801db7:	83 c4 18             	add    $0x18,%esp
}
  801dba:	c9                   	leave  
  801dbb:	c3                   	ret    

00801dbc <sys_run_env>:

void sys_run_env(int32 envId)
{
  801dbc:	55                   	push   %ebp
  801dbd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801dbf:	8b 45 08             	mov    0x8(%ebp),%eax
  801dc2:	6a 00                	push   $0x0
  801dc4:	6a 00                	push   $0x0
  801dc6:	6a 00                	push   $0x0
  801dc8:	6a 00                	push   $0x0
  801dca:	50                   	push   %eax
  801dcb:	6a 1a                	push   $0x1a
  801dcd:	e8 53 fd ff ff       	call   801b25 <syscall>
  801dd2:	83 c4 18             	add    $0x18,%esp
}
  801dd5:	90                   	nop
  801dd6:	c9                   	leave  
  801dd7:	c3                   	ret    

00801dd8 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801dd8:	55                   	push   %ebp
  801dd9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801ddb:	8b 45 08             	mov    0x8(%ebp),%eax
  801dde:	6a 00                	push   $0x0
  801de0:	6a 00                	push   $0x0
  801de2:	6a 00                	push   $0x0
  801de4:	6a 00                	push   $0x0
  801de6:	50                   	push   %eax
  801de7:	6a 1b                	push   $0x1b
  801de9:	e8 37 fd ff ff       	call   801b25 <syscall>
  801dee:	83 c4 18             	add    $0x18,%esp
}
  801df1:	c9                   	leave  
  801df2:	c3                   	ret    

00801df3 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801df3:	55                   	push   %ebp
  801df4:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801df6:	6a 00                	push   $0x0
  801df8:	6a 00                	push   $0x0
  801dfa:	6a 00                	push   $0x0
  801dfc:	6a 00                	push   $0x0
  801dfe:	6a 00                	push   $0x0
  801e00:	6a 05                	push   $0x5
  801e02:	e8 1e fd ff ff       	call   801b25 <syscall>
  801e07:	83 c4 18             	add    $0x18,%esp
}
  801e0a:	c9                   	leave  
  801e0b:	c3                   	ret    

00801e0c <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801e0c:	55                   	push   %ebp
  801e0d:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801e0f:	6a 00                	push   $0x0
  801e11:	6a 00                	push   $0x0
  801e13:	6a 00                	push   $0x0
  801e15:	6a 00                	push   $0x0
  801e17:	6a 00                	push   $0x0
  801e19:	6a 06                	push   $0x6
  801e1b:	e8 05 fd ff ff       	call   801b25 <syscall>
  801e20:	83 c4 18             	add    $0x18,%esp
}
  801e23:	c9                   	leave  
  801e24:	c3                   	ret    

00801e25 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801e25:	55                   	push   %ebp
  801e26:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801e28:	6a 00                	push   $0x0
  801e2a:	6a 00                	push   $0x0
  801e2c:	6a 00                	push   $0x0
  801e2e:	6a 00                	push   $0x0
  801e30:	6a 00                	push   $0x0
  801e32:	6a 07                	push   $0x7
  801e34:	e8 ec fc ff ff       	call   801b25 <syscall>
  801e39:	83 c4 18             	add    $0x18,%esp
}
  801e3c:	c9                   	leave  
  801e3d:	c3                   	ret    

00801e3e <sys_exit_env>:


void sys_exit_env(void)
{
  801e3e:	55                   	push   %ebp
  801e3f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801e41:	6a 00                	push   $0x0
  801e43:	6a 00                	push   $0x0
  801e45:	6a 00                	push   $0x0
  801e47:	6a 00                	push   $0x0
  801e49:	6a 00                	push   $0x0
  801e4b:	6a 1c                	push   $0x1c
  801e4d:	e8 d3 fc ff ff       	call   801b25 <syscall>
  801e52:	83 c4 18             	add    $0x18,%esp
}
  801e55:	90                   	nop
  801e56:	c9                   	leave  
  801e57:	c3                   	ret    

00801e58 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801e58:	55                   	push   %ebp
  801e59:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801e5b:	6a 00                	push   $0x0
  801e5d:	6a 00                	push   $0x0
  801e5f:	ff 75 10             	pushl  0x10(%ebp)
  801e62:	ff 75 0c             	pushl  0xc(%ebp)
  801e65:	ff 75 08             	pushl  0x8(%ebp)
  801e68:	6a 13                	push   $0x13
  801e6a:	e8 b6 fc ff ff       	call   801b25 <syscall>
  801e6f:	83 c4 18             	add    $0x18,%esp
	return ;
  801e72:	90                   	nop
}
  801e73:	c9                   	leave  
  801e74:	c3                   	ret    

00801e75 <sys_rcr2>:
uint32 sys_rcr2()
{
  801e75:	55                   	push   %ebp
  801e76:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801e78:	6a 00                	push   $0x0
  801e7a:	6a 00                	push   $0x0
  801e7c:	6a 00                	push   $0x0
  801e7e:	6a 00                	push   $0x0
  801e80:	6a 00                	push   $0x0
  801e82:	6a 1e                	push   $0x1e
  801e84:	e8 9c fc ff ff       	call   801b25 <syscall>
  801e89:	83 c4 18             	add    $0x18,%esp
}
  801e8c:	c9                   	leave  
  801e8d:	c3                   	ret    

00801e8e <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801e8e:	55                   	push   %ebp
  801e8f:	89 e5                	mov    %esp,%ebp
  801e91:	83 ec 04             	sub    $0x4,%esp
  801e94:	8b 45 08             	mov    0x8(%ebp),%eax
  801e97:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801e9a:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801e9e:	6a 00                	push   $0x0
  801ea0:	6a 00                	push   $0x0
  801ea2:	6a 00                	push   $0x0
  801ea4:	6a 00                	push   $0x0
  801ea6:	50                   	push   %eax
  801ea7:	6a 1f                	push   $0x1f
  801ea9:	e8 77 fc ff ff       	call   801b25 <syscall>
  801eae:	83 c4 18             	add    $0x18,%esp
	return ;
  801eb1:	90                   	nop
}
  801eb2:	c9                   	leave  
  801eb3:	c3                   	ret    

00801eb4 <rsttst>:
void rsttst()
{
  801eb4:	55                   	push   %ebp
  801eb5:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801eb7:	6a 00                	push   $0x0
  801eb9:	6a 00                	push   $0x0
  801ebb:	6a 00                	push   $0x0
  801ebd:	6a 00                	push   $0x0
  801ebf:	6a 00                	push   $0x0
  801ec1:	6a 21                	push   $0x21
  801ec3:	e8 5d fc ff ff       	call   801b25 <syscall>
  801ec8:	83 c4 18             	add    $0x18,%esp
	return ;
  801ecb:	90                   	nop
}
  801ecc:	c9                   	leave  
  801ecd:	c3                   	ret    

00801ece <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801ece:	55                   	push   %ebp
  801ecf:	89 e5                	mov    %esp,%ebp
  801ed1:	83 ec 04             	sub    $0x4,%esp
  801ed4:	8b 45 14             	mov    0x14(%ebp),%eax
  801ed7:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801eda:	8b 55 18             	mov    0x18(%ebp),%edx
  801edd:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ee1:	52                   	push   %edx
  801ee2:	50                   	push   %eax
  801ee3:	ff 75 10             	pushl  0x10(%ebp)
  801ee6:	ff 75 0c             	pushl  0xc(%ebp)
  801ee9:	ff 75 08             	pushl  0x8(%ebp)
  801eec:	6a 20                	push   $0x20
  801eee:	e8 32 fc ff ff       	call   801b25 <syscall>
  801ef3:	83 c4 18             	add    $0x18,%esp
	return ;
  801ef6:	90                   	nop
}
  801ef7:	c9                   	leave  
  801ef8:	c3                   	ret    

00801ef9 <chktst>:
void chktst(uint32 n)
{
  801ef9:	55                   	push   %ebp
  801efa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801efc:	6a 00                	push   $0x0
  801efe:	6a 00                	push   $0x0
  801f00:	6a 00                	push   $0x0
  801f02:	6a 00                	push   $0x0
  801f04:	ff 75 08             	pushl  0x8(%ebp)
  801f07:	6a 22                	push   $0x22
  801f09:	e8 17 fc ff ff       	call   801b25 <syscall>
  801f0e:	83 c4 18             	add    $0x18,%esp
	return ;
  801f11:	90                   	nop
}
  801f12:	c9                   	leave  
  801f13:	c3                   	ret    

00801f14 <inctst>:

void inctst()
{
  801f14:	55                   	push   %ebp
  801f15:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801f17:	6a 00                	push   $0x0
  801f19:	6a 00                	push   $0x0
  801f1b:	6a 00                	push   $0x0
  801f1d:	6a 00                	push   $0x0
  801f1f:	6a 00                	push   $0x0
  801f21:	6a 23                	push   $0x23
  801f23:	e8 fd fb ff ff       	call   801b25 <syscall>
  801f28:	83 c4 18             	add    $0x18,%esp
	return ;
  801f2b:	90                   	nop
}
  801f2c:	c9                   	leave  
  801f2d:	c3                   	ret    

00801f2e <gettst>:
uint32 gettst()
{
  801f2e:	55                   	push   %ebp
  801f2f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801f31:	6a 00                	push   $0x0
  801f33:	6a 00                	push   $0x0
  801f35:	6a 00                	push   $0x0
  801f37:	6a 00                	push   $0x0
  801f39:	6a 00                	push   $0x0
  801f3b:	6a 24                	push   $0x24
  801f3d:	e8 e3 fb ff ff       	call   801b25 <syscall>
  801f42:	83 c4 18             	add    $0x18,%esp
}
  801f45:	c9                   	leave  
  801f46:	c3                   	ret    

00801f47 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801f47:	55                   	push   %ebp
  801f48:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801f4a:	6a 00                	push   $0x0
  801f4c:	6a 00                	push   $0x0
  801f4e:	6a 00                	push   $0x0
  801f50:	6a 00                	push   $0x0
  801f52:	6a 00                	push   $0x0
  801f54:	6a 25                	push   $0x25
  801f56:	e8 ca fb ff ff       	call   801b25 <syscall>
  801f5b:	83 c4 18             	add    $0x18,%esp
  801f5e:	a3 b8 c0 68 04       	mov    %eax,0x468c0b8
	return uheapPlaceStrategy ;
  801f63:	a1 b8 c0 68 04       	mov    0x468c0b8,%eax
}
  801f68:	c9                   	leave  
  801f69:	c3                   	ret    

00801f6a <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801f6a:	55                   	push   %ebp
  801f6b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801f6d:	8b 45 08             	mov    0x8(%ebp),%eax
  801f70:	a3 b8 c0 68 04       	mov    %eax,0x468c0b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801f75:	6a 00                	push   $0x0
  801f77:	6a 00                	push   $0x0
  801f79:	6a 00                	push   $0x0
  801f7b:	6a 00                	push   $0x0
  801f7d:	ff 75 08             	pushl  0x8(%ebp)
  801f80:	6a 26                	push   $0x26
  801f82:	e8 9e fb ff ff       	call   801b25 <syscall>
  801f87:	83 c4 18             	add    $0x18,%esp
	return ;
  801f8a:	90                   	nop
}
  801f8b:	c9                   	leave  
  801f8c:	c3                   	ret    

00801f8d <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801f8d:	55                   	push   %ebp
  801f8e:	89 e5                	mov    %esp,%ebp
  801f90:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801f91:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801f94:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801f97:	8b 55 0c             	mov    0xc(%ebp),%edx
  801f9a:	8b 45 08             	mov    0x8(%ebp),%eax
  801f9d:	6a 00                	push   $0x0
  801f9f:	53                   	push   %ebx
  801fa0:	51                   	push   %ecx
  801fa1:	52                   	push   %edx
  801fa2:	50                   	push   %eax
  801fa3:	6a 27                	push   $0x27
  801fa5:	e8 7b fb ff ff       	call   801b25 <syscall>
  801faa:	83 c4 18             	add    $0x18,%esp
}
  801fad:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801fb0:	c9                   	leave  
  801fb1:	c3                   	ret    

00801fb2 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801fb2:	55                   	push   %ebp
  801fb3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801fb5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fb8:	8b 45 08             	mov    0x8(%ebp),%eax
  801fbb:	6a 00                	push   $0x0
  801fbd:	6a 00                	push   $0x0
  801fbf:	6a 00                	push   $0x0
  801fc1:	52                   	push   %edx
  801fc2:	50                   	push   %eax
  801fc3:	6a 28                	push   $0x28
  801fc5:	e8 5b fb ff ff       	call   801b25 <syscall>
  801fca:	83 c4 18             	add    $0x18,%esp
}
  801fcd:	c9                   	leave  
  801fce:	c3                   	ret    

00801fcf <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801fcf:	55                   	push   %ebp
  801fd0:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801fd2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801fd5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fd8:	8b 45 08             	mov    0x8(%ebp),%eax
  801fdb:	6a 00                	push   $0x0
  801fdd:	51                   	push   %ecx
  801fde:	ff 75 10             	pushl  0x10(%ebp)
  801fe1:	52                   	push   %edx
  801fe2:	50                   	push   %eax
  801fe3:	6a 29                	push   $0x29
  801fe5:	e8 3b fb ff ff       	call   801b25 <syscall>
  801fea:	83 c4 18             	add    $0x18,%esp
}
  801fed:	c9                   	leave  
  801fee:	c3                   	ret    

00801fef <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801fef:	55                   	push   %ebp
  801ff0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801ff2:	6a 00                	push   $0x0
  801ff4:	6a 00                	push   $0x0
  801ff6:	ff 75 10             	pushl  0x10(%ebp)
  801ff9:	ff 75 0c             	pushl  0xc(%ebp)
  801ffc:	ff 75 08             	pushl  0x8(%ebp)
  801fff:	6a 12                	push   $0x12
  802001:	e8 1f fb ff ff       	call   801b25 <syscall>
  802006:	83 c4 18             	add    $0x18,%esp
	return ;
  802009:	90                   	nop
}
  80200a:	c9                   	leave  
  80200b:	c3                   	ret    

0080200c <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80200c:	55                   	push   %ebp
  80200d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80200f:	8b 55 0c             	mov    0xc(%ebp),%edx
  802012:	8b 45 08             	mov    0x8(%ebp),%eax
  802015:	6a 00                	push   $0x0
  802017:	6a 00                	push   $0x0
  802019:	6a 00                	push   $0x0
  80201b:	52                   	push   %edx
  80201c:	50                   	push   %eax
  80201d:	6a 2a                	push   $0x2a
  80201f:	e8 01 fb ff ff       	call   801b25 <syscall>
  802024:	83 c4 18             	add    $0x18,%esp
	return;
  802027:	90                   	nop
}
  802028:	c9                   	leave  
  802029:	c3                   	ret    

0080202a <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80202a:	55                   	push   %ebp
  80202b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  80202d:	6a 00                	push   $0x0
  80202f:	6a 00                	push   $0x0
  802031:	6a 00                	push   $0x0
  802033:	6a 00                	push   $0x0
  802035:	6a 00                	push   $0x0
  802037:	6a 2b                	push   $0x2b
  802039:	e8 e7 fa ff ff       	call   801b25 <syscall>
  80203e:	83 c4 18             	add    $0x18,%esp
}
  802041:	c9                   	leave  
  802042:	c3                   	ret    

00802043 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802043:	55                   	push   %ebp
  802044:	89 e5                	mov    %esp,%ebp
  802046:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802049:	83 ec 04             	sub    $0x4,%esp
  80204c:	68 c8 2b 80 00       	push   $0x802bc8
  802051:	68 0a 01 00 00       	push   $0x10a
  802056:	68 d8 2b 80 00       	push   $0x802bd8
  80205b:	e8 12 e9 ff ff       	call   800972 <_panic>

00802060 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802060:	55                   	push   %ebp
  802061:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802063:	6a 00                	push   $0x0
  802065:	6a 00                	push   $0x0
  802067:	6a 00                	push   $0x0
  802069:	ff 75 0c             	pushl  0xc(%ebp)
  80206c:	ff 75 08             	pushl  0x8(%ebp)
  80206f:	6a 33                	push   $0x33
  802071:	e8 af fa ff ff       	call   801b25 <syscall>
  802076:	83 c4 18             	add    $0x18,%esp
	return;
  802079:	90                   	nop
}
  80207a:	c9                   	leave  
  80207b:	c3                   	ret    

0080207c <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80207c:	55                   	push   %ebp
  80207d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80207f:	6a 00                	push   $0x0
  802081:	6a 00                	push   $0x0
  802083:	6a 00                	push   $0x0
  802085:	ff 75 0c             	pushl  0xc(%ebp)
  802088:	ff 75 08             	pushl  0x8(%ebp)
  80208b:	6a 34                	push   $0x34
  80208d:	e8 93 fa ff ff       	call   801b25 <syscall>
  802092:	83 c4 18             	add    $0x18,%esp
	return ;
  802095:	90                   	nop
}
  802096:	c9                   	leave  
  802097:	c3                   	ret    

00802098 <__udivdi3>:
  802098:	55                   	push   %ebp
  802099:	57                   	push   %edi
  80209a:	56                   	push   %esi
  80209b:	53                   	push   %ebx
  80209c:	83 ec 1c             	sub    $0x1c,%esp
  80209f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8020a3:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8020a7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8020ab:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8020af:	89 ca                	mov    %ecx,%edx
  8020b1:	89 f8                	mov    %edi,%eax
  8020b3:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8020b7:	85 f6                	test   %esi,%esi
  8020b9:	75 2d                	jne    8020e8 <__udivdi3+0x50>
  8020bb:	39 cf                	cmp    %ecx,%edi
  8020bd:	77 65                	ja     802124 <__udivdi3+0x8c>
  8020bf:	89 fd                	mov    %edi,%ebp
  8020c1:	85 ff                	test   %edi,%edi
  8020c3:	75 0b                	jne    8020d0 <__udivdi3+0x38>
  8020c5:	b8 01 00 00 00       	mov    $0x1,%eax
  8020ca:	31 d2                	xor    %edx,%edx
  8020cc:	f7 f7                	div    %edi
  8020ce:	89 c5                	mov    %eax,%ebp
  8020d0:	31 d2                	xor    %edx,%edx
  8020d2:	89 c8                	mov    %ecx,%eax
  8020d4:	f7 f5                	div    %ebp
  8020d6:	89 c1                	mov    %eax,%ecx
  8020d8:	89 d8                	mov    %ebx,%eax
  8020da:	f7 f5                	div    %ebp
  8020dc:	89 cf                	mov    %ecx,%edi
  8020de:	89 fa                	mov    %edi,%edx
  8020e0:	83 c4 1c             	add    $0x1c,%esp
  8020e3:	5b                   	pop    %ebx
  8020e4:	5e                   	pop    %esi
  8020e5:	5f                   	pop    %edi
  8020e6:	5d                   	pop    %ebp
  8020e7:	c3                   	ret    
  8020e8:	39 ce                	cmp    %ecx,%esi
  8020ea:	77 28                	ja     802114 <__udivdi3+0x7c>
  8020ec:	0f bd fe             	bsr    %esi,%edi
  8020ef:	83 f7 1f             	xor    $0x1f,%edi
  8020f2:	75 40                	jne    802134 <__udivdi3+0x9c>
  8020f4:	39 ce                	cmp    %ecx,%esi
  8020f6:	72 0a                	jb     802102 <__udivdi3+0x6a>
  8020f8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8020fc:	0f 87 9e 00 00 00    	ja     8021a0 <__udivdi3+0x108>
  802102:	b8 01 00 00 00       	mov    $0x1,%eax
  802107:	89 fa                	mov    %edi,%edx
  802109:	83 c4 1c             	add    $0x1c,%esp
  80210c:	5b                   	pop    %ebx
  80210d:	5e                   	pop    %esi
  80210e:	5f                   	pop    %edi
  80210f:	5d                   	pop    %ebp
  802110:	c3                   	ret    
  802111:	8d 76 00             	lea    0x0(%esi),%esi
  802114:	31 ff                	xor    %edi,%edi
  802116:	31 c0                	xor    %eax,%eax
  802118:	89 fa                	mov    %edi,%edx
  80211a:	83 c4 1c             	add    $0x1c,%esp
  80211d:	5b                   	pop    %ebx
  80211e:	5e                   	pop    %esi
  80211f:	5f                   	pop    %edi
  802120:	5d                   	pop    %ebp
  802121:	c3                   	ret    
  802122:	66 90                	xchg   %ax,%ax
  802124:	89 d8                	mov    %ebx,%eax
  802126:	f7 f7                	div    %edi
  802128:	31 ff                	xor    %edi,%edi
  80212a:	89 fa                	mov    %edi,%edx
  80212c:	83 c4 1c             	add    $0x1c,%esp
  80212f:	5b                   	pop    %ebx
  802130:	5e                   	pop    %esi
  802131:	5f                   	pop    %edi
  802132:	5d                   	pop    %ebp
  802133:	c3                   	ret    
  802134:	bd 20 00 00 00       	mov    $0x20,%ebp
  802139:	89 eb                	mov    %ebp,%ebx
  80213b:	29 fb                	sub    %edi,%ebx
  80213d:	89 f9                	mov    %edi,%ecx
  80213f:	d3 e6                	shl    %cl,%esi
  802141:	89 c5                	mov    %eax,%ebp
  802143:	88 d9                	mov    %bl,%cl
  802145:	d3 ed                	shr    %cl,%ebp
  802147:	89 e9                	mov    %ebp,%ecx
  802149:	09 f1                	or     %esi,%ecx
  80214b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80214f:	89 f9                	mov    %edi,%ecx
  802151:	d3 e0                	shl    %cl,%eax
  802153:	89 c5                	mov    %eax,%ebp
  802155:	89 d6                	mov    %edx,%esi
  802157:	88 d9                	mov    %bl,%cl
  802159:	d3 ee                	shr    %cl,%esi
  80215b:	89 f9                	mov    %edi,%ecx
  80215d:	d3 e2                	shl    %cl,%edx
  80215f:	8b 44 24 08          	mov    0x8(%esp),%eax
  802163:	88 d9                	mov    %bl,%cl
  802165:	d3 e8                	shr    %cl,%eax
  802167:	09 c2                	or     %eax,%edx
  802169:	89 d0                	mov    %edx,%eax
  80216b:	89 f2                	mov    %esi,%edx
  80216d:	f7 74 24 0c          	divl   0xc(%esp)
  802171:	89 d6                	mov    %edx,%esi
  802173:	89 c3                	mov    %eax,%ebx
  802175:	f7 e5                	mul    %ebp
  802177:	39 d6                	cmp    %edx,%esi
  802179:	72 19                	jb     802194 <__udivdi3+0xfc>
  80217b:	74 0b                	je     802188 <__udivdi3+0xf0>
  80217d:	89 d8                	mov    %ebx,%eax
  80217f:	31 ff                	xor    %edi,%edi
  802181:	e9 58 ff ff ff       	jmp    8020de <__udivdi3+0x46>
  802186:	66 90                	xchg   %ax,%ax
  802188:	8b 54 24 08          	mov    0x8(%esp),%edx
  80218c:	89 f9                	mov    %edi,%ecx
  80218e:	d3 e2                	shl    %cl,%edx
  802190:	39 c2                	cmp    %eax,%edx
  802192:	73 e9                	jae    80217d <__udivdi3+0xe5>
  802194:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802197:	31 ff                	xor    %edi,%edi
  802199:	e9 40 ff ff ff       	jmp    8020de <__udivdi3+0x46>
  80219e:	66 90                	xchg   %ax,%ax
  8021a0:	31 c0                	xor    %eax,%eax
  8021a2:	e9 37 ff ff ff       	jmp    8020de <__udivdi3+0x46>
  8021a7:	90                   	nop

008021a8 <__umoddi3>:
  8021a8:	55                   	push   %ebp
  8021a9:	57                   	push   %edi
  8021aa:	56                   	push   %esi
  8021ab:	53                   	push   %ebx
  8021ac:	83 ec 1c             	sub    $0x1c,%esp
  8021af:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8021b3:	8b 74 24 34          	mov    0x34(%esp),%esi
  8021b7:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8021bb:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8021bf:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8021c3:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8021c7:	89 f3                	mov    %esi,%ebx
  8021c9:	89 fa                	mov    %edi,%edx
  8021cb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8021cf:	89 34 24             	mov    %esi,(%esp)
  8021d2:	85 c0                	test   %eax,%eax
  8021d4:	75 1a                	jne    8021f0 <__umoddi3+0x48>
  8021d6:	39 f7                	cmp    %esi,%edi
  8021d8:	0f 86 a2 00 00 00    	jbe    802280 <__umoddi3+0xd8>
  8021de:	89 c8                	mov    %ecx,%eax
  8021e0:	89 f2                	mov    %esi,%edx
  8021e2:	f7 f7                	div    %edi
  8021e4:	89 d0                	mov    %edx,%eax
  8021e6:	31 d2                	xor    %edx,%edx
  8021e8:	83 c4 1c             	add    $0x1c,%esp
  8021eb:	5b                   	pop    %ebx
  8021ec:	5e                   	pop    %esi
  8021ed:	5f                   	pop    %edi
  8021ee:	5d                   	pop    %ebp
  8021ef:	c3                   	ret    
  8021f0:	39 f0                	cmp    %esi,%eax
  8021f2:	0f 87 ac 00 00 00    	ja     8022a4 <__umoddi3+0xfc>
  8021f8:	0f bd e8             	bsr    %eax,%ebp
  8021fb:	83 f5 1f             	xor    $0x1f,%ebp
  8021fe:	0f 84 ac 00 00 00    	je     8022b0 <__umoddi3+0x108>
  802204:	bf 20 00 00 00       	mov    $0x20,%edi
  802209:	29 ef                	sub    %ebp,%edi
  80220b:	89 fe                	mov    %edi,%esi
  80220d:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  802211:	89 e9                	mov    %ebp,%ecx
  802213:	d3 e0                	shl    %cl,%eax
  802215:	89 d7                	mov    %edx,%edi
  802217:	89 f1                	mov    %esi,%ecx
  802219:	d3 ef                	shr    %cl,%edi
  80221b:	09 c7                	or     %eax,%edi
  80221d:	89 e9                	mov    %ebp,%ecx
  80221f:	d3 e2                	shl    %cl,%edx
  802221:	89 14 24             	mov    %edx,(%esp)
  802224:	89 d8                	mov    %ebx,%eax
  802226:	d3 e0                	shl    %cl,%eax
  802228:	89 c2                	mov    %eax,%edx
  80222a:	8b 44 24 08          	mov    0x8(%esp),%eax
  80222e:	d3 e0                	shl    %cl,%eax
  802230:	89 44 24 04          	mov    %eax,0x4(%esp)
  802234:	8b 44 24 08          	mov    0x8(%esp),%eax
  802238:	89 f1                	mov    %esi,%ecx
  80223a:	d3 e8                	shr    %cl,%eax
  80223c:	09 d0                	or     %edx,%eax
  80223e:	d3 eb                	shr    %cl,%ebx
  802240:	89 da                	mov    %ebx,%edx
  802242:	f7 f7                	div    %edi
  802244:	89 d3                	mov    %edx,%ebx
  802246:	f7 24 24             	mull   (%esp)
  802249:	89 c6                	mov    %eax,%esi
  80224b:	89 d1                	mov    %edx,%ecx
  80224d:	39 d3                	cmp    %edx,%ebx
  80224f:	0f 82 87 00 00 00    	jb     8022dc <__umoddi3+0x134>
  802255:	0f 84 91 00 00 00    	je     8022ec <__umoddi3+0x144>
  80225b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80225f:	29 f2                	sub    %esi,%edx
  802261:	19 cb                	sbb    %ecx,%ebx
  802263:	89 d8                	mov    %ebx,%eax
  802265:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802269:	d3 e0                	shl    %cl,%eax
  80226b:	89 e9                	mov    %ebp,%ecx
  80226d:	d3 ea                	shr    %cl,%edx
  80226f:	09 d0                	or     %edx,%eax
  802271:	89 e9                	mov    %ebp,%ecx
  802273:	d3 eb                	shr    %cl,%ebx
  802275:	89 da                	mov    %ebx,%edx
  802277:	83 c4 1c             	add    $0x1c,%esp
  80227a:	5b                   	pop    %ebx
  80227b:	5e                   	pop    %esi
  80227c:	5f                   	pop    %edi
  80227d:	5d                   	pop    %ebp
  80227e:	c3                   	ret    
  80227f:	90                   	nop
  802280:	89 fd                	mov    %edi,%ebp
  802282:	85 ff                	test   %edi,%edi
  802284:	75 0b                	jne    802291 <__umoddi3+0xe9>
  802286:	b8 01 00 00 00       	mov    $0x1,%eax
  80228b:	31 d2                	xor    %edx,%edx
  80228d:	f7 f7                	div    %edi
  80228f:	89 c5                	mov    %eax,%ebp
  802291:	89 f0                	mov    %esi,%eax
  802293:	31 d2                	xor    %edx,%edx
  802295:	f7 f5                	div    %ebp
  802297:	89 c8                	mov    %ecx,%eax
  802299:	f7 f5                	div    %ebp
  80229b:	89 d0                	mov    %edx,%eax
  80229d:	e9 44 ff ff ff       	jmp    8021e6 <__umoddi3+0x3e>
  8022a2:	66 90                	xchg   %ax,%ax
  8022a4:	89 c8                	mov    %ecx,%eax
  8022a6:	89 f2                	mov    %esi,%edx
  8022a8:	83 c4 1c             	add    $0x1c,%esp
  8022ab:	5b                   	pop    %ebx
  8022ac:	5e                   	pop    %esi
  8022ad:	5f                   	pop    %edi
  8022ae:	5d                   	pop    %ebp
  8022af:	c3                   	ret    
  8022b0:	3b 04 24             	cmp    (%esp),%eax
  8022b3:	72 06                	jb     8022bb <__umoddi3+0x113>
  8022b5:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8022b9:	77 0f                	ja     8022ca <__umoddi3+0x122>
  8022bb:	89 f2                	mov    %esi,%edx
  8022bd:	29 f9                	sub    %edi,%ecx
  8022bf:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8022c3:	89 14 24             	mov    %edx,(%esp)
  8022c6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8022ca:	8b 44 24 04          	mov    0x4(%esp),%eax
  8022ce:	8b 14 24             	mov    (%esp),%edx
  8022d1:	83 c4 1c             	add    $0x1c,%esp
  8022d4:	5b                   	pop    %ebx
  8022d5:	5e                   	pop    %esi
  8022d6:	5f                   	pop    %edi
  8022d7:	5d                   	pop    %ebp
  8022d8:	c3                   	ret    
  8022d9:	8d 76 00             	lea    0x0(%esi),%esi
  8022dc:	2b 04 24             	sub    (%esp),%eax
  8022df:	19 fa                	sbb    %edi,%edx
  8022e1:	89 d1                	mov    %edx,%ecx
  8022e3:	89 c6                	mov    %eax,%esi
  8022e5:	e9 71 ff ff ff       	jmp    80225b <__umoddi3+0xb3>
  8022ea:	66 90                	xchg   %ax,%ax
  8022ec:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8022f0:	72 ea                	jb     8022dc <__umoddi3+0x134>
  8022f2:	89 d9                	mov    %ebx,%ecx
  8022f4:	e9 62 ff ff ff       	jmp    80225b <__umoddi3+0xb3>
