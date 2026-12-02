
obj/user/sc_qs_static:     file format elf32-i386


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
  800031:	e8 95 05 00 00       	call   8005cb <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
void QuickSort(int *Elements, int NumOfElements);
void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex);
uint32 CheckSorted(int *Elements, int NumOfElements);

void _main(void)
{
  800038:	55                   	push   %ebp
  800039:	89 e5                	mov    %esp,%ebp
  80003b:	81 ec 18 01 00 00    	sub    $0x118,%esp
	char Line[255] ;
	char Chose ;
	do
	{
		int NumOfElements = 100000 ;
  800041:	c7 45 f4 a0 86 01 00 	movl   $0x186a0,-0xc(%ebp)
		//2012: lock the interrupt
		sys_lock_cons();
  800048:	e8 01 1a 00 00       	call   801a4e <sys_lock_cons>
		{
			cprintf("\n");
  80004d:	83 ec 0c             	sub    $0xc,%esp
  800050:	68 c0 21 80 00       	push   $0x8021c0
  800055:	e8 a0 0a 00 00       	call   800afa <cprintf>
  80005a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  80005d:	83 ec 0c             	sub    $0xc,%esp
  800060:	68 c2 21 80 00       	push   $0x8021c2
  800065:	e8 90 0a 00 00       	call   800afa <cprintf>
  80006a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  80006d:	83 ec 0c             	sub    $0xc,%esp
  800070:	68 db 21 80 00       	push   $0x8021db
  800075:	e8 80 0a 00 00       	call   800afa <cprintf>
  80007a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  80007d:	83 ec 0c             	sub    $0xc,%esp
  800080:	68 c2 21 80 00       	push   $0x8021c2
  800085:	e8 70 0a 00 00       	call   800afa <cprintf>
  80008a:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  80008d:	83 ec 0c             	sub    $0xc,%esp
  800090:	68 c0 21 80 00       	push   $0x8021c0
  800095:	e8 60 0a 00 00       	call   800afa <cprintf>
  80009a:	83 c4 10             	add    $0x10,%esp

			cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000a3:	68 f4 21 80 00       	push   $0x8021f4
  8000a8:	e8 4d 0a 00 00       	call   800afa <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp
			cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 18 22 80 00       	push   $0x802218
  8000b8:	e8 3d 0a 00 00       	call   800afa <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 3a 22 80 00       	push   $0x80223a
  8000c8:	e8 2d 0a 00 00       	call   800afa <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 48 22 80 00       	push   $0x802248
  8000d8:	e8 1d 0a 00 00       	call   800afa <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 57 22 80 00       	push   $0x802257
  8000e8:	e8 0d 0a 00 00       	call   800afa <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 67 22 80 00       	push   $0x802267
  8000f8:	e8 fd 09 00 00       	call   800afa <cprintf>
  8000fd:	83 c4 10             	add    $0x10,%esp
				Chose = 'c' ;
  800100:	c6 45 f3 63          	movb   $0x63,-0xd(%ebp)
				cputchar(Chose);
  800104:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  800108:	83 ec 0c             	sub    $0xc,%esp
  80010b:	50                   	push   %eax
  80010c:	e8 78 04 00 00       	call   800589 <cputchar>
  800111:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	6a 0a                	push   $0xa
  800119:	e8 6b 04 00 00       	call   800589 <cputchar>
  80011e:	83 c4 10             	add    $0x10,%esp
			} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800121:	80 7d f3 61          	cmpb   $0x61,-0xd(%ebp)
  800125:	74 0c                	je     800133 <_main+0xfb>
  800127:	80 7d f3 62          	cmpb   $0x62,-0xd(%ebp)
  80012b:	74 06                	je     800133 <_main+0xfb>
  80012d:	80 7d f3 63          	cmpb   $0x63,-0xd(%ebp)
  800131:	75 bd                	jne    8000f0 <_main+0xb8>

		}
		sys_unlock_cons();
  800133:	e8 30 19 00 00       	call   801a68 <sys_unlock_cons>

		//int *Elements = malloc(sizeof(int) * NumOfElements) ;
		int *Elements = __Elements;
  800138:	c7 45 ec c0 31 a0 00 	movl   $0xa031c0,-0x14(%ebp)

		int  i ;
		switch (Chose)
  80013f:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  800143:	83 f8 62             	cmp    $0x62,%eax
  800146:	74 1d                	je     800165 <_main+0x12d>
  800148:	83 f8 63             	cmp    $0x63,%eax
  80014b:	74 2b                	je     800178 <_main+0x140>
  80014d:	83 f8 61             	cmp    $0x61,%eax
  800150:	75 39                	jne    80018b <_main+0x153>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  800152:	83 ec 08             	sub    $0x8,%esp
  800155:	ff 75 f4             	pushl  -0xc(%ebp)
  800158:	ff 75 ec             	pushl  -0x14(%ebp)
  80015b:	e8 e4 02 00 00       	call   800444 <InitializeAscending>
  800160:	83 c4 10             	add    $0x10,%esp
			break ;
  800163:	eb 37                	jmp    80019c <_main+0x164>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  800165:	83 ec 08             	sub    $0x8,%esp
  800168:	ff 75 f4             	pushl  -0xc(%ebp)
  80016b:	ff 75 ec             	pushl  -0x14(%ebp)
  80016e:	e8 02 03 00 00       	call   800475 <InitializeIdentical>
  800173:	83 c4 10             	add    $0x10,%esp
			break ;
  800176:	eb 24                	jmp    80019c <_main+0x164>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800178:	83 ec 08             	sub    $0x8,%esp
  80017b:	ff 75 f4             	pushl  -0xc(%ebp)
  80017e:	ff 75 ec             	pushl  -0x14(%ebp)
  800181:	e8 24 03 00 00       	call   8004aa <InitializeSemiRandom>
  800186:	83 c4 10             	add    $0x10,%esp
			break ;
  800189:	eb 11                	jmp    80019c <_main+0x164>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  80018b:	83 ec 08             	sub    $0x8,%esp
  80018e:	ff 75 f4             	pushl  -0xc(%ebp)
  800191:	ff 75 ec             	pushl  -0x14(%ebp)
  800194:	e8 11 03 00 00       	call   8004aa <InitializeSemiRandom>
  800199:	83 c4 10             	add    $0x10,%esp
		}

		QuickSort(Elements, NumOfElements);
  80019c:	83 ec 08             	sub    $0x8,%esp
  80019f:	ff 75 f4             	pushl  -0xc(%ebp)
  8001a2:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a5:	e8 df 00 00 00       	call   800289 <QuickSort>
  8001aa:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001ad:	e8 9c 18 00 00       	call   801a4e <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001b2:	83 ec 0c             	sub    $0xc,%esp
  8001b5:	68 70 22 80 00       	push   $0x802270
  8001ba:	e8 3b 09 00 00       	call   800afa <cprintf>
  8001bf:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8001c2:	e8 a1 18 00 00       	call   801a68 <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001c7:	83 ec 08             	sub    $0x8,%esp
  8001ca:	ff 75 f4             	pushl  -0xc(%ebp)
  8001cd:	ff 75 ec             	pushl  -0x14(%ebp)
  8001d0:	e8 c5 01 00 00       	call   80039a <CheckSorted>
  8001d5:	83 c4 10             	add    $0x10,%esp
  8001d8:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001db:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8001df:	75 14                	jne    8001f5 <_main+0x1bd>
  8001e1:	83 ec 04             	sub    $0x4,%esp
  8001e4:	68 a4 22 80 00       	push   $0x8022a4
  8001e9:	6a 4f                	push   $0x4f
  8001eb:	68 c6 22 80 00       	push   $0x8022c6
  8001f0:	e8 37 06 00 00       	call   80082c <_panic>
		else
		{
			sys_lock_cons();
  8001f5:	e8 54 18 00 00       	call   801a4e <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  8001fa:	83 ec 0c             	sub    $0xc,%esp
  8001fd:	68 dc 22 80 00       	push   $0x8022dc
  800202:	e8 f3 08 00 00       	call   800afa <cprintf>
  800207:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  80020a:	83 ec 0c             	sub    $0xc,%esp
  80020d:	68 10 23 80 00       	push   $0x802310
  800212:	e8 e3 08 00 00       	call   800afa <cprintf>
  800217:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  80021a:	83 ec 0c             	sub    $0xc,%esp
  80021d:	68 44 23 80 00       	push   $0x802344
  800222:	e8 d3 08 00 00       	call   800afa <cprintf>
  800227:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  80022a:	e8 39 18 00 00       	call   801a68 <sys_unlock_cons>

		}

		//free(Elements) ;

		sys_lock_cons();
  80022f:	e8 1a 18 00 00       	call   801a4e <sys_lock_cons>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  800234:	83 ec 0c             	sub    $0xc,%esp
  800237:	68 76 23 80 00       	push   $0x802376
  80023c:	e8 b9 08 00 00       	call   800afa <cprintf>
  800241:	83 c4 10             	add    $0x10,%esp
			Chose = 'n' ;
  800244:	c6 45 f3 6e          	movb   $0x6e,-0xd(%ebp)
			cputchar(Chose);
  800248:	0f be 45 f3          	movsbl -0xd(%ebp),%eax
  80024c:	83 ec 0c             	sub    $0xc,%esp
  80024f:	50                   	push   %eax
  800250:	e8 34 03 00 00       	call   800589 <cputchar>
  800255:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800258:	83 ec 0c             	sub    $0xc,%esp
  80025b:	6a 0a                	push   $0xa
  80025d:	e8 27 03 00 00       	call   800589 <cputchar>
  800262:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800265:	83 ec 0c             	sub    $0xc,%esp
  800268:	6a 0a                	push   $0xa
  80026a:	e8 1a 03 00 00       	call   800589 <cputchar>
  80026f:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800272:	e8 f1 17 00 00       	call   801a68 <sys_unlock_cons>

	} while (Chose == 'y');
  800277:	80 7d f3 79          	cmpb   $0x79,-0xd(%ebp)
  80027b:	0f 84 c0 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  800281:	e8 48 1b 00 00       	call   801dce <inctst>
}
  800286:	90                   	nop
  800287:	c9                   	leave  
  800288:	c3                   	ret    

00800289 <QuickSort>:

///Quick sort
void QuickSort(int *Elements, int NumOfElements)
{
  800289:	55                   	push   %ebp
  80028a:	89 e5                	mov    %esp,%ebp
  80028c:	83 ec 08             	sub    $0x8,%esp
	QSort(Elements, NumOfElements, 0, NumOfElements-1) ;
  80028f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800292:	48                   	dec    %eax
  800293:	50                   	push   %eax
  800294:	6a 00                	push   $0x0
  800296:	ff 75 0c             	pushl  0xc(%ebp)
  800299:	ff 75 08             	pushl  0x8(%ebp)
  80029c:	e8 06 00 00 00       	call   8002a7 <QSort>
  8002a1:	83 c4 10             	add    $0x10,%esp
}
  8002a4:	90                   	nop
  8002a5:	c9                   	leave  
  8002a6:	c3                   	ret    

008002a7 <QSort>:


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
  8002a7:	55                   	push   %ebp
  8002a8:	89 e5                	mov    %esp,%ebp
  8002aa:	83 ec 18             	sub    $0x18,%esp
	if (startIndex >= finalIndex) return;
  8002ad:	8b 45 10             	mov    0x10(%ebp),%eax
  8002b0:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002b3:	0f 8d de 00 00 00    	jge    800397 <QSort+0xf0>

	int i = startIndex+1, j = finalIndex;
  8002b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8002bc:	40                   	inc    %eax
  8002bd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8002c0:	8b 45 14             	mov    0x14(%ebp),%eax
  8002c3:	89 45 f0             	mov    %eax,-0x10(%ebp)

	while (i <= j)
  8002c6:	e9 80 00 00 00       	jmp    80034b <QSort+0xa4>
	{
		while (i <= finalIndex && Elements[startIndex] >= Elements[i]) i++;
  8002cb:	ff 45 f4             	incl   -0xc(%ebp)
  8002ce:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8002d1:	3b 45 14             	cmp    0x14(%ebp),%eax
  8002d4:	7f 2b                	jg     800301 <QSort+0x5a>
  8002d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8002d9:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002e0:	8b 45 08             	mov    0x8(%ebp),%eax
  8002e3:	01 d0                	add    %edx,%eax
  8002e5:	8b 10                	mov    (%eax),%edx
  8002e7:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8002ea:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8002f4:	01 c8                	add    %ecx,%eax
  8002f6:	8b 00                	mov    (%eax),%eax
  8002f8:	39 c2                	cmp    %eax,%edx
  8002fa:	7d cf                	jge    8002cb <QSort+0x24>
		while (j > startIndex && Elements[startIndex] <= Elements[j]) j--;
  8002fc:	eb 03                	jmp    800301 <QSort+0x5a>
  8002fe:	ff 4d f0             	decl   -0x10(%ebp)
  800301:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800304:	3b 45 10             	cmp    0x10(%ebp),%eax
  800307:	7e 26                	jle    80032f <QSort+0x88>
  800309:	8b 45 10             	mov    0x10(%ebp),%eax
  80030c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800313:	8b 45 08             	mov    0x8(%ebp),%eax
  800316:	01 d0                	add    %edx,%eax
  800318:	8b 10                	mov    (%eax),%edx
  80031a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80031d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800324:	8b 45 08             	mov    0x8(%ebp),%eax
  800327:	01 c8                	add    %ecx,%eax
  800329:	8b 00                	mov    (%eax),%eax
  80032b:	39 c2                	cmp    %eax,%edx
  80032d:	7e cf                	jle    8002fe <QSort+0x57>

		if (i <= j)
  80032f:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800332:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800335:	7f 14                	jg     80034b <QSort+0xa4>
		{
			Swap(Elements, i, j);
  800337:	83 ec 04             	sub    $0x4,%esp
  80033a:	ff 75 f0             	pushl  -0x10(%ebp)
  80033d:	ff 75 f4             	pushl  -0xc(%ebp)
  800340:	ff 75 08             	pushl  0x8(%ebp)
  800343:	e8 a9 00 00 00       	call   8003f1 <Swap>
  800348:	83 c4 10             	add    $0x10,%esp
{
	if (startIndex >= finalIndex) return;

	int i = startIndex+1, j = finalIndex;

	while (i <= j)
  80034b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80034e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800351:	0f 8e 77 ff ff ff    	jle    8002ce <QSort+0x27>
		{
			Swap(Elements, i, j);
		}
	}

	Swap( Elements, startIndex, j);
  800357:	83 ec 04             	sub    $0x4,%esp
  80035a:	ff 75 f0             	pushl  -0x10(%ebp)
  80035d:	ff 75 10             	pushl  0x10(%ebp)
  800360:	ff 75 08             	pushl  0x8(%ebp)
  800363:	e8 89 00 00 00       	call   8003f1 <Swap>
  800368:	83 c4 10             	add    $0x10,%esp

	QSort(Elements, NumOfElements, startIndex, j - 1);
  80036b:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80036e:	48                   	dec    %eax
  80036f:	50                   	push   %eax
  800370:	ff 75 10             	pushl  0x10(%ebp)
  800373:	ff 75 0c             	pushl  0xc(%ebp)
  800376:	ff 75 08             	pushl  0x8(%ebp)
  800379:	e8 29 ff ff ff       	call   8002a7 <QSort>
  80037e:	83 c4 10             	add    $0x10,%esp
	QSort(Elements, NumOfElements, i, finalIndex);
  800381:	ff 75 14             	pushl  0x14(%ebp)
  800384:	ff 75 f4             	pushl  -0xc(%ebp)
  800387:	ff 75 0c             	pushl  0xc(%ebp)
  80038a:	ff 75 08             	pushl  0x8(%ebp)
  80038d:	e8 15 ff ff ff       	call   8002a7 <QSort>
  800392:	83 c4 10             	add    $0x10,%esp
  800395:	eb 01                	jmp    800398 <QSort+0xf1>
}


void QSort(int *Elements,int NumOfElements, int startIndex, int finalIndex)
{
	if (startIndex >= finalIndex) return;
  800397:	90                   	nop
	QSort(Elements, NumOfElements, startIndex, j - 1);
	QSort(Elements, NumOfElements, i, finalIndex);

	//cprintf("qs,after sorting: start = %d, end = %d\n", startIndex, finalIndex);

}
  800398:	c9                   	leave  
  800399:	c3                   	ret    

0080039a <CheckSorted>:

uint32 CheckSorted(int *Elements, int NumOfElements)
{
  80039a:	55                   	push   %ebp
  80039b:	89 e5                	mov    %esp,%ebp
  80039d:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8003a0:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003a7:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8003ae:	eb 33                	jmp    8003e3 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8003b0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003b3:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003ba:	8b 45 08             	mov    0x8(%ebp),%eax
  8003bd:	01 d0                	add    %edx,%eax
  8003bf:	8b 10                	mov    (%eax),%edx
  8003c1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8003c4:	40                   	inc    %eax
  8003c5:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8003cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8003cf:	01 c8                	add    %ecx,%eax
  8003d1:	8b 00                	mov    (%eax),%eax
  8003d3:	39 c2                	cmp    %eax,%edx
  8003d5:	7e 09                	jle    8003e0 <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8003d7:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8003de:	eb 0c                	jmp    8003ec <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8003e0:	ff 45 f8             	incl   -0x8(%ebp)
  8003e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003e6:	48                   	dec    %eax
  8003e7:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8003ea:	7f c4                	jg     8003b0 <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  8003ec:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8003ef:	c9                   	leave  
  8003f0:	c3                   	ret    

008003f1 <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  8003f1:	55                   	push   %ebp
  8003f2:	89 e5                	mov    %esp,%ebp
  8003f4:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  8003f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003fa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800401:	8b 45 08             	mov    0x8(%ebp),%eax
  800404:	01 d0                	add    %edx,%eax
  800406:	8b 00                	mov    (%eax),%eax
  800408:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  80040b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80040e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800415:	8b 45 08             	mov    0x8(%ebp),%eax
  800418:	01 c2                	add    %eax,%edx
  80041a:	8b 45 10             	mov    0x10(%ebp),%eax
  80041d:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800424:	8b 45 08             	mov    0x8(%ebp),%eax
  800427:	01 c8                	add    %ecx,%eax
  800429:	8b 00                	mov    (%eax),%eax
  80042b:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  80042d:	8b 45 10             	mov    0x10(%ebp),%eax
  800430:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800437:	8b 45 08             	mov    0x8(%ebp),%eax
  80043a:	01 c2                	add    %eax,%edx
  80043c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80043f:	89 02                	mov    %eax,(%edx)
}
  800441:	90                   	nop
  800442:	c9                   	leave  
  800443:	c3                   	ret    

00800444 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800444:	55                   	push   %ebp
  800445:	89 e5                	mov    %esp,%ebp
  800447:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  80044a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800451:	eb 17                	jmp    80046a <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  800453:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800456:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045d:	8b 45 08             	mov    0x8(%ebp),%eax
  800460:	01 c2                	add    %eax,%edx
  800462:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800465:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800467:	ff 45 fc             	incl   -0x4(%ebp)
  80046a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80046d:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800470:	7c e1                	jl     800453 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  800472:	90                   	nop
  800473:	c9                   	leave  
  800474:	c3                   	ret    

00800475 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800475:	55                   	push   %ebp
  800476:	89 e5                	mov    %esp,%ebp
  800478:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  80047b:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800482:	eb 1b                	jmp    80049f <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  800484:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800487:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80048e:	8b 45 08             	mov    0x8(%ebp),%eax
  800491:	01 c2                	add    %eax,%edx
  800493:	8b 45 0c             	mov    0xc(%ebp),%eax
  800496:	2b 45 fc             	sub    -0x4(%ebp),%eax
  800499:	48                   	dec    %eax
  80049a:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  80049c:	ff 45 fc             	incl   -0x4(%ebp)
  80049f:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004a2:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004a5:	7c dd                	jl     800484 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8004a7:	90                   	nop
  8004a8:	c9                   	leave  
  8004a9:	c3                   	ret    

008004aa <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8004aa:	55                   	push   %ebp
  8004ab:	89 e5                	mov    %esp,%ebp
  8004ad:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8004b0:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8004b3:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8004b8:	f7 e9                	imul   %ecx
  8004ba:	c1 f9 1f             	sar    $0x1f,%ecx
  8004bd:	89 d0                	mov    %edx,%eax
  8004bf:	29 c8                	sub    %ecx,%eax
  8004c1:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8004c4:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8004c8:	75 07                	jne    8004d1 <InitializeSemiRandom+0x27>
		Repetition = 3;
  8004ca:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8004d1:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8004d8:	eb 1e                	jmp    8004f8 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8004da:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004dd:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8004e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8004e7:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8004ea:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004ed:	99                   	cltd   
  8004ee:	f7 7d f8             	idivl  -0x8(%ebp)
  8004f1:	89 d0                	mov    %edx,%eax
  8004f3:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
		Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  8004f5:	ff 45 fc             	incl   -0x4(%ebp)
  8004f8:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8004fb:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8004fe:	7c da                	jl     8004da <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  800500:	90                   	nop
  800501:	c9                   	leave  
  800502:	c3                   	ret    

00800503 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800503:	55                   	push   %ebp
  800504:	89 e5                	mov    %esp,%ebp
  800506:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800509:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800510:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800517:	eb 42                	jmp    80055b <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800519:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80051c:	99                   	cltd   
  80051d:	f7 7d f0             	idivl  -0x10(%ebp)
  800520:	89 d0                	mov    %edx,%eax
  800522:	85 c0                	test   %eax,%eax
  800524:	75 10                	jne    800536 <PrintElements+0x33>
			cprintf("\n");
  800526:	83 ec 0c             	sub    $0xc,%esp
  800529:	68 c0 21 80 00       	push   $0x8021c0
  80052e:	e8 c7 05 00 00       	call   800afa <cprintf>
  800533:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800536:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800539:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800540:	8b 45 08             	mov    0x8(%ebp),%eax
  800543:	01 d0                	add    %edx,%eax
  800545:	8b 00                	mov    (%eax),%eax
  800547:	83 ec 08             	sub    $0x8,%esp
  80054a:	50                   	push   %eax
  80054b:	68 94 23 80 00       	push   $0x802394
  800550:	e8 a5 05 00 00       	call   800afa <cprintf>
  800555:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800558:	ff 45 f4             	incl   -0xc(%ebp)
  80055b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80055e:	48                   	dec    %eax
  80055f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800562:	7f b5                	jg     800519 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800564:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800567:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80056e:	8b 45 08             	mov    0x8(%ebp),%eax
  800571:	01 d0                	add    %edx,%eax
  800573:	8b 00                	mov    (%eax),%eax
  800575:	83 ec 08             	sub    $0x8,%esp
  800578:	50                   	push   %eax
  800579:	68 99 23 80 00       	push   $0x802399
  80057e:	e8 77 05 00 00       	call   800afa <cprintf>
  800583:	83 c4 10             	add    $0x10,%esp

}
  800586:	90                   	nop
  800587:	c9                   	leave  
  800588:	c3                   	ret    

00800589 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  800589:	55                   	push   %ebp
  80058a:	89 e5                	mov    %esp,%ebp
  80058c:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  80058f:	8b 45 08             	mov    0x8(%ebp),%eax
  800592:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  800595:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800599:	83 ec 0c             	sub    $0xc,%esp
  80059c:	50                   	push   %eax
  80059d:	e8 f4 15 00 00       	call   801b96 <sys_cputc>
  8005a2:	83 c4 10             	add    $0x10,%esp
}
  8005a5:	90                   	nop
  8005a6:	c9                   	leave  
  8005a7:	c3                   	ret    

008005a8 <getchar>:


int
getchar(void)
{
  8005a8:	55                   	push   %ebp
  8005a9:	89 e5                	mov    %esp,%ebp
  8005ab:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  8005ae:	e8 82 14 00 00       	call   801a35 <sys_cgetc>
  8005b3:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8005b6:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  8005ba:	74 f2                	je     8005ae <getchar+0x6>
	return c;
  8005bc:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8005bf:	c9                   	leave  
  8005c0:	c3                   	ret    

008005c1 <iscons>:

int iscons(int fdnum)
{
  8005c1:	55                   	push   %ebp
  8005c2:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  8005c4:	b8 01 00 00 00       	mov    $0x1,%eax
}
  8005c9:	5d                   	pop    %ebp
  8005ca:	c3                   	ret    

008005cb <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  8005cb:	55                   	push   %ebp
  8005cc:	89 e5                	mov    %esp,%ebp
  8005ce:	57                   	push   %edi
  8005cf:	56                   	push   %esi
  8005d0:	53                   	push   %ebx
  8005d1:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  8005d7:	e8 ea 16 00 00       	call   801cc6 <sys_getenvindex>
  8005dc:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8005df:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005e2:	89 d0                	mov    %edx,%eax
  8005e4:	c1 e0 03             	shl    $0x3,%eax
  8005e7:	01 d0                	add    %edx,%eax
  8005e9:	c1 e0 07             	shl    $0x7,%eax
  8005ec:	01 d0                	add    %edx,%eax
  8005ee:	c1 e0 02             	shl    $0x2,%eax
  8005f1:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  8005f6:	a3 24 30 80 00       	mov    %eax,0x803024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  8005fb:	a1 24 30 80 00       	mov    0x803024,%eax
  800600:	8a 40 18             	mov    0x18(%eax),%al
  800603:	84 c0                	test   %al,%al
  800605:	74 0d                	je     800614 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800607:	a1 24 30 80 00       	mov    0x803024,%eax
  80060c:	83 c0 18             	add    $0x18,%eax
  80060f:	a3 04 30 80 00       	mov    %eax,0x803004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  800614:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  800618:	7e 0a                	jle    800624 <libmain+0x59>
		binaryname = argv[0];
  80061a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80061d:	8b 00                	mov    (%eax),%eax
  80061f:	a3 04 30 80 00       	mov    %eax,0x803004

	// call user main routine
	_main(argc, argv);
  800624:	83 ec 08             	sub    $0x8,%esp
  800627:	ff 75 0c             	pushl  0xc(%ebp)
  80062a:	ff 75 08             	pushl  0x8(%ebp)
  80062d:	e8 06 fa ff ff       	call   800038 <_main>
  800632:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  800635:	a1 00 30 80 00       	mov    0x803000,%eax
  80063a:	85 c0                	test   %eax,%eax
  80063c:	0f 84 b8 01 00 00    	je     8007fa <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800642:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800648:	bb dc 24 80 00       	mov    $0x8024dc,%ebx
  80064d:	ba 0e 00 00 00       	mov    $0xe,%edx
  800652:	89 c7                	mov    %eax,%edi
  800654:	89 de                	mov    %ebx,%esi
  800656:	89 d1                	mov    %edx,%ecx
  800658:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  80065a:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  800660:	b9 56 00 00 00       	mov    $0x56,%ecx
  800665:	b0 00                	mov    $0x0,%al
  800667:	89 d7                	mov    %edx,%edi
  800669:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  80066b:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800672:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800675:	83 ec 08             	sub    $0x8,%esp
  800678:	50                   	push   %eax
  800679:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80067f:	50                   	push   %eax
  800680:	e8 41 18 00 00       	call   801ec6 <sys_utilities>
  800685:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800688:	e8 c1 13 00 00       	call   801a4e <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80068d:	83 ec 0c             	sub    $0xc,%esp
  800690:	68 b8 23 80 00       	push   $0x8023b8
  800695:	e8 60 04 00 00       	call   800afa <cprintf>
  80069a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80069d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006a0:	85 c0                	test   %eax,%eax
  8006a2:	74 58                	je     8006fc <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006a4:	e8 3b 18 00 00       	call   801ee4 <sys_get_optimal_num_faults>
  8006a9:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006ac:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006b2:	bb 40 25 80 00       	mov    $0x802540,%ebx
  8006b7:	ba 11 00 00 00       	mov    $0x11,%edx
  8006bc:	89 c7                	mov    %eax,%edi
  8006be:	89 de                	mov    %ebx,%esi
  8006c0:	89 d1                	mov    %edx,%ecx
  8006c2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8006c4:	8d 55 85             	lea    -0x7b(%ebp),%edx
  8006c7:	b9 53 00 00 00       	mov    $0x53,%ecx
  8006cc:	b0 00                	mov    $0x0,%al
  8006ce:	89 d7                	mov    %edx,%edi
  8006d0:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  8006d2:	83 ec 08             	sub    $0x8,%esp
  8006d5:	ff 75 dc             	pushl  -0x24(%ebp)
  8006d8:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006de:	50                   	push   %eax
  8006df:	e8 e2 17 00 00       	call   801ec6 <sys_utilities>
  8006e4:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8006e7:	83 ec 08             	sub    $0x8,%esp
  8006ea:	ff 75 dc             	pushl  -0x24(%ebp)
  8006ed:	68 e0 23 80 00       	push   $0x8023e0
  8006f2:	e8 03 04 00 00       	call   800afa <cprintf>
  8006f7:	83 c4 10             	add    $0x10,%esp
  8006fa:	eb 59                	jmp    800755 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8006fc:	a1 24 30 80 00       	mov    0x803024,%eax
  800701:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800707:	a1 24 30 80 00       	mov    0x803024,%eax
  80070c:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  800712:	83 ec 04             	sub    $0x4,%esp
  800715:	52                   	push   %edx
  800716:	50                   	push   %eax
  800717:	68 04 24 80 00       	push   $0x802404
  80071c:	e8 d9 03 00 00       	call   800afa <cprintf>
  800721:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800724:	a1 24 30 80 00       	mov    0x803024,%eax
  800729:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  80072f:	a1 24 30 80 00       	mov    0x803024,%eax
  800734:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  80073a:	a1 24 30 80 00       	mov    0x803024,%eax
  80073f:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  800745:	51                   	push   %ecx
  800746:	52                   	push   %edx
  800747:	50                   	push   %eax
  800748:	68 2c 24 80 00       	push   $0x80242c
  80074d:	e8 a8 03 00 00       	call   800afa <cprintf>
  800752:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  800755:	a1 24 30 80 00       	mov    0x803024,%eax
  80075a:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800760:	83 ec 08             	sub    $0x8,%esp
  800763:	50                   	push   %eax
  800764:	68 84 24 80 00       	push   $0x802484
  800769:	e8 8c 03 00 00       	call   800afa <cprintf>
  80076e:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800771:	83 ec 0c             	sub    $0xc,%esp
  800774:	68 98 24 80 00       	push   $0x802498
  800779:	e8 7c 03 00 00       	call   800afa <cprintf>
  80077e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800781:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800788:	eb 29                	jmp    8007b3 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80078a:	a1 24 30 80 00       	mov    0x803024,%eax
  80078f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800792:	81 c2 74 04 00 00    	add    $0x474,%edx
  800798:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80079c:	83 ec 04             	sub    $0x4,%esp
  80079f:	50                   	push   %eax
  8007a0:	ff 75 e4             	pushl  -0x1c(%ebp)
  8007a3:	68 af 24 80 00       	push   $0x8024af
  8007a8:	e8 4d 03 00 00       	call   800afa <cprintf>
  8007ad:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007b0:	ff 45 e4             	incl   -0x1c(%ebp)
  8007b3:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8007b7:	7e d1                	jle    80078a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007b9:	83 ec 0c             	sub    $0xc,%esp
  8007bc:	68 be 24 80 00       	push   $0x8024be
  8007c1:	e8 34 03 00 00       	call   800afa <cprintf>
  8007c6:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  8007c9:	a1 24 30 80 00       	mov    0x803024,%eax
  8007ce:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  8007d4:	83 ec 08             	sub    $0x8,%esp
  8007d7:	50                   	push   %eax
  8007d8:	68 c2 24 80 00       	push   $0x8024c2
  8007dd:	e8 18 03 00 00       	call   800afa <cprintf>
  8007e2:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  8007e5:	83 ec 0c             	sub    $0xc,%esp
  8007e8:	68 b8 23 80 00       	push   $0x8023b8
  8007ed:	e8 08 03 00 00       	call   800afa <cprintf>
  8007f2:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8007f5:	e8 6e 12 00 00       	call   801a68 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  8007fa:	e8 1f 00 00 00       	call   80081e <exit>
}
  8007ff:	90                   	nop
  800800:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800803:	5b                   	pop    %ebx
  800804:	5e                   	pop    %esi
  800805:	5f                   	pop    %edi
  800806:	5d                   	pop    %ebp
  800807:	c3                   	ret    

00800808 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800808:	55                   	push   %ebp
  800809:	89 e5                	mov    %esp,%ebp
  80080b:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80080e:	83 ec 0c             	sub    $0xc,%esp
  800811:	6a 00                	push   $0x0
  800813:	e8 7a 14 00 00       	call   801c92 <sys_destroy_env>
  800818:	83 c4 10             	add    $0x10,%esp
}
  80081b:	90                   	nop
  80081c:	c9                   	leave  
  80081d:	c3                   	ret    

0080081e <exit>:

void
exit(void)
{
  80081e:	55                   	push   %ebp
  80081f:	89 e5                	mov    %esp,%ebp
  800821:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800824:	e8 cf 14 00 00       	call   801cf8 <sys_exit_env>
}
  800829:	90                   	nop
  80082a:	c9                   	leave  
  80082b:	c3                   	ret    

0080082c <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  80082c:	55                   	push   %ebp
  80082d:	89 e5                	mov    %esp,%ebp
  80082f:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  800832:	8d 45 10             	lea    0x10(%ebp),%eax
  800835:	83 c0 04             	add    $0x4,%eax
  800838:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  80083b:	a1 c4 3a dd 00       	mov    0xdd3ac4,%eax
  800840:	85 c0                	test   %eax,%eax
  800842:	74 16                	je     80085a <_panic+0x2e>
		cprintf("%s: ", argv0);
  800844:	a1 c4 3a dd 00       	mov    0xdd3ac4,%eax
  800849:	83 ec 08             	sub    $0x8,%esp
  80084c:	50                   	push   %eax
  80084d:	68 a4 25 80 00       	push   $0x8025a4
  800852:	e8 a3 02 00 00       	call   800afa <cprintf>
  800857:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  80085a:	a1 04 30 80 00       	mov    0x803004,%eax
  80085f:	83 ec 0c             	sub    $0xc,%esp
  800862:	ff 75 0c             	pushl  0xc(%ebp)
  800865:	ff 75 08             	pushl  0x8(%ebp)
  800868:	50                   	push   %eax
  800869:	68 ac 25 80 00       	push   $0x8025ac
  80086e:	6a 74                	push   $0x74
  800870:	e8 b2 02 00 00       	call   800b27 <cprintf_colored>
  800875:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800878:	8b 45 10             	mov    0x10(%ebp),%eax
  80087b:	83 ec 08             	sub    $0x8,%esp
  80087e:	ff 75 f4             	pushl  -0xc(%ebp)
  800881:	50                   	push   %eax
  800882:	e8 04 02 00 00       	call   800a8b <vcprintf>
  800887:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  80088a:	83 ec 08             	sub    $0x8,%esp
  80088d:	6a 00                	push   $0x0
  80088f:	68 d4 25 80 00       	push   $0x8025d4
  800894:	e8 f2 01 00 00       	call   800a8b <vcprintf>
  800899:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  80089c:	e8 7d ff ff ff       	call   80081e <exit>

	// should not return here
	while (1) ;
  8008a1:	eb fe                	jmp    8008a1 <_panic+0x75>

008008a3 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008a3:	55                   	push   %ebp
  8008a4:	89 e5                	mov    %esp,%ebp
  8008a6:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008a9:	a1 24 30 80 00       	mov    0x803024,%eax
  8008ae:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8008b4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008b7:	39 c2                	cmp    %eax,%edx
  8008b9:	74 14                	je     8008cf <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8008bb:	83 ec 04             	sub    $0x4,%esp
  8008be:	68 d8 25 80 00       	push   $0x8025d8
  8008c3:	6a 26                	push   $0x26
  8008c5:	68 24 26 80 00       	push   $0x802624
  8008ca:	e8 5d ff ff ff       	call   80082c <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8008cf:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8008d6:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8008dd:	e9 c5 00 00 00       	jmp    8009a7 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8008e2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8008e5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8008ec:	8b 45 08             	mov    0x8(%ebp),%eax
  8008ef:	01 d0                	add    %edx,%eax
  8008f1:	8b 00                	mov    (%eax),%eax
  8008f3:	85 c0                	test   %eax,%eax
  8008f5:	75 08                	jne    8008ff <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  8008f7:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  8008fa:	e9 a5 00 00 00       	jmp    8009a4 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  8008ff:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800906:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  80090d:	eb 69                	jmp    800978 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80090f:	a1 24 30 80 00       	mov    0x803024,%eax
  800914:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80091a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80091d:	89 d0                	mov    %edx,%eax
  80091f:	01 c0                	add    %eax,%eax
  800921:	01 d0                	add    %edx,%eax
  800923:	c1 e0 03             	shl    $0x3,%eax
  800926:	01 c8                	add    %ecx,%eax
  800928:	8a 40 04             	mov    0x4(%eax),%al
  80092b:	84 c0                	test   %al,%al
  80092d:	75 46                	jne    800975 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80092f:	a1 24 30 80 00       	mov    0x803024,%eax
  800934:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  80093a:	8b 55 e8             	mov    -0x18(%ebp),%edx
  80093d:	89 d0                	mov    %edx,%eax
  80093f:	01 c0                	add    %eax,%eax
  800941:	01 d0                	add    %edx,%eax
  800943:	c1 e0 03             	shl    $0x3,%eax
  800946:	01 c8                	add    %ecx,%eax
  800948:	8b 00                	mov    (%eax),%eax
  80094a:	89 45 dc             	mov    %eax,-0x24(%ebp)
  80094d:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800950:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800955:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800957:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80095a:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800961:	8b 45 08             	mov    0x8(%ebp),%eax
  800964:	01 c8                	add    %ecx,%eax
  800966:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800968:	39 c2                	cmp    %eax,%edx
  80096a:	75 09                	jne    800975 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  80096c:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800973:	eb 15                	jmp    80098a <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800975:	ff 45 e8             	incl   -0x18(%ebp)
  800978:	a1 24 30 80 00       	mov    0x803024,%eax
  80097d:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800983:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800986:	39 c2                	cmp    %eax,%edx
  800988:	77 85                	ja     80090f <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  80098a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  80098e:	75 14                	jne    8009a4 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800990:	83 ec 04             	sub    $0x4,%esp
  800993:	68 30 26 80 00       	push   $0x802630
  800998:	6a 3a                	push   $0x3a
  80099a:	68 24 26 80 00       	push   $0x802624
  80099f:	e8 88 fe ff ff       	call   80082c <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009a4:	ff 45 f0             	incl   -0x10(%ebp)
  8009a7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009aa:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009ad:	0f 8c 2f ff ff ff    	jl     8008e2 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8009b3:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009ba:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8009c1:	eb 26                	jmp    8009e9 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8009c3:	a1 24 30 80 00       	mov    0x803024,%eax
  8009c8:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8009ce:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009d1:	89 d0                	mov    %edx,%eax
  8009d3:	01 c0                	add    %eax,%eax
  8009d5:	01 d0                	add    %edx,%eax
  8009d7:	c1 e0 03             	shl    $0x3,%eax
  8009da:	01 c8                	add    %ecx,%eax
  8009dc:	8a 40 04             	mov    0x4(%eax),%al
  8009df:	3c 01                	cmp    $0x1,%al
  8009e1:	75 03                	jne    8009e6 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8009e3:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009e6:	ff 45 e0             	incl   -0x20(%ebp)
  8009e9:	a1 24 30 80 00       	mov    0x803024,%eax
  8009ee:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8009f4:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8009f7:	39 c2                	cmp    %eax,%edx
  8009f9:	77 c8                	ja     8009c3 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  8009fb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8009fe:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a01:	74 14                	je     800a17 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a03:	83 ec 04             	sub    $0x4,%esp
  800a06:	68 84 26 80 00       	push   $0x802684
  800a0b:	6a 44                	push   $0x44
  800a0d:	68 24 26 80 00       	push   $0x802624
  800a12:	e8 15 fe ff ff       	call   80082c <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a17:	90                   	nop
  800a18:	c9                   	leave  
  800a19:	c3                   	ret    

00800a1a <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a1a:	55                   	push   %ebp
  800a1b:	89 e5                	mov    %esp,%ebp
  800a1d:	53                   	push   %ebx
  800a1e:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a21:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a24:	8b 00                	mov    (%eax),%eax
  800a26:	8d 48 01             	lea    0x1(%eax),%ecx
  800a29:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a2c:	89 0a                	mov    %ecx,(%edx)
  800a2e:	8b 55 08             	mov    0x8(%ebp),%edx
  800a31:	88 d1                	mov    %dl,%cl
  800a33:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a36:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a3a:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a3d:	8b 00                	mov    (%eax),%eax
  800a3f:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a44:	75 30                	jne    800a76 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a46:	8b 15 c8 3a dd 00    	mov    0xdd3ac8,%edx
  800a4c:	a0 40 30 80 00       	mov    0x803040,%al
  800a51:	0f b6 c0             	movzbl %al,%eax
  800a54:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a57:	8b 09                	mov    (%ecx),%ecx
  800a59:	89 cb                	mov    %ecx,%ebx
  800a5b:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a5e:	83 c1 08             	add    $0x8,%ecx
  800a61:	52                   	push   %edx
  800a62:	50                   	push   %eax
  800a63:	53                   	push   %ebx
  800a64:	51                   	push   %ecx
  800a65:	e8 a0 0f 00 00       	call   801a0a <sys_cputs>
  800a6a:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800a6d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a70:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800a76:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a79:	8b 40 04             	mov    0x4(%eax),%eax
  800a7c:	8d 50 01             	lea    0x1(%eax),%edx
  800a7f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a82:	89 50 04             	mov    %edx,0x4(%eax)
}
  800a85:	90                   	nop
  800a86:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800a89:	c9                   	leave  
  800a8a:	c3                   	ret    

00800a8b <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800a8b:	55                   	push   %ebp
  800a8c:	89 e5                	mov    %esp,%ebp
  800a8e:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800a94:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800a9b:	00 00 00 
	b.cnt = 0;
  800a9e:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800aa5:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800aa8:	ff 75 0c             	pushl  0xc(%ebp)
  800aab:	ff 75 08             	pushl  0x8(%ebp)
  800aae:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800ab4:	50                   	push   %eax
  800ab5:	68 1a 0a 80 00       	push   $0x800a1a
  800aba:	e8 5a 02 00 00       	call   800d19 <vprintfmt>
  800abf:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800ac2:	8b 15 c8 3a dd 00    	mov    0xdd3ac8,%edx
  800ac8:	a0 40 30 80 00       	mov    0x803040,%al
  800acd:	0f b6 c0             	movzbl %al,%eax
  800ad0:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800ad6:	52                   	push   %edx
  800ad7:	50                   	push   %eax
  800ad8:	51                   	push   %ecx
  800ad9:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800adf:	83 c0 08             	add    $0x8,%eax
  800ae2:	50                   	push   %eax
  800ae3:	e8 22 0f 00 00       	call   801a0a <sys_cputs>
  800ae8:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800aeb:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800af2:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800af8:	c9                   	leave  
  800af9:	c3                   	ret    

00800afa <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800afa:	55                   	push   %ebp
  800afb:	89 e5                	mov    %esp,%ebp
  800afd:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b00:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800b07:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b0a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b10:	83 ec 08             	sub    $0x8,%esp
  800b13:	ff 75 f4             	pushl  -0xc(%ebp)
  800b16:	50                   	push   %eax
  800b17:	e8 6f ff ff ff       	call   800a8b <vcprintf>
  800b1c:	83 c4 10             	add    $0x10,%esp
  800b1f:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b22:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b25:	c9                   	leave  
  800b26:	c3                   	ret    

00800b27 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b27:	55                   	push   %ebp
  800b28:	89 e5                	mov    %esp,%ebp
  800b2a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b2d:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b34:	8b 45 08             	mov    0x8(%ebp),%eax
  800b37:	c1 e0 08             	shl    $0x8,%eax
  800b3a:	a3 c8 3a dd 00       	mov    %eax,0xdd3ac8
	va_start(ap, fmt);
  800b3f:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b42:	83 c0 04             	add    $0x4,%eax
  800b45:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b48:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b4b:	83 ec 08             	sub    $0x8,%esp
  800b4e:	ff 75 f4             	pushl  -0xc(%ebp)
  800b51:	50                   	push   %eax
  800b52:	e8 34 ff ff ff       	call   800a8b <vcprintf>
  800b57:	83 c4 10             	add    $0x10,%esp
  800b5a:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800b5d:	c7 05 c8 3a dd 00 00 	movl   $0x700,0xdd3ac8
  800b64:	07 00 00 

	return cnt;
  800b67:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b6a:	c9                   	leave  
  800b6b:	c3                   	ret    

00800b6c <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800b6c:	55                   	push   %ebp
  800b6d:	89 e5                	mov    %esp,%ebp
  800b6f:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800b72:	e8 d7 0e 00 00       	call   801a4e <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800b77:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b7a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800b7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800b80:	83 ec 08             	sub    $0x8,%esp
  800b83:	ff 75 f4             	pushl  -0xc(%ebp)
  800b86:	50                   	push   %eax
  800b87:	e8 ff fe ff ff       	call   800a8b <vcprintf>
  800b8c:	83 c4 10             	add    $0x10,%esp
  800b8f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800b92:	e8 d1 0e 00 00       	call   801a68 <sys_unlock_cons>
	return cnt;
  800b97:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b9a:	c9                   	leave  
  800b9b:	c3                   	ret    

00800b9c <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800b9c:	55                   	push   %ebp
  800b9d:	89 e5                	mov    %esp,%ebp
  800b9f:	53                   	push   %ebx
  800ba0:	83 ec 14             	sub    $0x14,%esp
  800ba3:	8b 45 10             	mov    0x10(%ebp),%eax
  800ba6:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ba9:	8b 45 14             	mov    0x14(%ebp),%eax
  800bac:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800baf:	8b 45 18             	mov    0x18(%ebp),%eax
  800bb2:	ba 00 00 00 00       	mov    $0x0,%edx
  800bb7:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800bba:	77 55                	ja     800c11 <printnum+0x75>
  800bbc:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800bbf:	72 05                	jb     800bc6 <printnum+0x2a>
  800bc1:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800bc4:	77 4b                	ja     800c11 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800bc6:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800bc9:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800bcc:	8b 45 18             	mov    0x18(%ebp),%eax
  800bcf:	ba 00 00 00 00       	mov    $0x0,%edx
  800bd4:	52                   	push   %edx
  800bd5:	50                   	push   %eax
  800bd6:	ff 75 f4             	pushl  -0xc(%ebp)
  800bd9:	ff 75 f0             	pushl  -0x10(%ebp)
  800bdc:	e8 73 13 00 00       	call   801f54 <__udivdi3>
  800be1:	83 c4 10             	add    $0x10,%esp
  800be4:	83 ec 04             	sub    $0x4,%esp
  800be7:	ff 75 20             	pushl  0x20(%ebp)
  800bea:	53                   	push   %ebx
  800beb:	ff 75 18             	pushl  0x18(%ebp)
  800bee:	52                   	push   %edx
  800bef:	50                   	push   %eax
  800bf0:	ff 75 0c             	pushl  0xc(%ebp)
  800bf3:	ff 75 08             	pushl  0x8(%ebp)
  800bf6:	e8 a1 ff ff ff       	call   800b9c <printnum>
  800bfb:	83 c4 20             	add    $0x20,%esp
  800bfe:	eb 1a                	jmp    800c1a <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c00:	83 ec 08             	sub    $0x8,%esp
  800c03:	ff 75 0c             	pushl  0xc(%ebp)
  800c06:	ff 75 20             	pushl  0x20(%ebp)
  800c09:	8b 45 08             	mov    0x8(%ebp),%eax
  800c0c:	ff d0                	call   *%eax
  800c0e:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c11:	ff 4d 1c             	decl   0x1c(%ebp)
  800c14:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c18:	7f e6                	jg     800c00 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c1a:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c1d:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c22:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c25:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c28:	53                   	push   %ebx
  800c29:	51                   	push   %ecx
  800c2a:	52                   	push   %edx
  800c2b:	50                   	push   %eax
  800c2c:	e8 33 14 00 00       	call   802064 <__umoddi3>
  800c31:	83 c4 10             	add    $0x10,%esp
  800c34:	05 f4 28 80 00       	add    $0x8028f4,%eax
  800c39:	8a 00                	mov    (%eax),%al
  800c3b:	0f be c0             	movsbl %al,%eax
  800c3e:	83 ec 08             	sub    $0x8,%esp
  800c41:	ff 75 0c             	pushl  0xc(%ebp)
  800c44:	50                   	push   %eax
  800c45:	8b 45 08             	mov    0x8(%ebp),%eax
  800c48:	ff d0                	call   *%eax
  800c4a:	83 c4 10             	add    $0x10,%esp
}
  800c4d:	90                   	nop
  800c4e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c51:	c9                   	leave  
  800c52:	c3                   	ret    

00800c53 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800c53:	55                   	push   %ebp
  800c54:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800c56:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800c5a:	7e 1c                	jle    800c78 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800c5c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c5f:	8b 00                	mov    (%eax),%eax
  800c61:	8d 50 08             	lea    0x8(%eax),%edx
  800c64:	8b 45 08             	mov    0x8(%ebp),%eax
  800c67:	89 10                	mov    %edx,(%eax)
  800c69:	8b 45 08             	mov    0x8(%ebp),%eax
  800c6c:	8b 00                	mov    (%eax),%eax
  800c6e:	83 e8 08             	sub    $0x8,%eax
  800c71:	8b 50 04             	mov    0x4(%eax),%edx
  800c74:	8b 00                	mov    (%eax),%eax
  800c76:	eb 40                	jmp    800cb8 <getuint+0x65>
	else if (lflag)
  800c78:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c7c:	74 1e                	je     800c9c <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800c7e:	8b 45 08             	mov    0x8(%ebp),%eax
  800c81:	8b 00                	mov    (%eax),%eax
  800c83:	8d 50 04             	lea    0x4(%eax),%edx
  800c86:	8b 45 08             	mov    0x8(%ebp),%eax
  800c89:	89 10                	mov    %edx,(%eax)
  800c8b:	8b 45 08             	mov    0x8(%ebp),%eax
  800c8e:	8b 00                	mov    (%eax),%eax
  800c90:	83 e8 04             	sub    $0x4,%eax
  800c93:	8b 00                	mov    (%eax),%eax
  800c95:	ba 00 00 00 00       	mov    $0x0,%edx
  800c9a:	eb 1c                	jmp    800cb8 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800c9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9f:	8b 00                	mov    (%eax),%eax
  800ca1:	8d 50 04             	lea    0x4(%eax),%edx
  800ca4:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca7:	89 10                	mov    %edx,(%eax)
  800ca9:	8b 45 08             	mov    0x8(%ebp),%eax
  800cac:	8b 00                	mov    (%eax),%eax
  800cae:	83 e8 04             	sub    $0x4,%eax
  800cb1:	8b 00                	mov    (%eax),%eax
  800cb3:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800cb8:	5d                   	pop    %ebp
  800cb9:	c3                   	ret    

00800cba <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800cba:	55                   	push   %ebp
  800cbb:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800cbd:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800cc1:	7e 1c                	jle    800cdf <getint+0x25>
		return va_arg(*ap, long long);
  800cc3:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc6:	8b 00                	mov    (%eax),%eax
  800cc8:	8d 50 08             	lea    0x8(%eax),%edx
  800ccb:	8b 45 08             	mov    0x8(%ebp),%eax
  800cce:	89 10                	mov    %edx,(%eax)
  800cd0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cd3:	8b 00                	mov    (%eax),%eax
  800cd5:	83 e8 08             	sub    $0x8,%eax
  800cd8:	8b 50 04             	mov    0x4(%eax),%edx
  800cdb:	8b 00                	mov    (%eax),%eax
  800cdd:	eb 38                	jmp    800d17 <getint+0x5d>
	else if (lflag)
  800cdf:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800ce3:	74 1a                	je     800cff <getint+0x45>
		return va_arg(*ap, long);
  800ce5:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce8:	8b 00                	mov    (%eax),%eax
  800cea:	8d 50 04             	lea    0x4(%eax),%edx
  800ced:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf0:	89 10                	mov    %edx,(%eax)
  800cf2:	8b 45 08             	mov    0x8(%ebp),%eax
  800cf5:	8b 00                	mov    (%eax),%eax
  800cf7:	83 e8 04             	sub    $0x4,%eax
  800cfa:	8b 00                	mov    (%eax),%eax
  800cfc:	99                   	cltd   
  800cfd:	eb 18                	jmp    800d17 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800cff:	8b 45 08             	mov    0x8(%ebp),%eax
  800d02:	8b 00                	mov    (%eax),%eax
  800d04:	8d 50 04             	lea    0x4(%eax),%edx
  800d07:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0a:	89 10                	mov    %edx,(%eax)
  800d0c:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0f:	8b 00                	mov    (%eax),%eax
  800d11:	83 e8 04             	sub    $0x4,%eax
  800d14:	8b 00                	mov    (%eax),%eax
  800d16:	99                   	cltd   
}
  800d17:	5d                   	pop    %ebp
  800d18:	c3                   	ret    

00800d19 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d19:	55                   	push   %ebp
  800d1a:	89 e5                	mov    %esp,%ebp
  800d1c:	56                   	push   %esi
  800d1d:	53                   	push   %ebx
  800d1e:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d21:	eb 17                	jmp    800d3a <vprintfmt+0x21>
			if (ch == '\0')
  800d23:	85 db                	test   %ebx,%ebx
  800d25:	0f 84 c1 03 00 00    	je     8010ec <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d2b:	83 ec 08             	sub    $0x8,%esp
  800d2e:	ff 75 0c             	pushl  0xc(%ebp)
  800d31:	53                   	push   %ebx
  800d32:	8b 45 08             	mov    0x8(%ebp),%eax
  800d35:	ff d0                	call   *%eax
  800d37:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d3a:	8b 45 10             	mov    0x10(%ebp),%eax
  800d3d:	8d 50 01             	lea    0x1(%eax),%edx
  800d40:	89 55 10             	mov    %edx,0x10(%ebp)
  800d43:	8a 00                	mov    (%eax),%al
  800d45:	0f b6 d8             	movzbl %al,%ebx
  800d48:	83 fb 25             	cmp    $0x25,%ebx
  800d4b:	75 d6                	jne    800d23 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800d4d:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800d51:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800d58:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800d5f:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800d66:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800d6d:	8b 45 10             	mov    0x10(%ebp),%eax
  800d70:	8d 50 01             	lea    0x1(%eax),%edx
  800d73:	89 55 10             	mov    %edx,0x10(%ebp)
  800d76:	8a 00                	mov    (%eax),%al
  800d78:	0f b6 d8             	movzbl %al,%ebx
  800d7b:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800d7e:	83 f8 5b             	cmp    $0x5b,%eax
  800d81:	0f 87 3d 03 00 00    	ja     8010c4 <vprintfmt+0x3ab>
  800d87:	8b 04 85 18 29 80 00 	mov    0x802918(,%eax,4),%eax
  800d8e:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800d90:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800d94:	eb d7                	jmp    800d6d <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800d96:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800d9a:	eb d1                	jmp    800d6d <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800d9c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800da3:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800da6:	89 d0                	mov    %edx,%eax
  800da8:	c1 e0 02             	shl    $0x2,%eax
  800dab:	01 d0                	add    %edx,%eax
  800dad:	01 c0                	add    %eax,%eax
  800daf:	01 d8                	add    %ebx,%eax
  800db1:	83 e8 30             	sub    $0x30,%eax
  800db4:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800db7:	8b 45 10             	mov    0x10(%ebp),%eax
  800dba:	8a 00                	mov    (%eax),%al
  800dbc:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800dbf:	83 fb 2f             	cmp    $0x2f,%ebx
  800dc2:	7e 3e                	jle    800e02 <vprintfmt+0xe9>
  800dc4:	83 fb 39             	cmp    $0x39,%ebx
  800dc7:	7f 39                	jg     800e02 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800dc9:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800dcc:	eb d5                	jmp    800da3 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800dce:	8b 45 14             	mov    0x14(%ebp),%eax
  800dd1:	83 c0 04             	add    $0x4,%eax
  800dd4:	89 45 14             	mov    %eax,0x14(%ebp)
  800dd7:	8b 45 14             	mov    0x14(%ebp),%eax
  800dda:	83 e8 04             	sub    $0x4,%eax
  800ddd:	8b 00                	mov    (%eax),%eax
  800ddf:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800de2:	eb 1f                	jmp    800e03 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800de4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800de8:	79 83                	jns    800d6d <vprintfmt+0x54>
				width = 0;
  800dea:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800df1:	e9 77 ff ff ff       	jmp    800d6d <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800df6:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800dfd:	e9 6b ff ff ff       	jmp    800d6d <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e02:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e03:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e07:	0f 89 60 ff ff ff    	jns    800d6d <vprintfmt+0x54>
				width = precision, precision = -1;
  800e0d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e10:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e13:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e1a:	e9 4e ff ff ff       	jmp    800d6d <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e1f:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e22:	e9 46 ff ff ff       	jmp    800d6d <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e27:	8b 45 14             	mov    0x14(%ebp),%eax
  800e2a:	83 c0 04             	add    $0x4,%eax
  800e2d:	89 45 14             	mov    %eax,0x14(%ebp)
  800e30:	8b 45 14             	mov    0x14(%ebp),%eax
  800e33:	83 e8 04             	sub    $0x4,%eax
  800e36:	8b 00                	mov    (%eax),%eax
  800e38:	83 ec 08             	sub    $0x8,%esp
  800e3b:	ff 75 0c             	pushl  0xc(%ebp)
  800e3e:	50                   	push   %eax
  800e3f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e42:	ff d0                	call   *%eax
  800e44:	83 c4 10             	add    $0x10,%esp
			break;
  800e47:	e9 9b 02 00 00       	jmp    8010e7 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800e4c:	8b 45 14             	mov    0x14(%ebp),%eax
  800e4f:	83 c0 04             	add    $0x4,%eax
  800e52:	89 45 14             	mov    %eax,0x14(%ebp)
  800e55:	8b 45 14             	mov    0x14(%ebp),%eax
  800e58:	83 e8 04             	sub    $0x4,%eax
  800e5b:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800e5d:	85 db                	test   %ebx,%ebx
  800e5f:	79 02                	jns    800e63 <vprintfmt+0x14a>
				err = -err;
  800e61:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800e63:	83 fb 64             	cmp    $0x64,%ebx
  800e66:	7f 0b                	jg     800e73 <vprintfmt+0x15a>
  800e68:	8b 34 9d 60 27 80 00 	mov    0x802760(,%ebx,4),%esi
  800e6f:	85 f6                	test   %esi,%esi
  800e71:	75 19                	jne    800e8c <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800e73:	53                   	push   %ebx
  800e74:	68 05 29 80 00       	push   $0x802905
  800e79:	ff 75 0c             	pushl  0xc(%ebp)
  800e7c:	ff 75 08             	pushl  0x8(%ebp)
  800e7f:	e8 70 02 00 00       	call   8010f4 <printfmt>
  800e84:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800e87:	e9 5b 02 00 00       	jmp    8010e7 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800e8c:	56                   	push   %esi
  800e8d:	68 0e 29 80 00       	push   $0x80290e
  800e92:	ff 75 0c             	pushl  0xc(%ebp)
  800e95:	ff 75 08             	pushl  0x8(%ebp)
  800e98:	e8 57 02 00 00       	call   8010f4 <printfmt>
  800e9d:	83 c4 10             	add    $0x10,%esp
			break;
  800ea0:	e9 42 02 00 00       	jmp    8010e7 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800ea5:	8b 45 14             	mov    0x14(%ebp),%eax
  800ea8:	83 c0 04             	add    $0x4,%eax
  800eab:	89 45 14             	mov    %eax,0x14(%ebp)
  800eae:	8b 45 14             	mov    0x14(%ebp),%eax
  800eb1:	83 e8 04             	sub    $0x4,%eax
  800eb4:	8b 30                	mov    (%eax),%esi
  800eb6:	85 f6                	test   %esi,%esi
  800eb8:	75 05                	jne    800ebf <vprintfmt+0x1a6>
				p = "(null)";
  800eba:	be 11 29 80 00       	mov    $0x802911,%esi
			if (width > 0 && padc != '-')
  800ebf:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800ec3:	7e 6d                	jle    800f32 <vprintfmt+0x219>
  800ec5:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800ec9:	74 67                	je     800f32 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800ecb:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800ece:	83 ec 08             	sub    $0x8,%esp
  800ed1:	50                   	push   %eax
  800ed2:	56                   	push   %esi
  800ed3:	e8 1e 03 00 00       	call   8011f6 <strnlen>
  800ed8:	83 c4 10             	add    $0x10,%esp
  800edb:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800ede:	eb 16                	jmp    800ef6 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800ee0:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800ee4:	83 ec 08             	sub    $0x8,%esp
  800ee7:	ff 75 0c             	pushl  0xc(%ebp)
  800eea:	50                   	push   %eax
  800eeb:	8b 45 08             	mov    0x8(%ebp),%eax
  800eee:	ff d0                	call   *%eax
  800ef0:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800ef3:	ff 4d e4             	decl   -0x1c(%ebp)
  800ef6:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800efa:	7f e4                	jg     800ee0 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800efc:	eb 34                	jmp    800f32 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800efe:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f02:	74 1c                	je     800f20 <vprintfmt+0x207>
  800f04:	83 fb 1f             	cmp    $0x1f,%ebx
  800f07:	7e 05                	jle    800f0e <vprintfmt+0x1f5>
  800f09:	83 fb 7e             	cmp    $0x7e,%ebx
  800f0c:	7e 12                	jle    800f20 <vprintfmt+0x207>
					putch('?', putdat);
  800f0e:	83 ec 08             	sub    $0x8,%esp
  800f11:	ff 75 0c             	pushl  0xc(%ebp)
  800f14:	6a 3f                	push   $0x3f
  800f16:	8b 45 08             	mov    0x8(%ebp),%eax
  800f19:	ff d0                	call   *%eax
  800f1b:	83 c4 10             	add    $0x10,%esp
  800f1e:	eb 0f                	jmp    800f2f <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f20:	83 ec 08             	sub    $0x8,%esp
  800f23:	ff 75 0c             	pushl  0xc(%ebp)
  800f26:	53                   	push   %ebx
  800f27:	8b 45 08             	mov    0x8(%ebp),%eax
  800f2a:	ff d0                	call   *%eax
  800f2c:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f2f:	ff 4d e4             	decl   -0x1c(%ebp)
  800f32:	89 f0                	mov    %esi,%eax
  800f34:	8d 70 01             	lea    0x1(%eax),%esi
  800f37:	8a 00                	mov    (%eax),%al
  800f39:	0f be d8             	movsbl %al,%ebx
  800f3c:	85 db                	test   %ebx,%ebx
  800f3e:	74 24                	je     800f64 <vprintfmt+0x24b>
  800f40:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f44:	78 b8                	js     800efe <vprintfmt+0x1e5>
  800f46:	ff 4d e0             	decl   -0x20(%ebp)
  800f49:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f4d:	79 af                	jns    800efe <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f4f:	eb 13                	jmp    800f64 <vprintfmt+0x24b>
				putch(' ', putdat);
  800f51:	83 ec 08             	sub    $0x8,%esp
  800f54:	ff 75 0c             	pushl  0xc(%ebp)
  800f57:	6a 20                	push   $0x20
  800f59:	8b 45 08             	mov    0x8(%ebp),%eax
  800f5c:	ff d0                	call   *%eax
  800f5e:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f61:	ff 4d e4             	decl   -0x1c(%ebp)
  800f64:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f68:	7f e7                	jg     800f51 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800f6a:	e9 78 01 00 00       	jmp    8010e7 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800f6f:	83 ec 08             	sub    $0x8,%esp
  800f72:	ff 75 e8             	pushl  -0x18(%ebp)
  800f75:	8d 45 14             	lea    0x14(%ebp),%eax
  800f78:	50                   	push   %eax
  800f79:	e8 3c fd ff ff       	call   800cba <getint>
  800f7e:	83 c4 10             	add    $0x10,%esp
  800f81:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800f84:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800f87:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800f8a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800f8d:	85 d2                	test   %edx,%edx
  800f8f:	79 23                	jns    800fb4 <vprintfmt+0x29b>
				putch('-', putdat);
  800f91:	83 ec 08             	sub    $0x8,%esp
  800f94:	ff 75 0c             	pushl  0xc(%ebp)
  800f97:	6a 2d                	push   $0x2d
  800f99:	8b 45 08             	mov    0x8(%ebp),%eax
  800f9c:	ff d0                	call   *%eax
  800f9e:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800fa1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fa4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fa7:	f7 d8                	neg    %eax
  800fa9:	83 d2 00             	adc    $0x0,%edx
  800fac:	f7 da                	neg    %edx
  800fae:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fb1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800fb4:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800fbb:	e9 bc 00 00 00       	jmp    80107c <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800fc0:	83 ec 08             	sub    $0x8,%esp
  800fc3:	ff 75 e8             	pushl  -0x18(%ebp)
  800fc6:	8d 45 14             	lea    0x14(%ebp),%eax
  800fc9:	50                   	push   %eax
  800fca:	e8 84 fc ff ff       	call   800c53 <getuint>
  800fcf:	83 c4 10             	add    $0x10,%esp
  800fd2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fd5:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800fd8:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800fdf:	e9 98 00 00 00       	jmp    80107c <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  800fe4:	83 ec 08             	sub    $0x8,%esp
  800fe7:	ff 75 0c             	pushl  0xc(%ebp)
  800fea:	6a 58                	push   $0x58
  800fec:	8b 45 08             	mov    0x8(%ebp),%eax
  800fef:	ff d0                	call   *%eax
  800ff1:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  800ff4:	83 ec 08             	sub    $0x8,%esp
  800ff7:	ff 75 0c             	pushl  0xc(%ebp)
  800ffa:	6a 58                	push   $0x58
  800ffc:	8b 45 08             	mov    0x8(%ebp),%eax
  800fff:	ff d0                	call   *%eax
  801001:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801004:	83 ec 08             	sub    $0x8,%esp
  801007:	ff 75 0c             	pushl  0xc(%ebp)
  80100a:	6a 58                	push   $0x58
  80100c:	8b 45 08             	mov    0x8(%ebp),%eax
  80100f:	ff d0                	call   *%eax
  801011:	83 c4 10             	add    $0x10,%esp
			break;
  801014:	e9 ce 00 00 00       	jmp    8010e7 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801019:	83 ec 08             	sub    $0x8,%esp
  80101c:	ff 75 0c             	pushl  0xc(%ebp)
  80101f:	6a 30                	push   $0x30
  801021:	8b 45 08             	mov    0x8(%ebp),%eax
  801024:	ff d0                	call   *%eax
  801026:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801029:	83 ec 08             	sub    $0x8,%esp
  80102c:	ff 75 0c             	pushl  0xc(%ebp)
  80102f:	6a 78                	push   $0x78
  801031:	8b 45 08             	mov    0x8(%ebp),%eax
  801034:	ff d0                	call   *%eax
  801036:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801039:	8b 45 14             	mov    0x14(%ebp),%eax
  80103c:	83 c0 04             	add    $0x4,%eax
  80103f:	89 45 14             	mov    %eax,0x14(%ebp)
  801042:	8b 45 14             	mov    0x14(%ebp),%eax
  801045:	83 e8 04             	sub    $0x4,%eax
  801048:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  80104a:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80104d:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  801054:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  80105b:	eb 1f                	jmp    80107c <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  80105d:	83 ec 08             	sub    $0x8,%esp
  801060:	ff 75 e8             	pushl  -0x18(%ebp)
  801063:	8d 45 14             	lea    0x14(%ebp),%eax
  801066:	50                   	push   %eax
  801067:	e8 e7 fb ff ff       	call   800c53 <getuint>
  80106c:	83 c4 10             	add    $0x10,%esp
  80106f:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801072:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801075:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80107c:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801080:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801083:	83 ec 04             	sub    $0x4,%esp
  801086:	52                   	push   %edx
  801087:	ff 75 e4             	pushl  -0x1c(%ebp)
  80108a:	50                   	push   %eax
  80108b:	ff 75 f4             	pushl  -0xc(%ebp)
  80108e:	ff 75 f0             	pushl  -0x10(%ebp)
  801091:	ff 75 0c             	pushl  0xc(%ebp)
  801094:	ff 75 08             	pushl  0x8(%ebp)
  801097:	e8 00 fb ff ff       	call   800b9c <printnum>
  80109c:	83 c4 20             	add    $0x20,%esp
			break;
  80109f:	eb 46                	jmp    8010e7 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8010a1:	83 ec 08             	sub    $0x8,%esp
  8010a4:	ff 75 0c             	pushl  0xc(%ebp)
  8010a7:	53                   	push   %ebx
  8010a8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ab:	ff d0                	call   *%eax
  8010ad:	83 c4 10             	add    $0x10,%esp
			break;
  8010b0:	eb 35                	jmp    8010e7 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8010b2:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8010b9:	eb 2c                	jmp    8010e7 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8010bb:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8010c2:	eb 23                	jmp    8010e7 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8010c4:	83 ec 08             	sub    $0x8,%esp
  8010c7:	ff 75 0c             	pushl  0xc(%ebp)
  8010ca:	6a 25                	push   $0x25
  8010cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8010cf:	ff d0                	call   *%eax
  8010d1:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8010d4:	ff 4d 10             	decl   0x10(%ebp)
  8010d7:	eb 03                	jmp    8010dc <vprintfmt+0x3c3>
  8010d9:	ff 4d 10             	decl   0x10(%ebp)
  8010dc:	8b 45 10             	mov    0x10(%ebp),%eax
  8010df:	48                   	dec    %eax
  8010e0:	8a 00                	mov    (%eax),%al
  8010e2:	3c 25                	cmp    $0x25,%al
  8010e4:	75 f3                	jne    8010d9 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  8010e6:	90                   	nop
		}
	}
  8010e7:	e9 35 fc ff ff       	jmp    800d21 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  8010ec:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  8010ed:	8d 65 f8             	lea    -0x8(%ebp),%esp
  8010f0:	5b                   	pop    %ebx
  8010f1:	5e                   	pop    %esi
  8010f2:	5d                   	pop    %ebp
  8010f3:	c3                   	ret    

008010f4 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  8010f4:	55                   	push   %ebp
  8010f5:	89 e5                	mov    %esp,%ebp
  8010f7:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  8010fa:	8d 45 10             	lea    0x10(%ebp),%eax
  8010fd:	83 c0 04             	add    $0x4,%eax
  801100:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801103:	8b 45 10             	mov    0x10(%ebp),%eax
  801106:	ff 75 f4             	pushl  -0xc(%ebp)
  801109:	50                   	push   %eax
  80110a:	ff 75 0c             	pushl  0xc(%ebp)
  80110d:	ff 75 08             	pushl  0x8(%ebp)
  801110:	e8 04 fc ff ff       	call   800d19 <vprintfmt>
  801115:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801118:	90                   	nop
  801119:	c9                   	leave  
  80111a:	c3                   	ret    

0080111b <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  80111b:	55                   	push   %ebp
  80111c:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80111e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801121:	8b 40 08             	mov    0x8(%eax),%eax
  801124:	8d 50 01             	lea    0x1(%eax),%edx
  801127:	8b 45 0c             	mov    0xc(%ebp),%eax
  80112a:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  80112d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801130:	8b 10                	mov    (%eax),%edx
  801132:	8b 45 0c             	mov    0xc(%ebp),%eax
  801135:	8b 40 04             	mov    0x4(%eax),%eax
  801138:	39 c2                	cmp    %eax,%edx
  80113a:	73 12                	jae    80114e <sprintputch+0x33>
		*b->buf++ = ch;
  80113c:	8b 45 0c             	mov    0xc(%ebp),%eax
  80113f:	8b 00                	mov    (%eax),%eax
  801141:	8d 48 01             	lea    0x1(%eax),%ecx
  801144:	8b 55 0c             	mov    0xc(%ebp),%edx
  801147:	89 0a                	mov    %ecx,(%edx)
  801149:	8b 55 08             	mov    0x8(%ebp),%edx
  80114c:	88 10                	mov    %dl,(%eax)
}
  80114e:	90                   	nop
  80114f:	5d                   	pop    %ebp
  801150:	c3                   	ret    

00801151 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  801151:	55                   	push   %ebp
  801152:	89 e5                	mov    %esp,%ebp
  801154:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801157:	8b 45 08             	mov    0x8(%ebp),%eax
  80115a:	89 45 ec             	mov    %eax,-0x14(%ebp)
  80115d:	8b 45 0c             	mov    0xc(%ebp),%eax
  801160:	8d 50 ff             	lea    -0x1(%eax),%edx
  801163:	8b 45 08             	mov    0x8(%ebp),%eax
  801166:	01 d0                	add    %edx,%eax
  801168:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80116b:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  801172:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801176:	74 06                	je     80117e <vsnprintf+0x2d>
  801178:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80117c:	7f 07                	jg     801185 <vsnprintf+0x34>
		return -E_INVAL;
  80117e:	b8 03 00 00 00       	mov    $0x3,%eax
  801183:	eb 20                	jmp    8011a5 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801185:	ff 75 14             	pushl  0x14(%ebp)
  801188:	ff 75 10             	pushl  0x10(%ebp)
  80118b:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80118e:	50                   	push   %eax
  80118f:	68 1b 11 80 00       	push   $0x80111b
  801194:	e8 80 fb ff ff       	call   800d19 <vprintfmt>
  801199:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80119c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80119f:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8011a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8011a5:	c9                   	leave  
  8011a6:	c3                   	ret    

008011a7 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8011a7:	55                   	push   %ebp
  8011a8:	89 e5                	mov    %esp,%ebp
  8011aa:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8011ad:	8d 45 10             	lea    0x10(%ebp),%eax
  8011b0:	83 c0 04             	add    $0x4,%eax
  8011b3:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8011b6:	8b 45 10             	mov    0x10(%ebp),%eax
  8011b9:	ff 75 f4             	pushl  -0xc(%ebp)
  8011bc:	50                   	push   %eax
  8011bd:	ff 75 0c             	pushl  0xc(%ebp)
  8011c0:	ff 75 08             	pushl  0x8(%ebp)
  8011c3:	e8 89 ff ff ff       	call   801151 <vsnprintf>
  8011c8:	83 c4 10             	add    $0x10,%esp
  8011cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8011ce:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8011d1:	c9                   	leave  
  8011d2:	c3                   	ret    

008011d3 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8011d3:	55                   	push   %ebp
  8011d4:	89 e5                	mov    %esp,%ebp
  8011d6:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8011d9:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8011e0:	eb 06                	jmp    8011e8 <strlen+0x15>
		n++;
  8011e2:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  8011e5:	ff 45 08             	incl   0x8(%ebp)
  8011e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8011eb:	8a 00                	mov    (%eax),%al
  8011ed:	84 c0                	test   %al,%al
  8011ef:	75 f1                	jne    8011e2 <strlen+0xf>
		n++;
	return n;
  8011f1:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8011f4:	c9                   	leave  
  8011f5:	c3                   	ret    

008011f6 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  8011f6:	55                   	push   %ebp
  8011f7:	89 e5                	mov    %esp,%ebp
  8011f9:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  8011fc:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801203:	eb 09                	jmp    80120e <strnlen+0x18>
		n++;
  801205:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801208:	ff 45 08             	incl   0x8(%ebp)
  80120b:	ff 4d 0c             	decl   0xc(%ebp)
  80120e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801212:	74 09                	je     80121d <strnlen+0x27>
  801214:	8b 45 08             	mov    0x8(%ebp),%eax
  801217:	8a 00                	mov    (%eax),%al
  801219:	84 c0                	test   %al,%al
  80121b:	75 e8                	jne    801205 <strnlen+0xf>
		n++;
	return n;
  80121d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801220:	c9                   	leave  
  801221:	c3                   	ret    

00801222 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  801222:	55                   	push   %ebp
  801223:	89 e5                	mov    %esp,%ebp
  801225:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801228:	8b 45 08             	mov    0x8(%ebp),%eax
  80122b:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80122e:	90                   	nop
  80122f:	8b 45 08             	mov    0x8(%ebp),%eax
  801232:	8d 50 01             	lea    0x1(%eax),%edx
  801235:	89 55 08             	mov    %edx,0x8(%ebp)
  801238:	8b 55 0c             	mov    0xc(%ebp),%edx
  80123b:	8d 4a 01             	lea    0x1(%edx),%ecx
  80123e:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801241:	8a 12                	mov    (%edx),%dl
  801243:	88 10                	mov    %dl,(%eax)
  801245:	8a 00                	mov    (%eax),%al
  801247:	84 c0                	test   %al,%al
  801249:	75 e4                	jne    80122f <strcpy+0xd>
		/* do nothing */;
	return ret;
  80124b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80124e:	c9                   	leave  
  80124f:	c3                   	ret    

00801250 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  801250:	55                   	push   %ebp
  801251:	89 e5                	mov    %esp,%ebp
  801253:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801256:	8b 45 08             	mov    0x8(%ebp),%eax
  801259:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  80125c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801263:	eb 1f                	jmp    801284 <strncpy+0x34>
		*dst++ = *src;
  801265:	8b 45 08             	mov    0x8(%ebp),%eax
  801268:	8d 50 01             	lea    0x1(%eax),%edx
  80126b:	89 55 08             	mov    %edx,0x8(%ebp)
  80126e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801271:	8a 12                	mov    (%edx),%dl
  801273:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801275:	8b 45 0c             	mov    0xc(%ebp),%eax
  801278:	8a 00                	mov    (%eax),%al
  80127a:	84 c0                	test   %al,%al
  80127c:	74 03                	je     801281 <strncpy+0x31>
			src++;
  80127e:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801281:	ff 45 fc             	incl   -0x4(%ebp)
  801284:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801287:	3b 45 10             	cmp    0x10(%ebp),%eax
  80128a:	72 d9                	jb     801265 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80128c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80128f:	c9                   	leave  
  801290:	c3                   	ret    

00801291 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801291:	55                   	push   %ebp
  801292:	89 e5                	mov    %esp,%ebp
  801294:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801297:	8b 45 08             	mov    0x8(%ebp),%eax
  80129a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80129d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012a1:	74 30                	je     8012d3 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8012a3:	eb 16                	jmp    8012bb <strlcpy+0x2a>
			*dst++ = *src++;
  8012a5:	8b 45 08             	mov    0x8(%ebp),%eax
  8012a8:	8d 50 01             	lea    0x1(%eax),%edx
  8012ab:	89 55 08             	mov    %edx,0x8(%ebp)
  8012ae:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012b1:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012b4:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8012b7:	8a 12                	mov    (%edx),%dl
  8012b9:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8012bb:	ff 4d 10             	decl   0x10(%ebp)
  8012be:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012c2:	74 09                	je     8012cd <strlcpy+0x3c>
  8012c4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c7:	8a 00                	mov    (%eax),%al
  8012c9:	84 c0                	test   %al,%al
  8012cb:	75 d8                	jne    8012a5 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8012cd:	8b 45 08             	mov    0x8(%ebp),%eax
  8012d0:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8012d3:	8b 55 08             	mov    0x8(%ebp),%edx
  8012d6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012d9:	29 c2                	sub    %eax,%edx
  8012db:	89 d0                	mov    %edx,%eax
}
  8012dd:	c9                   	leave  
  8012de:	c3                   	ret    

008012df <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8012df:	55                   	push   %ebp
  8012e0:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8012e2:	eb 06                	jmp    8012ea <strcmp+0xb>
		p++, q++;
  8012e4:	ff 45 08             	incl   0x8(%ebp)
  8012e7:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  8012ea:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ed:	8a 00                	mov    (%eax),%al
  8012ef:	84 c0                	test   %al,%al
  8012f1:	74 0e                	je     801301 <strcmp+0x22>
  8012f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f6:	8a 10                	mov    (%eax),%dl
  8012f8:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012fb:	8a 00                	mov    (%eax),%al
  8012fd:	38 c2                	cmp    %al,%dl
  8012ff:	74 e3                	je     8012e4 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801301:	8b 45 08             	mov    0x8(%ebp),%eax
  801304:	8a 00                	mov    (%eax),%al
  801306:	0f b6 d0             	movzbl %al,%edx
  801309:	8b 45 0c             	mov    0xc(%ebp),%eax
  80130c:	8a 00                	mov    (%eax),%al
  80130e:	0f b6 c0             	movzbl %al,%eax
  801311:	29 c2                	sub    %eax,%edx
  801313:	89 d0                	mov    %edx,%eax
}
  801315:	5d                   	pop    %ebp
  801316:	c3                   	ret    

00801317 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801317:	55                   	push   %ebp
  801318:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  80131a:	eb 09                	jmp    801325 <strncmp+0xe>
		n--, p++, q++;
  80131c:	ff 4d 10             	decl   0x10(%ebp)
  80131f:	ff 45 08             	incl   0x8(%ebp)
  801322:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801325:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801329:	74 17                	je     801342 <strncmp+0x2b>
  80132b:	8b 45 08             	mov    0x8(%ebp),%eax
  80132e:	8a 00                	mov    (%eax),%al
  801330:	84 c0                	test   %al,%al
  801332:	74 0e                	je     801342 <strncmp+0x2b>
  801334:	8b 45 08             	mov    0x8(%ebp),%eax
  801337:	8a 10                	mov    (%eax),%dl
  801339:	8b 45 0c             	mov    0xc(%ebp),%eax
  80133c:	8a 00                	mov    (%eax),%al
  80133e:	38 c2                	cmp    %al,%dl
  801340:	74 da                	je     80131c <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  801342:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801346:	75 07                	jne    80134f <strncmp+0x38>
		return 0;
  801348:	b8 00 00 00 00       	mov    $0x0,%eax
  80134d:	eb 14                	jmp    801363 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80134f:	8b 45 08             	mov    0x8(%ebp),%eax
  801352:	8a 00                	mov    (%eax),%al
  801354:	0f b6 d0             	movzbl %al,%edx
  801357:	8b 45 0c             	mov    0xc(%ebp),%eax
  80135a:	8a 00                	mov    (%eax),%al
  80135c:	0f b6 c0             	movzbl %al,%eax
  80135f:	29 c2                	sub    %eax,%edx
  801361:	89 d0                	mov    %edx,%eax
}
  801363:	5d                   	pop    %ebp
  801364:	c3                   	ret    

00801365 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801365:	55                   	push   %ebp
  801366:	89 e5                	mov    %esp,%ebp
  801368:	83 ec 04             	sub    $0x4,%esp
  80136b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80136e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801371:	eb 12                	jmp    801385 <strchr+0x20>
		if (*s == c)
  801373:	8b 45 08             	mov    0x8(%ebp),%eax
  801376:	8a 00                	mov    (%eax),%al
  801378:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80137b:	75 05                	jne    801382 <strchr+0x1d>
			return (char *) s;
  80137d:	8b 45 08             	mov    0x8(%ebp),%eax
  801380:	eb 11                	jmp    801393 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801382:	ff 45 08             	incl   0x8(%ebp)
  801385:	8b 45 08             	mov    0x8(%ebp),%eax
  801388:	8a 00                	mov    (%eax),%al
  80138a:	84 c0                	test   %al,%al
  80138c:	75 e5                	jne    801373 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80138e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801393:	c9                   	leave  
  801394:	c3                   	ret    

00801395 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801395:	55                   	push   %ebp
  801396:	89 e5                	mov    %esp,%ebp
  801398:	83 ec 04             	sub    $0x4,%esp
  80139b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80139e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8013a1:	eb 0d                	jmp    8013b0 <strfind+0x1b>
		if (*s == c)
  8013a3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a6:	8a 00                	mov    (%eax),%al
  8013a8:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013ab:	74 0e                	je     8013bb <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8013ad:	ff 45 08             	incl   0x8(%ebp)
  8013b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8013b3:	8a 00                	mov    (%eax),%al
  8013b5:	84 c0                	test   %al,%al
  8013b7:	75 ea                	jne    8013a3 <strfind+0xe>
  8013b9:	eb 01                	jmp    8013bc <strfind+0x27>
		if (*s == c)
			break;
  8013bb:	90                   	nop
	return (char *) s;
  8013bc:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8013bf:	c9                   	leave  
  8013c0:	c3                   	ret    

008013c1 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8013c1:	55                   	push   %ebp
  8013c2:	89 e5                	mov    %esp,%ebp
  8013c4:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8013c7:	8b 45 08             	mov    0x8(%ebp),%eax
  8013ca:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8013cd:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8013d1:	76 63                	jbe    801436 <memset+0x75>
		uint64 data_block = c;
  8013d3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013d6:	99                   	cltd   
  8013d7:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013da:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8013dd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8013e0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013e3:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  8013e7:	c1 e0 08             	shl    $0x8,%eax
  8013ea:	09 45 f0             	or     %eax,-0x10(%ebp)
  8013ed:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  8013f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8013f3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013f6:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  8013fa:	c1 e0 10             	shl    $0x10,%eax
  8013fd:	09 45 f0             	or     %eax,-0x10(%ebp)
  801400:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801403:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801406:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801409:	89 c2                	mov    %eax,%edx
  80140b:	b8 00 00 00 00       	mov    $0x0,%eax
  801410:	09 45 f0             	or     %eax,-0x10(%ebp)
  801413:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801416:	eb 18                	jmp    801430 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801418:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80141b:	8d 41 08             	lea    0x8(%ecx),%eax
  80141e:	89 45 fc             	mov    %eax,-0x4(%ebp)
  801421:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801424:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801427:	89 01                	mov    %eax,(%ecx)
  801429:	89 51 04             	mov    %edx,0x4(%ecx)
  80142c:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  801430:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801434:	77 e2                	ja     801418 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801436:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80143a:	74 23                	je     80145f <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  80143c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80143f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  801442:	eb 0e                	jmp    801452 <memset+0x91>
			*p8++ = (uint8)c;
  801444:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801447:	8d 50 01             	lea    0x1(%eax),%edx
  80144a:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80144d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801450:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  801452:	8b 45 10             	mov    0x10(%ebp),%eax
  801455:	8d 50 ff             	lea    -0x1(%eax),%edx
  801458:	89 55 10             	mov    %edx,0x10(%ebp)
  80145b:	85 c0                	test   %eax,%eax
  80145d:	75 e5                	jne    801444 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80145f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801462:	c9                   	leave  
  801463:	c3                   	ret    

00801464 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801464:	55                   	push   %ebp
  801465:	89 e5                	mov    %esp,%ebp
  801467:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  80146a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80146d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801470:	8b 45 08             	mov    0x8(%ebp),%eax
  801473:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801476:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80147a:	76 24                	jbe    8014a0 <memcpy+0x3c>
		while(n >= 8){
  80147c:	eb 1c                	jmp    80149a <memcpy+0x36>
			*d64 = *s64;
  80147e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801481:	8b 50 04             	mov    0x4(%eax),%edx
  801484:	8b 00                	mov    (%eax),%eax
  801486:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801489:	89 01                	mov    %eax,(%ecx)
  80148b:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80148e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801492:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801496:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80149a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80149e:	77 de                	ja     80147e <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8014a0:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014a4:	74 31                	je     8014d7 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8014a6:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014a9:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8014ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014af:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8014b2:	eb 16                	jmp    8014ca <memcpy+0x66>
			*d8++ = *s8++;
  8014b4:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8014b7:	8d 50 01             	lea    0x1(%eax),%edx
  8014ba:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8014bd:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014c0:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014c3:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8014c6:	8a 12                	mov    (%edx),%dl
  8014c8:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8014ca:	8b 45 10             	mov    0x10(%ebp),%eax
  8014cd:	8d 50 ff             	lea    -0x1(%eax),%edx
  8014d0:	89 55 10             	mov    %edx,0x10(%ebp)
  8014d3:	85 c0                	test   %eax,%eax
  8014d5:	75 dd                	jne    8014b4 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8014d7:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8014da:	c9                   	leave  
  8014db:	c3                   	ret    

008014dc <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8014dc:	55                   	push   %ebp
  8014dd:	89 e5                	mov    %esp,%ebp
  8014df:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8014e2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014e5:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  8014e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8014eb:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  8014ee:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014f1:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  8014f4:	73 50                	jae    801546 <memmove+0x6a>
  8014f6:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8014f9:	8b 45 10             	mov    0x10(%ebp),%eax
  8014fc:	01 d0                	add    %edx,%eax
  8014fe:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801501:	76 43                	jbe    801546 <memmove+0x6a>
		s += n;
  801503:	8b 45 10             	mov    0x10(%ebp),%eax
  801506:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801509:	8b 45 10             	mov    0x10(%ebp),%eax
  80150c:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80150f:	eb 10                	jmp    801521 <memmove+0x45>
			*--d = *--s;
  801511:	ff 4d f8             	decl   -0x8(%ebp)
  801514:	ff 4d fc             	decl   -0x4(%ebp)
  801517:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80151a:	8a 10                	mov    (%eax),%dl
  80151c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80151f:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  801521:	8b 45 10             	mov    0x10(%ebp),%eax
  801524:	8d 50 ff             	lea    -0x1(%eax),%edx
  801527:	89 55 10             	mov    %edx,0x10(%ebp)
  80152a:	85 c0                	test   %eax,%eax
  80152c:	75 e3                	jne    801511 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80152e:	eb 23                	jmp    801553 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  801530:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801533:	8d 50 01             	lea    0x1(%eax),%edx
  801536:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801539:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80153c:	8d 4a 01             	lea    0x1(%edx),%ecx
  80153f:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  801542:	8a 12                	mov    (%edx),%dl
  801544:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801546:	8b 45 10             	mov    0x10(%ebp),%eax
  801549:	8d 50 ff             	lea    -0x1(%eax),%edx
  80154c:	89 55 10             	mov    %edx,0x10(%ebp)
  80154f:	85 c0                	test   %eax,%eax
  801551:	75 dd                	jne    801530 <memmove+0x54>
			*d++ = *s++;

	return dst;
  801553:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801556:	c9                   	leave  
  801557:	c3                   	ret    

00801558 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801558:	55                   	push   %ebp
  801559:	89 e5                	mov    %esp,%ebp
  80155b:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80155e:	8b 45 08             	mov    0x8(%ebp),%eax
  801561:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801564:	8b 45 0c             	mov    0xc(%ebp),%eax
  801567:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  80156a:	eb 2a                	jmp    801596 <memcmp+0x3e>
		if (*s1 != *s2)
  80156c:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80156f:	8a 10                	mov    (%eax),%dl
  801571:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801574:	8a 00                	mov    (%eax),%al
  801576:	38 c2                	cmp    %al,%dl
  801578:	74 16                	je     801590 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80157a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80157d:	8a 00                	mov    (%eax),%al
  80157f:	0f b6 d0             	movzbl %al,%edx
  801582:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801585:	8a 00                	mov    (%eax),%al
  801587:	0f b6 c0             	movzbl %al,%eax
  80158a:	29 c2                	sub    %eax,%edx
  80158c:	89 d0                	mov    %edx,%eax
  80158e:	eb 18                	jmp    8015a8 <memcmp+0x50>
		s1++, s2++;
  801590:	ff 45 fc             	incl   -0x4(%ebp)
  801593:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801596:	8b 45 10             	mov    0x10(%ebp),%eax
  801599:	8d 50 ff             	lea    -0x1(%eax),%edx
  80159c:	89 55 10             	mov    %edx,0x10(%ebp)
  80159f:	85 c0                	test   %eax,%eax
  8015a1:	75 c9                	jne    80156c <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8015a3:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015a8:	c9                   	leave  
  8015a9:	c3                   	ret    

008015aa <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8015aa:	55                   	push   %ebp
  8015ab:	89 e5                	mov    %esp,%ebp
  8015ad:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8015b0:	8b 55 08             	mov    0x8(%ebp),%edx
  8015b3:	8b 45 10             	mov    0x10(%ebp),%eax
  8015b6:	01 d0                	add    %edx,%eax
  8015b8:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8015bb:	eb 15                	jmp    8015d2 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8015bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8015c0:	8a 00                	mov    (%eax),%al
  8015c2:	0f b6 d0             	movzbl %al,%edx
  8015c5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015c8:	0f b6 c0             	movzbl %al,%eax
  8015cb:	39 c2                	cmp    %eax,%edx
  8015cd:	74 0d                	je     8015dc <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8015cf:	ff 45 08             	incl   0x8(%ebp)
  8015d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8015d5:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015d8:	72 e3                	jb     8015bd <memfind+0x13>
  8015da:	eb 01                	jmp    8015dd <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8015dc:	90                   	nop
	return (void *) s;
  8015dd:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015e0:	c9                   	leave  
  8015e1:	c3                   	ret    

008015e2 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8015e2:	55                   	push   %ebp
  8015e3:	89 e5                	mov    %esp,%ebp
  8015e5:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  8015e8:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  8015ef:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8015f6:	eb 03                	jmp    8015fb <strtol+0x19>
		s++;
  8015f8:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  8015fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8015fe:	8a 00                	mov    (%eax),%al
  801600:	3c 20                	cmp    $0x20,%al
  801602:	74 f4                	je     8015f8 <strtol+0x16>
  801604:	8b 45 08             	mov    0x8(%ebp),%eax
  801607:	8a 00                	mov    (%eax),%al
  801609:	3c 09                	cmp    $0x9,%al
  80160b:	74 eb                	je     8015f8 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80160d:	8b 45 08             	mov    0x8(%ebp),%eax
  801610:	8a 00                	mov    (%eax),%al
  801612:	3c 2b                	cmp    $0x2b,%al
  801614:	75 05                	jne    80161b <strtol+0x39>
		s++;
  801616:	ff 45 08             	incl   0x8(%ebp)
  801619:	eb 13                	jmp    80162e <strtol+0x4c>
	else if (*s == '-')
  80161b:	8b 45 08             	mov    0x8(%ebp),%eax
  80161e:	8a 00                	mov    (%eax),%al
  801620:	3c 2d                	cmp    $0x2d,%al
  801622:	75 0a                	jne    80162e <strtol+0x4c>
		s++, neg = 1;
  801624:	ff 45 08             	incl   0x8(%ebp)
  801627:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80162e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801632:	74 06                	je     80163a <strtol+0x58>
  801634:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801638:	75 20                	jne    80165a <strtol+0x78>
  80163a:	8b 45 08             	mov    0x8(%ebp),%eax
  80163d:	8a 00                	mov    (%eax),%al
  80163f:	3c 30                	cmp    $0x30,%al
  801641:	75 17                	jne    80165a <strtol+0x78>
  801643:	8b 45 08             	mov    0x8(%ebp),%eax
  801646:	40                   	inc    %eax
  801647:	8a 00                	mov    (%eax),%al
  801649:	3c 78                	cmp    $0x78,%al
  80164b:	75 0d                	jne    80165a <strtol+0x78>
		s += 2, base = 16;
  80164d:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  801651:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801658:	eb 28                	jmp    801682 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  80165a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80165e:	75 15                	jne    801675 <strtol+0x93>
  801660:	8b 45 08             	mov    0x8(%ebp),%eax
  801663:	8a 00                	mov    (%eax),%al
  801665:	3c 30                	cmp    $0x30,%al
  801667:	75 0c                	jne    801675 <strtol+0x93>
		s++, base = 8;
  801669:	ff 45 08             	incl   0x8(%ebp)
  80166c:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801673:	eb 0d                	jmp    801682 <strtol+0xa0>
	else if (base == 0)
  801675:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801679:	75 07                	jne    801682 <strtol+0xa0>
		base = 10;
  80167b:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801682:	8b 45 08             	mov    0x8(%ebp),%eax
  801685:	8a 00                	mov    (%eax),%al
  801687:	3c 2f                	cmp    $0x2f,%al
  801689:	7e 19                	jle    8016a4 <strtol+0xc2>
  80168b:	8b 45 08             	mov    0x8(%ebp),%eax
  80168e:	8a 00                	mov    (%eax),%al
  801690:	3c 39                	cmp    $0x39,%al
  801692:	7f 10                	jg     8016a4 <strtol+0xc2>
			dig = *s - '0';
  801694:	8b 45 08             	mov    0x8(%ebp),%eax
  801697:	8a 00                	mov    (%eax),%al
  801699:	0f be c0             	movsbl %al,%eax
  80169c:	83 e8 30             	sub    $0x30,%eax
  80169f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016a2:	eb 42                	jmp    8016e6 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8016a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a7:	8a 00                	mov    (%eax),%al
  8016a9:	3c 60                	cmp    $0x60,%al
  8016ab:	7e 19                	jle    8016c6 <strtol+0xe4>
  8016ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b0:	8a 00                	mov    (%eax),%al
  8016b2:	3c 7a                	cmp    $0x7a,%al
  8016b4:	7f 10                	jg     8016c6 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8016b6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b9:	8a 00                	mov    (%eax),%al
  8016bb:	0f be c0             	movsbl %al,%eax
  8016be:	83 e8 57             	sub    $0x57,%eax
  8016c1:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016c4:	eb 20                	jmp    8016e6 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8016c6:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c9:	8a 00                	mov    (%eax),%al
  8016cb:	3c 40                	cmp    $0x40,%al
  8016cd:	7e 39                	jle    801708 <strtol+0x126>
  8016cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d2:	8a 00                	mov    (%eax),%al
  8016d4:	3c 5a                	cmp    $0x5a,%al
  8016d6:	7f 30                	jg     801708 <strtol+0x126>
			dig = *s - 'A' + 10;
  8016d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8016db:	8a 00                	mov    (%eax),%al
  8016dd:	0f be c0             	movsbl %al,%eax
  8016e0:	83 e8 37             	sub    $0x37,%eax
  8016e3:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  8016e6:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8016e9:	3b 45 10             	cmp    0x10(%ebp),%eax
  8016ec:	7d 19                	jge    801707 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  8016ee:	ff 45 08             	incl   0x8(%ebp)
  8016f1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016f4:	0f af 45 10          	imul   0x10(%ebp),%eax
  8016f8:	89 c2                	mov    %eax,%edx
  8016fa:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8016fd:	01 d0                	add    %edx,%eax
  8016ff:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801702:	e9 7b ff ff ff       	jmp    801682 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801707:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801708:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80170c:	74 08                	je     801716 <strtol+0x134>
		*endptr = (char *) s;
  80170e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801711:	8b 55 08             	mov    0x8(%ebp),%edx
  801714:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801716:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80171a:	74 07                	je     801723 <strtol+0x141>
  80171c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80171f:	f7 d8                	neg    %eax
  801721:	eb 03                	jmp    801726 <strtol+0x144>
  801723:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801726:	c9                   	leave  
  801727:	c3                   	ret    

00801728 <ltostr>:

void
ltostr(long value, char *str)
{
  801728:	55                   	push   %ebp
  801729:	89 e5                	mov    %esp,%ebp
  80172b:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80172e:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801735:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  80173c:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801740:	79 13                	jns    801755 <ltostr+0x2d>
	{
		neg = 1;
  801742:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801749:	8b 45 0c             	mov    0xc(%ebp),%eax
  80174c:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80174f:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  801752:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801755:	8b 45 08             	mov    0x8(%ebp),%eax
  801758:	b9 0a 00 00 00       	mov    $0xa,%ecx
  80175d:	99                   	cltd   
  80175e:	f7 f9                	idiv   %ecx
  801760:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  801763:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801766:	8d 50 01             	lea    0x1(%eax),%edx
  801769:	89 55 f8             	mov    %edx,-0x8(%ebp)
  80176c:	89 c2                	mov    %eax,%edx
  80176e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801771:	01 d0                	add    %edx,%eax
  801773:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801776:	83 c2 30             	add    $0x30,%edx
  801779:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80177b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80177e:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801783:	f7 e9                	imul   %ecx
  801785:	c1 fa 02             	sar    $0x2,%edx
  801788:	89 c8                	mov    %ecx,%eax
  80178a:	c1 f8 1f             	sar    $0x1f,%eax
  80178d:	29 c2                	sub    %eax,%edx
  80178f:	89 d0                	mov    %edx,%eax
  801791:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801794:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801798:	75 bb                	jne    801755 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80179a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8017a1:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017a4:	48                   	dec    %eax
  8017a5:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8017a8:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8017ac:	74 3d                	je     8017eb <ltostr+0xc3>
		start = 1 ;
  8017ae:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8017b5:	eb 34                	jmp    8017eb <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8017b7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017ba:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017bd:	01 d0                	add    %edx,%eax
  8017bf:	8a 00                	mov    (%eax),%al
  8017c1:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8017c4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017c7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017ca:	01 c2                	add    %eax,%edx
  8017cc:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8017cf:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017d2:	01 c8                	add    %ecx,%eax
  8017d4:	8a 00                	mov    (%eax),%al
  8017d6:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8017d8:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8017db:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017de:	01 c2                	add    %eax,%edx
  8017e0:	8a 45 eb             	mov    -0x15(%ebp),%al
  8017e3:	88 02                	mov    %al,(%edx)
		start++ ;
  8017e5:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  8017e8:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  8017eb:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8017ee:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8017f1:	7c c4                	jl     8017b7 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  8017f3:	8b 55 f8             	mov    -0x8(%ebp),%edx
  8017f6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017f9:	01 d0                	add    %edx,%eax
  8017fb:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  8017fe:	90                   	nop
  8017ff:	c9                   	leave  
  801800:	c3                   	ret    

00801801 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801801:	55                   	push   %ebp
  801802:	89 e5                	mov    %esp,%ebp
  801804:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801807:	ff 75 08             	pushl  0x8(%ebp)
  80180a:	e8 c4 f9 ff ff       	call   8011d3 <strlen>
  80180f:	83 c4 04             	add    $0x4,%esp
  801812:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801815:	ff 75 0c             	pushl  0xc(%ebp)
  801818:	e8 b6 f9 ff ff       	call   8011d3 <strlen>
  80181d:	83 c4 04             	add    $0x4,%esp
  801820:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  801823:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  80182a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801831:	eb 17                	jmp    80184a <strcconcat+0x49>
		final[s] = str1[s] ;
  801833:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801836:	8b 45 10             	mov    0x10(%ebp),%eax
  801839:	01 c2                	add    %eax,%edx
  80183b:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80183e:	8b 45 08             	mov    0x8(%ebp),%eax
  801841:	01 c8                	add    %ecx,%eax
  801843:	8a 00                	mov    (%eax),%al
  801845:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801847:	ff 45 fc             	incl   -0x4(%ebp)
  80184a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80184d:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  801850:	7c e1                	jl     801833 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  801852:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801859:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  801860:	eb 1f                	jmp    801881 <strcconcat+0x80>
		final[s++] = str2[i] ;
  801862:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801865:	8d 50 01             	lea    0x1(%eax),%edx
  801868:	89 55 fc             	mov    %edx,-0x4(%ebp)
  80186b:	89 c2                	mov    %eax,%edx
  80186d:	8b 45 10             	mov    0x10(%ebp),%eax
  801870:	01 c2                	add    %eax,%edx
  801872:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801875:	8b 45 0c             	mov    0xc(%ebp),%eax
  801878:	01 c8                	add    %ecx,%eax
  80187a:	8a 00                	mov    (%eax),%al
  80187c:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80187e:	ff 45 f8             	incl   -0x8(%ebp)
  801881:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801884:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801887:	7c d9                	jl     801862 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801889:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80188c:	8b 45 10             	mov    0x10(%ebp),%eax
  80188f:	01 d0                	add    %edx,%eax
  801891:	c6 00 00             	movb   $0x0,(%eax)
}
  801894:	90                   	nop
  801895:	c9                   	leave  
  801896:	c3                   	ret    

00801897 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801897:	55                   	push   %ebp
  801898:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  80189a:	8b 45 14             	mov    0x14(%ebp),%eax
  80189d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8018a3:	8b 45 14             	mov    0x14(%ebp),%eax
  8018a6:	8b 00                	mov    (%eax),%eax
  8018a8:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018af:	8b 45 10             	mov    0x10(%ebp),%eax
  8018b2:	01 d0                	add    %edx,%eax
  8018b4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018ba:	eb 0c                	jmp    8018c8 <strsplit+0x31>
			*string++ = 0;
  8018bc:	8b 45 08             	mov    0x8(%ebp),%eax
  8018bf:	8d 50 01             	lea    0x1(%eax),%edx
  8018c2:	89 55 08             	mov    %edx,0x8(%ebp)
  8018c5:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018c8:	8b 45 08             	mov    0x8(%ebp),%eax
  8018cb:	8a 00                	mov    (%eax),%al
  8018cd:	84 c0                	test   %al,%al
  8018cf:	74 18                	je     8018e9 <strsplit+0x52>
  8018d1:	8b 45 08             	mov    0x8(%ebp),%eax
  8018d4:	8a 00                	mov    (%eax),%al
  8018d6:	0f be c0             	movsbl %al,%eax
  8018d9:	50                   	push   %eax
  8018da:	ff 75 0c             	pushl  0xc(%ebp)
  8018dd:	e8 83 fa ff ff       	call   801365 <strchr>
  8018e2:	83 c4 08             	add    $0x8,%esp
  8018e5:	85 c0                	test   %eax,%eax
  8018e7:	75 d3                	jne    8018bc <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  8018e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8018ec:	8a 00                	mov    (%eax),%al
  8018ee:	84 c0                	test   %al,%al
  8018f0:	74 5a                	je     80194c <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  8018f2:	8b 45 14             	mov    0x14(%ebp),%eax
  8018f5:	8b 00                	mov    (%eax),%eax
  8018f7:	83 f8 0f             	cmp    $0xf,%eax
  8018fa:	75 07                	jne    801903 <strsplit+0x6c>
		{
			return 0;
  8018fc:	b8 00 00 00 00       	mov    $0x0,%eax
  801901:	eb 66                	jmp    801969 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801903:	8b 45 14             	mov    0x14(%ebp),%eax
  801906:	8b 00                	mov    (%eax),%eax
  801908:	8d 48 01             	lea    0x1(%eax),%ecx
  80190b:	8b 55 14             	mov    0x14(%ebp),%edx
  80190e:	89 0a                	mov    %ecx,(%edx)
  801910:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801917:	8b 45 10             	mov    0x10(%ebp),%eax
  80191a:	01 c2                	add    %eax,%edx
  80191c:	8b 45 08             	mov    0x8(%ebp),%eax
  80191f:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801921:	eb 03                	jmp    801926 <strsplit+0x8f>
			string++;
  801923:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801926:	8b 45 08             	mov    0x8(%ebp),%eax
  801929:	8a 00                	mov    (%eax),%al
  80192b:	84 c0                	test   %al,%al
  80192d:	74 8b                	je     8018ba <strsplit+0x23>
  80192f:	8b 45 08             	mov    0x8(%ebp),%eax
  801932:	8a 00                	mov    (%eax),%al
  801934:	0f be c0             	movsbl %al,%eax
  801937:	50                   	push   %eax
  801938:	ff 75 0c             	pushl  0xc(%ebp)
  80193b:	e8 25 fa ff ff       	call   801365 <strchr>
  801940:	83 c4 08             	add    $0x8,%esp
  801943:	85 c0                	test   %eax,%eax
  801945:	74 dc                	je     801923 <strsplit+0x8c>
			string++;
	}
  801947:	e9 6e ff ff ff       	jmp    8018ba <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  80194c:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  80194d:	8b 45 14             	mov    0x14(%ebp),%eax
  801950:	8b 00                	mov    (%eax),%eax
  801952:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801959:	8b 45 10             	mov    0x10(%ebp),%eax
  80195c:	01 d0                	add    %edx,%eax
  80195e:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801964:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801969:	c9                   	leave  
  80196a:	c3                   	ret    

0080196b <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  80196b:	55                   	push   %ebp
  80196c:	89 e5                	mov    %esp,%ebp
  80196e:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801971:	8b 45 08             	mov    0x8(%ebp),%eax
  801974:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801977:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80197e:	eb 4a                	jmp    8019ca <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801980:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801983:	8b 45 08             	mov    0x8(%ebp),%eax
  801986:	01 c2                	add    %eax,%edx
  801988:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80198b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80198e:	01 c8                	add    %ecx,%eax
  801990:	8a 00                	mov    (%eax),%al
  801992:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801994:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801997:	8b 45 0c             	mov    0xc(%ebp),%eax
  80199a:	01 d0                	add    %edx,%eax
  80199c:	8a 00                	mov    (%eax),%al
  80199e:	3c 40                	cmp    $0x40,%al
  8019a0:	7e 25                	jle    8019c7 <str2lower+0x5c>
  8019a2:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019a5:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019a8:	01 d0                	add    %edx,%eax
  8019aa:	8a 00                	mov    (%eax),%al
  8019ac:	3c 5a                	cmp    $0x5a,%al
  8019ae:	7f 17                	jg     8019c7 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8019b0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8019b6:	01 d0                	add    %edx,%eax
  8019b8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019bb:	8b 55 08             	mov    0x8(%ebp),%edx
  8019be:	01 ca                	add    %ecx,%edx
  8019c0:	8a 12                	mov    (%edx),%dl
  8019c2:	83 c2 20             	add    $0x20,%edx
  8019c5:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8019c7:	ff 45 fc             	incl   -0x4(%ebp)
  8019ca:	ff 75 0c             	pushl  0xc(%ebp)
  8019cd:	e8 01 f8 ff ff       	call   8011d3 <strlen>
  8019d2:	83 c4 04             	add    $0x4,%esp
  8019d5:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8019d8:	7f a6                	jg     801980 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8019da:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8019dd:	c9                   	leave  
  8019de:	c3                   	ret    

008019df <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8019df:	55                   	push   %ebp
  8019e0:	89 e5                	mov    %esp,%ebp
  8019e2:	57                   	push   %edi
  8019e3:	56                   	push   %esi
  8019e4:	53                   	push   %ebx
  8019e5:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  8019e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8019eb:	8b 55 0c             	mov    0xc(%ebp),%edx
  8019ee:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8019f1:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8019f4:	8b 7d 18             	mov    0x18(%ebp),%edi
  8019f7:	8b 75 1c             	mov    0x1c(%ebp),%esi
  8019fa:	cd 30                	int    $0x30
  8019fc:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  8019ff:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801a02:	83 c4 10             	add    $0x10,%esp
  801a05:	5b                   	pop    %ebx
  801a06:	5e                   	pop    %esi
  801a07:	5f                   	pop    %edi
  801a08:	5d                   	pop    %ebp
  801a09:	c3                   	ret    

00801a0a <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801a0a:	55                   	push   %ebp
  801a0b:	89 e5                	mov    %esp,%ebp
  801a0d:	83 ec 04             	sub    $0x4,%esp
  801a10:	8b 45 10             	mov    0x10(%ebp),%eax
  801a13:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801a16:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a19:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801a1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801a20:	6a 00                	push   $0x0
  801a22:	51                   	push   %ecx
  801a23:	52                   	push   %edx
  801a24:	ff 75 0c             	pushl  0xc(%ebp)
  801a27:	50                   	push   %eax
  801a28:	6a 00                	push   $0x0
  801a2a:	e8 b0 ff ff ff       	call   8019df <syscall>
  801a2f:	83 c4 18             	add    $0x18,%esp
}
  801a32:	90                   	nop
  801a33:	c9                   	leave  
  801a34:	c3                   	ret    

00801a35 <sys_cgetc>:

int
sys_cgetc(void)
{
  801a35:	55                   	push   %ebp
  801a36:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801a38:	6a 00                	push   $0x0
  801a3a:	6a 00                	push   $0x0
  801a3c:	6a 00                	push   $0x0
  801a3e:	6a 00                	push   $0x0
  801a40:	6a 00                	push   $0x0
  801a42:	6a 02                	push   $0x2
  801a44:	e8 96 ff ff ff       	call   8019df <syscall>
  801a49:	83 c4 18             	add    $0x18,%esp
}
  801a4c:	c9                   	leave  
  801a4d:	c3                   	ret    

00801a4e <sys_lock_cons>:

void sys_lock_cons(void)
{
  801a4e:	55                   	push   %ebp
  801a4f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801a51:	6a 00                	push   $0x0
  801a53:	6a 00                	push   $0x0
  801a55:	6a 00                	push   $0x0
  801a57:	6a 00                	push   $0x0
  801a59:	6a 00                	push   $0x0
  801a5b:	6a 03                	push   $0x3
  801a5d:	e8 7d ff ff ff       	call   8019df <syscall>
  801a62:	83 c4 18             	add    $0x18,%esp
}
  801a65:	90                   	nop
  801a66:	c9                   	leave  
  801a67:	c3                   	ret    

00801a68 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801a68:	55                   	push   %ebp
  801a69:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801a6b:	6a 00                	push   $0x0
  801a6d:	6a 00                	push   $0x0
  801a6f:	6a 00                	push   $0x0
  801a71:	6a 00                	push   $0x0
  801a73:	6a 00                	push   $0x0
  801a75:	6a 04                	push   $0x4
  801a77:	e8 63 ff ff ff       	call   8019df <syscall>
  801a7c:	83 c4 18             	add    $0x18,%esp
}
  801a7f:	90                   	nop
  801a80:	c9                   	leave  
  801a81:	c3                   	ret    

00801a82 <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801a82:	55                   	push   %ebp
  801a83:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801a85:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a88:	8b 45 08             	mov    0x8(%ebp),%eax
  801a8b:	6a 00                	push   $0x0
  801a8d:	6a 00                	push   $0x0
  801a8f:	6a 00                	push   $0x0
  801a91:	52                   	push   %edx
  801a92:	50                   	push   %eax
  801a93:	6a 08                	push   $0x8
  801a95:	e8 45 ff ff ff       	call   8019df <syscall>
  801a9a:	83 c4 18             	add    $0x18,%esp
}
  801a9d:	c9                   	leave  
  801a9e:	c3                   	ret    

00801a9f <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801a9f:	55                   	push   %ebp
  801aa0:	89 e5                	mov    %esp,%ebp
  801aa2:	56                   	push   %esi
  801aa3:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801aa4:	8b 75 18             	mov    0x18(%ebp),%esi
  801aa7:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801aaa:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801aad:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ab0:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab3:	56                   	push   %esi
  801ab4:	53                   	push   %ebx
  801ab5:	51                   	push   %ecx
  801ab6:	52                   	push   %edx
  801ab7:	50                   	push   %eax
  801ab8:	6a 09                	push   $0x9
  801aba:	e8 20 ff ff ff       	call   8019df <syscall>
  801abf:	83 c4 18             	add    $0x18,%esp
}
  801ac2:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801ac5:	5b                   	pop    %ebx
  801ac6:	5e                   	pop    %esi
  801ac7:	5d                   	pop    %ebp
  801ac8:	c3                   	ret    

00801ac9 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801ac9:	55                   	push   %ebp
  801aca:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801acc:	6a 00                	push   $0x0
  801ace:	6a 00                	push   $0x0
  801ad0:	6a 00                	push   $0x0
  801ad2:	6a 00                	push   $0x0
  801ad4:	ff 75 08             	pushl  0x8(%ebp)
  801ad7:	6a 0a                	push   $0xa
  801ad9:	e8 01 ff ff ff       	call   8019df <syscall>
  801ade:	83 c4 18             	add    $0x18,%esp
}
  801ae1:	c9                   	leave  
  801ae2:	c3                   	ret    

00801ae3 <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801ae3:	55                   	push   %ebp
  801ae4:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801ae6:	6a 00                	push   $0x0
  801ae8:	6a 00                	push   $0x0
  801aea:	6a 00                	push   $0x0
  801aec:	ff 75 0c             	pushl  0xc(%ebp)
  801aef:	ff 75 08             	pushl  0x8(%ebp)
  801af2:	6a 0b                	push   $0xb
  801af4:	e8 e6 fe ff ff       	call   8019df <syscall>
  801af9:	83 c4 18             	add    $0x18,%esp
}
  801afc:	c9                   	leave  
  801afd:	c3                   	ret    

00801afe <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801afe:	55                   	push   %ebp
  801aff:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801b01:	6a 00                	push   $0x0
  801b03:	6a 00                	push   $0x0
  801b05:	6a 00                	push   $0x0
  801b07:	6a 00                	push   $0x0
  801b09:	6a 00                	push   $0x0
  801b0b:	6a 0c                	push   $0xc
  801b0d:	e8 cd fe ff ff       	call   8019df <syscall>
  801b12:	83 c4 18             	add    $0x18,%esp
}
  801b15:	c9                   	leave  
  801b16:	c3                   	ret    

00801b17 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801b17:	55                   	push   %ebp
  801b18:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801b1a:	6a 00                	push   $0x0
  801b1c:	6a 00                	push   $0x0
  801b1e:	6a 00                	push   $0x0
  801b20:	6a 00                	push   $0x0
  801b22:	6a 00                	push   $0x0
  801b24:	6a 0d                	push   $0xd
  801b26:	e8 b4 fe ff ff       	call   8019df <syscall>
  801b2b:	83 c4 18             	add    $0x18,%esp
}
  801b2e:	c9                   	leave  
  801b2f:	c3                   	ret    

00801b30 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801b30:	55                   	push   %ebp
  801b31:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801b33:	6a 00                	push   $0x0
  801b35:	6a 00                	push   $0x0
  801b37:	6a 00                	push   $0x0
  801b39:	6a 00                	push   $0x0
  801b3b:	6a 00                	push   $0x0
  801b3d:	6a 0e                	push   $0xe
  801b3f:	e8 9b fe ff ff       	call   8019df <syscall>
  801b44:	83 c4 18             	add    $0x18,%esp
}
  801b47:	c9                   	leave  
  801b48:	c3                   	ret    

00801b49 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801b49:	55                   	push   %ebp
  801b4a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801b4c:	6a 00                	push   $0x0
  801b4e:	6a 00                	push   $0x0
  801b50:	6a 00                	push   $0x0
  801b52:	6a 00                	push   $0x0
  801b54:	6a 00                	push   $0x0
  801b56:	6a 0f                	push   $0xf
  801b58:	e8 82 fe ff ff       	call   8019df <syscall>
  801b5d:	83 c4 18             	add    $0x18,%esp
}
  801b60:	c9                   	leave  
  801b61:	c3                   	ret    

00801b62 <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801b62:	55                   	push   %ebp
  801b63:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801b65:	6a 00                	push   $0x0
  801b67:	6a 00                	push   $0x0
  801b69:	6a 00                	push   $0x0
  801b6b:	6a 00                	push   $0x0
  801b6d:	ff 75 08             	pushl  0x8(%ebp)
  801b70:	6a 10                	push   $0x10
  801b72:	e8 68 fe ff ff       	call   8019df <syscall>
  801b77:	83 c4 18             	add    $0x18,%esp
}
  801b7a:	c9                   	leave  
  801b7b:	c3                   	ret    

00801b7c <sys_scarce_memory>:

void sys_scarce_memory()
{
  801b7c:	55                   	push   %ebp
  801b7d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801b7f:	6a 00                	push   $0x0
  801b81:	6a 00                	push   $0x0
  801b83:	6a 00                	push   $0x0
  801b85:	6a 00                	push   $0x0
  801b87:	6a 00                	push   $0x0
  801b89:	6a 11                	push   $0x11
  801b8b:	e8 4f fe ff ff       	call   8019df <syscall>
  801b90:	83 c4 18             	add    $0x18,%esp
}
  801b93:	90                   	nop
  801b94:	c9                   	leave  
  801b95:	c3                   	ret    

00801b96 <sys_cputc>:

void
sys_cputc(const char c)
{
  801b96:	55                   	push   %ebp
  801b97:	89 e5                	mov    %esp,%ebp
  801b99:	83 ec 04             	sub    $0x4,%esp
  801b9c:	8b 45 08             	mov    0x8(%ebp),%eax
  801b9f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801ba2:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801ba6:	6a 00                	push   $0x0
  801ba8:	6a 00                	push   $0x0
  801baa:	6a 00                	push   $0x0
  801bac:	6a 00                	push   $0x0
  801bae:	50                   	push   %eax
  801baf:	6a 01                	push   $0x1
  801bb1:	e8 29 fe ff ff       	call   8019df <syscall>
  801bb6:	83 c4 18             	add    $0x18,%esp
}
  801bb9:	90                   	nop
  801bba:	c9                   	leave  
  801bbb:	c3                   	ret    

00801bbc <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801bbc:	55                   	push   %ebp
  801bbd:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801bbf:	6a 00                	push   $0x0
  801bc1:	6a 00                	push   $0x0
  801bc3:	6a 00                	push   $0x0
  801bc5:	6a 00                	push   $0x0
  801bc7:	6a 00                	push   $0x0
  801bc9:	6a 14                	push   $0x14
  801bcb:	e8 0f fe ff ff       	call   8019df <syscall>
  801bd0:	83 c4 18             	add    $0x18,%esp
}
  801bd3:	90                   	nop
  801bd4:	c9                   	leave  
  801bd5:	c3                   	ret    

00801bd6 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801bd6:	55                   	push   %ebp
  801bd7:	89 e5                	mov    %esp,%ebp
  801bd9:	83 ec 04             	sub    $0x4,%esp
  801bdc:	8b 45 10             	mov    0x10(%ebp),%eax
  801bdf:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801be2:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801be5:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801be9:	8b 45 08             	mov    0x8(%ebp),%eax
  801bec:	6a 00                	push   $0x0
  801bee:	51                   	push   %ecx
  801bef:	52                   	push   %edx
  801bf0:	ff 75 0c             	pushl  0xc(%ebp)
  801bf3:	50                   	push   %eax
  801bf4:	6a 15                	push   $0x15
  801bf6:	e8 e4 fd ff ff       	call   8019df <syscall>
  801bfb:	83 c4 18             	add    $0x18,%esp
}
  801bfe:	c9                   	leave  
  801bff:	c3                   	ret    

00801c00 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801c00:	55                   	push   %ebp
  801c01:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801c03:	8b 55 10             	mov    0x10(%ebp),%edx
  801c06:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c09:	6a 00                	push   $0x0
  801c0b:	6a 00                	push   $0x0
  801c0d:	52                   	push   %edx
  801c0e:	50                   	push   %eax
  801c0f:	ff 75 08             	pushl  0x8(%ebp)
  801c12:	6a 16                	push   $0x16
  801c14:	e8 c6 fd ff ff       	call   8019df <syscall>
  801c19:	83 c4 18             	add    $0x18,%esp
}
  801c1c:	c9                   	leave  
  801c1d:	c3                   	ret    

00801c1e <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801c1e:	55                   	push   %ebp
  801c1f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801c21:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c24:	8b 45 08             	mov    0x8(%ebp),%eax
  801c27:	6a 00                	push   $0x0
  801c29:	6a 00                	push   $0x0
  801c2b:	6a 00                	push   $0x0
  801c2d:	52                   	push   %edx
  801c2e:	50                   	push   %eax
  801c2f:	6a 17                	push   $0x17
  801c31:	e8 a9 fd ff ff       	call   8019df <syscall>
  801c36:	83 c4 18             	add    $0x18,%esp
}
  801c39:	c9                   	leave  
  801c3a:	c3                   	ret    

00801c3b <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801c3b:	55                   	push   %ebp
  801c3c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801c3e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c41:	8b 45 08             	mov    0x8(%ebp),%eax
  801c44:	6a 00                	push   $0x0
  801c46:	6a 00                	push   $0x0
  801c48:	6a 00                	push   $0x0
  801c4a:	52                   	push   %edx
  801c4b:	50                   	push   %eax
  801c4c:	6a 18                	push   $0x18
  801c4e:	e8 8c fd ff ff       	call   8019df <syscall>
  801c53:	83 c4 18             	add    $0x18,%esp
}
  801c56:	c9                   	leave  
  801c57:	c3                   	ret    

00801c58 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801c58:	55                   	push   %ebp
  801c59:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801c5b:	8b 45 08             	mov    0x8(%ebp),%eax
  801c5e:	6a 00                	push   $0x0
  801c60:	ff 75 14             	pushl  0x14(%ebp)
  801c63:	ff 75 10             	pushl  0x10(%ebp)
  801c66:	ff 75 0c             	pushl  0xc(%ebp)
  801c69:	50                   	push   %eax
  801c6a:	6a 19                	push   $0x19
  801c6c:	e8 6e fd ff ff       	call   8019df <syscall>
  801c71:	83 c4 18             	add    $0x18,%esp
}
  801c74:	c9                   	leave  
  801c75:	c3                   	ret    

00801c76 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801c76:	55                   	push   %ebp
  801c77:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801c79:	8b 45 08             	mov    0x8(%ebp),%eax
  801c7c:	6a 00                	push   $0x0
  801c7e:	6a 00                	push   $0x0
  801c80:	6a 00                	push   $0x0
  801c82:	6a 00                	push   $0x0
  801c84:	50                   	push   %eax
  801c85:	6a 1a                	push   $0x1a
  801c87:	e8 53 fd ff ff       	call   8019df <syscall>
  801c8c:	83 c4 18             	add    $0x18,%esp
}
  801c8f:	90                   	nop
  801c90:	c9                   	leave  
  801c91:	c3                   	ret    

00801c92 <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801c92:	55                   	push   %ebp
  801c93:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801c95:	8b 45 08             	mov    0x8(%ebp),%eax
  801c98:	6a 00                	push   $0x0
  801c9a:	6a 00                	push   $0x0
  801c9c:	6a 00                	push   $0x0
  801c9e:	6a 00                	push   $0x0
  801ca0:	50                   	push   %eax
  801ca1:	6a 1b                	push   $0x1b
  801ca3:	e8 37 fd ff ff       	call   8019df <syscall>
  801ca8:	83 c4 18             	add    $0x18,%esp
}
  801cab:	c9                   	leave  
  801cac:	c3                   	ret    

00801cad <sys_getenvid>:

int32 sys_getenvid(void)
{
  801cad:	55                   	push   %ebp
  801cae:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801cb0:	6a 00                	push   $0x0
  801cb2:	6a 00                	push   $0x0
  801cb4:	6a 00                	push   $0x0
  801cb6:	6a 00                	push   $0x0
  801cb8:	6a 00                	push   $0x0
  801cba:	6a 05                	push   $0x5
  801cbc:	e8 1e fd ff ff       	call   8019df <syscall>
  801cc1:	83 c4 18             	add    $0x18,%esp
}
  801cc4:	c9                   	leave  
  801cc5:	c3                   	ret    

00801cc6 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801cc6:	55                   	push   %ebp
  801cc7:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801cc9:	6a 00                	push   $0x0
  801ccb:	6a 00                	push   $0x0
  801ccd:	6a 00                	push   $0x0
  801ccf:	6a 00                	push   $0x0
  801cd1:	6a 00                	push   $0x0
  801cd3:	6a 06                	push   $0x6
  801cd5:	e8 05 fd ff ff       	call   8019df <syscall>
  801cda:	83 c4 18             	add    $0x18,%esp
}
  801cdd:	c9                   	leave  
  801cde:	c3                   	ret    

00801cdf <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801cdf:	55                   	push   %ebp
  801ce0:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801ce2:	6a 00                	push   $0x0
  801ce4:	6a 00                	push   $0x0
  801ce6:	6a 00                	push   $0x0
  801ce8:	6a 00                	push   $0x0
  801cea:	6a 00                	push   $0x0
  801cec:	6a 07                	push   $0x7
  801cee:	e8 ec fc ff ff       	call   8019df <syscall>
  801cf3:	83 c4 18             	add    $0x18,%esp
}
  801cf6:	c9                   	leave  
  801cf7:	c3                   	ret    

00801cf8 <sys_exit_env>:


void sys_exit_env(void)
{
  801cf8:	55                   	push   %ebp
  801cf9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801cfb:	6a 00                	push   $0x0
  801cfd:	6a 00                	push   $0x0
  801cff:	6a 00                	push   $0x0
  801d01:	6a 00                	push   $0x0
  801d03:	6a 00                	push   $0x0
  801d05:	6a 1c                	push   $0x1c
  801d07:	e8 d3 fc ff ff       	call   8019df <syscall>
  801d0c:	83 c4 18             	add    $0x18,%esp
}
  801d0f:	90                   	nop
  801d10:	c9                   	leave  
  801d11:	c3                   	ret    

00801d12 <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801d12:	55                   	push   %ebp
  801d13:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801d15:	6a 00                	push   $0x0
  801d17:	6a 00                	push   $0x0
  801d19:	ff 75 10             	pushl  0x10(%ebp)
  801d1c:	ff 75 0c             	pushl  0xc(%ebp)
  801d1f:	ff 75 08             	pushl  0x8(%ebp)
  801d22:	6a 13                	push   $0x13
  801d24:	e8 b6 fc ff ff       	call   8019df <syscall>
  801d29:	83 c4 18             	add    $0x18,%esp
	return ;
  801d2c:	90                   	nop
}
  801d2d:	c9                   	leave  
  801d2e:	c3                   	ret    

00801d2f <sys_rcr2>:
uint32 sys_rcr2()
{
  801d2f:	55                   	push   %ebp
  801d30:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801d32:	6a 00                	push   $0x0
  801d34:	6a 00                	push   $0x0
  801d36:	6a 00                	push   $0x0
  801d38:	6a 00                	push   $0x0
  801d3a:	6a 00                	push   $0x0
  801d3c:	6a 1e                	push   $0x1e
  801d3e:	e8 9c fc ff ff       	call   8019df <syscall>
  801d43:	83 c4 18             	add    $0x18,%esp
}
  801d46:	c9                   	leave  
  801d47:	c3                   	ret    

00801d48 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801d48:	55                   	push   %ebp
  801d49:	89 e5                	mov    %esp,%ebp
  801d4b:	83 ec 04             	sub    $0x4,%esp
  801d4e:	8b 45 08             	mov    0x8(%ebp),%eax
  801d51:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801d54:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801d58:	6a 00                	push   $0x0
  801d5a:	6a 00                	push   $0x0
  801d5c:	6a 00                	push   $0x0
  801d5e:	6a 00                	push   $0x0
  801d60:	50                   	push   %eax
  801d61:	6a 1f                	push   $0x1f
  801d63:	e8 77 fc ff ff       	call   8019df <syscall>
  801d68:	83 c4 18             	add    $0x18,%esp
	return ;
  801d6b:	90                   	nop
}
  801d6c:	c9                   	leave  
  801d6d:	c3                   	ret    

00801d6e <rsttst>:
void rsttst()
{
  801d6e:	55                   	push   %ebp
  801d6f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801d71:	6a 00                	push   $0x0
  801d73:	6a 00                	push   $0x0
  801d75:	6a 00                	push   $0x0
  801d77:	6a 00                	push   $0x0
  801d79:	6a 00                	push   $0x0
  801d7b:	6a 21                	push   $0x21
  801d7d:	e8 5d fc ff ff       	call   8019df <syscall>
  801d82:	83 c4 18             	add    $0x18,%esp
	return ;
  801d85:	90                   	nop
}
  801d86:	c9                   	leave  
  801d87:	c3                   	ret    

00801d88 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801d88:	55                   	push   %ebp
  801d89:	89 e5                	mov    %esp,%ebp
  801d8b:	83 ec 04             	sub    $0x4,%esp
  801d8e:	8b 45 14             	mov    0x14(%ebp),%eax
  801d91:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801d94:	8b 55 18             	mov    0x18(%ebp),%edx
  801d97:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801d9b:	52                   	push   %edx
  801d9c:	50                   	push   %eax
  801d9d:	ff 75 10             	pushl  0x10(%ebp)
  801da0:	ff 75 0c             	pushl  0xc(%ebp)
  801da3:	ff 75 08             	pushl  0x8(%ebp)
  801da6:	6a 20                	push   $0x20
  801da8:	e8 32 fc ff ff       	call   8019df <syscall>
  801dad:	83 c4 18             	add    $0x18,%esp
	return ;
  801db0:	90                   	nop
}
  801db1:	c9                   	leave  
  801db2:	c3                   	ret    

00801db3 <chktst>:
void chktst(uint32 n)
{
  801db3:	55                   	push   %ebp
  801db4:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801db6:	6a 00                	push   $0x0
  801db8:	6a 00                	push   $0x0
  801dba:	6a 00                	push   $0x0
  801dbc:	6a 00                	push   $0x0
  801dbe:	ff 75 08             	pushl  0x8(%ebp)
  801dc1:	6a 22                	push   $0x22
  801dc3:	e8 17 fc ff ff       	call   8019df <syscall>
  801dc8:	83 c4 18             	add    $0x18,%esp
	return ;
  801dcb:	90                   	nop
}
  801dcc:	c9                   	leave  
  801dcd:	c3                   	ret    

00801dce <inctst>:

void inctst()
{
  801dce:	55                   	push   %ebp
  801dcf:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801dd1:	6a 00                	push   $0x0
  801dd3:	6a 00                	push   $0x0
  801dd5:	6a 00                	push   $0x0
  801dd7:	6a 00                	push   $0x0
  801dd9:	6a 00                	push   $0x0
  801ddb:	6a 23                	push   $0x23
  801ddd:	e8 fd fb ff ff       	call   8019df <syscall>
  801de2:	83 c4 18             	add    $0x18,%esp
	return ;
  801de5:	90                   	nop
}
  801de6:	c9                   	leave  
  801de7:	c3                   	ret    

00801de8 <gettst>:
uint32 gettst()
{
  801de8:	55                   	push   %ebp
  801de9:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801deb:	6a 00                	push   $0x0
  801ded:	6a 00                	push   $0x0
  801def:	6a 00                	push   $0x0
  801df1:	6a 00                	push   $0x0
  801df3:	6a 00                	push   $0x0
  801df5:	6a 24                	push   $0x24
  801df7:	e8 e3 fb ff ff       	call   8019df <syscall>
  801dfc:	83 c4 18             	add    $0x18,%esp
}
  801dff:	c9                   	leave  
  801e00:	c3                   	ret    

00801e01 <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801e01:	55                   	push   %ebp
  801e02:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801e04:	6a 00                	push   $0x0
  801e06:	6a 00                	push   $0x0
  801e08:	6a 00                	push   $0x0
  801e0a:	6a 00                	push   $0x0
  801e0c:	6a 00                	push   $0x0
  801e0e:	6a 25                	push   $0x25
  801e10:	e8 ca fb ff ff       	call   8019df <syscall>
  801e15:	83 c4 18             	add    $0x18,%esp
  801e18:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	return uheapPlaceStrategy ;
  801e1d:	a1 b8 30 98 00       	mov    0x9830b8,%eax
}
  801e22:	c9                   	leave  
  801e23:	c3                   	ret    

00801e24 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801e24:	55                   	push   %ebp
  801e25:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801e27:	8b 45 08             	mov    0x8(%ebp),%eax
  801e2a:	a3 b8 30 98 00       	mov    %eax,0x9830b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801e2f:	6a 00                	push   $0x0
  801e31:	6a 00                	push   $0x0
  801e33:	6a 00                	push   $0x0
  801e35:	6a 00                	push   $0x0
  801e37:	ff 75 08             	pushl  0x8(%ebp)
  801e3a:	6a 26                	push   $0x26
  801e3c:	e8 9e fb ff ff       	call   8019df <syscall>
  801e41:	83 c4 18             	add    $0x18,%esp
	return ;
  801e44:	90                   	nop
}
  801e45:	c9                   	leave  
  801e46:	c3                   	ret    

00801e47 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801e47:	55                   	push   %ebp
  801e48:	89 e5                	mov    %esp,%ebp
  801e4a:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801e4b:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e4e:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e51:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e54:	8b 45 08             	mov    0x8(%ebp),%eax
  801e57:	6a 00                	push   $0x0
  801e59:	53                   	push   %ebx
  801e5a:	51                   	push   %ecx
  801e5b:	52                   	push   %edx
  801e5c:	50                   	push   %eax
  801e5d:	6a 27                	push   $0x27
  801e5f:	e8 7b fb ff ff       	call   8019df <syscall>
  801e64:	83 c4 18             	add    $0x18,%esp
}
  801e67:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801e6a:	c9                   	leave  
  801e6b:	c3                   	ret    

00801e6c <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801e6c:	55                   	push   %ebp
  801e6d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801e6f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e72:	8b 45 08             	mov    0x8(%ebp),%eax
  801e75:	6a 00                	push   $0x0
  801e77:	6a 00                	push   $0x0
  801e79:	6a 00                	push   $0x0
  801e7b:	52                   	push   %edx
  801e7c:	50                   	push   %eax
  801e7d:	6a 28                	push   $0x28
  801e7f:	e8 5b fb ff ff       	call   8019df <syscall>
  801e84:	83 c4 18             	add    $0x18,%esp
}
  801e87:	c9                   	leave  
  801e88:	c3                   	ret    

00801e89 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801e89:	55                   	push   %ebp
  801e8a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801e8c:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801e8f:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e92:	8b 45 08             	mov    0x8(%ebp),%eax
  801e95:	6a 00                	push   $0x0
  801e97:	51                   	push   %ecx
  801e98:	ff 75 10             	pushl  0x10(%ebp)
  801e9b:	52                   	push   %edx
  801e9c:	50                   	push   %eax
  801e9d:	6a 29                	push   $0x29
  801e9f:	e8 3b fb ff ff       	call   8019df <syscall>
  801ea4:	83 c4 18             	add    $0x18,%esp
}
  801ea7:	c9                   	leave  
  801ea8:	c3                   	ret    

00801ea9 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801ea9:	55                   	push   %ebp
  801eaa:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801eac:	6a 00                	push   $0x0
  801eae:	6a 00                	push   $0x0
  801eb0:	ff 75 10             	pushl  0x10(%ebp)
  801eb3:	ff 75 0c             	pushl  0xc(%ebp)
  801eb6:	ff 75 08             	pushl  0x8(%ebp)
  801eb9:	6a 12                	push   $0x12
  801ebb:	e8 1f fb ff ff       	call   8019df <syscall>
  801ec0:	83 c4 18             	add    $0x18,%esp
	return ;
  801ec3:	90                   	nop
}
  801ec4:	c9                   	leave  
  801ec5:	c3                   	ret    

00801ec6 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801ec6:	55                   	push   %ebp
  801ec7:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801ec9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ecc:	8b 45 08             	mov    0x8(%ebp),%eax
  801ecf:	6a 00                	push   $0x0
  801ed1:	6a 00                	push   $0x0
  801ed3:	6a 00                	push   $0x0
  801ed5:	52                   	push   %edx
  801ed6:	50                   	push   %eax
  801ed7:	6a 2a                	push   $0x2a
  801ed9:	e8 01 fb ff ff       	call   8019df <syscall>
  801ede:	83 c4 18             	add    $0x18,%esp
	return;
  801ee1:	90                   	nop
}
  801ee2:	c9                   	leave  
  801ee3:	c3                   	ret    

00801ee4 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801ee4:	55                   	push   %ebp
  801ee5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801ee7:	6a 00                	push   $0x0
  801ee9:	6a 00                	push   $0x0
  801eeb:	6a 00                	push   $0x0
  801eed:	6a 00                	push   $0x0
  801eef:	6a 00                	push   $0x0
  801ef1:	6a 2b                	push   $0x2b
  801ef3:	e8 e7 fa ff ff       	call   8019df <syscall>
  801ef8:	83 c4 18             	add    $0x18,%esp
}
  801efb:	c9                   	leave  
  801efc:	c3                   	ret    

00801efd <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801efd:	55                   	push   %ebp
  801efe:	89 e5                	mov    %esp,%ebp
  801f00:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801f03:	83 ec 04             	sub    $0x4,%esp
  801f06:	68 88 2a 80 00       	push   $0x802a88
  801f0b:	68 0a 01 00 00       	push   $0x10a
  801f10:	68 98 2a 80 00       	push   $0x802a98
  801f15:	e8 12 e9 ff ff       	call   80082c <_panic>

00801f1a <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801f1a:	55                   	push   %ebp
  801f1b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801f1d:	6a 00                	push   $0x0
  801f1f:	6a 00                	push   $0x0
  801f21:	6a 00                	push   $0x0
  801f23:	ff 75 0c             	pushl  0xc(%ebp)
  801f26:	ff 75 08             	pushl  0x8(%ebp)
  801f29:	6a 33                	push   $0x33
  801f2b:	e8 af fa ff ff       	call   8019df <syscall>
  801f30:	83 c4 18             	add    $0x18,%esp
	return;
  801f33:	90                   	nop
}
  801f34:	c9                   	leave  
  801f35:	c3                   	ret    

00801f36 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801f36:	55                   	push   %ebp
  801f37:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801f39:	6a 00                	push   $0x0
  801f3b:	6a 00                	push   $0x0
  801f3d:	6a 00                	push   $0x0
  801f3f:	ff 75 0c             	pushl  0xc(%ebp)
  801f42:	ff 75 08             	pushl  0x8(%ebp)
  801f45:	6a 34                	push   $0x34
  801f47:	e8 93 fa ff ff       	call   8019df <syscall>
  801f4c:	83 c4 18             	add    $0x18,%esp
	return ;
  801f4f:	90                   	nop
}
  801f50:	c9                   	leave  
  801f51:	c3                   	ret    
  801f52:	66 90                	xchg   %ax,%ax

00801f54 <__udivdi3>:
  801f54:	55                   	push   %ebp
  801f55:	57                   	push   %edi
  801f56:	56                   	push   %esi
  801f57:	53                   	push   %ebx
  801f58:	83 ec 1c             	sub    $0x1c,%esp
  801f5b:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801f5f:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801f63:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801f67:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801f6b:	89 ca                	mov    %ecx,%edx
  801f6d:	89 f8                	mov    %edi,%eax
  801f6f:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801f73:	85 f6                	test   %esi,%esi
  801f75:	75 2d                	jne    801fa4 <__udivdi3+0x50>
  801f77:	39 cf                	cmp    %ecx,%edi
  801f79:	77 65                	ja     801fe0 <__udivdi3+0x8c>
  801f7b:	89 fd                	mov    %edi,%ebp
  801f7d:	85 ff                	test   %edi,%edi
  801f7f:	75 0b                	jne    801f8c <__udivdi3+0x38>
  801f81:	b8 01 00 00 00       	mov    $0x1,%eax
  801f86:	31 d2                	xor    %edx,%edx
  801f88:	f7 f7                	div    %edi
  801f8a:	89 c5                	mov    %eax,%ebp
  801f8c:	31 d2                	xor    %edx,%edx
  801f8e:	89 c8                	mov    %ecx,%eax
  801f90:	f7 f5                	div    %ebp
  801f92:	89 c1                	mov    %eax,%ecx
  801f94:	89 d8                	mov    %ebx,%eax
  801f96:	f7 f5                	div    %ebp
  801f98:	89 cf                	mov    %ecx,%edi
  801f9a:	89 fa                	mov    %edi,%edx
  801f9c:	83 c4 1c             	add    $0x1c,%esp
  801f9f:	5b                   	pop    %ebx
  801fa0:	5e                   	pop    %esi
  801fa1:	5f                   	pop    %edi
  801fa2:	5d                   	pop    %ebp
  801fa3:	c3                   	ret    
  801fa4:	39 ce                	cmp    %ecx,%esi
  801fa6:	77 28                	ja     801fd0 <__udivdi3+0x7c>
  801fa8:	0f bd fe             	bsr    %esi,%edi
  801fab:	83 f7 1f             	xor    $0x1f,%edi
  801fae:	75 40                	jne    801ff0 <__udivdi3+0x9c>
  801fb0:	39 ce                	cmp    %ecx,%esi
  801fb2:	72 0a                	jb     801fbe <__udivdi3+0x6a>
  801fb4:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801fb8:	0f 87 9e 00 00 00    	ja     80205c <__udivdi3+0x108>
  801fbe:	b8 01 00 00 00       	mov    $0x1,%eax
  801fc3:	89 fa                	mov    %edi,%edx
  801fc5:	83 c4 1c             	add    $0x1c,%esp
  801fc8:	5b                   	pop    %ebx
  801fc9:	5e                   	pop    %esi
  801fca:	5f                   	pop    %edi
  801fcb:	5d                   	pop    %ebp
  801fcc:	c3                   	ret    
  801fcd:	8d 76 00             	lea    0x0(%esi),%esi
  801fd0:	31 ff                	xor    %edi,%edi
  801fd2:	31 c0                	xor    %eax,%eax
  801fd4:	89 fa                	mov    %edi,%edx
  801fd6:	83 c4 1c             	add    $0x1c,%esp
  801fd9:	5b                   	pop    %ebx
  801fda:	5e                   	pop    %esi
  801fdb:	5f                   	pop    %edi
  801fdc:	5d                   	pop    %ebp
  801fdd:	c3                   	ret    
  801fde:	66 90                	xchg   %ax,%ax
  801fe0:	89 d8                	mov    %ebx,%eax
  801fe2:	f7 f7                	div    %edi
  801fe4:	31 ff                	xor    %edi,%edi
  801fe6:	89 fa                	mov    %edi,%edx
  801fe8:	83 c4 1c             	add    $0x1c,%esp
  801feb:	5b                   	pop    %ebx
  801fec:	5e                   	pop    %esi
  801fed:	5f                   	pop    %edi
  801fee:	5d                   	pop    %ebp
  801fef:	c3                   	ret    
  801ff0:	bd 20 00 00 00       	mov    $0x20,%ebp
  801ff5:	89 eb                	mov    %ebp,%ebx
  801ff7:	29 fb                	sub    %edi,%ebx
  801ff9:	89 f9                	mov    %edi,%ecx
  801ffb:	d3 e6                	shl    %cl,%esi
  801ffd:	89 c5                	mov    %eax,%ebp
  801fff:	88 d9                	mov    %bl,%cl
  802001:	d3 ed                	shr    %cl,%ebp
  802003:	89 e9                	mov    %ebp,%ecx
  802005:	09 f1                	or     %esi,%ecx
  802007:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80200b:	89 f9                	mov    %edi,%ecx
  80200d:	d3 e0                	shl    %cl,%eax
  80200f:	89 c5                	mov    %eax,%ebp
  802011:	89 d6                	mov    %edx,%esi
  802013:	88 d9                	mov    %bl,%cl
  802015:	d3 ee                	shr    %cl,%esi
  802017:	89 f9                	mov    %edi,%ecx
  802019:	d3 e2                	shl    %cl,%edx
  80201b:	8b 44 24 08          	mov    0x8(%esp),%eax
  80201f:	88 d9                	mov    %bl,%cl
  802021:	d3 e8                	shr    %cl,%eax
  802023:	09 c2                	or     %eax,%edx
  802025:	89 d0                	mov    %edx,%eax
  802027:	89 f2                	mov    %esi,%edx
  802029:	f7 74 24 0c          	divl   0xc(%esp)
  80202d:	89 d6                	mov    %edx,%esi
  80202f:	89 c3                	mov    %eax,%ebx
  802031:	f7 e5                	mul    %ebp
  802033:	39 d6                	cmp    %edx,%esi
  802035:	72 19                	jb     802050 <__udivdi3+0xfc>
  802037:	74 0b                	je     802044 <__udivdi3+0xf0>
  802039:	89 d8                	mov    %ebx,%eax
  80203b:	31 ff                	xor    %edi,%edi
  80203d:	e9 58 ff ff ff       	jmp    801f9a <__udivdi3+0x46>
  802042:	66 90                	xchg   %ax,%ax
  802044:	8b 54 24 08          	mov    0x8(%esp),%edx
  802048:	89 f9                	mov    %edi,%ecx
  80204a:	d3 e2                	shl    %cl,%edx
  80204c:	39 c2                	cmp    %eax,%edx
  80204e:	73 e9                	jae    802039 <__udivdi3+0xe5>
  802050:	8d 43 ff             	lea    -0x1(%ebx),%eax
  802053:	31 ff                	xor    %edi,%edi
  802055:	e9 40 ff ff ff       	jmp    801f9a <__udivdi3+0x46>
  80205a:	66 90                	xchg   %ax,%ax
  80205c:	31 c0                	xor    %eax,%eax
  80205e:	e9 37 ff ff ff       	jmp    801f9a <__udivdi3+0x46>
  802063:	90                   	nop

00802064 <__umoddi3>:
  802064:	55                   	push   %ebp
  802065:	57                   	push   %edi
  802066:	56                   	push   %esi
  802067:	53                   	push   %ebx
  802068:	83 ec 1c             	sub    $0x1c,%esp
  80206b:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80206f:	8b 74 24 34          	mov    0x34(%esp),%esi
  802073:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802077:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80207b:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80207f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  802083:	89 f3                	mov    %esi,%ebx
  802085:	89 fa                	mov    %edi,%edx
  802087:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80208b:	89 34 24             	mov    %esi,(%esp)
  80208e:	85 c0                	test   %eax,%eax
  802090:	75 1a                	jne    8020ac <__umoddi3+0x48>
  802092:	39 f7                	cmp    %esi,%edi
  802094:	0f 86 a2 00 00 00    	jbe    80213c <__umoddi3+0xd8>
  80209a:	89 c8                	mov    %ecx,%eax
  80209c:	89 f2                	mov    %esi,%edx
  80209e:	f7 f7                	div    %edi
  8020a0:	89 d0                	mov    %edx,%eax
  8020a2:	31 d2                	xor    %edx,%edx
  8020a4:	83 c4 1c             	add    $0x1c,%esp
  8020a7:	5b                   	pop    %ebx
  8020a8:	5e                   	pop    %esi
  8020a9:	5f                   	pop    %edi
  8020aa:	5d                   	pop    %ebp
  8020ab:	c3                   	ret    
  8020ac:	39 f0                	cmp    %esi,%eax
  8020ae:	0f 87 ac 00 00 00    	ja     802160 <__umoddi3+0xfc>
  8020b4:	0f bd e8             	bsr    %eax,%ebp
  8020b7:	83 f5 1f             	xor    $0x1f,%ebp
  8020ba:	0f 84 ac 00 00 00    	je     80216c <__umoddi3+0x108>
  8020c0:	bf 20 00 00 00       	mov    $0x20,%edi
  8020c5:	29 ef                	sub    %ebp,%edi
  8020c7:	89 fe                	mov    %edi,%esi
  8020c9:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8020cd:	89 e9                	mov    %ebp,%ecx
  8020cf:	d3 e0                	shl    %cl,%eax
  8020d1:	89 d7                	mov    %edx,%edi
  8020d3:	89 f1                	mov    %esi,%ecx
  8020d5:	d3 ef                	shr    %cl,%edi
  8020d7:	09 c7                	or     %eax,%edi
  8020d9:	89 e9                	mov    %ebp,%ecx
  8020db:	d3 e2                	shl    %cl,%edx
  8020dd:	89 14 24             	mov    %edx,(%esp)
  8020e0:	89 d8                	mov    %ebx,%eax
  8020e2:	d3 e0                	shl    %cl,%eax
  8020e4:	89 c2                	mov    %eax,%edx
  8020e6:	8b 44 24 08          	mov    0x8(%esp),%eax
  8020ea:	d3 e0                	shl    %cl,%eax
  8020ec:	89 44 24 04          	mov    %eax,0x4(%esp)
  8020f0:	8b 44 24 08          	mov    0x8(%esp),%eax
  8020f4:	89 f1                	mov    %esi,%ecx
  8020f6:	d3 e8                	shr    %cl,%eax
  8020f8:	09 d0                	or     %edx,%eax
  8020fa:	d3 eb                	shr    %cl,%ebx
  8020fc:	89 da                	mov    %ebx,%edx
  8020fe:	f7 f7                	div    %edi
  802100:	89 d3                	mov    %edx,%ebx
  802102:	f7 24 24             	mull   (%esp)
  802105:	89 c6                	mov    %eax,%esi
  802107:	89 d1                	mov    %edx,%ecx
  802109:	39 d3                	cmp    %edx,%ebx
  80210b:	0f 82 87 00 00 00    	jb     802198 <__umoddi3+0x134>
  802111:	0f 84 91 00 00 00    	je     8021a8 <__umoddi3+0x144>
  802117:	8b 54 24 04          	mov    0x4(%esp),%edx
  80211b:	29 f2                	sub    %esi,%edx
  80211d:	19 cb                	sbb    %ecx,%ebx
  80211f:	89 d8                	mov    %ebx,%eax
  802121:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802125:	d3 e0                	shl    %cl,%eax
  802127:	89 e9                	mov    %ebp,%ecx
  802129:	d3 ea                	shr    %cl,%edx
  80212b:	09 d0                	or     %edx,%eax
  80212d:	89 e9                	mov    %ebp,%ecx
  80212f:	d3 eb                	shr    %cl,%ebx
  802131:	89 da                	mov    %ebx,%edx
  802133:	83 c4 1c             	add    $0x1c,%esp
  802136:	5b                   	pop    %ebx
  802137:	5e                   	pop    %esi
  802138:	5f                   	pop    %edi
  802139:	5d                   	pop    %ebp
  80213a:	c3                   	ret    
  80213b:	90                   	nop
  80213c:	89 fd                	mov    %edi,%ebp
  80213e:	85 ff                	test   %edi,%edi
  802140:	75 0b                	jne    80214d <__umoddi3+0xe9>
  802142:	b8 01 00 00 00       	mov    $0x1,%eax
  802147:	31 d2                	xor    %edx,%edx
  802149:	f7 f7                	div    %edi
  80214b:	89 c5                	mov    %eax,%ebp
  80214d:	89 f0                	mov    %esi,%eax
  80214f:	31 d2                	xor    %edx,%edx
  802151:	f7 f5                	div    %ebp
  802153:	89 c8                	mov    %ecx,%eax
  802155:	f7 f5                	div    %ebp
  802157:	89 d0                	mov    %edx,%eax
  802159:	e9 44 ff ff ff       	jmp    8020a2 <__umoddi3+0x3e>
  80215e:	66 90                	xchg   %ax,%ax
  802160:	89 c8                	mov    %ecx,%eax
  802162:	89 f2                	mov    %esi,%edx
  802164:	83 c4 1c             	add    $0x1c,%esp
  802167:	5b                   	pop    %ebx
  802168:	5e                   	pop    %esi
  802169:	5f                   	pop    %edi
  80216a:	5d                   	pop    %ebp
  80216b:	c3                   	ret    
  80216c:	3b 04 24             	cmp    (%esp),%eax
  80216f:	72 06                	jb     802177 <__umoddi3+0x113>
  802171:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802175:	77 0f                	ja     802186 <__umoddi3+0x122>
  802177:	89 f2                	mov    %esi,%edx
  802179:	29 f9                	sub    %edi,%ecx
  80217b:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80217f:	89 14 24             	mov    %edx,(%esp)
  802182:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  802186:	8b 44 24 04          	mov    0x4(%esp),%eax
  80218a:	8b 14 24             	mov    (%esp),%edx
  80218d:	83 c4 1c             	add    $0x1c,%esp
  802190:	5b                   	pop    %ebx
  802191:	5e                   	pop    %esi
  802192:	5f                   	pop    %edi
  802193:	5d                   	pop    %ebp
  802194:	c3                   	ret    
  802195:	8d 76 00             	lea    0x0(%esi),%esi
  802198:	2b 04 24             	sub    (%esp),%eax
  80219b:	19 fa                	sbb    %edi,%edx
  80219d:	89 d1                	mov    %edx,%ecx
  80219f:	89 c6                	mov    %eax,%esi
  8021a1:	e9 71 ff ff ff       	jmp    802117 <__umoddi3+0xb3>
  8021a6:	66 90                	xchg   %ax,%ax
  8021a8:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8021ac:	72 ea                	jb     802198 <__umoddi3+0x134>
  8021ae:	89 d9                	mov    %ebx,%ecx
  8021b0:	e9 62 ff ff ff       	jmp    802117 <__umoddi3+0xb3>
