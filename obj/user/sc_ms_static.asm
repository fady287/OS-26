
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
  80004b:	e8 60 1b 00 00       	call   801bb0 <sys_lock_cons>

		cprintf("\n");
  800050:	83 ec 0c             	sub    $0xc,%esp
  800053:	68 20 23 80 00       	push   $0x802320
  800058:	e8 ff 0b 00 00       	call   800c5c <cprintf>
  80005d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800060:	83 ec 0c             	sub    $0xc,%esp
  800063:	68 22 23 80 00       	push   $0x802322
  800068:	e8 ef 0b 00 00       	call   800c5c <cprintf>
  80006d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800070:	83 ec 0c             	sub    $0xc,%esp
  800073:	68 38 23 80 00       	push   $0x802338
  800078:	e8 df 0b 00 00       	call   800c5c <cprintf>
  80007d:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800080:	83 ec 0c             	sub    $0xc,%esp
  800083:	68 22 23 80 00       	push   $0x802322
  800088:	e8 cf 0b 00 00       	call   800c5c <cprintf>
  80008d:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800090:	83 ec 0c             	sub    $0xc,%esp
  800093:	68 20 23 80 00       	push   $0x802320
  800098:	e8 bf 0b 00 00       	call   800c5c <cprintf>
  80009d:	83 c4 10             	add    $0x10,%esp
		int NumOfElements = 50000;
  8000a0:	c7 45 ec 50 c3 00 00 	movl   $0xc350,-0x14(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  8000a7:	83 ec 08             	sub    $0x8,%esp
  8000aa:	ff 75 ec             	pushl  -0x14(%ebp)
  8000ad:	68 50 23 80 00       	push   $0x802350
  8000b2:	e8 a5 0b 00 00       	call   800c5c <cprintf>
  8000b7:	83 c4 10             	add    $0x10,%esp

		cprintf("Chose the initialization method:\n") ;
  8000ba:	83 ec 0c             	sub    $0xc,%esp
  8000bd:	68 74 23 80 00       	push   $0x802374
  8000c2:	e8 95 0b 00 00       	call   800c5c <cprintf>
  8000c7:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000ca:	83 ec 0c             	sub    $0xc,%esp
  8000cd:	68 96 23 80 00       	push   $0x802396
  8000d2:	e8 85 0b 00 00       	call   800c5c <cprintf>
  8000d7:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000da:	83 ec 0c             	sub    $0xc,%esp
  8000dd:	68 a4 23 80 00       	push   $0x8023a4
  8000e2:	e8 75 0b 00 00       	call   800c5c <cprintf>
  8000e7:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000ea:	83 ec 0c             	sub    $0xc,%esp
  8000ed:	68 b3 23 80 00       	push   $0x8023b3
  8000f2:	e8 65 0b 00 00       	call   800c5c <cprintf>
  8000f7:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000fa:	83 ec 0c             	sub    $0xc,%esp
  8000fd:	68 c3 23 80 00       	push   $0x8023c3
  800102:	e8 55 0b 00 00       	call   800c5c <cprintf>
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
  80013d:	e8 88 1a 00 00       	call   801bca <sys_unlock_cons>

		//int *Elements = malloc(sizeof(int) * NumOfElements) ;
		int *Elements = __Elements;
  800142:	c7 45 e8 40 c1 50 04 	movl   $0x450c140,-0x18(%ebp)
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
  8001b9:	e8 f2 19 00 00       	call   801bb0 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001be:	83 ec 0c             	sub    $0xc,%esp
  8001c1:	68 cc 23 80 00       	push   $0x8023cc
  8001c6:	e8 91 0a 00 00       	call   800c5c <cprintf>
  8001cb:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001ce:	e8 f7 19 00 00       	call   801bca <sys_unlock_cons>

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
  8001f0:	68 00 24 80 00       	push   $0x802400
  8001f5:	6a 51                	push   $0x51
  8001f7:	68 22 24 80 00       	push   $0x802422
  8001fc:	e8 8d 07 00 00       	call   80098e <_panic>
		else
		{
			sys_lock_cons();
  800201:	e8 aa 19 00 00       	call   801bb0 <sys_lock_cons>
			cprintf("===============================================\n") ;
  800206:	83 ec 0c             	sub    $0xc,%esp
  800209:	68 38 24 80 00       	push   $0x802438
  80020e:	e8 49 0a 00 00       	call   800c5c <cprintf>
  800213:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  800216:	83 ec 0c             	sub    $0xc,%esp
  800219:	68 6c 24 80 00       	push   $0x80246c
  80021e:	e8 39 0a 00 00       	call   800c5c <cprintf>
  800223:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  800226:	83 ec 0c             	sub    $0xc,%esp
  800229:	68 a0 24 80 00       	push   $0x8024a0
  80022e:	e8 29 0a 00 00       	call   800c5c <cprintf>
  800233:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  800236:	e8 8f 19 00 00       	call   801bca <sys_unlock_cons>
		}

		//free(Elements) ;

		sys_lock_cons();
  80023b:	e8 70 19 00 00       	call   801bb0 <sys_lock_cons>
		Chose = 0 ;
  800240:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
		while (Chose != 'y' && Chose != 'n')
  800244:	eb 3e                	jmp    800284 <_main+0x24c>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  800246:	83 ec 0c             	sub    $0xc,%esp
  800249:	68 d2 24 80 00       	push   $0x8024d2
  80024e:	e8 09 0a 00 00       	call   800c5c <cprintf>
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
  800290:	e8 35 19 00 00       	call   801bca <sys_unlock_cons>

	} while (Chose == 'y');
  800295:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  800299:	0f 84 a9 fd ff ff    	je     800048 <_main+0x10>

	//To indicate that it's completed successfully
	inctst();
  80029f:	e8 8c 1c 00 00       	call   801f30 <inctst>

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
  800436:	68 20 23 80 00       	push   $0x802320
  80043b:	e8 1c 08 00 00       	call   800c5c <cprintf>
  800440:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800443:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800446:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80044d:	8b 45 08             	mov    0x8(%ebp),%eax
  800450:	01 d0                	add    %edx,%eax
  800452:	8b 00                	mov    (%eax),%eax
  800454:	83 ec 08             	sub    $0x8,%esp
  800457:	50                   	push   %eax
  800458:	68 f0 24 80 00       	push   $0x8024f0
  80045d:	e8 fa 07 00 00       	call   800c5c <cprintf>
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
  800486:	68 f5 24 80 00       	push   $0x8024f5
  80048b:	e8 cc 07 00 00       	call   800c5c <cprintf>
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
  800529:	c7 45 dc 40 51 21 08 	movl   $0x8215140,-0x24(%ebp)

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
  8006e3:	e8 10 16 00 00       	call   801cf8 <sys_cputc>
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
  8006f4:	e8 9e 14 00 00       	call   801b97 <sys_cgetc>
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
  80071d:	e8 06 17 00 00       	call   801e28 <sys_getenvindex>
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
  800782:	0f 84 d4 01 00 00    	je     80095c <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800788:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80078e:	bb 77 26 80 00       	mov    $0x802677,%ebx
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
  8007c6:	e8 5d 18 00 00       	call   802028 <sys_utilities>
  8007cb:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8007ce:	e8 dd 13 00 00       	call   801bb0 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  8007d3:	83 ec 0c             	sub    $0xc,%esp
  8007d6:	68 14 25 80 00       	push   $0x802514
  8007db:	e8 7c 04 00 00       	call   800c5c <cprintf>
  8007e0:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  8007e3:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8007e6:	85 c0                	test   %eax,%eax
  8007e8:	74 58                	je     800842 <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8007ea:	e8 57 18 00 00       	call   802046 <sys_get_optimal_num_faults>
  8007ef:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8007f2:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8007f8:	bb db 26 80 00       	mov    $0x8026db,%ebx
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
  800825:	e8 fe 17 00 00       	call   802028 <sys_utilities>
  80082a:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  80082d:	83 ec 08             	sub    $0x8,%esp
  800830:	ff 75 dc             	pushl  -0x24(%ebp)
  800833:	68 3c 25 80 00       	push   $0x80253c
  800838:	e8 1f 04 00 00       	call   800c5c <cprintf>
  80083d:	83 c4 10             	add    $0x10,%esp
  800840:	eb 59                	jmp    80089b <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  800842:	a1 20 30 80 00       	mov    0x803020,%eax
  800847:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  80084d:	a1 20 30 80 00       	mov    0x803020,%eax
  800852:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800858:	83 ec 04             	sub    $0x4,%esp
  80085b:	52                   	push   %edx
  80085c:	50                   	push   %eax
  80085d:	68 60 25 80 00       	push   $0x802560
  800862:	e8 f5 03 00 00       	call   800c5c <cprintf>
  800867:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  80086a:	a1 20 30 80 00       	mov    0x803020,%eax
  80086f:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  800875:	a1 20 30 80 00       	mov    0x803020,%eax
  80087a:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  800880:	a1 20 30 80 00       	mov    0x803020,%eax
  800885:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  80088b:	51                   	push   %ecx
  80088c:	52                   	push   %edx
  80088d:	50                   	push   %eax
  80088e:	68 8c 25 80 00       	push   $0x80258c
  800893:	e8 c4 03 00 00       	call   800c5c <cprintf>
  800898:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  80089b:	a1 20 30 80 00       	mov    0x803020,%eax
  8008a0:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8008a6:	83 ec 08             	sub    $0x8,%esp
  8008a9:	50                   	push   %eax
  8008aa:	68 e9 25 80 00       	push   $0x8025e9
  8008af:	e8 a8 03 00 00       	call   800c5c <cprintf>
  8008b4:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  8008b7:	83 ec 0c             	sub    $0xc,%esp
  8008ba:	68 02 26 80 00       	push   $0x802602
  8008bf:	e8 98 03 00 00       	call   800c5c <cprintf>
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
  8008e9:	68 1e 26 80 00       	push   $0x80261e
  8008ee:	e8 69 03 00 00       	call   800c5c <cprintf>
  8008f3:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8008f6:	ff 45 e4             	incl   -0x1c(%ebp)
  8008f9:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8008fd:	7e d1                	jle    8008d0 <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8008ff:	83 ec 0c             	sub    $0xc,%esp
  800902:	68 2d 26 80 00       	push   $0x80262d
  800907:	e8 50 03 00 00       	call   800c5c <cprintf>
  80090c:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  80090f:	a1 20 30 80 00       	mov    0x803020,%eax
  800914:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  80091a:	83 ec 08             	sub    $0x8,%esp
  80091d:	50                   	push   %eax
  80091e:	68 34 26 80 00       	push   $0x802634
  800923:	e8 34 03 00 00       	call   800c5c <cprintf>
  800928:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  80092b:	a1 20 30 80 00       	mov    0x803020,%eax
  800930:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  800936:	83 ec 08             	sub    $0x8,%esp
  800939:	50                   	push   %eax
  80093a:	68 54 26 80 00       	push   $0x802654
  80093f:	e8 18 03 00 00       	call   800c5c <cprintf>
  800944:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800947:	83 ec 0c             	sub    $0xc,%esp
  80094a:	68 14 25 80 00       	push   $0x802514
  80094f:	e8 08 03 00 00       	call   800c5c <cprintf>
  800954:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800957:	e8 6e 12 00 00       	call   801bca <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80095c:	e8 1f 00 00 00       	call   800980 <exit>
}
  800961:	90                   	nop
  800962:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800965:	5b                   	pop    %ebx
  800966:	5e                   	pop    %esi
  800967:	5f                   	pop    %edi
  800968:	5d                   	pop    %ebp
  800969:	c3                   	ret    

0080096a <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  80096a:	55                   	push   %ebp
  80096b:	89 e5                	mov    %esp,%ebp
  80096d:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  800970:	83 ec 0c             	sub    $0xc,%esp
  800973:	6a 00                	push   $0x0
  800975:	e8 7a 14 00 00       	call   801df4 <sys_destroy_env>
  80097a:	83 c4 10             	add    $0x10,%esp
}
  80097d:	90                   	nop
  80097e:	c9                   	leave  
  80097f:	c3                   	ret    

00800980 <exit>:

void
exit(void)
{
  800980:	55                   	push   %ebp
  800981:	89 e5                	mov    %esp,%ebp
  800983:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800986:	e8 cf 14 00 00       	call   801e5a <sys_exit_env>
}
  80098b:	90                   	nop
  80098c:	c9                   	leave  
  80098d:	c3                   	ret    

0080098e <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80098e:	55                   	push   %ebp
  80098f:	89 e5                	mov    %esp,%ebp
  800991:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800994:	8d 45 10             	lea    0x10(%ebp),%eax
  800997:	83 c0 04             	add    $0x4,%eax
  80099a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80099d:	a1 44 e1 f1 0b       	mov    0xbf1e144,%eax
  8009a2:	85 c0                	test   %eax,%eax
  8009a4:	74 16                	je     8009bc <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009a6:	a1 44 e1 f1 0b       	mov    0xbf1e144,%eax
  8009ab:	83 ec 08             	sub    $0x8,%esp
  8009ae:	50                   	push   %eax
  8009af:	68 40 27 80 00       	push   $0x802740
  8009b4:	e8 a3 02 00 00       	call   800c5c <cprintf>
  8009b9:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009bc:	a1 04 30 80 00       	mov    0x803004,%eax
  8009c1:	83 ec 0c             	sub    $0xc,%esp
  8009c4:	ff 75 0c             	pushl  0xc(%ebp)
  8009c7:	ff 75 08             	pushl  0x8(%ebp)
  8009ca:	50                   	push   %eax
  8009cb:	68 48 27 80 00       	push   $0x802748
  8009d0:	6a 74                	push   $0x74
  8009d2:	e8 b2 02 00 00       	call   800c89 <cprintf_colored>
  8009d7:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  8009da:	8b 45 10             	mov    0x10(%ebp),%eax
  8009dd:	83 ec 08             	sub    $0x8,%esp
  8009e0:	ff 75 f4             	pushl  -0xc(%ebp)
  8009e3:	50                   	push   %eax
  8009e4:	e8 04 02 00 00       	call   800bed <vcprintf>
  8009e9:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8009ec:	83 ec 08             	sub    $0x8,%esp
  8009ef:	6a 00                	push   $0x0
  8009f1:	68 70 27 80 00       	push   $0x802770
  8009f6:	e8 f2 01 00 00       	call   800bed <vcprintf>
  8009fb:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8009fe:	e8 7d ff ff ff       	call   800980 <exit>

	// should not return here
	while (1) ;
  800a03:	eb fe                	jmp    800a03 <_panic+0x75>

00800a05 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a05:	55                   	push   %ebp
  800a06:	89 e5                	mov    %esp,%ebp
  800a08:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a0b:	a1 20 30 80 00       	mov    0x803020,%eax
  800a10:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a16:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a19:	39 c2                	cmp    %eax,%edx
  800a1b:	74 14                	je     800a31 <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a1d:	83 ec 04             	sub    $0x4,%esp
  800a20:	68 74 27 80 00       	push   $0x802774
  800a25:	6a 26                	push   $0x26
  800a27:	68 c0 27 80 00       	push   $0x8027c0
  800a2c:	e8 5d ff ff ff       	call   80098e <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a31:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a38:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a3f:	e9 c5 00 00 00       	jmp    800b09 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a44:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a47:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800a51:	01 d0                	add    %edx,%eax
  800a53:	8b 00                	mov    (%eax),%eax
  800a55:	85 c0                	test   %eax,%eax
  800a57:	75 08                	jne    800a61 <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a59:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a5c:	e9 a5 00 00 00       	jmp    800b06 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a61:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a68:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a6f:	eb 69                	jmp    800ada <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a71:	a1 20 30 80 00       	mov    0x803020,%eax
  800a76:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800a7c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800a7f:	89 d0                	mov    %edx,%eax
  800a81:	01 c0                	add    %eax,%eax
  800a83:	01 d0                	add    %edx,%eax
  800a85:	c1 e0 03             	shl    $0x3,%eax
  800a88:	01 c8                	add    %ecx,%eax
  800a8a:	8a 40 04             	mov    0x4(%eax),%al
  800a8d:	84 c0                	test   %al,%al
  800a8f:	75 46                	jne    800ad7 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800a91:	a1 20 30 80 00       	mov    0x803020,%eax
  800a96:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800a9c:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800a9f:	89 d0                	mov    %edx,%eax
  800aa1:	01 c0                	add    %eax,%eax
  800aa3:	01 d0                	add    %edx,%eax
  800aa5:	c1 e0 03             	shl    $0x3,%eax
  800aa8:	01 c8                	add    %ecx,%eax
  800aaa:	8b 00                	mov    (%eax),%eax
  800aac:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800aaf:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800ab2:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800ab7:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800ab9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800abc:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800ac3:	8b 45 08             	mov    0x8(%ebp),%eax
  800ac6:	01 c8                	add    %ecx,%eax
  800ac8:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800aca:	39 c2                	cmp    %eax,%edx
  800acc:	75 09                	jne    800ad7 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800ace:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800ad5:	eb 15                	jmp    800aec <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800ad7:	ff 45 e8             	incl   -0x18(%ebp)
  800ada:	a1 20 30 80 00       	mov    0x803020,%eax
  800adf:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800ae5:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800ae8:	39 c2                	cmp    %eax,%edx
  800aea:	77 85                	ja     800a71 <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800aec:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800af0:	75 14                	jne    800b06 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800af2:	83 ec 04             	sub    $0x4,%esp
  800af5:	68 cc 27 80 00       	push   $0x8027cc
  800afa:	6a 3a                	push   $0x3a
  800afc:	68 c0 27 80 00       	push   $0x8027c0
  800b01:	e8 88 fe ff ff       	call   80098e <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b06:	ff 45 f0             	incl   -0x10(%ebp)
  800b09:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b0c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b0f:	0f 8c 2f ff ff ff    	jl     800a44 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b15:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b1c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b23:	eb 26                	jmp    800b4b <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b25:	a1 20 30 80 00       	mov    0x803020,%eax
  800b2a:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b30:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b33:	89 d0                	mov    %edx,%eax
  800b35:	01 c0                	add    %eax,%eax
  800b37:	01 d0                	add    %edx,%eax
  800b39:	c1 e0 03             	shl    $0x3,%eax
  800b3c:	01 c8                	add    %ecx,%eax
  800b3e:	8a 40 04             	mov    0x4(%eax),%al
  800b41:	3c 01                	cmp    $0x1,%al
  800b43:	75 03                	jne    800b48 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b45:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b48:	ff 45 e0             	incl   -0x20(%ebp)
  800b4b:	a1 20 30 80 00       	mov    0x803020,%eax
  800b50:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b56:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b59:	39 c2                	cmp    %eax,%edx
  800b5b:	77 c8                	ja     800b25 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b5d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b60:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b63:	74 14                	je     800b79 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b65:	83 ec 04             	sub    $0x4,%esp
  800b68:	68 20 28 80 00       	push   $0x802820
  800b6d:	6a 44                	push   $0x44
  800b6f:	68 c0 27 80 00       	push   $0x8027c0
  800b74:	e8 15 fe ff ff       	call   80098e <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800b79:	90                   	nop
  800b7a:	c9                   	leave  
  800b7b:	c3                   	ret    

00800b7c <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800b7c:	55                   	push   %ebp
  800b7d:	89 e5                	mov    %esp,%ebp
  800b7f:	53                   	push   %ebx
  800b80:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800b83:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b86:	8b 00                	mov    (%eax),%eax
  800b88:	8d 48 01             	lea    0x1(%eax),%ecx
  800b8b:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b8e:	89 0a                	mov    %ecx,(%edx)
  800b90:	8b 55 08             	mov    0x8(%ebp),%edx
  800b93:	88 d1                	mov    %dl,%cl
  800b95:	8b 55 0c             	mov    0xc(%ebp),%edx
  800b98:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800b9c:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b9f:	8b 00                	mov    (%eax),%eax
  800ba1:	3d ff 00 00 00       	cmp    $0xff,%eax
  800ba6:	75 30                	jne    800bd8 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800ba8:	8b 15 48 e1 f1 0b    	mov    0xbf1e148,%edx
  800bae:	a0 40 c0 50 04       	mov    0x450c040,%al
  800bb3:	0f b6 c0             	movzbl %al,%eax
  800bb6:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bb9:	8b 09                	mov    (%ecx),%ecx
  800bbb:	89 cb                	mov    %ecx,%ebx
  800bbd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bc0:	83 c1 08             	add    $0x8,%ecx
  800bc3:	52                   	push   %edx
  800bc4:	50                   	push   %eax
  800bc5:	53                   	push   %ebx
  800bc6:	51                   	push   %ecx
  800bc7:	e8 a0 0f 00 00       	call   801b6c <sys_cputs>
  800bcc:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bcf:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bd2:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800bd8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bdb:	8b 40 04             	mov    0x4(%eax),%eax
  800bde:	8d 50 01             	lea    0x1(%eax),%edx
  800be1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800be4:	89 50 04             	mov    %edx,0x4(%eax)
}
  800be7:	90                   	nop
  800be8:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800beb:	c9                   	leave  
  800bec:	c3                   	ret    

00800bed <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800bed:	55                   	push   %ebp
  800bee:	89 e5                	mov    %esp,%ebp
  800bf0:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800bf6:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800bfd:	00 00 00 
	b.cnt = 0;
  800c00:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c07:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c0a:	ff 75 0c             	pushl  0xc(%ebp)
  800c0d:	ff 75 08             	pushl  0x8(%ebp)
  800c10:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c16:	50                   	push   %eax
  800c17:	68 7c 0b 80 00       	push   $0x800b7c
  800c1c:	e8 5a 02 00 00       	call   800e7b <vprintfmt>
  800c21:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c24:	8b 15 48 e1 f1 0b    	mov    0xbf1e148,%edx
  800c2a:	a0 40 c0 50 04       	mov    0x450c040,%al
  800c2f:	0f b6 c0             	movzbl %al,%eax
  800c32:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c38:	52                   	push   %edx
  800c39:	50                   	push   %eax
  800c3a:	51                   	push   %ecx
  800c3b:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c41:	83 c0 08             	add    $0x8,%eax
  800c44:	50                   	push   %eax
  800c45:	e8 22 0f 00 00       	call   801b6c <sys_cputs>
  800c4a:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c4d:	c6 05 40 c0 50 04 00 	movb   $0x0,0x450c040
	return b.cnt;
  800c54:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c5a:	c9                   	leave  
  800c5b:	c3                   	ret    

00800c5c <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c5c:	55                   	push   %ebp
  800c5d:	89 e5                	mov    %esp,%ebp
  800c5f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c62:	c6 05 40 c0 50 04 01 	movb   $0x1,0x450c040
	va_start(ap, fmt);
  800c69:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c6c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c6f:	8b 45 08             	mov    0x8(%ebp),%eax
  800c72:	83 ec 08             	sub    $0x8,%esp
  800c75:	ff 75 f4             	pushl  -0xc(%ebp)
  800c78:	50                   	push   %eax
  800c79:	e8 6f ff ff ff       	call   800bed <vcprintf>
  800c7e:	83 c4 10             	add    $0x10,%esp
  800c81:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800c84:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800c87:	c9                   	leave  
  800c88:	c3                   	ret    

00800c89 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800c89:	55                   	push   %ebp
  800c8a:	89 e5                	mov    %esp,%ebp
  800c8c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c8f:	c6 05 40 c0 50 04 01 	movb   $0x1,0x450c040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800c96:	8b 45 08             	mov    0x8(%ebp),%eax
  800c99:	c1 e0 08             	shl    $0x8,%eax
  800c9c:	a3 48 e1 f1 0b       	mov    %eax,0xbf1e148
	va_start(ap, fmt);
  800ca1:	8d 45 0c             	lea    0xc(%ebp),%eax
  800ca4:	83 c0 04             	add    $0x4,%eax
  800ca7:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800caa:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cad:	83 ec 08             	sub    $0x8,%esp
  800cb0:	ff 75 f4             	pushl  -0xc(%ebp)
  800cb3:	50                   	push   %eax
  800cb4:	e8 34 ff ff ff       	call   800bed <vcprintf>
  800cb9:	83 c4 10             	add    $0x10,%esp
  800cbc:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800cbf:	c7 05 48 e1 f1 0b 00 	movl   $0x700,0xbf1e148
  800cc6:	07 00 00 

	return cnt;
  800cc9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800ccc:	c9                   	leave  
  800ccd:	c3                   	ret    

00800cce <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800cce:	55                   	push   %ebp
  800ccf:	89 e5                	mov    %esp,%ebp
  800cd1:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800cd4:	e8 d7 0e 00 00       	call   801bb0 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800cd9:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cdc:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce2:	83 ec 08             	sub    $0x8,%esp
  800ce5:	ff 75 f4             	pushl  -0xc(%ebp)
  800ce8:	50                   	push   %eax
  800ce9:	e8 ff fe ff ff       	call   800bed <vcprintf>
  800cee:	83 c4 10             	add    $0x10,%esp
  800cf1:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800cf4:	e8 d1 0e 00 00       	call   801bca <sys_unlock_cons>
	return cnt;
  800cf9:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cfc:	c9                   	leave  
  800cfd:	c3                   	ret    

00800cfe <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800cfe:	55                   	push   %ebp
  800cff:	89 e5                	mov    %esp,%ebp
  800d01:	53                   	push   %ebx
  800d02:	83 ec 14             	sub    $0x14,%esp
  800d05:	8b 45 10             	mov    0x10(%ebp),%eax
  800d08:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d0b:	8b 45 14             	mov    0x14(%ebp),%eax
  800d0e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d11:	8b 45 18             	mov    0x18(%ebp),%eax
  800d14:	ba 00 00 00 00       	mov    $0x0,%edx
  800d19:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d1c:	77 55                	ja     800d73 <printnum+0x75>
  800d1e:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d21:	72 05                	jb     800d28 <printnum+0x2a>
  800d23:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d26:	77 4b                	ja     800d73 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d28:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d2b:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d2e:	8b 45 18             	mov    0x18(%ebp),%eax
  800d31:	ba 00 00 00 00       	mov    $0x0,%edx
  800d36:	52                   	push   %edx
  800d37:	50                   	push   %eax
  800d38:	ff 75 f4             	pushl  -0xc(%ebp)
  800d3b:	ff 75 f0             	pushl  -0x10(%ebp)
  800d3e:	e8 71 13 00 00       	call   8020b4 <__udivdi3>
  800d43:	83 c4 10             	add    $0x10,%esp
  800d46:	83 ec 04             	sub    $0x4,%esp
  800d49:	ff 75 20             	pushl  0x20(%ebp)
  800d4c:	53                   	push   %ebx
  800d4d:	ff 75 18             	pushl  0x18(%ebp)
  800d50:	52                   	push   %edx
  800d51:	50                   	push   %eax
  800d52:	ff 75 0c             	pushl  0xc(%ebp)
  800d55:	ff 75 08             	pushl  0x8(%ebp)
  800d58:	e8 a1 ff ff ff       	call   800cfe <printnum>
  800d5d:	83 c4 20             	add    $0x20,%esp
  800d60:	eb 1a                	jmp    800d7c <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d62:	83 ec 08             	sub    $0x8,%esp
  800d65:	ff 75 0c             	pushl  0xc(%ebp)
  800d68:	ff 75 20             	pushl  0x20(%ebp)
  800d6b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d6e:	ff d0                	call   *%eax
  800d70:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800d73:	ff 4d 1c             	decl   0x1c(%ebp)
  800d76:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800d7a:	7f e6                	jg     800d62 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800d7c:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800d7f:	bb 00 00 00 00       	mov    $0x0,%ebx
  800d84:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800d87:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800d8a:	53                   	push   %ebx
  800d8b:	51                   	push   %ecx
  800d8c:	52                   	push   %edx
  800d8d:	50                   	push   %eax
  800d8e:	e8 31 14 00 00       	call   8021c4 <__umoddi3>
  800d93:	83 c4 10             	add    $0x10,%esp
  800d96:	05 94 2a 80 00       	add    $0x802a94,%eax
  800d9b:	8a 00                	mov    (%eax),%al
  800d9d:	0f be c0             	movsbl %al,%eax
  800da0:	83 ec 08             	sub    $0x8,%esp
  800da3:	ff 75 0c             	pushl  0xc(%ebp)
  800da6:	50                   	push   %eax
  800da7:	8b 45 08             	mov    0x8(%ebp),%eax
  800daa:	ff d0                	call   *%eax
  800dac:	83 c4 10             	add    $0x10,%esp
}
  800daf:	90                   	nop
  800db0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800db3:	c9                   	leave  
  800db4:	c3                   	ret    

00800db5 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800db5:	55                   	push   %ebp
  800db6:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800db8:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800dbc:	7e 1c                	jle    800dda <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800dbe:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc1:	8b 00                	mov    (%eax),%eax
  800dc3:	8d 50 08             	lea    0x8(%eax),%edx
  800dc6:	8b 45 08             	mov    0x8(%ebp),%eax
  800dc9:	89 10                	mov    %edx,(%eax)
  800dcb:	8b 45 08             	mov    0x8(%ebp),%eax
  800dce:	8b 00                	mov    (%eax),%eax
  800dd0:	83 e8 08             	sub    $0x8,%eax
  800dd3:	8b 50 04             	mov    0x4(%eax),%edx
  800dd6:	8b 00                	mov    (%eax),%eax
  800dd8:	eb 40                	jmp    800e1a <getuint+0x65>
	else if (lflag)
  800dda:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800dde:	74 1e                	je     800dfe <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800de0:	8b 45 08             	mov    0x8(%ebp),%eax
  800de3:	8b 00                	mov    (%eax),%eax
  800de5:	8d 50 04             	lea    0x4(%eax),%edx
  800de8:	8b 45 08             	mov    0x8(%ebp),%eax
  800deb:	89 10                	mov    %edx,(%eax)
  800ded:	8b 45 08             	mov    0x8(%ebp),%eax
  800df0:	8b 00                	mov    (%eax),%eax
  800df2:	83 e8 04             	sub    $0x4,%eax
  800df5:	8b 00                	mov    (%eax),%eax
  800df7:	ba 00 00 00 00       	mov    $0x0,%edx
  800dfc:	eb 1c                	jmp    800e1a <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800dfe:	8b 45 08             	mov    0x8(%ebp),%eax
  800e01:	8b 00                	mov    (%eax),%eax
  800e03:	8d 50 04             	lea    0x4(%eax),%edx
  800e06:	8b 45 08             	mov    0x8(%ebp),%eax
  800e09:	89 10                	mov    %edx,(%eax)
  800e0b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e0e:	8b 00                	mov    (%eax),%eax
  800e10:	83 e8 04             	sub    $0x4,%eax
  800e13:	8b 00                	mov    (%eax),%eax
  800e15:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e1a:	5d                   	pop    %ebp
  800e1b:	c3                   	ret    

00800e1c <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e1c:	55                   	push   %ebp
  800e1d:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e1f:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e23:	7e 1c                	jle    800e41 <getint+0x25>
		return va_arg(*ap, long long);
  800e25:	8b 45 08             	mov    0x8(%ebp),%eax
  800e28:	8b 00                	mov    (%eax),%eax
  800e2a:	8d 50 08             	lea    0x8(%eax),%edx
  800e2d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e30:	89 10                	mov    %edx,(%eax)
  800e32:	8b 45 08             	mov    0x8(%ebp),%eax
  800e35:	8b 00                	mov    (%eax),%eax
  800e37:	83 e8 08             	sub    $0x8,%eax
  800e3a:	8b 50 04             	mov    0x4(%eax),%edx
  800e3d:	8b 00                	mov    (%eax),%eax
  800e3f:	eb 38                	jmp    800e79 <getint+0x5d>
	else if (lflag)
  800e41:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e45:	74 1a                	je     800e61 <getint+0x45>
		return va_arg(*ap, long);
  800e47:	8b 45 08             	mov    0x8(%ebp),%eax
  800e4a:	8b 00                	mov    (%eax),%eax
  800e4c:	8d 50 04             	lea    0x4(%eax),%edx
  800e4f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e52:	89 10                	mov    %edx,(%eax)
  800e54:	8b 45 08             	mov    0x8(%ebp),%eax
  800e57:	8b 00                	mov    (%eax),%eax
  800e59:	83 e8 04             	sub    $0x4,%eax
  800e5c:	8b 00                	mov    (%eax),%eax
  800e5e:	99                   	cltd   
  800e5f:	eb 18                	jmp    800e79 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e61:	8b 45 08             	mov    0x8(%ebp),%eax
  800e64:	8b 00                	mov    (%eax),%eax
  800e66:	8d 50 04             	lea    0x4(%eax),%edx
  800e69:	8b 45 08             	mov    0x8(%ebp),%eax
  800e6c:	89 10                	mov    %edx,(%eax)
  800e6e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e71:	8b 00                	mov    (%eax),%eax
  800e73:	83 e8 04             	sub    $0x4,%eax
  800e76:	8b 00                	mov    (%eax),%eax
  800e78:	99                   	cltd   
}
  800e79:	5d                   	pop    %ebp
  800e7a:	c3                   	ret    

00800e7b <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800e7b:	55                   	push   %ebp
  800e7c:	89 e5                	mov    %esp,%ebp
  800e7e:	56                   	push   %esi
  800e7f:	53                   	push   %ebx
  800e80:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800e83:	eb 17                	jmp    800e9c <vprintfmt+0x21>
			if (ch == '\0')
  800e85:	85 db                	test   %ebx,%ebx
  800e87:	0f 84 c1 03 00 00    	je     80124e <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800e8d:	83 ec 08             	sub    $0x8,%esp
  800e90:	ff 75 0c             	pushl  0xc(%ebp)
  800e93:	53                   	push   %ebx
  800e94:	8b 45 08             	mov    0x8(%ebp),%eax
  800e97:	ff d0                	call   *%eax
  800e99:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800e9c:	8b 45 10             	mov    0x10(%ebp),%eax
  800e9f:	8d 50 01             	lea    0x1(%eax),%edx
  800ea2:	89 55 10             	mov    %edx,0x10(%ebp)
  800ea5:	8a 00                	mov    (%eax),%al
  800ea7:	0f b6 d8             	movzbl %al,%ebx
  800eaa:	83 fb 25             	cmp    $0x25,%ebx
  800ead:	75 d6                	jne    800e85 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800eaf:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800eb3:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800eba:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800ec1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ec8:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800ecf:	8b 45 10             	mov    0x10(%ebp),%eax
  800ed2:	8d 50 01             	lea    0x1(%eax),%edx
  800ed5:	89 55 10             	mov    %edx,0x10(%ebp)
  800ed8:	8a 00                	mov    (%eax),%al
  800eda:	0f b6 d8             	movzbl %al,%ebx
  800edd:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800ee0:	83 f8 5b             	cmp    $0x5b,%eax
  800ee3:	0f 87 3d 03 00 00    	ja     801226 <vprintfmt+0x3ab>
  800ee9:	8b 04 85 b8 2a 80 00 	mov    0x802ab8(,%eax,4),%eax
  800ef0:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800ef2:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800ef6:	eb d7                	jmp    800ecf <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800ef8:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800efc:	eb d1                	jmp    800ecf <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800efe:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f05:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f08:	89 d0                	mov    %edx,%eax
  800f0a:	c1 e0 02             	shl    $0x2,%eax
  800f0d:	01 d0                	add    %edx,%eax
  800f0f:	01 c0                	add    %eax,%eax
  800f11:	01 d8                	add    %ebx,%eax
  800f13:	83 e8 30             	sub    $0x30,%eax
  800f16:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f19:	8b 45 10             	mov    0x10(%ebp),%eax
  800f1c:	8a 00                	mov    (%eax),%al
  800f1e:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f21:	83 fb 2f             	cmp    $0x2f,%ebx
  800f24:	7e 3e                	jle    800f64 <vprintfmt+0xe9>
  800f26:	83 fb 39             	cmp    $0x39,%ebx
  800f29:	7f 39                	jg     800f64 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f2b:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f2e:	eb d5                	jmp    800f05 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f30:	8b 45 14             	mov    0x14(%ebp),%eax
  800f33:	83 c0 04             	add    $0x4,%eax
  800f36:	89 45 14             	mov    %eax,0x14(%ebp)
  800f39:	8b 45 14             	mov    0x14(%ebp),%eax
  800f3c:	83 e8 04             	sub    $0x4,%eax
  800f3f:	8b 00                	mov    (%eax),%eax
  800f41:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f44:	eb 1f                	jmp    800f65 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f46:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f4a:	79 83                	jns    800ecf <vprintfmt+0x54>
				width = 0;
  800f4c:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f53:	e9 77 ff ff ff       	jmp    800ecf <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f58:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f5f:	e9 6b ff ff ff       	jmp    800ecf <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f64:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f65:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f69:	0f 89 60 ff ff ff    	jns    800ecf <vprintfmt+0x54>
				width = precision, precision = -1;
  800f6f:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800f72:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800f75:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800f7c:	e9 4e ff ff ff       	jmp    800ecf <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800f81:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800f84:	e9 46 ff ff ff       	jmp    800ecf <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800f89:	8b 45 14             	mov    0x14(%ebp),%eax
  800f8c:	83 c0 04             	add    $0x4,%eax
  800f8f:	89 45 14             	mov    %eax,0x14(%ebp)
  800f92:	8b 45 14             	mov    0x14(%ebp),%eax
  800f95:	83 e8 04             	sub    $0x4,%eax
  800f98:	8b 00                	mov    (%eax),%eax
  800f9a:	83 ec 08             	sub    $0x8,%esp
  800f9d:	ff 75 0c             	pushl  0xc(%ebp)
  800fa0:	50                   	push   %eax
  800fa1:	8b 45 08             	mov    0x8(%ebp),%eax
  800fa4:	ff d0                	call   *%eax
  800fa6:	83 c4 10             	add    $0x10,%esp
			break;
  800fa9:	e9 9b 02 00 00       	jmp    801249 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fae:	8b 45 14             	mov    0x14(%ebp),%eax
  800fb1:	83 c0 04             	add    $0x4,%eax
  800fb4:	89 45 14             	mov    %eax,0x14(%ebp)
  800fb7:	8b 45 14             	mov    0x14(%ebp),%eax
  800fba:	83 e8 04             	sub    $0x4,%eax
  800fbd:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800fbf:	85 db                	test   %ebx,%ebx
  800fc1:	79 02                	jns    800fc5 <vprintfmt+0x14a>
				err = -err;
  800fc3:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800fc5:	83 fb 64             	cmp    $0x64,%ebx
  800fc8:	7f 0b                	jg     800fd5 <vprintfmt+0x15a>
  800fca:	8b 34 9d 00 29 80 00 	mov    0x802900(,%ebx,4),%esi
  800fd1:	85 f6                	test   %esi,%esi
  800fd3:	75 19                	jne    800fee <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800fd5:	53                   	push   %ebx
  800fd6:	68 a5 2a 80 00       	push   $0x802aa5
  800fdb:	ff 75 0c             	pushl  0xc(%ebp)
  800fde:	ff 75 08             	pushl  0x8(%ebp)
  800fe1:	e8 70 02 00 00       	call   801256 <printfmt>
  800fe6:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800fe9:	e9 5b 02 00 00       	jmp    801249 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800fee:	56                   	push   %esi
  800fef:	68 ae 2a 80 00       	push   $0x802aae
  800ff4:	ff 75 0c             	pushl  0xc(%ebp)
  800ff7:	ff 75 08             	pushl  0x8(%ebp)
  800ffa:	e8 57 02 00 00       	call   801256 <printfmt>
  800fff:	83 c4 10             	add    $0x10,%esp
			break;
  801002:	e9 42 02 00 00       	jmp    801249 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801007:	8b 45 14             	mov    0x14(%ebp),%eax
  80100a:	83 c0 04             	add    $0x4,%eax
  80100d:	89 45 14             	mov    %eax,0x14(%ebp)
  801010:	8b 45 14             	mov    0x14(%ebp),%eax
  801013:	83 e8 04             	sub    $0x4,%eax
  801016:	8b 30                	mov    (%eax),%esi
  801018:	85 f6                	test   %esi,%esi
  80101a:	75 05                	jne    801021 <vprintfmt+0x1a6>
				p = "(null)";
  80101c:	be b1 2a 80 00       	mov    $0x802ab1,%esi
			if (width > 0 && padc != '-')
  801021:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801025:	7e 6d                	jle    801094 <vprintfmt+0x219>
  801027:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  80102b:	74 67                	je     801094 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80102d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  801030:	83 ec 08             	sub    $0x8,%esp
  801033:	50                   	push   %eax
  801034:	56                   	push   %esi
  801035:	e8 1e 03 00 00       	call   801358 <strnlen>
  80103a:	83 c4 10             	add    $0x10,%esp
  80103d:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  801040:	eb 16                	jmp    801058 <vprintfmt+0x1dd>
					putch(padc, putdat);
  801042:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801046:	83 ec 08             	sub    $0x8,%esp
  801049:	ff 75 0c             	pushl  0xc(%ebp)
  80104c:	50                   	push   %eax
  80104d:	8b 45 08             	mov    0x8(%ebp),%eax
  801050:	ff d0                	call   *%eax
  801052:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801055:	ff 4d e4             	decl   -0x1c(%ebp)
  801058:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80105c:	7f e4                	jg     801042 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80105e:	eb 34                	jmp    801094 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  801060:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801064:	74 1c                	je     801082 <vprintfmt+0x207>
  801066:	83 fb 1f             	cmp    $0x1f,%ebx
  801069:	7e 05                	jle    801070 <vprintfmt+0x1f5>
  80106b:	83 fb 7e             	cmp    $0x7e,%ebx
  80106e:	7e 12                	jle    801082 <vprintfmt+0x207>
					putch('?', putdat);
  801070:	83 ec 08             	sub    $0x8,%esp
  801073:	ff 75 0c             	pushl  0xc(%ebp)
  801076:	6a 3f                	push   $0x3f
  801078:	8b 45 08             	mov    0x8(%ebp),%eax
  80107b:	ff d0                	call   *%eax
  80107d:	83 c4 10             	add    $0x10,%esp
  801080:	eb 0f                	jmp    801091 <vprintfmt+0x216>
				else
					putch(ch, putdat);
  801082:	83 ec 08             	sub    $0x8,%esp
  801085:	ff 75 0c             	pushl  0xc(%ebp)
  801088:	53                   	push   %ebx
  801089:	8b 45 08             	mov    0x8(%ebp),%eax
  80108c:	ff d0                	call   *%eax
  80108e:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  801091:	ff 4d e4             	decl   -0x1c(%ebp)
  801094:	89 f0                	mov    %esi,%eax
  801096:	8d 70 01             	lea    0x1(%eax),%esi
  801099:	8a 00                	mov    (%eax),%al
  80109b:	0f be d8             	movsbl %al,%ebx
  80109e:	85 db                	test   %ebx,%ebx
  8010a0:	74 24                	je     8010c6 <vprintfmt+0x24b>
  8010a2:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010a6:	78 b8                	js     801060 <vprintfmt+0x1e5>
  8010a8:	ff 4d e0             	decl   -0x20(%ebp)
  8010ab:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010af:	79 af                	jns    801060 <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010b1:	eb 13                	jmp    8010c6 <vprintfmt+0x24b>
				putch(' ', putdat);
  8010b3:	83 ec 08             	sub    $0x8,%esp
  8010b6:	ff 75 0c             	pushl  0xc(%ebp)
  8010b9:	6a 20                	push   $0x20
  8010bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010be:	ff d0                	call   *%eax
  8010c0:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010c3:	ff 4d e4             	decl   -0x1c(%ebp)
  8010c6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010ca:	7f e7                	jg     8010b3 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010cc:	e9 78 01 00 00       	jmp    801249 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010d1:	83 ec 08             	sub    $0x8,%esp
  8010d4:	ff 75 e8             	pushl  -0x18(%ebp)
  8010d7:	8d 45 14             	lea    0x14(%ebp),%eax
  8010da:	50                   	push   %eax
  8010db:	e8 3c fd ff ff       	call   800e1c <getint>
  8010e0:	83 c4 10             	add    $0x10,%esp
  8010e3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8010e6:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  8010e9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8010ec:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8010ef:	85 d2                	test   %edx,%edx
  8010f1:	79 23                	jns    801116 <vprintfmt+0x29b>
				putch('-', putdat);
  8010f3:	83 ec 08             	sub    $0x8,%esp
  8010f6:	ff 75 0c             	pushl  0xc(%ebp)
  8010f9:	6a 2d                	push   $0x2d
  8010fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8010fe:	ff d0                	call   *%eax
  801100:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801103:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801106:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801109:	f7 d8                	neg    %eax
  80110b:	83 d2 00             	adc    $0x0,%edx
  80110e:	f7 da                	neg    %edx
  801110:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801113:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801116:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80111d:	e9 bc 00 00 00       	jmp    8011de <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801122:	83 ec 08             	sub    $0x8,%esp
  801125:	ff 75 e8             	pushl  -0x18(%ebp)
  801128:	8d 45 14             	lea    0x14(%ebp),%eax
  80112b:	50                   	push   %eax
  80112c:	e8 84 fc ff ff       	call   800db5 <getuint>
  801131:	83 c4 10             	add    $0x10,%esp
  801134:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801137:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  80113a:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  801141:	e9 98 00 00 00       	jmp    8011de <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801146:	83 ec 08             	sub    $0x8,%esp
  801149:	ff 75 0c             	pushl  0xc(%ebp)
  80114c:	6a 58                	push   $0x58
  80114e:	8b 45 08             	mov    0x8(%ebp),%eax
  801151:	ff d0                	call   *%eax
  801153:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801156:	83 ec 08             	sub    $0x8,%esp
  801159:	ff 75 0c             	pushl  0xc(%ebp)
  80115c:	6a 58                	push   $0x58
  80115e:	8b 45 08             	mov    0x8(%ebp),%eax
  801161:	ff d0                	call   *%eax
  801163:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801166:	83 ec 08             	sub    $0x8,%esp
  801169:	ff 75 0c             	pushl  0xc(%ebp)
  80116c:	6a 58                	push   $0x58
  80116e:	8b 45 08             	mov    0x8(%ebp),%eax
  801171:	ff d0                	call   *%eax
  801173:	83 c4 10             	add    $0x10,%esp
			break;
  801176:	e9 ce 00 00 00       	jmp    801249 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  80117b:	83 ec 08             	sub    $0x8,%esp
  80117e:	ff 75 0c             	pushl  0xc(%ebp)
  801181:	6a 30                	push   $0x30
  801183:	8b 45 08             	mov    0x8(%ebp),%eax
  801186:	ff d0                	call   *%eax
  801188:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  80118b:	83 ec 08             	sub    $0x8,%esp
  80118e:	ff 75 0c             	pushl  0xc(%ebp)
  801191:	6a 78                	push   $0x78
  801193:	8b 45 08             	mov    0x8(%ebp),%eax
  801196:	ff d0                	call   *%eax
  801198:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  80119b:	8b 45 14             	mov    0x14(%ebp),%eax
  80119e:	83 c0 04             	add    $0x4,%eax
  8011a1:	89 45 14             	mov    %eax,0x14(%ebp)
  8011a4:	8b 45 14             	mov    0x14(%ebp),%eax
  8011a7:	83 e8 04             	sub    $0x4,%eax
  8011aa:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011ac:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011af:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011b6:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011bd:	eb 1f                	jmp    8011de <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011bf:	83 ec 08             	sub    $0x8,%esp
  8011c2:	ff 75 e8             	pushl  -0x18(%ebp)
  8011c5:	8d 45 14             	lea    0x14(%ebp),%eax
  8011c8:	50                   	push   %eax
  8011c9:	e8 e7 fb ff ff       	call   800db5 <getuint>
  8011ce:	83 c4 10             	add    $0x10,%esp
  8011d1:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011d4:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  8011d7:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  8011de:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  8011e2:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011e5:	83 ec 04             	sub    $0x4,%esp
  8011e8:	52                   	push   %edx
  8011e9:	ff 75 e4             	pushl  -0x1c(%ebp)
  8011ec:	50                   	push   %eax
  8011ed:	ff 75 f4             	pushl  -0xc(%ebp)
  8011f0:	ff 75 f0             	pushl  -0x10(%ebp)
  8011f3:	ff 75 0c             	pushl  0xc(%ebp)
  8011f6:	ff 75 08             	pushl  0x8(%ebp)
  8011f9:	e8 00 fb ff ff       	call   800cfe <printnum>
  8011fe:	83 c4 20             	add    $0x20,%esp
			break;
  801201:	eb 46                	jmp    801249 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801203:	83 ec 08             	sub    $0x8,%esp
  801206:	ff 75 0c             	pushl  0xc(%ebp)
  801209:	53                   	push   %ebx
  80120a:	8b 45 08             	mov    0x8(%ebp),%eax
  80120d:	ff d0                	call   *%eax
  80120f:	83 c4 10             	add    $0x10,%esp
			break;
  801212:	eb 35                	jmp    801249 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801214:	c6 05 40 c0 50 04 00 	movb   $0x0,0x450c040
			break;
  80121b:	eb 2c                	jmp    801249 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80121d:	c6 05 40 c0 50 04 01 	movb   $0x1,0x450c040
			break;
  801224:	eb 23                	jmp    801249 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801226:	83 ec 08             	sub    $0x8,%esp
  801229:	ff 75 0c             	pushl  0xc(%ebp)
  80122c:	6a 25                	push   $0x25
  80122e:	8b 45 08             	mov    0x8(%ebp),%eax
  801231:	ff d0                	call   *%eax
  801233:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801236:	ff 4d 10             	decl   0x10(%ebp)
  801239:	eb 03                	jmp    80123e <vprintfmt+0x3c3>
  80123b:	ff 4d 10             	decl   0x10(%ebp)
  80123e:	8b 45 10             	mov    0x10(%ebp),%eax
  801241:	48                   	dec    %eax
  801242:	8a 00                	mov    (%eax),%al
  801244:	3c 25                	cmp    $0x25,%al
  801246:	75 f3                	jne    80123b <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801248:	90                   	nop
		}
	}
  801249:	e9 35 fc ff ff       	jmp    800e83 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80124e:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80124f:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801252:	5b                   	pop    %ebx
  801253:	5e                   	pop    %esi
  801254:	5d                   	pop    %ebp
  801255:	c3                   	ret    

00801256 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801256:	55                   	push   %ebp
  801257:	89 e5                	mov    %esp,%ebp
  801259:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80125c:	8d 45 10             	lea    0x10(%ebp),%eax
  80125f:	83 c0 04             	add    $0x4,%eax
  801262:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801265:	8b 45 10             	mov    0x10(%ebp),%eax
  801268:	ff 75 f4             	pushl  -0xc(%ebp)
  80126b:	50                   	push   %eax
  80126c:	ff 75 0c             	pushl  0xc(%ebp)
  80126f:	ff 75 08             	pushl  0x8(%ebp)
  801272:	e8 04 fc ff ff       	call   800e7b <vprintfmt>
  801277:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  80127a:	90                   	nop
  80127b:	c9                   	leave  
  80127c:	c3                   	ret    

0080127d <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80127d:	55                   	push   %ebp
  80127e:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  801280:	8b 45 0c             	mov    0xc(%ebp),%eax
  801283:	8b 40 08             	mov    0x8(%eax),%eax
  801286:	8d 50 01             	lea    0x1(%eax),%edx
  801289:	8b 45 0c             	mov    0xc(%ebp),%eax
  80128c:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80128f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801292:	8b 10                	mov    (%eax),%edx
  801294:	8b 45 0c             	mov    0xc(%ebp),%eax
  801297:	8b 40 04             	mov    0x4(%eax),%eax
  80129a:	39 c2                	cmp    %eax,%edx
  80129c:	73 12                	jae    8012b0 <sprintputch+0x33>
		*b->buf++ = ch;
  80129e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012a1:	8b 00                	mov    (%eax),%eax
  8012a3:	8d 48 01             	lea    0x1(%eax),%ecx
  8012a6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012a9:	89 0a                	mov    %ecx,(%edx)
  8012ab:	8b 55 08             	mov    0x8(%ebp),%edx
  8012ae:	88 10                	mov    %dl,(%eax)
}
  8012b0:	90                   	nop
  8012b1:	5d                   	pop    %ebp
  8012b2:	c3                   	ret    

008012b3 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012b3:	55                   	push   %ebp
  8012b4:	89 e5                	mov    %esp,%ebp
  8012b6:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012b9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012bc:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012bf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c2:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c8:	01 d0                	add    %edx,%eax
  8012ca:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012cd:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  8012d4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8012d8:	74 06                	je     8012e0 <vsnprintf+0x2d>
  8012da:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8012de:	7f 07                	jg     8012e7 <vsnprintf+0x34>
		return -E_INVAL;
  8012e0:	b8 03 00 00 00       	mov    $0x3,%eax
  8012e5:	eb 20                	jmp    801307 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8012e7:	ff 75 14             	pushl  0x14(%ebp)
  8012ea:	ff 75 10             	pushl  0x10(%ebp)
  8012ed:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8012f0:	50                   	push   %eax
  8012f1:	68 7d 12 80 00       	push   $0x80127d
  8012f6:	e8 80 fb ff ff       	call   800e7b <vprintfmt>
  8012fb:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8012fe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801301:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801304:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801307:	c9                   	leave  
  801308:	c3                   	ret    

00801309 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801309:	55                   	push   %ebp
  80130a:	89 e5                	mov    %esp,%ebp
  80130c:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80130f:	8d 45 10             	lea    0x10(%ebp),%eax
  801312:	83 c0 04             	add    $0x4,%eax
  801315:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801318:	8b 45 10             	mov    0x10(%ebp),%eax
  80131b:	ff 75 f4             	pushl  -0xc(%ebp)
  80131e:	50                   	push   %eax
  80131f:	ff 75 0c             	pushl  0xc(%ebp)
  801322:	ff 75 08             	pushl  0x8(%ebp)
  801325:	e8 89 ff ff ff       	call   8012b3 <vsnprintf>
  80132a:	83 c4 10             	add    $0x10,%esp
  80132d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  801330:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801333:	c9                   	leave  
  801334:	c3                   	ret    

00801335 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801335:	55                   	push   %ebp
  801336:	89 e5                	mov    %esp,%ebp
  801338:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  80133b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801342:	eb 06                	jmp    80134a <strlen+0x15>
		n++;
  801344:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801347:	ff 45 08             	incl   0x8(%ebp)
  80134a:	8b 45 08             	mov    0x8(%ebp),%eax
  80134d:	8a 00                	mov    (%eax),%al
  80134f:	84 c0                	test   %al,%al
  801351:	75 f1                	jne    801344 <strlen+0xf>
		n++;
	return n;
  801353:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801356:	c9                   	leave  
  801357:	c3                   	ret    

00801358 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801358:	55                   	push   %ebp
  801359:	89 e5                	mov    %esp,%ebp
  80135b:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80135e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801365:	eb 09                	jmp    801370 <strnlen+0x18>
		n++;
  801367:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80136a:	ff 45 08             	incl   0x8(%ebp)
  80136d:	ff 4d 0c             	decl   0xc(%ebp)
  801370:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801374:	74 09                	je     80137f <strnlen+0x27>
  801376:	8b 45 08             	mov    0x8(%ebp),%eax
  801379:	8a 00                	mov    (%eax),%al
  80137b:	84 c0                	test   %al,%al
  80137d:	75 e8                	jne    801367 <strnlen+0xf>
		n++;
	return n;
  80137f:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801382:	c9                   	leave  
  801383:	c3                   	ret    

00801384 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801384:	55                   	push   %ebp
  801385:	89 e5                	mov    %esp,%ebp
  801387:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  80138a:	8b 45 08             	mov    0x8(%ebp),%eax
  80138d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  801390:	90                   	nop
  801391:	8b 45 08             	mov    0x8(%ebp),%eax
  801394:	8d 50 01             	lea    0x1(%eax),%edx
  801397:	89 55 08             	mov    %edx,0x8(%ebp)
  80139a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80139d:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013a0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013a3:	8a 12                	mov    (%edx),%dl
  8013a5:	88 10                	mov    %dl,(%eax)
  8013a7:	8a 00                	mov    (%eax),%al
  8013a9:	84 c0                	test   %al,%al
  8013ab:	75 e4                	jne    801391 <strcpy+0xd>
		/* do nothing */;
	return ret;
  8013ad:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013b0:	c9                   	leave  
  8013b1:	c3                   	ret    

008013b2 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8013b2:	55                   	push   %ebp
  8013b3:	89 e5                	mov    %esp,%ebp
  8013b5:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8013b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8013be:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013c5:	eb 1f                	jmp    8013e6 <strncpy+0x34>
		*dst++ = *src;
  8013c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ca:	8d 50 01             	lea    0x1(%eax),%edx
  8013cd:	89 55 08             	mov    %edx,0x8(%ebp)
  8013d0:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013d3:	8a 12                	mov    (%edx),%dl
  8013d5:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  8013d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013da:	8a 00                	mov    (%eax),%al
  8013dc:	84 c0                	test   %al,%al
  8013de:	74 03                	je     8013e3 <strncpy+0x31>
			src++;
  8013e0:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  8013e3:	ff 45 fc             	incl   -0x4(%ebp)
  8013e6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8013e9:	3b 45 10             	cmp    0x10(%ebp),%eax
  8013ec:	72 d9                	jb     8013c7 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8013ee:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8013f1:	c9                   	leave  
  8013f2:	c3                   	ret    

008013f3 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8013f3:	55                   	push   %ebp
  8013f4:	89 e5                	mov    %esp,%ebp
  8013f6:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8013f9:	8b 45 08             	mov    0x8(%ebp),%eax
  8013fc:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8013ff:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801403:	74 30                	je     801435 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801405:	eb 16                	jmp    80141d <strlcpy+0x2a>
			*dst++ = *src++;
  801407:	8b 45 08             	mov    0x8(%ebp),%eax
  80140a:	8d 50 01             	lea    0x1(%eax),%edx
  80140d:	89 55 08             	mov    %edx,0x8(%ebp)
  801410:	8b 55 0c             	mov    0xc(%ebp),%edx
  801413:	8d 4a 01             	lea    0x1(%edx),%ecx
  801416:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801419:	8a 12                	mov    (%edx),%dl
  80141b:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80141d:	ff 4d 10             	decl   0x10(%ebp)
  801420:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801424:	74 09                	je     80142f <strlcpy+0x3c>
  801426:	8b 45 0c             	mov    0xc(%ebp),%eax
  801429:	8a 00                	mov    (%eax),%al
  80142b:	84 c0                	test   %al,%al
  80142d:	75 d8                	jne    801407 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80142f:	8b 45 08             	mov    0x8(%ebp),%eax
  801432:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801435:	8b 55 08             	mov    0x8(%ebp),%edx
  801438:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80143b:	29 c2                	sub    %eax,%edx
  80143d:	89 d0                	mov    %edx,%eax
}
  80143f:	c9                   	leave  
  801440:	c3                   	ret    

00801441 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  801441:	55                   	push   %ebp
  801442:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801444:	eb 06                	jmp    80144c <strcmp+0xb>
		p++, q++;
  801446:	ff 45 08             	incl   0x8(%ebp)
  801449:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80144c:	8b 45 08             	mov    0x8(%ebp),%eax
  80144f:	8a 00                	mov    (%eax),%al
  801451:	84 c0                	test   %al,%al
  801453:	74 0e                	je     801463 <strcmp+0x22>
  801455:	8b 45 08             	mov    0x8(%ebp),%eax
  801458:	8a 10                	mov    (%eax),%dl
  80145a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80145d:	8a 00                	mov    (%eax),%al
  80145f:	38 c2                	cmp    %al,%dl
  801461:	74 e3                	je     801446 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801463:	8b 45 08             	mov    0x8(%ebp),%eax
  801466:	8a 00                	mov    (%eax),%al
  801468:	0f b6 d0             	movzbl %al,%edx
  80146b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80146e:	8a 00                	mov    (%eax),%al
  801470:	0f b6 c0             	movzbl %al,%eax
  801473:	29 c2                	sub    %eax,%edx
  801475:	89 d0                	mov    %edx,%eax
}
  801477:	5d                   	pop    %ebp
  801478:	c3                   	ret    

00801479 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801479:	55                   	push   %ebp
  80147a:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80147c:	eb 09                	jmp    801487 <strncmp+0xe>
		n--, p++, q++;
  80147e:	ff 4d 10             	decl   0x10(%ebp)
  801481:	ff 45 08             	incl   0x8(%ebp)
  801484:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801487:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80148b:	74 17                	je     8014a4 <strncmp+0x2b>
  80148d:	8b 45 08             	mov    0x8(%ebp),%eax
  801490:	8a 00                	mov    (%eax),%al
  801492:	84 c0                	test   %al,%al
  801494:	74 0e                	je     8014a4 <strncmp+0x2b>
  801496:	8b 45 08             	mov    0x8(%ebp),%eax
  801499:	8a 10                	mov    (%eax),%dl
  80149b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149e:	8a 00                	mov    (%eax),%al
  8014a0:	38 c2                	cmp    %al,%dl
  8014a2:	74 da                	je     80147e <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014a4:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014a8:	75 07                	jne    8014b1 <strncmp+0x38>
		return 0;
  8014aa:	b8 00 00 00 00       	mov    $0x0,%eax
  8014af:	eb 14                	jmp    8014c5 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8014b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8014b4:	8a 00                	mov    (%eax),%al
  8014b6:	0f b6 d0             	movzbl %al,%edx
  8014b9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014bc:	8a 00                	mov    (%eax),%al
  8014be:	0f b6 c0             	movzbl %al,%eax
  8014c1:	29 c2                	sub    %eax,%edx
  8014c3:	89 d0                	mov    %edx,%eax
}
  8014c5:	5d                   	pop    %ebp
  8014c6:	c3                   	ret    

008014c7 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8014c7:	55                   	push   %ebp
  8014c8:	89 e5                	mov    %esp,%ebp
  8014ca:	83 ec 04             	sub    $0x4,%esp
  8014cd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014d0:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8014d3:	eb 12                	jmp    8014e7 <strchr+0x20>
		if (*s == c)
  8014d5:	8b 45 08             	mov    0x8(%ebp),%eax
  8014d8:	8a 00                	mov    (%eax),%al
  8014da:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8014dd:	75 05                	jne    8014e4 <strchr+0x1d>
			return (char *) s;
  8014df:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e2:	eb 11                	jmp    8014f5 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  8014e4:	ff 45 08             	incl   0x8(%ebp)
  8014e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8014ea:	8a 00                	mov    (%eax),%al
  8014ec:	84 c0                	test   %al,%al
  8014ee:	75 e5                	jne    8014d5 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8014f0:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8014f5:	c9                   	leave  
  8014f6:	c3                   	ret    

008014f7 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8014f7:	55                   	push   %ebp
  8014f8:	89 e5                	mov    %esp,%ebp
  8014fa:	83 ec 04             	sub    $0x4,%esp
  8014fd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801500:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801503:	eb 0d                	jmp    801512 <strfind+0x1b>
		if (*s == c)
  801505:	8b 45 08             	mov    0x8(%ebp),%eax
  801508:	8a 00                	mov    (%eax),%al
  80150a:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80150d:	74 0e                	je     80151d <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80150f:	ff 45 08             	incl   0x8(%ebp)
  801512:	8b 45 08             	mov    0x8(%ebp),%eax
  801515:	8a 00                	mov    (%eax),%al
  801517:	84 c0                	test   %al,%al
  801519:	75 ea                	jne    801505 <strfind+0xe>
  80151b:	eb 01                	jmp    80151e <strfind+0x27>
		if (*s == c)
			break;
  80151d:	90                   	nop
	return (char *) s;
  80151e:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801521:	c9                   	leave  
  801522:	c3                   	ret    

00801523 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801523:	55                   	push   %ebp
  801524:	89 e5                	mov    %esp,%ebp
  801526:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801529:	8b 45 08             	mov    0x8(%ebp),%eax
  80152c:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80152f:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801533:	76 63                	jbe    801598 <memset+0x75>
		uint64 data_block = c;
  801535:	8b 45 0c             	mov    0xc(%ebp),%eax
  801538:	99                   	cltd   
  801539:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80153c:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80153f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801542:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801545:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801549:	c1 e0 08             	shl    $0x8,%eax
  80154c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80154f:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801552:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801555:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801558:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80155c:	c1 e0 10             	shl    $0x10,%eax
  80155f:	09 45 f0             	or     %eax,-0x10(%ebp)
  801562:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801565:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801568:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80156b:	89 c2                	mov    %eax,%edx
  80156d:	b8 00 00 00 00       	mov    $0x0,%eax
  801572:	09 45 f0             	or     %eax,-0x10(%ebp)
  801575:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801578:	eb 18                	jmp    801592 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  80157a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80157d:	8d 41 08             	lea    0x8(%ecx),%eax
  801580:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801583:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801586:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801589:	89 01                	mov    %eax,(%ecx)
  80158b:	89 51 04             	mov    %edx,0x4(%ecx)
  80158e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801592:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801596:	77 e2                	ja     80157a <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801598:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80159c:	74 23                	je     8015c1 <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80159e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015a1:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015a4:	eb 0e                	jmp    8015b4 <memset+0x91>
			*p8++ = (uint8)c;
  8015a6:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015a9:	8d 50 01             	lea    0x1(%eax),%edx
  8015ac:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8015af:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015b2:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8015b4:	8b 45 10             	mov    0x10(%ebp),%eax
  8015b7:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015ba:	89 55 10             	mov    %edx,0x10(%ebp)
  8015bd:	85 c0                	test   %eax,%eax
  8015bf:	75 e5                	jne    8015a6 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8015c1:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015c4:	c9                   	leave  
  8015c5:	c3                   	ret    

008015c6 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8015c6:	55                   	push   %ebp
  8015c7:	89 e5                	mov    %esp,%ebp
  8015c9:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8015cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015cf:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  8015d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  8015d8:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015dc:	76 24                	jbe    801602 <memcpy+0x3c>
		while(n >= 8){
  8015de:	eb 1c                	jmp    8015fc <memcpy+0x36>
			*d64 = *s64;
  8015e0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015e3:	8b 50 04             	mov    0x4(%eax),%edx
  8015e6:	8b 00                	mov    (%eax),%eax
  8015e8:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8015eb:	89 01                	mov    %eax,(%ecx)
  8015ed:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8015f0:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8015f4:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8015f8:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8015fc:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801600:	77 de                	ja     8015e0 <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801602:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801606:	74 31                	je     801639 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801608:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80160b:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80160e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801611:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801614:	eb 16                	jmp    80162c <memcpy+0x66>
			*d8++ = *s8++;
  801616:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801619:	8d 50 01             	lea    0x1(%eax),%edx
  80161c:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80161f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801622:	8d 4a 01             	lea    0x1(%edx),%ecx
  801625:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801628:	8a 12                	mov    (%edx),%dl
  80162a:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80162c:	8b 45 10             	mov    0x10(%ebp),%eax
  80162f:	8d 50 ff             	lea    -0x1(%eax),%edx
  801632:	89 55 10             	mov    %edx,0x10(%ebp)
  801635:	85 c0                	test   %eax,%eax
  801637:	75 dd                	jne    801616 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801639:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80163c:	c9                   	leave  
  80163d:	c3                   	ret    

0080163e <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80163e:	55                   	push   %ebp
  80163f:	89 e5                	mov    %esp,%ebp
  801641:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801644:	8b 45 0c             	mov    0xc(%ebp),%eax
  801647:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  80164a:	8b 45 08             	mov    0x8(%ebp),%eax
  80164d:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  801650:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801653:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801656:	73 50                	jae    8016a8 <memmove+0x6a>
  801658:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80165b:	8b 45 10             	mov    0x10(%ebp),%eax
  80165e:	01 d0                	add    %edx,%eax
  801660:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801663:	76 43                	jbe    8016a8 <memmove+0x6a>
		s += n;
  801665:	8b 45 10             	mov    0x10(%ebp),%eax
  801668:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  80166b:	8b 45 10             	mov    0x10(%ebp),%eax
  80166e:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  801671:	eb 10                	jmp    801683 <memmove+0x45>
			*--d = *--s;
  801673:	ff 4d f8             	decl   -0x8(%ebp)
  801676:	ff 4d fc             	decl   -0x4(%ebp)
  801679:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80167c:	8a 10                	mov    (%eax),%dl
  80167e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801681:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801683:	8b 45 10             	mov    0x10(%ebp),%eax
  801686:	8d 50 ff             	lea    -0x1(%eax),%edx
  801689:	89 55 10             	mov    %edx,0x10(%ebp)
  80168c:	85 c0                	test   %eax,%eax
  80168e:	75 e3                	jne    801673 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  801690:	eb 23                	jmp    8016b5 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801692:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801695:	8d 50 01             	lea    0x1(%eax),%edx
  801698:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80169b:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80169e:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016a1:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016a4:	8a 12                	mov    (%edx),%dl
  8016a6:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8016ab:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016ae:	89 55 10             	mov    %edx,0x10(%ebp)
  8016b1:	85 c0                	test   %eax,%eax
  8016b3:	75 dd                	jne    801692 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8016b5:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016b8:	c9                   	leave  
  8016b9:	c3                   	ret    

008016ba <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8016ba:	55                   	push   %ebp
  8016bb:	89 e5                	mov    %esp,%ebp
  8016bd:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8016c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c3:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8016c6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016c9:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8016cc:	eb 2a                	jmp    8016f8 <memcmp+0x3e>
		if (*s1 != *s2)
  8016ce:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016d1:	8a 10                	mov    (%eax),%dl
  8016d3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016d6:	8a 00                	mov    (%eax),%al
  8016d8:	38 c2                	cmp    %al,%dl
  8016da:	74 16                	je     8016f2 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  8016dc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016df:	8a 00                	mov    (%eax),%al
  8016e1:	0f b6 d0             	movzbl %al,%edx
  8016e4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016e7:	8a 00                	mov    (%eax),%al
  8016e9:	0f b6 c0             	movzbl %al,%eax
  8016ec:	29 c2                	sub    %eax,%edx
  8016ee:	89 d0                	mov    %edx,%eax
  8016f0:	eb 18                	jmp    80170a <memcmp+0x50>
		s1++, s2++;
  8016f2:	ff 45 fc             	incl   -0x4(%ebp)
  8016f5:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8016f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8016fb:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016fe:	89 55 10             	mov    %edx,0x10(%ebp)
  801701:	85 c0                	test   %eax,%eax
  801703:	75 c9                	jne    8016ce <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801705:	b8 00 00 00 00       	mov    $0x0,%eax
}
  80170a:	c9                   	leave  
  80170b:	c3                   	ret    

0080170c <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80170c:	55                   	push   %ebp
  80170d:	89 e5                	mov    %esp,%ebp
  80170f:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801712:	8b 55 08             	mov    0x8(%ebp),%edx
  801715:	8b 45 10             	mov    0x10(%ebp),%eax
  801718:	01 d0                	add    %edx,%eax
  80171a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80171d:	eb 15                	jmp    801734 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80171f:	8b 45 08             	mov    0x8(%ebp),%eax
  801722:	8a 00                	mov    (%eax),%al
  801724:	0f b6 d0             	movzbl %al,%edx
  801727:	8b 45 0c             	mov    0xc(%ebp),%eax
  80172a:	0f b6 c0             	movzbl %al,%eax
  80172d:	39 c2                	cmp    %eax,%edx
  80172f:	74 0d                	je     80173e <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  801731:	ff 45 08             	incl   0x8(%ebp)
  801734:	8b 45 08             	mov    0x8(%ebp),%eax
  801737:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  80173a:	72 e3                	jb     80171f <memfind+0x13>
  80173c:	eb 01                	jmp    80173f <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80173e:	90                   	nop
	return (void *) s;
  80173f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801742:	c9                   	leave  
  801743:	c3                   	ret    

00801744 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801744:	55                   	push   %ebp
  801745:	89 e5                	mov    %esp,%ebp
  801747:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  80174a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  801751:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801758:	eb 03                	jmp    80175d <strtol+0x19>
		s++;
  80175a:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80175d:	8b 45 08             	mov    0x8(%ebp),%eax
  801760:	8a 00                	mov    (%eax),%al
  801762:	3c 20                	cmp    $0x20,%al
  801764:	74 f4                	je     80175a <strtol+0x16>
  801766:	8b 45 08             	mov    0x8(%ebp),%eax
  801769:	8a 00                	mov    (%eax),%al
  80176b:	3c 09                	cmp    $0x9,%al
  80176d:	74 eb                	je     80175a <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80176f:	8b 45 08             	mov    0x8(%ebp),%eax
  801772:	8a 00                	mov    (%eax),%al
  801774:	3c 2b                	cmp    $0x2b,%al
  801776:	75 05                	jne    80177d <strtol+0x39>
		s++;
  801778:	ff 45 08             	incl   0x8(%ebp)
  80177b:	eb 13                	jmp    801790 <strtol+0x4c>
	else if (*s == '-')
  80177d:	8b 45 08             	mov    0x8(%ebp),%eax
  801780:	8a 00                	mov    (%eax),%al
  801782:	3c 2d                	cmp    $0x2d,%al
  801784:	75 0a                	jne    801790 <strtol+0x4c>
		s++, neg = 1;
  801786:	ff 45 08             	incl   0x8(%ebp)
  801789:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  801790:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801794:	74 06                	je     80179c <strtol+0x58>
  801796:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  80179a:	75 20                	jne    8017bc <strtol+0x78>
  80179c:	8b 45 08             	mov    0x8(%ebp),%eax
  80179f:	8a 00                	mov    (%eax),%al
  8017a1:	3c 30                	cmp    $0x30,%al
  8017a3:	75 17                	jne    8017bc <strtol+0x78>
  8017a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a8:	40                   	inc    %eax
  8017a9:	8a 00                	mov    (%eax),%al
  8017ab:	3c 78                	cmp    $0x78,%al
  8017ad:	75 0d                	jne    8017bc <strtol+0x78>
		s += 2, base = 16;
  8017af:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8017b3:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8017ba:	eb 28                	jmp    8017e4 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8017bc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017c0:	75 15                	jne    8017d7 <strtol+0x93>
  8017c2:	8b 45 08             	mov    0x8(%ebp),%eax
  8017c5:	8a 00                	mov    (%eax),%al
  8017c7:	3c 30                	cmp    $0x30,%al
  8017c9:	75 0c                	jne    8017d7 <strtol+0x93>
		s++, base = 8;
  8017cb:	ff 45 08             	incl   0x8(%ebp)
  8017ce:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  8017d5:	eb 0d                	jmp    8017e4 <strtol+0xa0>
	else if (base == 0)
  8017d7:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017db:	75 07                	jne    8017e4 <strtol+0xa0>
		base = 10;
  8017dd:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  8017e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8017e7:	8a 00                	mov    (%eax),%al
  8017e9:	3c 2f                	cmp    $0x2f,%al
  8017eb:	7e 19                	jle    801806 <strtol+0xc2>
  8017ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f0:	8a 00                	mov    (%eax),%al
  8017f2:	3c 39                	cmp    $0x39,%al
  8017f4:	7f 10                	jg     801806 <strtol+0xc2>
			dig = *s - '0';
  8017f6:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f9:	8a 00                	mov    (%eax),%al
  8017fb:	0f be c0             	movsbl %al,%eax
  8017fe:	83 e8 30             	sub    $0x30,%eax
  801801:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801804:	eb 42                	jmp    801848 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801806:	8b 45 08             	mov    0x8(%ebp),%eax
  801809:	8a 00                	mov    (%eax),%al
  80180b:	3c 60                	cmp    $0x60,%al
  80180d:	7e 19                	jle    801828 <strtol+0xe4>
  80180f:	8b 45 08             	mov    0x8(%ebp),%eax
  801812:	8a 00                	mov    (%eax),%al
  801814:	3c 7a                	cmp    $0x7a,%al
  801816:	7f 10                	jg     801828 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801818:	8b 45 08             	mov    0x8(%ebp),%eax
  80181b:	8a 00                	mov    (%eax),%al
  80181d:	0f be c0             	movsbl %al,%eax
  801820:	83 e8 57             	sub    $0x57,%eax
  801823:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801826:	eb 20                	jmp    801848 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801828:	8b 45 08             	mov    0x8(%ebp),%eax
  80182b:	8a 00                	mov    (%eax),%al
  80182d:	3c 40                	cmp    $0x40,%al
  80182f:	7e 39                	jle    80186a <strtol+0x126>
  801831:	8b 45 08             	mov    0x8(%ebp),%eax
  801834:	8a 00                	mov    (%eax),%al
  801836:	3c 5a                	cmp    $0x5a,%al
  801838:	7f 30                	jg     80186a <strtol+0x126>
			dig = *s - 'A' + 10;
  80183a:	8b 45 08             	mov    0x8(%ebp),%eax
  80183d:	8a 00                	mov    (%eax),%al
  80183f:	0f be c0             	movsbl %al,%eax
  801842:	83 e8 37             	sub    $0x37,%eax
  801845:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801848:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80184b:	3b 45 10             	cmp    0x10(%ebp),%eax
  80184e:	7d 19                	jge    801869 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  801850:	ff 45 08             	incl   0x8(%ebp)
  801853:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801856:	0f af 45 10          	imul   0x10(%ebp),%eax
  80185a:	89 c2                	mov    %eax,%edx
  80185c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80185f:	01 d0                	add    %edx,%eax
  801861:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801864:	e9 7b ff ff ff       	jmp    8017e4 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801869:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  80186a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80186e:	74 08                	je     801878 <strtol+0x134>
		*endptr = (char *) s;
  801870:	8b 45 0c             	mov    0xc(%ebp),%eax
  801873:	8b 55 08             	mov    0x8(%ebp),%edx
  801876:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801878:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80187c:	74 07                	je     801885 <strtol+0x141>
  80187e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801881:	f7 d8                	neg    %eax
  801883:	eb 03                	jmp    801888 <strtol+0x144>
  801885:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801888:	c9                   	leave  
  801889:	c3                   	ret    

0080188a <ltostr>:

void
ltostr(long value, char *str)
{
  80188a:	55                   	push   %ebp
  80188b:	89 e5                	mov    %esp,%ebp
  80188d:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  801890:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801897:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80189e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018a2:	79 13                	jns    8018b7 <ltostr+0x2d>
	{
		neg = 1;
  8018a4:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8018ab:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018ae:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8018b1:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8018b4:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8018b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ba:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8018bf:	99                   	cltd   
  8018c0:	f7 f9                	idiv   %ecx
  8018c2:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8018c5:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018c8:	8d 50 01             	lea    0x1(%eax),%edx
  8018cb:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018ce:	89 c2                	mov    %eax,%edx
  8018d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018d3:	01 d0                	add    %edx,%eax
  8018d5:	8b 55 ec             	mov    -0x14(%ebp),%edx
  8018d8:	83 c2 30             	add    $0x30,%edx
  8018db:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  8018dd:	8b 4d 08             	mov    0x8(%ebp),%ecx
  8018e0:	b8 67 66 66 66       	mov    $0x66666667,%eax
  8018e5:	f7 e9                	imul   %ecx
  8018e7:	c1 fa 02             	sar    $0x2,%edx
  8018ea:	89 c8                	mov    %ecx,%eax
  8018ec:	c1 f8 1f             	sar    $0x1f,%eax
  8018ef:	29 c2                	sub    %eax,%edx
  8018f1:	89 d0                	mov    %edx,%eax
  8018f3:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8018f6:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018fa:	75 bb                	jne    8018b7 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8018fc:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801903:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801906:	48                   	dec    %eax
  801907:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  80190a:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80190e:	74 3d                	je     80194d <ltostr+0xc3>
		start = 1 ;
  801910:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801917:	eb 34                	jmp    80194d <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801919:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80191c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80191f:	01 d0                	add    %edx,%eax
  801921:	8a 00                	mov    (%eax),%al
  801923:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801926:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801929:	8b 45 0c             	mov    0xc(%ebp),%eax
  80192c:	01 c2                	add    %eax,%edx
  80192e:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  801931:	8b 45 0c             	mov    0xc(%ebp),%eax
  801934:	01 c8                	add    %ecx,%eax
  801936:	8a 00                	mov    (%eax),%al
  801938:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  80193a:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80193d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801940:	01 c2                	add    %eax,%edx
  801942:	8a 45 eb             	mov    -0x15(%ebp),%al
  801945:	88 02                	mov    %al,(%edx)
		start++ ;
  801947:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  80194a:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80194d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801950:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801953:	7c c4                	jl     801919 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801955:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801958:	8b 45 0c             	mov    0xc(%ebp),%eax
  80195b:	01 d0                	add    %edx,%eax
  80195d:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  801960:	90                   	nop
  801961:	c9                   	leave  
  801962:	c3                   	ret    

00801963 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801963:	55                   	push   %ebp
  801964:	89 e5                	mov    %esp,%ebp
  801966:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801969:	ff 75 08             	pushl  0x8(%ebp)
  80196c:	e8 c4 f9 ff ff       	call   801335 <strlen>
  801971:	83 c4 04             	add    $0x4,%esp
  801974:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801977:	ff 75 0c             	pushl  0xc(%ebp)
  80197a:	e8 b6 f9 ff ff       	call   801335 <strlen>
  80197f:	83 c4 04             	add    $0x4,%esp
  801982:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801985:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80198c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801993:	eb 17                	jmp    8019ac <strcconcat+0x49>
		final[s] = str1[s] ;
  801995:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801998:	8b 45 10             	mov    0x10(%ebp),%eax
  80199b:	01 c2                	add    %eax,%edx
  80199d:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019a0:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a3:	01 c8                	add    %ecx,%eax
  8019a5:	8a 00                	mov    (%eax),%al
  8019a7:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019a9:	ff 45 fc             	incl   -0x4(%ebp)
  8019ac:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019af:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019b2:	7c e1                	jl     801995 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8019b4:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8019bb:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8019c2:	eb 1f                	jmp    8019e3 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8019c4:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019c7:	8d 50 01             	lea    0x1(%eax),%edx
  8019ca:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8019cd:	89 c2                	mov    %eax,%edx
  8019cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8019d2:	01 c2                	add    %eax,%edx
  8019d4:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8019d7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019da:	01 c8                	add    %ecx,%eax
  8019dc:	8a 00                	mov    (%eax),%al
  8019de:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  8019e0:	ff 45 f8             	incl   -0x8(%ebp)
  8019e3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8019e6:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8019e9:	7c d9                	jl     8019c4 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8019eb:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019ee:	8b 45 10             	mov    0x10(%ebp),%eax
  8019f1:	01 d0                	add    %edx,%eax
  8019f3:	c6 00 00             	movb   $0x0,(%eax)
}
  8019f6:	90                   	nop
  8019f7:	c9                   	leave  
  8019f8:	c3                   	ret    

008019f9 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8019f9:	55                   	push   %ebp
  8019fa:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8019fc:	8b 45 14             	mov    0x14(%ebp),%eax
  8019ff:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a05:	8b 45 14             	mov    0x14(%ebp),%eax
  801a08:	8b 00                	mov    (%eax),%eax
  801a0a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a11:	8b 45 10             	mov    0x10(%ebp),%eax
  801a14:	01 d0                	add    %edx,%eax
  801a16:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a1c:	eb 0c                	jmp    801a2a <strsplit+0x31>
			*string++ = 0;
  801a1e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a21:	8d 50 01             	lea    0x1(%eax),%edx
  801a24:	89 55 08             	mov    %edx,0x8(%ebp)
  801a27:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a2a:	8b 45 08             	mov    0x8(%ebp),%eax
  801a2d:	8a 00                	mov    (%eax),%al
  801a2f:	84 c0                	test   %al,%al
  801a31:	74 18                	je     801a4b <strsplit+0x52>
  801a33:	8b 45 08             	mov    0x8(%ebp),%eax
  801a36:	8a 00                	mov    (%eax),%al
  801a38:	0f be c0             	movsbl %al,%eax
  801a3b:	50                   	push   %eax
  801a3c:	ff 75 0c             	pushl  0xc(%ebp)
  801a3f:	e8 83 fa ff ff       	call   8014c7 <strchr>
  801a44:	83 c4 08             	add    $0x8,%esp
  801a47:	85 c0                	test   %eax,%eax
  801a49:	75 d3                	jne    801a1e <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a4b:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4e:	8a 00                	mov    (%eax),%al
  801a50:	84 c0                	test   %al,%al
  801a52:	74 5a                	je     801aae <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a54:	8b 45 14             	mov    0x14(%ebp),%eax
  801a57:	8b 00                	mov    (%eax),%eax
  801a59:	83 f8 0f             	cmp    $0xf,%eax
  801a5c:	75 07                	jne    801a65 <strsplit+0x6c>
		{
			return 0;
  801a5e:	b8 00 00 00 00       	mov    $0x0,%eax
  801a63:	eb 66                	jmp    801acb <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801a65:	8b 45 14             	mov    0x14(%ebp),%eax
  801a68:	8b 00                	mov    (%eax),%eax
  801a6a:	8d 48 01             	lea    0x1(%eax),%ecx
  801a6d:	8b 55 14             	mov    0x14(%ebp),%edx
  801a70:	89 0a                	mov    %ecx,(%edx)
  801a72:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a79:	8b 45 10             	mov    0x10(%ebp),%eax
  801a7c:	01 c2                	add    %eax,%edx
  801a7e:	8b 45 08             	mov    0x8(%ebp),%eax
  801a81:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801a83:	eb 03                	jmp    801a88 <strsplit+0x8f>
			string++;
  801a85:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801a88:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8b:	8a 00                	mov    (%eax),%al
  801a8d:	84 c0                	test   %al,%al
  801a8f:	74 8b                	je     801a1c <strsplit+0x23>
  801a91:	8b 45 08             	mov    0x8(%ebp),%eax
  801a94:	8a 00                	mov    (%eax),%al
  801a96:	0f be c0             	movsbl %al,%eax
  801a99:	50                   	push   %eax
  801a9a:	ff 75 0c             	pushl  0xc(%ebp)
  801a9d:	e8 25 fa ff ff       	call   8014c7 <strchr>
  801aa2:	83 c4 08             	add    $0x8,%esp
  801aa5:	85 c0                	test   %eax,%eax
  801aa7:	74 dc                	je     801a85 <strsplit+0x8c>
			string++;
	}
  801aa9:	e9 6e ff ff ff       	jmp    801a1c <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801aae:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801aaf:	8b 45 14             	mov    0x14(%ebp),%eax
  801ab2:	8b 00                	mov    (%eax),%eax
  801ab4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801abb:	8b 45 10             	mov    0x10(%ebp),%eax
  801abe:	01 d0                	add    %edx,%eax
  801ac0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801ac6:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801acb:	c9                   	leave  
  801acc:	c3                   	ret    

00801acd <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801acd:	55                   	push   %ebp
  801ace:	89 e5                	mov    %esp,%ebp
  801ad0:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801ad3:	8b 45 08             	mov    0x8(%ebp),%eax
  801ad6:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801ad9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801ae0:	eb 4a                	jmp    801b2c <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801ae2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801ae5:	8b 45 08             	mov    0x8(%ebp),%eax
  801ae8:	01 c2                	add    %eax,%edx
  801aea:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801aed:	8b 45 0c             	mov    0xc(%ebp),%eax
  801af0:	01 c8                	add    %ecx,%eax
  801af2:	8a 00                	mov    (%eax),%al
  801af4:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801af6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801af9:	8b 45 0c             	mov    0xc(%ebp),%eax
  801afc:	01 d0                	add    %edx,%eax
  801afe:	8a 00                	mov    (%eax),%al
  801b00:	3c 40                	cmp    $0x40,%al
  801b02:	7e 25                	jle    801b29 <str2lower+0x5c>
  801b04:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b07:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b0a:	01 d0                	add    %edx,%eax
  801b0c:	8a 00                	mov    (%eax),%al
  801b0e:	3c 5a                	cmp    $0x5a,%al
  801b10:	7f 17                	jg     801b29 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b12:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b15:	8b 45 08             	mov    0x8(%ebp),%eax
  801b18:	01 d0                	add    %edx,%eax
  801b1a:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b1d:	8b 55 08             	mov    0x8(%ebp),%edx
  801b20:	01 ca                	add    %ecx,%edx
  801b22:	8a 12                	mov    (%edx),%dl
  801b24:	83 c2 20             	add    $0x20,%edx
  801b27:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b29:	ff 45 fc             	incl   -0x4(%ebp)
  801b2c:	ff 75 0c             	pushl  0xc(%ebp)
  801b2f:	e8 01 f8 ff ff       	call   801335 <strlen>
  801b34:	83 c4 04             	add    $0x4,%esp
  801b37:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b3a:	7f a6                	jg     801ae2 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b3c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b3f:	c9                   	leave  
  801b40:	c3                   	ret    

00801b41 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  801b41:	55                   	push   %ebp
  801b42:	89 e5                	mov    %esp,%ebp
  801b44:	57                   	push   %edi
  801b45:	56                   	push   %esi
  801b46:	53                   	push   %ebx
  801b47:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801b4a:	8b 45 08             	mov    0x8(%ebp),%eax
  801b4d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801b50:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801b53:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801b56:	8b 7d 18             	mov    0x18(%ebp),%edi
  801b59:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801b5c:	cd 30                	int    $0x30
  801b5e:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801b61:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801b64:	83 c4 10             	add    $0x10,%esp
  801b67:	5b                   	pop    %ebx
  801b68:	5e                   	pop    %esi
  801b69:	5f                   	pop    %edi
  801b6a:	5d                   	pop    %ebp
  801b6b:	c3                   	ret    

00801b6c <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801b6c:	55                   	push   %ebp
  801b6d:	89 e5                	mov    %esp,%ebp
  801b6f:	83 ec 04             	sub    $0x4,%esp
  801b72:	8b 45 10             	mov    0x10(%ebp),%eax
  801b75:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801b78:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801b7b:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801b7f:	8b 45 08             	mov    0x8(%ebp),%eax
  801b82:	6a 00                	push   $0x0
  801b84:	51                   	push   %ecx
  801b85:	52                   	push   %edx
  801b86:	ff 75 0c             	pushl  0xc(%ebp)
  801b89:	50                   	push   %eax
  801b8a:	6a 00                	push   $0x0
  801b8c:	e8 b0 ff ff ff       	call   801b41 <syscall>
  801b91:	83 c4 18             	add    $0x18,%esp
}
  801b94:	90                   	nop
  801b95:	c9                   	leave  
  801b96:	c3                   	ret    

00801b97 <sys_cgetc>:

int
sys_cgetc(void)
{
  801b97:	55                   	push   %ebp
  801b98:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801b9a:	6a 00                	push   $0x0
  801b9c:	6a 00                	push   $0x0
  801b9e:	6a 00                	push   $0x0
  801ba0:	6a 00                	push   $0x0
  801ba2:	6a 00                	push   $0x0
  801ba4:	6a 02                	push   $0x2
  801ba6:	e8 96 ff ff ff       	call   801b41 <syscall>
  801bab:	83 c4 18             	add    $0x18,%esp
}
  801bae:	c9                   	leave  
  801baf:	c3                   	ret    

00801bb0 <sys_lock_cons>:

void sys_lock_cons(void)
{
  801bb0:	55                   	push   %ebp
  801bb1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801bb3:	6a 00                	push   $0x0
  801bb5:	6a 00                	push   $0x0
  801bb7:	6a 00                	push   $0x0
  801bb9:	6a 00                	push   $0x0
  801bbb:	6a 00                	push   $0x0
  801bbd:	6a 03                	push   $0x3
  801bbf:	e8 7d ff ff ff       	call   801b41 <syscall>
  801bc4:	83 c4 18             	add    $0x18,%esp
}
  801bc7:	90                   	nop
  801bc8:	c9                   	leave  
  801bc9:	c3                   	ret    

00801bca <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801bca:	55                   	push   %ebp
  801bcb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801bcd:	6a 00                	push   $0x0
  801bcf:	6a 00                	push   $0x0
  801bd1:	6a 00                	push   $0x0
  801bd3:	6a 00                	push   $0x0
  801bd5:	6a 00                	push   $0x0
  801bd7:	6a 04                	push   $0x4
  801bd9:	e8 63 ff ff ff       	call   801b41 <syscall>
  801bde:	83 c4 18             	add    $0x18,%esp
}
  801be1:	90                   	nop
  801be2:	c9                   	leave  
  801be3:	c3                   	ret    

00801be4 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801be4:	55                   	push   %ebp
  801be5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801be7:	8b 55 0c             	mov    0xc(%ebp),%edx
  801bea:	8b 45 08             	mov    0x8(%ebp),%eax
  801bed:	6a 00                	push   $0x0
  801bef:	6a 00                	push   $0x0
  801bf1:	6a 00                	push   $0x0
  801bf3:	52                   	push   %edx
  801bf4:	50                   	push   %eax
  801bf5:	6a 08                	push   $0x8
  801bf7:	e8 45 ff ff ff       	call   801b41 <syscall>
  801bfc:	83 c4 18             	add    $0x18,%esp
}
  801bff:	c9                   	leave  
  801c00:	c3                   	ret    

00801c01 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801c01:	55                   	push   %ebp
  801c02:	89 e5                	mov    %esp,%ebp
  801c04:	56                   	push   %esi
  801c05:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801c06:	8b 75 18             	mov    0x18(%ebp),%esi
  801c09:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801c0c:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801c0f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c12:	8b 45 08             	mov    0x8(%ebp),%eax
  801c15:	56                   	push   %esi
  801c16:	53                   	push   %ebx
  801c17:	51                   	push   %ecx
  801c18:	52                   	push   %edx
  801c19:	50                   	push   %eax
  801c1a:	6a 09                	push   $0x9
  801c1c:	e8 20 ff ff ff       	call   801b41 <syscall>
  801c21:	83 c4 18             	add    $0x18,%esp
}
  801c24:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801c27:	5b                   	pop    %ebx
  801c28:	5e                   	pop    %esi
  801c29:	5d                   	pop    %ebp
  801c2a:	c3                   	ret    

00801c2b <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801c2b:	55                   	push   %ebp
  801c2c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801c2e:	6a 00                	push   $0x0
  801c30:	6a 00                	push   $0x0
  801c32:	6a 00                	push   $0x0
  801c34:	6a 00                	push   $0x0
  801c36:	ff 75 08             	pushl  0x8(%ebp)
  801c39:	6a 0a                	push   $0xa
  801c3b:	e8 01 ff ff ff       	call   801b41 <syscall>
  801c40:	83 c4 18             	add    $0x18,%esp
}
  801c43:	c9                   	leave  
  801c44:	c3                   	ret    

00801c45 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801c45:	55                   	push   %ebp
  801c46:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801c48:	6a 00                	push   $0x0
  801c4a:	6a 00                	push   $0x0
  801c4c:	6a 00                	push   $0x0
  801c4e:	ff 75 0c             	pushl  0xc(%ebp)
  801c51:	ff 75 08             	pushl  0x8(%ebp)
  801c54:	6a 0b                	push   $0xb
  801c56:	e8 e6 fe ff ff       	call   801b41 <syscall>
  801c5b:	83 c4 18             	add    $0x18,%esp
}
  801c5e:	c9                   	leave  
  801c5f:	c3                   	ret    

00801c60 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801c60:	55                   	push   %ebp
  801c61:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801c63:	6a 00                	push   $0x0
  801c65:	6a 00                	push   $0x0
  801c67:	6a 00                	push   $0x0
  801c69:	6a 00                	push   $0x0
  801c6b:	6a 00                	push   $0x0
  801c6d:	6a 0c                	push   $0xc
  801c6f:	e8 cd fe ff ff       	call   801b41 <syscall>
  801c74:	83 c4 18             	add    $0x18,%esp
}
  801c77:	c9                   	leave  
  801c78:	c3                   	ret    

00801c79 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801c79:	55                   	push   %ebp
  801c7a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801c7c:	6a 00                	push   $0x0
  801c7e:	6a 00                	push   $0x0
  801c80:	6a 00                	push   $0x0
  801c82:	6a 00                	push   $0x0
  801c84:	6a 00                	push   $0x0
  801c86:	6a 0d                	push   $0xd
  801c88:	e8 b4 fe ff ff       	call   801b41 <syscall>
  801c8d:	83 c4 18             	add    $0x18,%esp
}
  801c90:	c9                   	leave  
  801c91:	c3                   	ret    

00801c92 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801c92:	55                   	push   %ebp
  801c93:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801c95:	6a 00                	push   $0x0
  801c97:	6a 00                	push   $0x0
  801c99:	6a 00                	push   $0x0
  801c9b:	6a 00                	push   $0x0
  801c9d:	6a 00                	push   $0x0
  801c9f:	6a 0e                	push   $0xe
  801ca1:	e8 9b fe ff ff       	call   801b41 <syscall>
  801ca6:	83 c4 18             	add    $0x18,%esp
}
  801ca9:	c9                   	leave  
  801caa:	c3                   	ret    

00801cab <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801cab:	55                   	push   %ebp
  801cac:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801cae:	6a 00                	push   $0x0
  801cb0:	6a 00                	push   $0x0
  801cb2:	6a 00                	push   $0x0
  801cb4:	6a 00                	push   $0x0
  801cb6:	6a 00                	push   $0x0
  801cb8:	6a 0f                	push   $0xf
  801cba:	e8 82 fe ff ff       	call   801b41 <syscall>
  801cbf:	83 c4 18             	add    $0x18,%esp
}
  801cc2:	c9                   	leave  
  801cc3:	c3                   	ret    

00801cc4 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801cc4:	55                   	push   %ebp
  801cc5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801cc7:	6a 00                	push   $0x0
  801cc9:	6a 00                	push   $0x0
  801ccb:	6a 00                	push   $0x0
  801ccd:	6a 00                	push   $0x0
  801ccf:	ff 75 08             	pushl  0x8(%ebp)
  801cd2:	6a 10                	push   $0x10
  801cd4:	e8 68 fe ff ff       	call   801b41 <syscall>
  801cd9:	83 c4 18             	add    $0x18,%esp
}
  801cdc:	c9                   	leave  
  801cdd:	c3                   	ret    

00801cde <sys_scarce_memory>:

void sys_scarce_memory()
{
  801cde:	55                   	push   %ebp
  801cdf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801ce1:	6a 00                	push   $0x0
  801ce3:	6a 00                	push   $0x0
  801ce5:	6a 00                	push   $0x0
  801ce7:	6a 00                	push   $0x0
  801ce9:	6a 00                	push   $0x0
  801ceb:	6a 11                	push   $0x11
  801ced:	e8 4f fe ff ff       	call   801b41 <syscall>
  801cf2:	83 c4 18             	add    $0x18,%esp
}
  801cf5:	90                   	nop
  801cf6:	c9                   	leave  
  801cf7:	c3                   	ret    

00801cf8 <sys_cputc>:

void
sys_cputc(const char c)
{
  801cf8:	55                   	push   %ebp
  801cf9:	89 e5                	mov    %esp,%ebp
  801cfb:	83 ec 04             	sub    $0x4,%esp
  801cfe:	8b 45 08             	mov    0x8(%ebp),%eax
  801d01:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801d04:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801d08:	6a 00                	push   $0x0
  801d0a:	6a 00                	push   $0x0
  801d0c:	6a 00                	push   $0x0
  801d0e:	6a 00                	push   $0x0
  801d10:	50                   	push   %eax
  801d11:	6a 01                	push   $0x1
  801d13:	e8 29 fe ff ff       	call   801b41 <syscall>
  801d18:	83 c4 18             	add    $0x18,%esp
}
  801d1b:	90                   	nop
  801d1c:	c9                   	leave  
  801d1d:	c3                   	ret    

00801d1e <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801d1e:	55                   	push   %ebp
  801d1f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801d21:	6a 00                	push   $0x0
  801d23:	6a 00                	push   $0x0
  801d25:	6a 00                	push   $0x0
  801d27:	6a 00                	push   $0x0
  801d29:	6a 00                	push   $0x0
  801d2b:	6a 14                	push   $0x14
  801d2d:	e8 0f fe ff ff       	call   801b41 <syscall>
  801d32:	83 c4 18             	add    $0x18,%esp
}
  801d35:	90                   	nop
  801d36:	c9                   	leave  
  801d37:	c3                   	ret    

00801d38 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801d38:	55                   	push   %ebp
  801d39:	89 e5                	mov    %esp,%ebp
  801d3b:	83 ec 04             	sub    $0x4,%esp
  801d3e:	8b 45 10             	mov    0x10(%ebp),%eax
  801d41:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801d44:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801d47:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801d4b:	8b 45 08             	mov    0x8(%ebp),%eax
  801d4e:	6a 00                	push   $0x0
  801d50:	51                   	push   %ecx
  801d51:	52                   	push   %edx
  801d52:	ff 75 0c             	pushl  0xc(%ebp)
  801d55:	50                   	push   %eax
  801d56:	6a 15                	push   $0x15
  801d58:	e8 e4 fd ff ff       	call   801b41 <syscall>
  801d5d:	83 c4 18             	add    $0x18,%esp
}
  801d60:	c9                   	leave  
  801d61:	c3                   	ret    

00801d62 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801d62:	55                   	push   %ebp
  801d63:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801d65:	8b 55 10             	mov    0x10(%ebp),%edx
  801d68:	8b 45 0c             	mov    0xc(%ebp),%eax
  801d6b:	6a 00                	push   $0x0
  801d6d:	6a 00                	push   $0x0
  801d6f:	52                   	push   %edx
  801d70:	50                   	push   %eax
  801d71:	ff 75 08             	pushl  0x8(%ebp)
  801d74:	6a 16                	push   $0x16
  801d76:	e8 c6 fd ff ff       	call   801b41 <syscall>
  801d7b:	83 c4 18             	add    $0x18,%esp
}
  801d7e:	c9                   	leave  
  801d7f:	c3                   	ret    

00801d80 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801d80:	55                   	push   %ebp
  801d81:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801d83:	8b 55 0c             	mov    0xc(%ebp),%edx
  801d86:	8b 45 08             	mov    0x8(%ebp),%eax
  801d89:	6a 00                	push   $0x0
  801d8b:	6a 00                	push   $0x0
  801d8d:	6a 00                	push   $0x0
  801d8f:	52                   	push   %edx
  801d90:	50                   	push   %eax
  801d91:	6a 17                	push   $0x17
  801d93:	e8 a9 fd ff ff       	call   801b41 <syscall>
  801d98:	83 c4 18             	add    $0x18,%esp
}
  801d9b:	c9                   	leave  
  801d9c:	c3                   	ret    

00801d9d <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801d9d:	55                   	push   %ebp
  801d9e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801da0:	8b 55 0c             	mov    0xc(%ebp),%edx
  801da3:	8b 45 08             	mov    0x8(%ebp),%eax
  801da6:	6a 00                	push   $0x0
  801da8:	6a 00                	push   $0x0
  801daa:	6a 00                	push   $0x0
  801dac:	52                   	push   %edx
  801dad:	50                   	push   %eax
  801dae:	6a 18                	push   $0x18
  801db0:	e8 8c fd ff ff       	call   801b41 <syscall>
  801db5:	83 c4 18             	add    $0x18,%esp
}
  801db8:	c9                   	leave  
  801db9:	c3                   	ret    

00801dba <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801dba:	55                   	push   %ebp
  801dbb:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801dbd:	8b 45 08             	mov    0x8(%ebp),%eax
  801dc0:	6a 00                	push   $0x0
  801dc2:	ff 75 14             	pushl  0x14(%ebp)
  801dc5:	ff 75 10             	pushl  0x10(%ebp)
  801dc8:	ff 75 0c             	pushl  0xc(%ebp)
  801dcb:	50                   	push   %eax
  801dcc:	6a 19                	push   $0x19
  801dce:	e8 6e fd ff ff       	call   801b41 <syscall>
  801dd3:	83 c4 18             	add    $0x18,%esp
}
  801dd6:	c9                   	leave  
  801dd7:	c3                   	ret    

00801dd8 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801dd8:	55                   	push   %ebp
  801dd9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801ddb:	8b 45 08             	mov    0x8(%ebp),%eax
  801dde:	6a 00                	push   $0x0
  801de0:	6a 00                	push   $0x0
  801de2:	6a 00                	push   $0x0
  801de4:	6a 00                	push   $0x0
  801de6:	50                   	push   %eax
  801de7:	6a 1a                	push   $0x1a
  801de9:	e8 53 fd ff ff       	call   801b41 <syscall>
  801dee:	83 c4 18             	add    $0x18,%esp
}
  801df1:	90                   	nop
  801df2:	c9                   	leave  
  801df3:	c3                   	ret    

00801df4 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801df4:	55                   	push   %ebp
  801df5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801df7:	8b 45 08             	mov    0x8(%ebp),%eax
  801dfa:	6a 00                	push   $0x0
  801dfc:	6a 00                	push   $0x0
  801dfe:	6a 00                	push   $0x0
  801e00:	6a 00                	push   $0x0
  801e02:	50                   	push   %eax
  801e03:	6a 1b                	push   $0x1b
  801e05:	e8 37 fd ff ff       	call   801b41 <syscall>
  801e0a:	83 c4 18             	add    $0x18,%esp
}
  801e0d:	c9                   	leave  
  801e0e:	c3                   	ret    

00801e0f <sys_getenvid>:

int32 sys_getenvid(void)
{
  801e0f:	55                   	push   %ebp
  801e10:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801e12:	6a 00                	push   $0x0
  801e14:	6a 00                	push   $0x0
  801e16:	6a 00                	push   $0x0
  801e18:	6a 00                	push   $0x0
  801e1a:	6a 00                	push   $0x0
  801e1c:	6a 05                	push   $0x5
  801e1e:	e8 1e fd ff ff       	call   801b41 <syscall>
  801e23:	83 c4 18             	add    $0x18,%esp
}
  801e26:	c9                   	leave  
  801e27:	c3                   	ret    

00801e28 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801e28:	55                   	push   %ebp
  801e29:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801e2b:	6a 00                	push   $0x0
  801e2d:	6a 00                	push   $0x0
  801e2f:	6a 00                	push   $0x0
  801e31:	6a 00                	push   $0x0
  801e33:	6a 00                	push   $0x0
  801e35:	6a 06                	push   $0x6
  801e37:	e8 05 fd ff ff       	call   801b41 <syscall>
  801e3c:	83 c4 18             	add    $0x18,%esp
}
  801e3f:	c9                   	leave  
  801e40:	c3                   	ret    

00801e41 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801e41:	55                   	push   %ebp
  801e42:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801e44:	6a 00                	push   $0x0
  801e46:	6a 00                	push   $0x0
  801e48:	6a 00                	push   $0x0
  801e4a:	6a 00                	push   $0x0
  801e4c:	6a 00                	push   $0x0
  801e4e:	6a 07                	push   $0x7
  801e50:	e8 ec fc ff ff       	call   801b41 <syscall>
  801e55:	83 c4 18             	add    $0x18,%esp
}
  801e58:	c9                   	leave  
  801e59:	c3                   	ret    

00801e5a <sys_exit_env>:


void sys_exit_env(void)
{
  801e5a:	55                   	push   %ebp
  801e5b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801e5d:	6a 00                	push   $0x0
  801e5f:	6a 00                	push   $0x0
  801e61:	6a 00                	push   $0x0
  801e63:	6a 00                	push   $0x0
  801e65:	6a 00                	push   $0x0
  801e67:	6a 1c                	push   $0x1c
  801e69:	e8 d3 fc ff ff       	call   801b41 <syscall>
  801e6e:	83 c4 18             	add    $0x18,%esp
}
  801e71:	90                   	nop
  801e72:	c9                   	leave  
  801e73:	c3                   	ret    

00801e74 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801e74:	55                   	push   %ebp
  801e75:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801e77:	6a 00                	push   $0x0
  801e79:	6a 00                	push   $0x0
  801e7b:	ff 75 10             	pushl  0x10(%ebp)
  801e7e:	ff 75 0c             	pushl  0xc(%ebp)
  801e81:	ff 75 08             	pushl  0x8(%ebp)
  801e84:	6a 13                	push   $0x13
  801e86:	e8 b6 fc ff ff       	call   801b41 <syscall>
  801e8b:	83 c4 18             	add    $0x18,%esp
	return ;
  801e8e:	90                   	nop
}
  801e8f:	c9                   	leave  
  801e90:	c3                   	ret    

00801e91 <sys_rcr2>:
uint32 sys_rcr2()
{
  801e91:	55                   	push   %ebp
  801e92:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801e94:	6a 00                	push   $0x0
  801e96:	6a 00                	push   $0x0
  801e98:	6a 00                	push   $0x0
  801e9a:	6a 00                	push   $0x0
  801e9c:	6a 00                	push   $0x0
  801e9e:	6a 1e                	push   $0x1e
  801ea0:	e8 9c fc ff ff       	call   801b41 <syscall>
  801ea5:	83 c4 18             	add    $0x18,%esp
}
  801ea8:	c9                   	leave  
  801ea9:	c3                   	ret    

00801eaa <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801eaa:	55                   	push   %ebp
  801eab:	89 e5                	mov    %esp,%ebp
  801ead:	83 ec 04             	sub    $0x4,%esp
  801eb0:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801eb6:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801eba:	6a 00                	push   $0x0
  801ebc:	6a 00                	push   $0x0
  801ebe:	6a 00                	push   $0x0
  801ec0:	6a 00                	push   $0x0
  801ec2:	50                   	push   %eax
  801ec3:	6a 1f                	push   $0x1f
  801ec5:	e8 77 fc ff ff       	call   801b41 <syscall>
  801eca:	83 c4 18             	add    $0x18,%esp
	return ;
  801ecd:	90                   	nop
}
  801ece:	c9                   	leave  
  801ecf:	c3                   	ret    

00801ed0 <rsttst>:
void rsttst()
{
  801ed0:	55                   	push   %ebp
  801ed1:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801ed3:	6a 00                	push   $0x0
  801ed5:	6a 00                	push   $0x0
  801ed7:	6a 00                	push   $0x0
  801ed9:	6a 00                	push   $0x0
  801edb:	6a 00                	push   $0x0
  801edd:	6a 21                	push   $0x21
  801edf:	e8 5d fc ff ff       	call   801b41 <syscall>
  801ee4:	83 c4 18             	add    $0x18,%esp
	return ;
  801ee7:	90                   	nop
}
  801ee8:	c9                   	leave  
  801ee9:	c3                   	ret    

00801eea <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801eea:	55                   	push   %ebp
  801eeb:	89 e5                	mov    %esp,%ebp
  801eed:	83 ec 04             	sub    $0x4,%esp
  801ef0:	8b 45 14             	mov    0x14(%ebp),%eax
  801ef3:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801ef6:	8b 55 18             	mov    0x18(%ebp),%edx
  801ef9:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801efd:	52                   	push   %edx
  801efe:	50                   	push   %eax
  801eff:	ff 75 10             	pushl  0x10(%ebp)
  801f02:	ff 75 0c             	pushl  0xc(%ebp)
  801f05:	ff 75 08             	pushl  0x8(%ebp)
  801f08:	6a 20                	push   $0x20
  801f0a:	e8 32 fc ff ff       	call   801b41 <syscall>
  801f0f:	83 c4 18             	add    $0x18,%esp
	return ;
  801f12:	90                   	nop
}
  801f13:	c9                   	leave  
  801f14:	c3                   	ret    

00801f15 <chktst>:
void chktst(uint32 n)
{
  801f15:	55                   	push   %ebp
  801f16:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801f18:	6a 00                	push   $0x0
  801f1a:	6a 00                	push   $0x0
  801f1c:	6a 00                	push   $0x0
  801f1e:	6a 00                	push   $0x0
  801f20:	ff 75 08             	pushl  0x8(%ebp)
  801f23:	6a 22                	push   $0x22
  801f25:	e8 17 fc ff ff       	call   801b41 <syscall>
  801f2a:	83 c4 18             	add    $0x18,%esp
	return ;
  801f2d:	90                   	nop
}
  801f2e:	c9                   	leave  
  801f2f:	c3                   	ret    

00801f30 <inctst>:

void inctst()
{
  801f30:	55                   	push   %ebp
  801f31:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801f33:	6a 00                	push   $0x0
  801f35:	6a 00                	push   $0x0
  801f37:	6a 00                	push   $0x0
  801f39:	6a 00                	push   $0x0
  801f3b:	6a 00                	push   $0x0
  801f3d:	6a 23                	push   $0x23
  801f3f:	e8 fd fb ff ff       	call   801b41 <syscall>
  801f44:	83 c4 18             	add    $0x18,%esp
	return ;
  801f47:	90                   	nop
}
  801f48:	c9                   	leave  
  801f49:	c3                   	ret    

00801f4a <gettst>:
uint32 gettst()
{
  801f4a:	55                   	push   %ebp
  801f4b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801f4d:	6a 00                	push   $0x0
  801f4f:	6a 00                	push   $0x0
  801f51:	6a 00                	push   $0x0
  801f53:	6a 00                	push   $0x0
  801f55:	6a 00                	push   $0x0
  801f57:	6a 24                	push   $0x24
  801f59:	e8 e3 fb ff ff       	call   801b41 <syscall>
  801f5e:	83 c4 18             	add    $0x18,%esp
}
  801f61:	c9                   	leave  
  801f62:	c3                   	ret    

00801f63 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801f63:	55                   	push   %ebp
  801f64:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801f66:	6a 00                	push   $0x0
  801f68:	6a 00                	push   $0x0
  801f6a:	6a 00                	push   $0x0
  801f6c:	6a 00                	push   $0x0
  801f6e:	6a 00                	push   $0x0
  801f70:	6a 25                	push   $0x25
  801f72:	e8 ca fb ff ff       	call   801b41 <syscall>
  801f77:	83 c4 18             	add    $0x18,%esp
  801f7a:	a3 48 c0 50 04       	mov    %eax,0x450c048
	return uheapPlaceStrategy ;
  801f7f:	a1 48 c0 50 04       	mov    0x450c048,%eax
}
  801f84:	c9                   	leave  
  801f85:	c3                   	ret    

00801f86 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801f86:	55                   	push   %ebp
  801f87:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801f89:	8b 45 08             	mov    0x8(%ebp),%eax
  801f8c:	a3 48 c0 50 04       	mov    %eax,0x450c048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801f91:	6a 00                	push   $0x0
  801f93:	6a 00                	push   $0x0
  801f95:	6a 00                	push   $0x0
  801f97:	6a 00                	push   $0x0
  801f99:	ff 75 08             	pushl  0x8(%ebp)
  801f9c:	6a 26                	push   $0x26
  801f9e:	e8 9e fb ff ff       	call   801b41 <syscall>
  801fa3:	83 c4 18             	add    $0x18,%esp
	return ;
  801fa6:	90                   	nop
}
  801fa7:	c9                   	leave  
  801fa8:	c3                   	ret    

00801fa9 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801fa9:	55                   	push   %ebp
  801faa:	89 e5                	mov    %esp,%ebp
  801fac:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801fad:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801fb0:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801fb3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fb6:	8b 45 08             	mov    0x8(%ebp),%eax
  801fb9:	6a 00                	push   $0x0
  801fbb:	53                   	push   %ebx
  801fbc:	51                   	push   %ecx
  801fbd:	52                   	push   %edx
  801fbe:	50                   	push   %eax
  801fbf:	6a 27                	push   $0x27
  801fc1:	e8 7b fb ff ff       	call   801b41 <syscall>
  801fc6:	83 c4 18             	add    $0x18,%esp
}
  801fc9:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801fcc:	c9                   	leave  
  801fcd:	c3                   	ret    

00801fce <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801fce:	55                   	push   %ebp
  801fcf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801fd1:	8b 55 0c             	mov    0xc(%ebp),%edx
  801fd4:	8b 45 08             	mov    0x8(%ebp),%eax
  801fd7:	6a 00                	push   $0x0
  801fd9:	6a 00                	push   $0x0
  801fdb:	6a 00                	push   $0x0
  801fdd:	52                   	push   %edx
  801fde:	50                   	push   %eax
  801fdf:	6a 28                	push   $0x28
  801fe1:	e8 5b fb ff ff       	call   801b41 <syscall>
  801fe6:	83 c4 18             	add    $0x18,%esp
}
  801fe9:	c9                   	leave  
  801fea:	c3                   	ret    

00801feb <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801feb:	55                   	push   %ebp
  801fec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801fee:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801ff1:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ff4:	8b 45 08             	mov    0x8(%ebp),%eax
  801ff7:	6a 00                	push   $0x0
  801ff9:	51                   	push   %ecx
  801ffa:	ff 75 10             	pushl  0x10(%ebp)
  801ffd:	52                   	push   %edx
  801ffe:	50                   	push   %eax
  801fff:	6a 29                	push   $0x29
  802001:	e8 3b fb ff ff       	call   801b41 <syscall>
  802006:	83 c4 18             	add    $0x18,%esp
}
  802009:	c9                   	leave  
  80200a:	c3                   	ret    

0080200b <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  80200b:	55                   	push   %ebp
  80200c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  80200e:	6a 00                	push   $0x0
  802010:	6a 00                	push   $0x0
  802012:	ff 75 10             	pushl  0x10(%ebp)
  802015:	ff 75 0c             	pushl  0xc(%ebp)
  802018:	ff 75 08             	pushl  0x8(%ebp)
  80201b:	6a 12                	push   $0x12
  80201d:	e8 1f fb ff ff       	call   801b41 <syscall>
  802022:	83 c4 18             	add    $0x18,%esp
	return ;
  802025:	90                   	nop
}
  802026:	c9                   	leave  
  802027:	c3                   	ret    

00802028 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  802028:	55                   	push   %ebp
  802029:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  80202b:	8b 55 0c             	mov    0xc(%ebp),%edx
  80202e:	8b 45 08             	mov    0x8(%ebp),%eax
  802031:	6a 00                	push   $0x0
  802033:	6a 00                	push   $0x0
  802035:	6a 00                	push   $0x0
  802037:	52                   	push   %edx
  802038:	50                   	push   %eax
  802039:	6a 2a                	push   $0x2a
  80203b:	e8 01 fb ff ff       	call   801b41 <syscall>
  802040:	83 c4 18             	add    $0x18,%esp
	return;
  802043:	90                   	nop
}
  802044:	c9                   	leave  
  802045:	c3                   	ret    

00802046 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  802046:	55                   	push   %ebp
  802047:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802049:	6a 00                	push   $0x0
  80204b:	6a 00                	push   $0x0
  80204d:	6a 00                	push   $0x0
  80204f:	6a 00                	push   $0x0
  802051:	6a 00                	push   $0x0
  802053:	6a 2b                	push   $0x2b
  802055:	e8 e7 fa ff ff       	call   801b41 <syscall>
  80205a:	83 c4 18             	add    $0x18,%esp
}
  80205d:	c9                   	leave  
  80205e:	c3                   	ret    

0080205f <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  80205f:	55                   	push   %ebp
  802060:	89 e5                	mov    %esp,%ebp
  802062:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  802065:	83 ec 04             	sub    $0x4,%esp
  802068:	68 28 2c 80 00       	push   $0x802c28
  80206d:	68 0a 01 00 00       	push   $0x10a
  802072:	68 38 2c 80 00       	push   $0x802c38
  802077:	e8 12 e9 ff ff       	call   80098e <_panic>

0080207c <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  80207c:	55                   	push   %ebp
  80207d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  80207f:	6a 00                	push   $0x0
  802081:	6a 00                	push   $0x0
  802083:	6a 00                	push   $0x0
  802085:	ff 75 0c             	pushl  0xc(%ebp)
  802088:	ff 75 08             	pushl  0x8(%ebp)
  80208b:	6a 33                	push   $0x33
  80208d:	e8 af fa ff ff       	call   801b41 <syscall>
  802092:	83 c4 18             	add    $0x18,%esp
	return;
  802095:	90                   	nop
}
  802096:	c9                   	leave  
  802097:	c3                   	ret    

00802098 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  802098:	55                   	push   %ebp
  802099:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  80209b:	6a 00                	push   $0x0
  80209d:	6a 00                	push   $0x0
  80209f:	6a 00                	push   $0x0
  8020a1:	ff 75 0c             	pushl  0xc(%ebp)
  8020a4:	ff 75 08             	pushl  0x8(%ebp)
  8020a7:	6a 34                	push   $0x34
  8020a9:	e8 93 fa ff ff       	call   801b41 <syscall>
  8020ae:	83 c4 18             	add    $0x18,%esp
	return ;
  8020b1:	90                   	nop
}
  8020b2:	c9                   	leave  
  8020b3:	c3                   	ret    

008020b4 <__udivdi3>:
  8020b4:	55                   	push   %ebp
  8020b5:	57                   	push   %edi
  8020b6:	56                   	push   %esi
  8020b7:	53                   	push   %ebx
  8020b8:	83 ec 1c             	sub    $0x1c,%esp
  8020bb:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  8020bf:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  8020c3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8020c7:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  8020cb:	89 ca                	mov    %ecx,%edx
  8020cd:	89 f8                	mov    %edi,%eax
  8020cf:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  8020d3:	85 f6                	test   %esi,%esi
  8020d5:	75 2d                	jne    802104 <__udivdi3+0x50>
  8020d7:	39 cf                	cmp    %ecx,%edi
  8020d9:	77 65                	ja     802140 <__udivdi3+0x8c>
  8020db:	89 fd                	mov    %edi,%ebp
  8020dd:	85 ff                	test   %edi,%edi
  8020df:	75 0b                	jne    8020ec <__udivdi3+0x38>
  8020e1:	b8 01 00 00 00       	mov    $0x1,%eax
  8020e6:	31 d2                	xor    %edx,%edx
  8020e8:	f7 f7                	div    %edi
  8020ea:	89 c5                	mov    %eax,%ebp
  8020ec:	31 d2                	xor    %edx,%edx
  8020ee:	89 c8                	mov    %ecx,%eax
  8020f0:	f7 f5                	div    %ebp
  8020f2:	89 c1                	mov    %eax,%ecx
  8020f4:	89 d8                	mov    %ebx,%eax
  8020f6:	f7 f5                	div    %ebp
  8020f8:	89 cf                	mov    %ecx,%edi
  8020fa:	89 fa                	mov    %edi,%edx
  8020fc:	83 c4 1c             	add    $0x1c,%esp
  8020ff:	5b                   	pop    %ebx
  802100:	5e                   	pop    %esi
  802101:	5f                   	pop    %edi
  802102:	5d                   	pop    %ebp
  802103:	c3                   	ret    
  802104:	39 ce                	cmp    %ecx,%esi
  802106:	77 28                	ja     802130 <__udivdi3+0x7c>
  802108:	0f bd fe             	bsr    %esi,%edi
  80210b:	83 f7 1f             	xor    $0x1f,%edi
  80210e:	75 40                	jne    802150 <__udivdi3+0x9c>
  802110:	39 ce                	cmp    %ecx,%esi
  802112:	72 0a                	jb     80211e <__udivdi3+0x6a>
  802114:	3b 44 24 08          	cmp    0x8(%esp),%eax
  802118:	0f 87 9e 00 00 00    	ja     8021bc <__udivdi3+0x108>
  80211e:	b8 01 00 00 00       	mov    $0x1,%eax
  802123:	89 fa                	mov    %edi,%edx
  802125:	83 c4 1c             	add    $0x1c,%esp
  802128:	5b                   	pop    %ebx
  802129:	5e                   	pop    %esi
  80212a:	5f                   	pop    %edi
  80212b:	5d                   	pop    %ebp
  80212c:	c3                   	ret    
  80212d:	8d 76 00             	lea    0x0(%esi),%esi
  802130:	31 ff                	xor    %edi,%edi
  802132:	31 c0                	xor    %eax,%eax
  802134:	89 fa                	mov    %edi,%edx
  802136:	83 c4 1c             	add    $0x1c,%esp
  802139:	5b                   	pop    %ebx
  80213a:	5e                   	pop    %esi
  80213b:	5f                   	pop    %edi
  80213c:	5d                   	pop    %ebp
  80213d:	c3                   	ret    
  80213e:	66 90                	xchg   %ax,%ax
  802140:	89 d8                	mov    %ebx,%eax
  802142:	f7 f7                	div    %edi
  802144:	31 ff                	xor    %edi,%edi
  802146:	89 fa                	mov    %edi,%edx
  802148:	83 c4 1c             	add    $0x1c,%esp
  80214b:	5b                   	pop    %ebx
  80214c:	5e                   	pop    %esi
  80214d:	5f                   	pop    %edi
  80214e:	5d                   	pop    %ebp
  80214f:	c3                   	ret    
  802150:	bd 20 00 00 00       	mov    $0x20,%ebp
  802155:	89 eb                	mov    %ebp,%ebx
  802157:	29 fb                	sub    %edi,%ebx
  802159:	89 f9                	mov    %edi,%ecx
  80215b:	d3 e6                	shl    %cl,%esi
  80215d:	89 c5                	mov    %eax,%ebp
  80215f:	88 d9                	mov    %bl,%cl
  802161:	d3 ed                	shr    %cl,%ebp
  802163:	89 e9                	mov    %ebp,%ecx
  802165:	09 f1                	or     %esi,%ecx
  802167:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80216b:	89 f9                	mov    %edi,%ecx
  80216d:	d3 e0                	shl    %cl,%eax
  80216f:	89 c5                	mov    %eax,%ebp
  802171:	89 d6                	mov    %edx,%esi
  802173:	88 d9                	mov    %bl,%cl
  802175:	d3 ee                	shr    %cl,%esi
  802177:	89 f9                	mov    %edi,%ecx
  802179:	d3 e2                	shl    %cl,%edx
  80217b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80217f:	88 d9                	mov    %bl,%cl
  802181:	d3 e8                	shr    %cl,%eax
  802183:	09 c2                	or     %eax,%edx
  802185:	89 d0                	mov    %edx,%eax
  802187:	89 f2                	mov    %esi,%edx
  802189:	f7 74 24 0c          	divl   0xc(%esp)
  80218d:	89 d6                	mov    %edx,%esi
  80218f:	89 c3                	mov    %eax,%ebx
  802191:	f7 e5                	mul    %ebp
  802193:	39 d6                	cmp    %edx,%esi
  802195:	72 19                	jb     8021b0 <__udivdi3+0xfc>
  802197:	74 0b                	je     8021a4 <__udivdi3+0xf0>
  802199:	89 d8                	mov    %ebx,%eax
  80219b:	31 ff                	xor    %edi,%edi
  80219d:	e9 58 ff ff ff       	jmp    8020fa <__udivdi3+0x46>
  8021a2:	66 90                	xchg   %ax,%ax
  8021a4:	8b 54 24 08          	mov    0x8(%esp),%edx
  8021a8:	89 f9                	mov    %edi,%ecx
  8021aa:	d3 e2                	shl    %cl,%edx
  8021ac:	39 c2                	cmp    %eax,%edx
  8021ae:	73 e9                	jae    802199 <__udivdi3+0xe5>
  8021b0:	8d 43 ff             	lea    -0x1(%ebx),%eax
  8021b3:	31 ff                	xor    %edi,%edi
  8021b5:	e9 40 ff ff ff       	jmp    8020fa <__udivdi3+0x46>
  8021ba:	66 90                	xchg   %ax,%ax
  8021bc:	31 c0                	xor    %eax,%eax
  8021be:	e9 37 ff ff ff       	jmp    8020fa <__udivdi3+0x46>
  8021c3:	90                   	nop

008021c4 <__umoddi3>:
  8021c4:	55                   	push   %ebp
  8021c5:	57                   	push   %edi
  8021c6:	56                   	push   %esi
  8021c7:	53                   	push   %ebx
  8021c8:	83 ec 1c             	sub    $0x1c,%esp
  8021cb:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  8021cf:	8b 74 24 34          	mov    0x34(%esp),%esi
  8021d3:	8b 7c 24 38          	mov    0x38(%esp),%edi
  8021d7:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  8021db:	89 44 24 0c          	mov    %eax,0xc(%esp)
  8021df:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  8021e3:	89 f3                	mov    %esi,%ebx
  8021e5:	89 fa                	mov    %edi,%edx
  8021e7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8021eb:	89 34 24             	mov    %esi,(%esp)
  8021ee:	85 c0                	test   %eax,%eax
  8021f0:	75 1a                	jne    80220c <__umoddi3+0x48>
  8021f2:	39 f7                	cmp    %esi,%edi
  8021f4:	0f 86 a2 00 00 00    	jbe    80229c <__umoddi3+0xd8>
  8021fa:	89 c8                	mov    %ecx,%eax
  8021fc:	89 f2                	mov    %esi,%edx
  8021fe:	f7 f7                	div    %edi
  802200:	89 d0                	mov    %edx,%eax
  802202:	31 d2                	xor    %edx,%edx
  802204:	83 c4 1c             	add    $0x1c,%esp
  802207:	5b                   	pop    %ebx
  802208:	5e                   	pop    %esi
  802209:	5f                   	pop    %edi
  80220a:	5d                   	pop    %ebp
  80220b:	c3                   	ret    
  80220c:	39 f0                	cmp    %esi,%eax
  80220e:	0f 87 ac 00 00 00    	ja     8022c0 <__umoddi3+0xfc>
  802214:	0f bd e8             	bsr    %eax,%ebp
  802217:	83 f5 1f             	xor    $0x1f,%ebp
  80221a:	0f 84 ac 00 00 00    	je     8022cc <__umoddi3+0x108>
  802220:	bf 20 00 00 00       	mov    $0x20,%edi
  802225:	29 ef                	sub    %ebp,%edi
  802227:	89 fe                	mov    %edi,%esi
  802229:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  80222d:	89 e9                	mov    %ebp,%ecx
  80222f:	d3 e0                	shl    %cl,%eax
  802231:	89 d7                	mov    %edx,%edi
  802233:	89 f1                	mov    %esi,%ecx
  802235:	d3 ef                	shr    %cl,%edi
  802237:	09 c7                	or     %eax,%edi
  802239:	89 e9                	mov    %ebp,%ecx
  80223b:	d3 e2                	shl    %cl,%edx
  80223d:	89 14 24             	mov    %edx,(%esp)
  802240:	89 d8                	mov    %ebx,%eax
  802242:	d3 e0                	shl    %cl,%eax
  802244:	89 c2                	mov    %eax,%edx
  802246:	8b 44 24 08          	mov    0x8(%esp),%eax
  80224a:	d3 e0                	shl    %cl,%eax
  80224c:	89 44 24 04          	mov    %eax,0x4(%esp)
  802250:	8b 44 24 08          	mov    0x8(%esp),%eax
  802254:	89 f1                	mov    %esi,%ecx
  802256:	d3 e8                	shr    %cl,%eax
  802258:	09 d0                	or     %edx,%eax
  80225a:	d3 eb                	shr    %cl,%ebx
  80225c:	89 da                	mov    %ebx,%edx
  80225e:	f7 f7                	div    %edi
  802260:	89 d3                	mov    %edx,%ebx
  802262:	f7 24 24             	mull   (%esp)
  802265:	89 c6                	mov    %eax,%esi
  802267:	89 d1                	mov    %edx,%ecx
  802269:	39 d3                	cmp    %edx,%ebx
  80226b:	0f 82 87 00 00 00    	jb     8022f8 <__umoddi3+0x134>
  802271:	0f 84 91 00 00 00    	je     802308 <__umoddi3+0x144>
  802277:	8b 54 24 04          	mov    0x4(%esp),%edx
  80227b:	29 f2                	sub    %esi,%edx
  80227d:	19 cb                	sbb    %ecx,%ebx
  80227f:	89 d8                	mov    %ebx,%eax
  802281:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802285:	d3 e0                	shl    %cl,%eax
  802287:	89 e9                	mov    %ebp,%ecx
  802289:	d3 ea                	shr    %cl,%edx
  80228b:	09 d0                	or     %edx,%eax
  80228d:	89 e9                	mov    %ebp,%ecx
  80228f:	d3 eb                	shr    %cl,%ebx
  802291:	89 da                	mov    %ebx,%edx
  802293:	83 c4 1c             	add    $0x1c,%esp
  802296:	5b                   	pop    %ebx
  802297:	5e                   	pop    %esi
  802298:	5f                   	pop    %edi
  802299:	5d                   	pop    %ebp
  80229a:	c3                   	ret    
  80229b:	90                   	nop
  80229c:	89 fd                	mov    %edi,%ebp
  80229e:	85 ff                	test   %edi,%edi
  8022a0:	75 0b                	jne    8022ad <__umoddi3+0xe9>
  8022a2:	b8 01 00 00 00       	mov    $0x1,%eax
  8022a7:	31 d2                	xor    %edx,%edx
  8022a9:	f7 f7                	div    %edi
  8022ab:	89 c5                	mov    %eax,%ebp
  8022ad:	89 f0                	mov    %esi,%eax
  8022af:	31 d2                	xor    %edx,%edx
  8022b1:	f7 f5                	div    %ebp
  8022b3:	89 c8                	mov    %ecx,%eax
  8022b5:	f7 f5                	div    %ebp
  8022b7:	89 d0                	mov    %edx,%eax
  8022b9:	e9 44 ff ff ff       	jmp    802202 <__umoddi3+0x3e>
  8022be:	66 90                	xchg   %ax,%ax
  8022c0:	89 c8                	mov    %ecx,%eax
  8022c2:	89 f2                	mov    %esi,%edx
  8022c4:	83 c4 1c             	add    $0x1c,%esp
  8022c7:	5b                   	pop    %ebx
  8022c8:	5e                   	pop    %esi
  8022c9:	5f                   	pop    %edi
  8022ca:	5d                   	pop    %ebp
  8022cb:	c3                   	ret    
  8022cc:	3b 04 24             	cmp    (%esp),%eax
  8022cf:	72 06                	jb     8022d7 <__umoddi3+0x113>
  8022d1:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  8022d5:	77 0f                	ja     8022e6 <__umoddi3+0x122>
  8022d7:	89 f2                	mov    %esi,%edx
  8022d9:	29 f9                	sub    %edi,%ecx
  8022db:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  8022df:	89 14 24             	mov    %edx,(%esp)
  8022e2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8022e6:	8b 44 24 04          	mov    0x4(%esp),%eax
  8022ea:	8b 14 24             	mov    (%esp),%edx
  8022ed:	83 c4 1c             	add    $0x1c,%esp
  8022f0:	5b                   	pop    %ebx
  8022f1:	5e                   	pop    %esi
  8022f2:	5f                   	pop    %edi
  8022f3:	5d                   	pop    %ebp
  8022f4:	c3                   	ret    
  8022f5:	8d 76 00             	lea    0x0(%esi),%esi
  8022f8:	2b 04 24             	sub    (%esp),%eax
  8022fb:	19 fa                	sbb    %edi,%edx
  8022fd:	89 d1                	mov    %edx,%ecx
  8022ff:	89 c6                	mov    %eax,%esi
  802301:	e9 71 ff ff ff       	jmp    802277 <__umoddi3+0xb3>
  802306:	66 90                	xchg   %ax,%ax
  802308:	39 44 24 04          	cmp    %eax,0x4(%esp)
  80230c:	72 ea                	jb     8022f8 <__umoddi3+0x134>
  80230e:	89 d9                	mov    %ebx,%ecx
  802310:	e9 62 ff ff ff       	jmp    802277 <__umoddi3+0xb3>
