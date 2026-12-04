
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
  800048:	e8 1d 1a 00 00       	call   801a6a <sys_lock_cons>
		{
			cprintf("\n");
  80004d:	83 ec 0c             	sub    $0xc,%esp
  800050:	68 e0 21 80 00       	push   $0x8021e0
  800055:	e8 bc 0a 00 00       	call   800b16 <cprintf>
  80005a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  80005d:	83 ec 0c             	sub    $0xc,%esp
  800060:	68 e2 21 80 00       	push   $0x8021e2
  800065:	e8 ac 0a 00 00       	call   800b16 <cprintf>
  80006a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!   QUICK SORT    !!!\n");
  80006d:	83 ec 0c             	sub    $0xc,%esp
  800070:	68 fb 21 80 00       	push   $0x8021fb
  800075:	e8 9c 0a 00 00       	call   800b16 <cprintf>
  80007a:	83 c4 10             	add    $0x10,%esp
			cprintf("!!!!!!!!!!!!!!!!!!!!!!!\n");
  80007d:	83 ec 0c             	sub    $0xc,%esp
  800080:	68 e2 21 80 00       	push   $0x8021e2
  800085:	e8 8c 0a 00 00       	call   800b16 <cprintf>
  80008a:	83 c4 10             	add    $0x10,%esp
			cprintf("\n");
  80008d:	83 ec 0c             	sub    $0xc,%esp
  800090:	68 e0 21 80 00       	push   $0x8021e0
  800095:	e8 7c 0a 00 00       	call   800b16 <cprintf>
  80009a:	83 c4 10             	add    $0x10,%esp

			cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f4             	pushl  -0xc(%ebp)
  8000a3:	68 14 22 80 00       	push   $0x802214
  8000a8:	e8 69 0a 00 00       	call   800b16 <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp
			cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 38 22 80 00       	push   $0x802238
  8000b8:	e8 59 0a 00 00       	call   800b16 <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
			cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 5a 22 80 00       	push   $0x80225a
  8000c8:	e8 49 0a 00 00       	call   800b16 <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
			cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 68 22 80 00       	push   $0x802268
  8000d8:	e8 39 0a 00 00       	call   800b16 <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
			cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 77 22 80 00       	push   $0x802277
  8000e8:	e8 29 0a 00 00       	call   800b16 <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
			do
			{
				cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 87 22 80 00       	push   $0x802287
  8000f8:	e8 19 0a 00 00       	call   800b16 <cprintf>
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
  800133:	e8 4c 19 00 00       	call   801a84 <sys_unlock_cons>

		//int *Elements = malloc(sizeof(int) * NumOfElements) ;
		int *Elements = __Elements;
  800138:	c7 45 ec 40 31 80 00 	movl   $0x803140,-0x14(%ebp)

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
  8001ad:	e8 b8 18 00 00       	call   801a6a <sys_lock_cons>
		{
			cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001b2:	83 ec 0c             	sub    $0xc,%esp
  8001b5:	68 90 22 80 00       	push   $0x802290
  8001ba:	e8 57 09 00 00       	call   800b16 <cprintf>
  8001bf:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  8001c2:	e8 bd 18 00 00       	call   801a84 <sys_unlock_cons>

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
  8001e4:	68 c4 22 80 00       	push   $0x8022c4
  8001e9:	6a 4f                	push   $0x4f
  8001eb:	68 e6 22 80 00       	push   $0x8022e6
  8001f0:	e8 53 06 00 00       	call   800848 <_panic>
		else
		{
			sys_lock_cons();
  8001f5:	e8 70 18 00 00       	call   801a6a <sys_lock_cons>
			{
				cprintf("===============================================\n") ;
  8001fa:	83 ec 0c             	sub    $0xc,%esp
  8001fd:	68 fc 22 80 00       	push   $0x8022fc
  800202:	e8 0f 09 00 00       	call   800b16 <cprintf>
  800207:	83 c4 10             	add    $0x10,%esp
				cprintf("Congratulations!! The array is sorted correctly\n") ;
  80020a:	83 ec 0c             	sub    $0xc,%esp
  80020d:	68 30 23 80 00       	push   $0x802330
  800212:	e8 ff 08 00 00       	call   800b16 <cprintf>
  800217:	83 c4 10             	add    $0x10,%esp
				cprintf("===============================================\n\n") ;
  80021a:	83 ec 0c             	sub    $0xc,%esp
  80021d:	68 64 23 80 00       	push   $0x802364
  800222:	e8 ef 08 00 00       	call   800b16 <cprintf>
  800227:	83 c4 10             	add    $0x10,%esp
			}
			sys_unlock_cons();
  80022a:	e8 55 18 00 00       	call   801a84 <sys_unlock_cons>

		}

		//free(Elements) ;

		sys_lock_cons();
  80022f:	e8 36 18 00 00       	call   801a6a <sys_lock_cons>
		{
			cprintf("Do you want to repeat (y/n): ") ;
  800234:	83 ec 0c             	sub    $0xc,%esp
  800237:	68 96 23 80 00       	push   $0x802396
  80023c:	e8 d5 08 00 00       	call   800b16 <cprintf>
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
  800272:	e8 0d 18 00 00       	call   801a84 <sys_unlock_cons>

	} while (Chose == 'y');
  800277:	80 7d f3 79          	cmpb   $0x79,-0xd(%ebp)
  80027b:	0f 84 c0 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  800281:	e8 64 1b 00 00       	call   801dea <inctst>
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
  800529:	68 e0 21 80 00       	push   $0x8021e0
  80052e:	e8 e3 05 00 00       	call   800b16 <cprintf>
  800533:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800536:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800539:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800540:	8b 45 08             	mov    0x8(%ebp),%eax
  800543:	01 d0                	add    %edx,%eax
  800545:	8b 00                	mov    (%eax),%eax
  800547:	83 ec 08             	sub    $0x8,%esp
  80054a:	50                   	push   %eax
  80054b:	68 b4 23 80 00       	push   $0x8023b4
  800550:	e8 c1 05 00 00       	call   800b16 <cprintf>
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
  800579:	68 b9 23 80 00       	push   $0x8023b9
  80057e:	e8 93 05 00 00       	call   800b16 <cprintf>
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
  80059d:	e8 10 16 00 00       	call   801bb2 <sys_cputc>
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
  8005ae:	e8 9e 14 00 00       	call   801a51 <sys_cgetc>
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
  8005d7:	e8 06 17 00 00       	call   801ce2 <sys_getenvindex>
  8005dc:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  8005df:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8005e2:	89 d0                	mov    %edx,%eax
  8005e4:	c1 e0 03             	shl    $0x3,%eax
  8005e7:	01 d0                	add    %edx,%eax
  8005e9:	c1 e0 05             	shl    $0x5,%eax
  8005ec:	01 d0                	add    %edx,%eax
  8005ee:	c1 e0 04             	shl    $0x4,%eax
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
  80063c:	0f 84 d4 01 00 00    	je     800816 <libmain+0x24b>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  800642:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  800648:	bb 3b 25 80 00       	mov    $0x80253b,%ebx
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
  800680:	e8 5d 18 00 00       	call   801ee2 <sys_utilities>
  800685:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800688:	e8 dd 13 00 00       	call   801a6a <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80068d:	83 ec 0c             	sub    $0xc,%esp
  800690:	68 d8 23 80 00       	push   $0x8023d8
  800695:	e8 7c 04 00 00       	call   800b16 <cprintf>
  80069a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80069d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006a0:	85 c0                	test   %eax,%eax
  8006a2:	74 58                	je     8006fc <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  8006a4:	e8 57 18 00 00       	call   801f00 <sys_get_optimal_num_faults>
  8006a9:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  8006ac:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  8006b2:	bb 9f 25 80 00       	mov    $0x80259f,%ebx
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
  8006df:	e8 fe 17 00 00       	call   801ee2 <sys_utilities>
  8006e4:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  8006e7:	83 ec 08             	sub    $0x8,%esp
  8006ea:	ff 75 dc             	pushl  -0x24(%ebp)
  8006ed:	68 00 24 80 00       	push   $0x802400
  8006f2:	e8 1f 04 00 00       	call   800b16 <cprintf>
  8006f7:	83 c4 10             	add    $0x10,%esp
  8006fa:	eb 59                	jmp    800755 <libmain+0x18a>
			}
			else
			{
				cprintf("%~	> Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  8006fc:	a1 24 30 80 00       	mov    0x803024,%eax
  800701:	8b 90 08 12 00 00    	mov    0x1208(%eax),%edx
  800707:	a1 24 30 80 00       	mov    0x803024,%eax
  80070c:	8b 80 ec 11 00 00    	mov    0x11ec(%eax),%eax
  800712:	83 ec 04             	sub    $0x4,%esp
  800715:	52                   	push   %edx
  800716:	50                   	push   %eax
  800717:	68 24 24 80 00       	push   $0x802424
  80071c:	e8 f5 03 00 00       	call   800b16 <cprintf>
  800721:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  800724:	a1 24 30 80 00       	mov    0x803024,%eax
  800729:	8b 88 f8 11 00 00    	mov    0x11f8(%eax),%ecx
  80072f:	a1 24 30 80 00       	mov    0x803024,%eax
  800734:	8b 90 f4 11 00 00    	mov    0x11f4(%eax),%edx
  80073a:	a1 24 30 80 00       	mov    0x803024,%eax
  80073f:	8b 80 f0 11 00 00    	mov    0x11f0(%eax),%eax
  800745:	51                   	push   %ecx
  800746:	52                   	push   %edx
  800747:	50                   	push   %eax
  800748:	68 50 24 80 00       	push   $0x802450
  80074d:	e8 c4 03 00 00       	call   800b16 <cprintf>
  800752:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
  800755:	a1 24 30 80 00       	mov    0x803024,%eax
  80075a:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  800760:	83 ec 08             	sub    $0x8,%esp
  800763:	50                   	push   %eax
  800764:	68 ad 24 80 00       	push   $0x8024ad
  800769:	e8 a8 03 00 00       	call   800b16 <cprintf>
  80076e:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of schedules/CPU: ");
  800771:	83 ec 0c             	sub    $0xc,%esp
  800774:	68 c6 24 80 00       	push   $0x8024c6
  800779:	e8 98 03 00 00       	call   800b16 <cprintf>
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
  8007a3:	68 e2 24 80 00       	push   $0x8024e2
  8007a8:	e8 69 03 00 00       	call   800b16 <cprintf>
  8007ad:	83 c4 10             	add    $0x10,%esp
				cprintf("%~	> # PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("%~	> Num of clocks = %d\n", myEnv->nClocks);
			cprintf("%~	> Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  8007b0:	ff 45 e4             	incl   -0x1c(%ebp)
  8007b3:	83 7d e4 03          	cmpl   $0x3,-0x1c(%ebp)
  8007b7:	7e d1                	jle    80078a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  8007b9:	83 ec 0c             	sub    $0xc,%esp
  8007bc:	68 f1 24 80 00       	push   $0x8024f1
  8007c1:	e8 50 03 00 00       	call   800b16 <cprintf>
  8007c6:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> Num of system calls = %d\n", myEnv->nSysCalls);
  8007c9:	a1 24 30 80 00       	mov    0x803024,%eax
  8007ce:	8b 80 e8 11 00 00    	mov    0x11e8(%eax),%eax
  8007d4:	83 ec 08             	sub    $0x8,%esp
  8007d7:	50                   	push   %eax
  8007d8:	68 f8 24 80 00       	push   $0x8024f8
  8007dd:	e8 34 03 00 00       	call   800b16 <cprintf>
  8007e2:	83 c4 10             	add    $0x10,%esp
			cprintf("%~	> finished from R.Q. number %d\n", myEnv->isExpandedBefore);
  8007e5:	a1 24 30 80 00       	mov    0x803024,%eax
  8007ea:	8b 80 8c 05 00 00    	mov    0x58c(%eax),%eax
  8007f0:	83 ec 08             	sub    $0x8,%esp
  8007f3:	50                   	push   %eax
  8007f4:	68 18 25 80 00       	push   $0x802518
  8007f9:	e8 18 03 00 00       	call   800b16 <cprintf>
  8007fe:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800801:	83 ec 0c             	sub    $0xc,%esp
  800804:	68 d8 23 80 00       	push   $0x8023d8
  800809:	e8 08 03 00 00       	call   800b16 <cprintf>
  80080e:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800811:	e8 6e 12 00 00       	call   801a84 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  800816:	e8 1f 00 00 00       	call   80083a <exit>
}
  80081b:	90                   	nop
  80081c:	8d 65 f4             	lea    -0xc(%ebp),%esp
  80081f:	5b                   	pop    %ebx
  800820:	5e                   	pop    %esi
  800821:	5f                   	pop    %edi
  800822:	5d                   	pop    %ebp
  800823:	c3                   	ret    

00800824 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800824:	55                   	push   %ebp
  800825:	89 e5                	mov    %esp,%ebp
  800827:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80082a:	83 ec 0c             	sub    $0xc,%esp
  80082d:	6a 00                	push   $0x0
  80082f:	e8 7a 14 00 00       	call   801cae <sys_destroy_env>
  800834:	83 c4 10             	add    $0x10,%esp
}
  800837:	90                   	nop
  800838:	c9                   	leave  
  800839:	c3                   	ret    

0080083a <exit>:

void
exit(void)
{
  80083a:	55                   	push   %ebp
  80083b:	89 e5                	mov    %esp,%ebp
  80083d:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  800840:	e8 cf 14 00 00       	call   801d14 <sys_exit_env>
}
  800845:	90                   	nop
  800846:	c9                   	leave  
  800847:	c3                   	ret    

00800848 <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  800848:	55                   	push   %ebp
  800849:	89 e5                	mov    %esp,%ebp
  80084b:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  80084e:	8d 45 10             	lea    0x10(%ebp),%eax
  800851:	83 c0 04             	add    $0x4,%eax
  800854:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  800857:	a1 44 3a bd 00       	mov    0xbd3a44,%eax
  80085c:	85 c0                	test   %eax,%eax
  80085e:	74 16                	je     800876 <_panic+0x2e>
		cprintf("%s: ", argv0);
  800860:	a1 44 3a bd 00       	mov    0xbd3a44,%eax
  800865:	83 ec 08             	sub    $0x8,%esp
  800868:	50                   	push   %eax
  800869:	68 04 26 80 00       	push   $0x802604
  80086e:	e8 a3 02 00 00       	call   800b16 <cprintf>
  800873:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  800876:	a1 04 30 80 00       	mov    0x803004,%eax
  80087b:	83 ec 0c             	sub    $0xc,%esp
  80087e:	ff 75 0c             	pushl  0xc(%ebp)
  800881:	ff 75 08             	pushl  0x8(%ebp)
  800884:	50                   	push   %eax
  800885:	68 0c 26 80 00       	push   $0x80260c
  80088a:	6a 74                	push   $0x74
  80088c:	e8 b2 02 00 00       	call   800b43 <cprintf_colored>
  800891:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800894:	8b 45 10             	mov    0x10(%ebp),%eax
  800897:	83 ec 08             	sub    $0x8,%esp
  80089a:	ff 75 f4             	pushl  -0xc(%ebp)
  80089d:	50                   	push   %eax
  80089e:	e8 04 02 00 00       	call   800aa7 <vcprintf>
  8008a3:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  8008a6:	83 ec 08             	sub    $0x8,%esp
  8008a9:	6a 00                	push   $0x0
  8008ab:	68 34 26 80 00       	push   $0x802634
  8008b0:	e8 f2 01 00 00       	call   800aa7 <vcprintf>
  8008b5:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  8008b8:	e8 7d ff ff ff       	call   80083a <exit>

	// should not return here
	while (1) ;
  8008bd:	eb fe                	jmp    8008bd <_panic+0x75>

008008bf <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  8008bf:	55                   	push   %ebp
  8008c0:	89 e5                	mov    %esp,%ebp
  8008c2:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  8008c5:	a1 24 30 80 00       	mov    0x803024,%eax
  8008ca:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  8008d0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8008d3:	39 c2                	cmp    %eax,%edx
  8008d5:	74 14                	je     8008eb <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  8008d7:	83 ec 04             	sub    $0x4,%esp
  8008da:	68 38 26 80 00       	push   $0x802638
  8008df:	6a 26                	push   $0x26
  8008e1:	68 84 26 80 00       	push   $0x802684
  8008e6:	e8 5d ff ff ff       	call   800848 <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  8008eb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  8008f2:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  8008f9:	e9 c5 00 00 00       	jmp    8009c3 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  8008fe:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800901:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800908:	8b 45 08             	mov    0x8(%ebp),%eax
  80090b:	01 d0                	add    %edx,%eax
  80090d:	8b 00                	mov    (%eax),%eax
  80090f:	85 c0                	test   %eax,%eax
  800911:	75 08                	jne    80091b <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800913:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800916:	e9 a5 00 00 00       	jmp    8009c0 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  80091b:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800922:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800929:	eb 69                	jmp    800994 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  80092b:	a1 24 30 80 00       	mov    0x803024,%eax
  800930:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800936:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800939:	89 d0                	mov    %edx,%eax
  80093b:	01 c0                	add    %eax,%eax
  80093d:	01 d0                	add    %edx,%eax
  80093f:	c1 e0 03             	shl    $0x3,%eax
  800942:	01 c8                	add    %ecx,%eax
  800944:	8a 40 04             	mov    0x4(%eax),%al
  800947:	84 c0                	test   %al,%al
  800949:	75 46                	jne    800991 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  80094b:	a1 24 30 80 00       	mov    0x803024,%eax
  800950:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800956:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800959:	89 d0                	mov    %edx,%eax
  80095b:	01 c0                	add    %eax,%eax
  80095d:	01 d0                	add    %edx,%eax
  80095f:	c1 e0 03             	shl    $0x3,%eax
  800962:	01 c8                	add    %ecx,%eax
  800964:	8b 00                	mov    (%eax),%eax
  800966:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800969:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80096c:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800971:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800973:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800976:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80097d:	8b 45 08             	mov    0x8(%ebp),%eax
  800980:	01 c8                	add    %ecx,%eax
  800982:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800984:	39 c2                	cmp    %eax,%edx
  800986:	75 09                	jne    800991 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800988:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  80098f:	eb 15                	jmp    8009a6 <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800991:	ff 45 e8             	incl   -0x18(%ebp)
  800994:	a1 24 30 80 00       	mov    0x803024,%eax
  800999:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  80099f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8009a2:	39 c2                	cmp    %eax,%edx
  8009a4:	77 85                	ja     80092b <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  8009a6:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  8009aa:	75 14                	jne    8009c0 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  8009ac:	83 ec 04             	sub    $0x4,%esp
  8009af:	68 90 26 80 00       	push   $0x802690
  8009b4:	6a 3a                	push   $0x3a
  8009b6:	68 84 26 80 00       	push   $0x802684
  8009bb:	e8 88 fe ff ff       	call   800848 <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  8009c0:	ff 45 f0             	incl   -0x10(%ebp)
  8009c3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8009c6:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8009c9:	0f 8c 2f ff ff ff    	jl     8008fe <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  8009cf:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  8009d6:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  8009dd:	eb 26                	jmp    800a05 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  8009df:	a1 24 30 80 00       	mov    0x803024,%eax
  8009e4:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  8009ea:	8b 55 e0             	mov    -0x20(%ebp),%edx
  8009ed:	89 d0                	mov    %edx,%eax
  8009ef:	01 c0                	add    %eax,%eax
  8009f1:	01 d0                	add    %edx,%eax
  8009f3:	c1 e0 03             	shl    $0x3,%eax
  8009f6:	01 c8                	add    %ecx,%eax
  8009f8:	8a 40 04             	mov    0x4(%eax),%al
  8009fb:	3c 01                	cmp    $0x1,%al
  8009fd:	75 03                	jne    800a02 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  8009ff:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a02:	ff 45 e0             	incl   -0x20(%ebp)
  800a05:	a1 24 30 80 00       	mov    0x803024,%eax
  800a0a:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a10:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800a13:	39 c2                	cmp    %eax,%edx
  800a15:	77 c8                	ja     8009df <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800a17:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800a1a:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800a1d:	74 14                	je     800a33 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800a1f:	83 ec 04             	sub    $0x4,%esp
  800a22:	68 e4 26 80 00       	push   $0x8026e4
  800a27:	6a 44                	push   $0x44
  800a29:	68 84 26 80 00       	push   $0x802684
  800a2e:	e8 15 fe ff ff       	call   800848 <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800a33:	90                   	nop
  800a34:	c9                   	leave  
  800a35:	c3                   	ret    

00800a36 <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800a36:	55                   	push   %ebp
  800a37:	89 e5                	mov    %esp,%ebp
  800a39:	53                   	push   %ebx
  800a3a:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800a3d:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a40:	8b 00                	mov    (%eax),%eax
  800a42:	8d 48 01             	lea    0x1(%eax),%ecx
  800a45:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a48:	89 0a                	mov    %ecx,(%edx)
  800a4a:	8b 55 08             	mov    0x8(%ebp),%edx
  800a4d:	88 d1                	mov    %dl,%cl
  800a4f:	8b 55 0c             	mov    0xc(%ebp),%edx
  800a52:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800a56:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a59:	8b 00                	mov    (%eax),%eax
  800a5b:	3d ff 00 00 00       	cmp    $0xff,%eax
  800a60:	75 30                	jne    800a92 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800a62:	8b 15 48 3a bd 00    	mov    0xbd3a48,%edx
  800a68:	a0 40 30 80 00       	mov    0x803040,%al
  800a6d:	0f b6 c0             	movzbl %al,%eax
  800a70:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a73:	8b 09                	mov    (%ecx),%ecx
  800a75:	89 cb                	mov    %ecx,%ebx
  800a77:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800a7a:	83 c1 08             	add    $0x8,%ecx
  800a7d:	52                   	push   %edx
  800a7e:	50                   	push   %eax
  800a7f:	53                   	push   %ebx
  800a80:	51                   	push   %ecx
  800a81:	e8 a0 0f 00 00       	call   801a26 <sys_cputs>
  800a86:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800a89:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a8c:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800a92:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a95:	8b 40 04             	mov    0x4(%eax),%eax
  800a98:	8d 50 01             	lea    0x1(%eax),%edx
  800a9b:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a9e:	89 50 04             	mov    %edx,0x4(%eax)
}
  800aa1:	90                   	nop
  800aa2:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800aa5:	c9                   	leave  
  800aa6:	c3                   	ret    

00800aa7 <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800aa7:	55                   	push   %ebp
  800aa8:	89 e5                	mov    %esp,%ebp
  800aaa:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800ab0:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800ab7:	00 00 00 
	b.cnt = 0;
  800aba:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800ac1:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800ac4:	ff 75 0c             	pushl  0xc(%ebp)
  800ac7:	ff 75 08             	pushl  0x8(%ebp)
  800aca:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800ad0:	50                   	push   %eax
  800ad1:	68 36 0a 80 00       	push   $0x800a36
  800ad6:	e8 5a 02 00 00       	call   800d35 <vprintfmt>
  800adb:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800ade:	8b 15 48 3a bd 00    	mov    0xbd3a48,%edx
  800ae4:	a0 40 30 80 00       	mov    0x803040,%al
  800ae9:	0f b6 c0             	movzbl %al,%eax
  800aec:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800af2:	52                   	push   %edx
  800af3:	50                   	push   %eax
  800af4:	51                   	push   %ecx
  800af5:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800afb:	83 c0 08             	add    $0x8,%eax
  800afe:	50                   	push   %eax
  800aff:	e8 22 0f 00 00       	call   801a26 <sys_cputs>
  800b04:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800b07:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
	return b.cnt;
  800b0e:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800b14:	c9                   	leave  
  800b15:	c3                   	ret    

00800b16 <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800b16:	55                   	push   %ebp
  800b17:	89 e5                	mov    %esp,%ebp
  800b19:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b1c:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	va_start(ap, fmt);
  800b23:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b26:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b29:	8b 45 08             	mov    0x8(%ebp),%eax
  800b2c:	83 ec 08             	sub    $0x8,%esp
  800b2f:	ff 75 f4             	pushl  -0xc(%ebp)
  800b32:	50                   	push   %eax
  800b33:	e8 6f ff ff ff       	call   800aa7 <vcprintf>
  800b38:	83 c4 10             	add    $0x10,%esp
  800b3b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800b3e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b41:	c9                   	leave  
  800b42:	c3                   	ret    

00800b43 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800b43:	55                   	push   %ebp
  800b44:	89 e5                	mov    %esp,%ebp
  800b46:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800b49:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800b50:	8b 45 08             	mov    0x8(%ebp),%eax
  800b53:	c1 e0 08             	shl    $0x8,%eax
  800b56:	a3 48 3a bd 00       	mov    %eax,0xbd3a48
	va_start(ap, fmt);
  800b5b:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b5e:	83 c0 04             	add    $0x4,%eax
  800b61:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800b64:	8b 45 0c             	mov    0xc(%ebp),%eax
  800b67:	83 ec 08             	sub    $0x8,%esp
  800b6a:	ff 75 f4             	pushl  -0xc(%ebp)
  800b6d:	50                   	push   %eax
  800b6e:	e8 34 ff ff ff       	call   800aa7 <vcprintf>
  800b73:	83 c4 10             	add    $0x10,%esp
  800b76:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800b79:	c7 05 48 3a bd 00 00 	movl   $0x700,0xbd3a48
  800b80:	07 00 00 

	return cnt;
  800b83:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800b86:	c9                   	leave  
  800b87:	c3                   	ret    

00800b88 <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800b88:	55                   	push   %ebp
  800b89:	89 e5                	mov    %esp,%ebp
  800b8b:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800b8e:	e8 d7 0e 00 00       	call   801a6a <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800b93:	8d 45 0c             	lea    0xc(%ebp),%eax
  800b96:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800b99:	8b 45 08             	mov    0x8(%ebp),%eax
  800b9c:	83 ec 08             	sub    $0x8,%esp
  800b9f:	ff 75 f4             	pushl  -0xc(%ebp)
  800ba2:	50                   	push   %eax
  800ba3:	e8 ff fe ff ff       	call   800aa7 <vcprintf>
  800ba8:	83 c4 10             	add    $0x10,%esp
  800bab:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800bae:	e8 d1 0e 00 00       	call   801a84 <sys_unlock_cons>
	return cnt;
  800bb3:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800bb6:	c9                   	leave  
  800bb7:	c3                   	ret    

00800bb8 <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800bb8:	55                   	push   %ebp
  800bb9:	89 e5                	mov    %esp,%ebp
  800bbb:	53                   	push   %ebx
  800bbc:	83 ec 14             	sub    $0x14,%esp
  800bbf:	8b 45 10             	mov    0x10(%ebp),%eax
  800bc2:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800bc5:	8b 45 14             	mov    0x14(%ebp),%eax
  800bc8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800bcb:	8b 45 18             	mov    0x18(%ebp),%eax
  800bce:	ba 00 00 00 00       	mov    $0x0,%edx
  800bd3:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800bd6:	77 55                	ja     800c2d <printnum+0x75>
  800bd8:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800bdb:	72 05                	jb     800be2 <printnum+0x2a>
  800bdd:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800be0:	77 4b                	ja     800c2d <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800be2:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800be5:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800be8:	8b 45 18             	mov    0x18(%ebp),%eax
  800beb:	ba 00 00 00 00       	mov    $0x0,%edx
  800bf0:	52                   	push   %edx
  800bf1:	50                   	push   %eax
  800bf2:	ff 75 f4             	pushl  -0xc(%ebp)
  800bf5:	ff 75 f0             	pushl  -0x10(%ebp)
  800bf8:	e8 73 13 00 00       	call   801f70 <__udivdi3>
  800bfd:	83 c4 10             	add    $0x10,%esp
  800c00:	83 ec 04             	sub    $0x4,%esp
  800c03:	ff 75 20             	pushl  0x20(%ebp)
  800c06:	53                   	push   %ebx
  800c07:	ff 75 18             	pushl  0x18(%ebp)
  800c0a:	52                   	push   %edx
  800c0b:	50                   	push   %eax
  800c0c:	ff 75 0c             	pushl  0xc(%ebp)
  800c0f:	ff 75 08             	pushl  0x8(%ebp)
  800c12:	e8 a1 ff ff ff       	call   800bb8 <printnum>
  800c17:	83 c4 20             	add    $0x20,%esp
  800c1a:	eb 1a                	jmp    800c36 <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800c1c:	83 ec 08             	sub    $0x8,%esp
  800c1f:	ff 75 0c             	pushl  0xc(%ebp)
  800c22:	ff 75 20             	pushl  0x20(%ebp)
  800c25:	8b 45 08             	mov    0x8(%ebp),%eax
  800c28:	ff d0                	call   *%eax
  800c2a:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800c2d:	ff 4d 1c             	decl   0x1c(%ebp)
  800c30:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800c34:	7f e6                	jg     800c1c <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800c36:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800c39:	bb 00 00 00 00       	mov    $0x0,%ebx
  800c3e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800c41:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800c44:	53                   	push   %ebx
  800c45:	51                   	push   %ecx
  800c46:	52                   	push   %edx
  800c47:	50                   	push   %eax
  800c48:	e8 33 14 00 00       	call   802080 <__umoddi3>
  800c4d:	83 c4 10             	add    $0x10,%esp
  800c50:	05 54 29 80 00       	add    $0x802954,%eax
  800c55:	8a 00                	mov    (%eax),%al
  800c57:	0f be c0             	movsbl %al,%eax
  800c5a:	83 ec 08             	sub    $0x8,%esp
  800c5d:	ff 75 0c             	pushl  0xc(%ebp)
  800c60:	50                   	push   %eax
  800c61:	8b 45 08             	mov    0x8(%ebp),%eax
  800c64:	ff d0                	call   *%eax
  800c66:	83 c4 10             	add    $0x10,%esp
}
  800c69:	90                   	nop
  800c6a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c6d:	c9                   	leave  
  800c6e:	c3                   	ret    

00800c6f <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800c6f:	55                   	push   %ebp
  800c70:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800c72:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800c76:	7e 1c                	jle    800c94 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800c78:	8b 45 08             	mov    0x8(%ebp),%eax
  800c7b:	8b 00                	mov    (%eax),%eax
  800c7d:	8d 50 08             	lea    0x8(%eax),%edx
  800c80:	8b 45 08             	mov    0x8(%ebp),%eax
  800c83:	89 10                	mov    %edx,(%eax)
  800c85:	8b 45 08             	mov    0x8(%ebp),%eax
  800c88:	8b 00                	mov    (%eax),%eax
  800c8a:	83 e8 08             	sub    $0x8,%eax
  800c8d:	8b 50 04             	mov    0x4(%eax),%edx
  800c90:	8b 00                	mov    (%eax),%eax
  800c92:	eb 40                	jmp    800cd4 <getuint+0x65>
	else if (lflag)
  800c94:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800c98:	74 1e                	je     800cb8 <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800c9a:	8b 45 08             	mov    0x8(%ebp),%eax
  800c9d:	8b 00                	mov    (%eax),%eax
  800c9f:	8d 50 04             	lea    0x4(%eax),%edx
  800ca2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca5:	89 10                	mov    %edx,(%eax)
  800ca7:	8b 45 08             	mov    0x8(%ebp),%eax
  800caa:	8b 00                	mov    (%eax),%eax
  800cac:	83 e8 04             	sub    $0x4,%eax
  800caf:	8b 00                	mov    (%eax),%eax
  800cb1:	ba 00 00 00 00       	mov    $0x0,%edx
  800cb6:	eb 1c                	jmp    800cd4 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800cb8:	8b 45 08             	mov    0x8(%ebp),%eax
  800cbb:	8b 00                	mov    (%eax),%eax
  800cbd:	8d 50 04             	lea    0x4(%eax),%edx
  800cc0:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc3:	89 10                	mov    %edx,(%eax)
  800cc5:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc8:	8b 00                	mov    (%eax),%eax
  800cca:	83 e8 04             	sub    $0x4,%eax
  800ccd:	8b 00                	mov    (%eax),%eax
  800ccf:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800cd4:	5d                   	pop    %ebp
  800cd5:	c3                   	ret    

00800cd6 <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800cd6:	55                   	push   %ebp
  800cd7:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800cd9:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800cdd:	7e 1c                	jle    800cfb <getint+0x25>
		return va_arg(*ap, long long);
  800cdf:	8b 45 08             	mov    0x8(%ebp),%eax
  800ce2:	8b 00                	mov    (%eax),%eax
  800ce4:	8d 50 08             	lea    0x8(%eax),%edx
  800ce7:	8b 45 08             	mov    0x8(%ebp),%eax
  800cea:	89 10                	mov    %edx,(%eax)
  800cec:	8b 45 08             	mov    0x8(%ebp),%eax
  800cef:	8b 00                	mov    (%eax),%eax
  800cf1:	83 e8 08             	sub    $0x8,%eax
  800cf4:	8b 50 04             	mov    0x4(%eax),%edx
  800cf7:	8b 00                	mov    (%eax),%eax
  800cf9:	eb 38                	jmp    800d33 <getint+0x5d>
	else if (lflag)
  800cfb:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800cff:	74 1a                	je     800d1b <getint+0x45>
		return va_arg(*ap, long);
  800d01:	8b 45 08             	mov    0x8(%ebp),%eax
  800d04:	8b 00                	mov    (%eax),%eax
  800d06:	8d 50 04             	lea    0x4(%eax),%edx
  800d09:	8b 45 08             	mov    0x8(%ebp),%eax
  800d0c:	89 10                	mov    %edx,(%eax)
  800d0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d11:	8b 00                	mov    (%eax),%eax
  800d13:	83 e8 04             	sub    $0x4,%eax
  800d16:	8b 00                	mov    (%eax),%eax
  800d18:	99                   	cltd   
  800d19:	eb 18                	jmp    800d33 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800d1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800d1e:	8b 00                	mov    (%eax),%eax
  800d20:	8d 50 04             	lea    0x4(%eax),%edx
  800d23:	8b 45 08             	mov    0x8(%ebp),%eax
  800d26:	89 10                	mov    %edx,(%eax)
  800d28:	8b 45 08             	mov    0x8(%ebp),%eax
  800d2b:	8b 00                	mov    (%eax),%eax
  800d2d:	83 e8 04             	sub    $0x4,%eax
  800d30:	8b 00                	mov    (%eax),%eax
  800d32:	99                   	cltd   
}
  800d33:	5d                   	pop    %ebp
  800d34:	c3                   	ret    

00800d35 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800d35:	55                   	push   %ebp
  800d36:	89 e5                	mov    %esp,%ebp
  800d38:	56                   	push   %esi
  800d39:	53                   	push   %ebx
  800d3a:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d3d:	eb 17                	jmp    800d56 <vprintfmt+0x21>
			if (ch == '\0')
  800d3f:	85 db                	test   %ebx,%ebx
  800d41:	0f 84 c1 03 00 00    	je     801108 <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800d47:	83 ec 08             	sub    $0x8,%esp
  800d4a:	ff 75 0c             	pushl  0xc(%ebp)
  800d4d:	53                   	push   %ebx
  800d4e:	8b 45 08             	mov    0x8(%ebp),%eax
  800d51:	ff d0                	call   *%eax
  800d53:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800d56:	8b 45 10             	mov    0x10(%ebp),%eax
  800d59:	8d 50 01             	lea    0x1(%eax),%edx
  800d5c:	89 55 10             	mov    %edx,0x10(%ebp)
  800d5f:	8a 00                	mov    (%eax),%al
  800d61:	0f b6 d8             	movzbl %al,%ebx
  800d64:	83 fb 25             	cmp    $0x25,%ebx
  800d67:	75 d6                	jne    800d3f <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800d69:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800d6d:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800d74:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800d7b:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800d82:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800d89:	8b 45 10             	mov    0x10(%ebp),%eax
  800d8c:	8d 50 01             	lea    0x1(%eax),%edx
  800d8f:	89 55 10             	mov    %edx,0x10(%ebp)
  800d92:	8a 00                	mov    (%eax),%al
  800d94:	0f b6 d8             	movzbl %al,%ebx
  800d97:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800d9a:	83 f8 5b             	cmp    $0x5b,%eax
  800d9d:	0f 87 3d 03 00 00    	ja     8010e0 <vprintfmt+0x3ab>
  800da3:	8b 04 85 78 29 80 00 	mov    0x802978(,%eax,4),%eax
  800daa:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800dac:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800db0:	eb d7                	jmp    800d89 <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800db2:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800db6:	eb d1                	jmp    800d89 <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800db8:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800dbf:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800dc2:	89 d0                	mov    %edx,%eax
  800dc4:	c1 e0 02             	shl    $0x2,%eax
  800dc7:	01 d0                	add    %edx,%eax
  800dc9:	01 c0                	add    %eax,%eax
  800dcb:	01 d8                	add    %ebx,%eax
  800dcd:	83 e8 30             	sub    $0x30,%eax
  800dd0:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800dd3:	8b 45 10             	mov    0x10(%ebp),%eax
  800dd6:	8a 00                	mov    (%eax),%al
  800dd8:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800ddb:	83 fb 2f             	cmp    $0x2f,%ebx
  800dde:	7e 3e                	jle    800e1e <vprintfmt+0xe9>
  800de0:	83 fb 39             	cmp    $0x39,%ebx
  800de3:	7f 39                	jg     800e1e <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800de5:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800de8:	eb d5                	jmp    800dbf <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800dea:	8b 45 14             	mov    0x14(%ebp),%eax
  800ded:	83 c0 04             	add    $0x4,%eax
  800df0:	89 45 14             	mov    %eax,0x14(%ebp)
  800df3:	8b 45 14             	mov    0x14(%ebp),%eax
  800df6:	83 e8 04             	sub    $0x4,%eax
  800df9:	8b 00                	mov    (%eax),%eax
  800dfb:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800dfe:	eb 1f                	jmp    800e1f <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800e00:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e04:	79 83                	jns    800d89 <vprintfmt+0x54>
				width = 0;
  800e06:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800e0d:	e9 77 ff ff ff       	jmp    800d89 <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800e12:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800e19:	e9 6b ff ff ff       	jmp    800d89 <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800e1e:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800e1f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800e23:	0f 89 60 ff ff ff    	jns    800d89 <vprintfmt+0x54>
				width = precision, precision = -1;
  800e29:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800e2c:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800e2f:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800e36:	e9 4e ff ff ff       	jmp    800d89 <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800e3b:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800e3e:	e9 46 ff ff ff       	jmp    800d89 <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800e43:	8b 45 14             	mov    0x14(%ebp),%eax
  800e46:	83 c0 04             	add    $0x4,%eax
  800e49:	89 45 14             	mov    %eax,0x14(%ebp)
  800e4c:	8b 45 14             	mov    0x14(%ebp),%eax
  800e4f:	83 e8 04             	sub    $0x4,%eax
  800e52:	8b 00                	mov    (%eax),%eax
  800e54:	83 ec 08             	sub    $0x8,%esp
  800e57:	ff 75 0c             	pushl  0xc(%ebp)
  800e5a:	50                   	push   %eax
  800e5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5e:	ff d0                	call   *%eax
  800e60:	83 c4 10             	add    $0x10,%esp
			break;
  800e63:	e9 9b 02 00 00       	jmp    801103 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800e68:	8b 45 14             	mov    0x14(%ebp),%eax
  800e6b:	83 c0 04             	add    $0x4,%eax
  800e6e:	89 45 14             	mov    %eax,0x14(%ebp)
  800e71:	8b 45 14             	mov    0x14(%ebp),%eax
  800e74:	83 e8 04             	sub    $0x4,%eax
  800e77:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800e79:	85 db                	test   %ebx,%ebx
  800e7b:	79 02                	jns    800e7f <vprintfmt+0x14a>
				err = -err;
  800e7d:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800e7f:	83 fb 64             	cmp    $0x64,%ebx
  800e82:	7f 0b                	jg     800e8f <vprintfmt+0x15a>
  800e84:	8b 34 9d c0 27 80 00 	mov    0x8027c0(,%ebx,4),%esi
  800e8b:	85 f6                	test   %esi,%esi
  800e8d:	75 19                	jne    800ea8 <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  800e8f:	53                   	push   %ebx
  800e90:	68 65 29 80 00       	push   $0x802965
  800e95:	ff 75 0c             	pushl  0xc(%ebp)
  800e98:	ff 75 08             	pushl  0x8(%ebp)
  800e9b:	e8 70 02 00 00       	call   801110 <printfmt>
  800ea0:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  800ea3:	e9 5b 02 00 00       	jmp    801103 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  800ea8:	56                   	push   %esi
  800ea9:	68 6e 29 80 00       	push   $0x80296e
  800eae:	ff 75 0c             	pushl  0xc(%ebp)
  800eb1:	ff 75 08             	pushl  0x8(%ebp)
  800eb4:	e8 57 02 00 00       	call   801110 <printfmt>
  800eb9:	83 c4 10             	add    $0x10,%esp
			break;
  800ebc:	e9 42 02 00 00       	jmp    801103 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  800ec1:	8b 45 14             	mov    0x14(%ebp),%eax
  800ec4:	83 c0 04             	add    $0x4,%eax
  800ec7:	89 45 14             	mov    %eax,0x14(%ebp)
  800eca:	8b 45 14             	mov    0x14(%ebp),%eax
  800ecd:	83 e8 04             	sub    $0x4,%eax
  800ed0:	8b 30                	mov    (%eax),%esi
  800ed2:	85 f6                	test   %esi,%esi
  800ed4:	75 05                	jne    800edb <vprintfmt+0x1a6>
				p = "(null)";
  800ed6:	be 71 29 80 00       	mov    $0x802971,%esi
			if (width > 0 && padc != '-')
  800edb:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800edf:	7e 6d                	jle    800f4e <vprintfmt+0x219>
  800ee1:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  800ee5:	74 67                	je     800f4e <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  800ee7:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800eea:	83 ec 08             	sub    $0x8,%esp
  800eed:	50                   	push   %eax
  800eee:	56                   	push   %esi
  800eef:	e8 1e 03 00 00       	call   801212 <strnlen>
  800ef4:	83 c4 10             	add    $0x10,%esp
  800ef7:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  800efa:	eb 16                	jmp    800f12 <vprintfmt+0x1dd>
					putch(padc, putdat);
  800efc:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  800f00:	83 ec 08             	sub    $0x8,%esp
  800f03:	ff 75 0c             	pushl  0xc(%ebp)
  800f06:	50                   	push   %eax
  800f07:	8b 45 08             	mov    0x8(%ebp),%eax
  800f0a:	ff d0                	call   *%eax
  800f0c:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  800f0f:	ff 4d e4             	decl   -0x1c(%ebp)
  800f12:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f16:	7f e4                	jg     800efc <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f18:	eb 34                	jmp    800f4e <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  800f1a:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  800f1e:	74 1c                	je     800f3c <vprintfmt+0x207>
  800f20:	83 fb 1f             	cmp    $0x1f,%ebx
  800f23:	7e 05                	jle    800f2a <vprintfmt+0x1f5>
  800f25:	83 fb 7e             	cmp    $0x7e,%ebx
  800f28:	7e 12                	jle    800f3c <vprintfmt+0x207>
					putch('?', putdat);
  800f2a:	83 ec 08             	sub    $0x8,%esp
  800f2d:	ff 75 0c             	pushl  0xc(%ebp)
  800f30:	6a 3f                	push   $0x3f
  800f32:	8b 45 08             	mov    0x8(%ebp),%eax
  800f35:	ff d0                	call   *%eax
  800f37:	83 c4 10             	add    $0x10,%esp
  800f3a:	eb 0f                	jmp    800f4b <vprintfmt+0x216>
				else
					putch(ch, putdat);
  800f3c:	83 ec 08             	sub    $0x8,%esp
  800f3f:	ff 75 0c             	pushl  0xc(%ebp)
  800f42:	53                   	push   %ebx
  800f43:	8b 45 08             	mov    0x8(%ebp),%eax
  800f46:	ff d0                	call   *%eax
  800f48:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  800f4b:	ff 4d e4             	decl   -0x1c(%ebp)
  800f4e:	89 f0                	mov    %esi,%eax
  800f50:	8d 70 01             	lea    0x1(%eax),%esi
  800f53:	8a 00                	mov    (%eax),%al
  800f55:	0f be d8             	movsbl %al,%ebx
  800f58:	85 db                	test   %ebx,%ebx
  800f5a:	74 24                	je     800f80 <vprintfmt+0x24b>
  800f5c:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f60:	78 b8                	js     800f1a <vprintfmt+0x1e5>
  800f62:	ff 4d e0             	decl   -0x20(%ebp)
  800f65:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  800f69:	79 af                	jns    800f1a <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f6b:	eb 13                	jmp    800f80 <vprintfmt+0x24b>
				putch(' ', putdat);
  800f6d:	83 ec 08             	sub    $0x8,%esp
  800f70:	ff 75 0c             	pushl  0xc(%ebp)
  800f73:	6a 20                	push   $0x20
  800f75:	8b 45 08             	mov    0x8(%ebp),%eax
  800f78:	ff d0                	call   *%eax
  800f7a:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  800f7d:	ff 4d e4             	decl   -0x1c(%ebp)
  800f80:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f84:	7f e7                	jg     800f6d <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  800f86:	e9 78 01 00 00       	jmp    801103 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  800f8b:	83 ec 08             	sub    $0x8,%esp
  800f8e:	ff 75 e8             	pushl  -0x18(%ebp)
  800f91:	8d 45 14             	lea    0x14(%ebp),%eax
  800f94:	50                   	push   %eax
  800f95:	e8 3c fd ff ff       	call   800cd6 <getint>
  800f9a:	83 c4 10             	add    $0x10,%esp
  800f9d:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fa0:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  800fa3:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fa6:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fa9:	85 d2                	test   %edx,%edx
  800fab:	79 23                	jns    800fd0 <vprintfmt+0x29b>
				putch('-', putdat);
  800fad:	83 ec 08             	sub    $0x8,%esp
  800fb0:	ff 75 0c             	pushl  0xc(%ebp)
  800fb3:	6a 2d                	push   $0x2d
  800fb5:	8b 45 08             	mov    0x8(%ebp),%eax
  800fb8:	ff d0                	call   *%eax
  800fba:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  800fbd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800fc0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800fc3:	f7 d8                	neg    %eax
  800fc5:	83 d2 00             	adc    $0x0,%edx
  800fc8:	f7 da                	neg    %edx
  800fca:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800fcd:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  800fd0:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800fd7:	e9 bc 00 00 00       	jmp    801098 <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  800fdc:	83 ec 08             	sub    $0x8,%esp
  800fdf:	ff 75 e8             	pushl  -0x18(%ebp)
  800fe2:	8d 45 14             	lea    0x14(%ebp),%eax
  800fe5:	50                   	push   %eax
  800fe6:	e8 84 fc ff ff       	call   800c6f <getuint>
  800feb:	83 c4 10             	add    $0x10,%esp
  800fee:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800ff1:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  800ff4:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  800ffb:	e9 98 00 00 00       	jmp    801098 <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801000:	83 ec 08             	sub    $0x8,%esp
  801003:	ff 75 0c             	pushl  0xc(%ebp)
  801006:	6a 58                	push   $0x58
  801008:	8b 45 08             	mov    0x8(%ebp),%eax
  80100b:	ff d0                	call   *%eax
  80100d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801010:	83 ec 08             	sub    $0x8,%esp
  801013:	ff 75 0c             	pushl  0xc(%ebp)
  801016:	6a 58                	push   $0x58
  801018:	8b 45 08             	mov    0x8(%ebp),%eax
  80101b:	ff d0                	call   *%eax
  80101d:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801020:	83 ec 08             	sub    $0x8,%esp
  801023:	ff 75 0c             	pushl  0xc(%ebp)
  801026:	6a 58                	push   $0x58
  801028:	8b 45 08             	mov    0x8(%ebp),%eax
  80102b:	ff d0                	call   *%eax
  80102d:	83 c4 10             	add    $0x10,%esp
			break;
  801030:	e9 ce 00 00 00       	jmp    801103 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  801035:	83 ec 08             	sub    $0x8,%esp
  801038:	ff 75 0c             	pushl  0xc(%ebp)
  80103b:	6a 30                	push   $0x30
  80103d:	8b 45 08             	mov    0x8(%ebp),%eax
  801040:	ff d0                	call   *%eax
  801042:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  801045:	83 ec 08             	sub    $0x8,%esp
  801048:	ff 75 0c             	pushl  0xc(%ebp)
  80104b:	6a 78                	push   $0x78
  80104d:	8b 45 08             	mov    0x8(%ebp),%eax
  801050:	ff d0                	call   *%eax
  801052:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  801055:	8b 45 14             	mov    0x14(%ebp),%eax
  801058:	83 c0 04             	add    $0x4,%eax
  80105b:	89 45 14             	mov    %eax,0x14(%ebp)
  80105e:	8b 45 14             	mov    0x14(%ebp),%eax
  801061:	83 e8 04             	sub    $0x4,%eax
  801064:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  801066:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801069:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  801070:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  801077:	eb 1f                	jmp    801098 <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  801079:	83 ec 08             	sub    $0x8,%esp
  80107c:	ff 75 e8             	pushl  -0x18(%ebp)
  80107f:	8d 45 14             	lea    0x14(%ebp),%eax
  801082:	50                   	push   %eax
  801083:	e8 e7 fb ff ff       	call   800c6f <getuint>
  801088:	83 c4 10             	add    $0x10,%esp
  80108b:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80108e:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801091:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  801098:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  80109c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80109f:	83 ec 04             	sub    $0x4,%esp
  8010a2:	52                   	push   %edx
  8010a3:	ff 75 e4             	pushl  -0x1c(%ebp)
  8010a6:	50                   	push   %eax
  8010a7:	ff 75 f4             	pushl  -0xc(%ebp)
  8010aa:	ff 75 f0             	pushl  -0x10(%ebp)
  8010ad:	ff 75 0c             	pushl  0xc(%ebp)
  8010b0:	ff 75 08             	pushl  0x8(%ebp)
  8010b3:	e8 00 fb ff ff       	call   800bb8 <printnum>
  8010b8:	83 c4 20             	add    $0x20,%esp
			break;
  8010bb:	eb 46                	jmp    801103 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  8010bd:	83 ec 08             	sub    $0x8,%esp
  8010c0:	ff 75 0c             	pushl  0xc(%ebp)
  8010c3:	53                   	push   %ebx
  8010c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8010c7:	ff d0                	call   *%eax
  8010c9:	83 c4 10             	add    $0x10,%esp
			break;
  8010cc:	eb 35                	jmp    801103 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  8010ce:	c6 05 40 30 80 00 00 	movb   $0x0,0x803040
			break;
  8010d5:	eb 2c                	jmp    801103 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  8010d7:	c6 05 40 30 80 00 01 	movb   $0x1,0x803040
			break;
  8010de:	eb 23                	jmp    801103 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  8010e0:	83 ec 08             	sub    $0x8,%esp
  8010e3:	ff 75 0c             	pushl  0xc(%ebp)
  8010e6:	6a 25                	push   $0x25
  8010e8:	8b 45 08             	mov    0x8(%ebp),%eax
  8010eb:	ff d0                	call   *%eax
  8010ed:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  8010f0:	ff 4d 10             	decl   0x10(%ebp)
  8010f3:	eb 03                	jmp    8010f8 <vprintfmt+0x3c3>
  8010f5:	ff 4d 10             	decl   0x10(%ebp)
  8010f8:	8b 45 10             	mov    0x10(%ebp),%eax
  8010fb:	48                   	dec    %eax
  8010fc:	8a 00                	mov    (%eax),%al
  8010fe:	3c 25                	cmp    $0x25,%al
  801100:	75 f3                	jne    8010f5 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801102:	90                   	nop
		}
	}
  801103:	e9 35 fc ff ff       	jmp    800d3d <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  801108:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  801109:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80110c:	5b                   	pop    %ebx
  80110d:	5e                   	pop    %esi
  80110e:	5d                   	pop    %ebp
  80110f:	c3                   	ret    

00801110 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801110:	55                   	push   %ebp
  801111:	89 e5                	mov    %esp,%ebp
  801113:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  801116:	8d 45 10             	lea    0x10(%ebp),%eax
  801119:	83 c0 04             	add    $0x4,%eax
  80111c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  80111f:	8b 45 10             	mov    0x10(%ebp),%eax
  801122:	ff 75 f4             	pushl  -0xc(%ebp)
  801125:	50                   	push   %eax
  801126:	ff 75 0c             	pushl  0xc(%ebp)
  801129:	ff 75 08             	pushl  0x8(%ebp)
  80112c:	e8 04 fc ff ff       	call   800d35 <vprintfmt>
  801131:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  801134:	90                   	nop
  801135:	c9                   	leave  
  801136:	c3                   	ret    

00801137 <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  801137:	55                   	push   %ebp
  801138:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  80113a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80113d:	8b 40 08             	mov    0x8(%eax),%eax
  801140:	8d 50 01             	lea    0x1(%eax),%edx
  801143:	8b 45 0c             	mov    0xc(%ebp),%eax
  801146:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  801149:	8b 45 0c             	mov    0xc(%ebp),%eax
  80114c:	8b 10                	mov    (%eax),%edx
  80114e:	8b 45 0c             	mov    0xc(%ebp),%eax
  801151:	8b 40 04             	mov    0x4(%eax),%eax
  801154:	39 c2                	cmp    %eax,%edx
  801156:	73 12                	jae    80116a <sprintputch+0x33>
		*b->buf++ = ch;
  801158:	8b 45 0c             	mov    0xc(%ebp),%eax
  80115b:	8b 00                	mov    (%eax),%eax
  80115d:	8d 48 01             	lea    0x1(%eax),%ecx
  801160:	8b 55 0c             	mov    0xc(%ebp),%edx
  801163:	89 0a                	mov    %ecx,(%edx)
  801165:	8b 55 08             	mov    0x8(%ebp),%edx
  801168:	88 10                	mov    %dl,(%eax)
}
  80116a:	90                   	nop
  80116b:	5d                   	pop    %ebp
  80116c:	c3                   	ret    

0080116d <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  80116d:	55                   	push   %ebp
  80116e:	89 e5                	mov    %esp,%ebp
  801170:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  801173:	8b 45 08             	mov    0x8(%ebp),%eax
  801176:	89 45 ec             	mov    %eax,-0x14(%ebp)
  801179:	8b 45 0c             	mov    0xc(%ebp),%eax
  80117c:	8d 50 ff             	lea    -0x1(%eax),%edx
  80117f:	8b 45 08             	mov    0x8(%ebp),%eax
  801182:	01 d0                	add    %edx,%eax
  801184:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801187:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  80118e:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801192:	74 06                	je     80119a <vsnprintf+0x2d>
  801194:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801198:	7f 07                	jg     8011a1 <vsnprintf+0x34>
		return -E_INVAL;
  80119a:	b8 03 00 00 00       	mov    $0x3,%eax
  80119f:	eb 20                	jmp    8011c1 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  8011a1:	ff 75 14             	pushl  0x14(%ebp)
  8011a4:	ff 75 10             	pushl  0x10(%ebp)
  8011a7:	8d 45 ec             	lea    -0x14(%ebp),%eax
  8011aa:	50                   	push   %eax
  8011ab:	68 37 11 80 00       	push   $0x801137
  8011b0:	e8 80 fb ff ff       	call   800d35 <vprintfmt>
  8011b5:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  8011b8:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8011bb:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  8011be:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  8011c1:	c9                   	leave  
  8011c2:	c3                   	ret    

008011c3 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  8011c3:	55                   	push   %ebp
  8011c4:	89 e5                	mov    %esp,%ebp
  8011c6:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  8011c9:	8d 45 10             	lea    0x10(%ebp),%eax
  8011cc:	83 c0 04             	add    $0x4,%eax
  8011cf:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  8011d2:	8b 45 10             	mov    0x10(%ebp),%eax
  8011d5:	ff 75 f4             	pushl  -0xc(%ebp)
  8011d8:	50                   	push   %eax
  8011d9:	ff 75 0c             	pushl  0xc(%ebp)
  8011dc:	ff 75 08             	pushl  0x8(%ebp)
  8011df:	e8 89 ff ff ff       	call   80116d <vsnprintf>
  8011e4:	83 c4 10             	add    $0x10,%esp
  8011e7:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  8011ea:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  8011ed:	c9                   	leave  
  8011ee:	c3                   	ret    

008011ef <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  8011ef:	55                   	push   %ebp
  8011f0:	89 e5                	mov    %esp,%ebp
  8011f2:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  8011f5:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8011fc:	eb 06                	jmp    801204 <strlen+0x15>
		n++;
  8011fe:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801201:	ff 45 08             	incl   0x8(%ebp)
  801204:	8b 45 08             	mov    0x8(%ebp),%eax
  801207:	8a 00                	mov    (%eax),%al
  801209:	84 c0                	test   %al,%al
  80120b:	75 f1                	jne    8011fe <strlen+0xf>
		n++;
	return n;
  80120d:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801210:	c9                   	leave  
  801211:	c3                   	ret    

00801212 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801212:	55                   	push   %ebp
  801213:	89 e5                	mov    %esp,%ebp
  801215:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801218:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80121f:	eb 09                	jmp    80122a <strnlen+0x18>
		n++;
  801221:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801224:	ff 45 08             	incl   0x8(%ebp)
  801227:	ff 4d 0c             	decl   0xc(%ebp)
  80122a:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80122e:	74 09                	je     801239 <strnlen+0x27>
  801230:	8b 45 08             	mov    0x8(%ebp),%eax
  801233:	8a 00                	mov    (%eax),%al
  801235:	84 c0                	test   %al,%al
  801237:	75 e8                	jne    801221 <strnlen+0xf>
		n++;
	return n;
  801239:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80123c:	c9                   	leave  
  80123d:	c3                   	ret    

0080123e <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  80123e:	55                   	push   %ebp
  80123f:	89 e5                	mov    %esp,%ebp
  801241:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  801244:	8b 45 08             	mov    0x8(%ebp),%eax
  801247:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  80124a:	90                   	nop
  80124b:	8b 45 08             	mov    0x8(%ebp),%eax
  80124e:	8d 50 01             	lea    0x1(%eax),%edx
  801251:	89 55 08             	mov    %edx,0x8(%ebp)
  801254:	8b 55 0c             	mov    0xc(%ebp),%edx
  801257:	8d 4a 01             	lea    0x1(%edx),%ecx
  80125a:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  80125d:	8a 12                	mov    (%edx),%dl
  80125f:	88 10                	mov    %dl,(%eax)
  801261:	8a 00                	mov    (%eax),%al
  801263:	84 c0                	test   %al,%al
  801265:	75 e4                	jne    80124b <strcpy+0xd>
		/* do nothing */;
	return ret;
  801267:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80126a:	c9                   	leave  
  80126b:	c3                   	ret    

0080126c <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  80126c:	55                   	push   %ebp
  80126d:	89 e5                	mov    %esp,%ebp
  80126f:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  801272:	8b 45 08             	mov    0x8(%ebp),%eax
  801275:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  801278:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80127f:	eb 1f                	jmp    8012a0 <strncpy+0x34>
		*dst++ = *src;
  801281:	8b 45 08             	mov    0x8(%ebp),%eax
  801284:	8d 50 01             	lea    0x1(%eax),%edx
  801287:	89 55 08             	mov    %edx,0x8(%ebp)
  80128a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80128d:	8a 12                	mov    (%edx),%dl
  80128f:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801291:	8b 45 0c             	mov    0xc(%ebp),%eax
  801294:	8a 00                	mov    (%eax),%al
  801296:	84 c0                	test   %al,%al
  801298:	74 03                	je     80129d <strncpy+0x31>
			src++;
  80129a:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  80129d:	ff 45 fc             	incl   -0x4(%ebp)
  8012a0:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012a3:	3b 45 10             	cmp    0x10(%ebp),%eax
  8012a6:	72 d9                	jb     801281 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  8012a8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8012ab:	c9                   	leave  
  8012ac:	c3                   	ret    

008012ad <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  8012ad:	55                   	push   %ebp
  8012ae:	89 e5                	mov    %esp,%ebp
  8012b0:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  8012b3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012b6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  8012b9:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012bd:	74 30                	je     8012ef <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  8012bf:	eb 16                	jmp    8012d7 <strlcpy+0x2a>
			*dst++ = *src++;
  8012c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8012c4:	8d 50 01             	lea    0x1(%eax),%edx
  8012c7:	89 55 08             	mov    %edx,0x8(%ebp)
  8012ca:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012cd:	8d 4a 01             	lea    0x1(%edx),%ecx
  8012d0:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8012d3:	8a 12                	mov    (%edx),%dl
  8012d5:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  8012d7:	ff 4d 10             	decl   0x10(%ebp)
  8012da:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8012de:	74 09                	je     8012e9 <strlcpy+0x3c>
  8012e0:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012e3:	8a 00                	mov    (%eax),%al
  8012e5:	84 c0                	test   %al,%al
  8012e7:	75 d8                	jne    8012c1 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  8012e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ec:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  8012ef:	8b 55 08             	mov    0x8(%ebp),%edx
  8012f2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8012f5:	29 c2                	sub    %eax,%edx
  8012f7:	89 d0                	mov    %edx,%eax
}
  8012f9:	c9                   	leave  
  8012fa:	c3                   	ret    

008012fb <strcmp>:

int
strcmp(const char *p, const char *q)
{
  8012fb:	55                   	push   %ebp
  8012fc:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  8012fe:	eb 06                	jmp    801306 <strcmp+0xb>
		p++, q++;
  801300:	ff 45 08             	incl   0x8(%ebp)
  801303:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  801306:	8b 45 08             	mov    0x8(%ebp),%eax
  801309:	8a 00                	mov    (%eax),%al
  80130b:	84 c0                	test   %al,%al
  80130d:	74 0e                	je     80131d <strcmp+0x22>
  80130f:	8b 45 08             	mov    0x8(%ebp),%eax
  801312:	8a 10                	mov    (%eax),%dl
  801314:	8b 45 0c             	mov    0xc(%ebp),%eax
  801317:	8a 00                	mov    (%eax),%al
  801319:	38 c2                	cmp    %al,%dl
  80131b:	74 e3                	je     801300 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  80131d:	8b 45 08             	mov    0x8(%ebp),%eax
  801320:	8a 00                	mov    (%eax),%al
  801322:	0f b6 d0             	movzbl %al,%edx
  801325:	8b 45 0c             	mov    0xc(%ebp),%eax
  801328:	8a 00                	mov    (%eax),%al
  80132a:	0f b6 c0             	movzbl %al,%eax
  80132d:	29 c2                	sub    %eax,%edx
  80132f:	89 d0                	mov    %edx,%eax
}
  801331:	5d                   	pop    %ebp
  801332:	c3                   	ret    

00801333 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  801333:	55                   	push   %ebp
  801334:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  801336:	eb 09                	jmp    801341 <strncmp+0xe>
		n--, p++, q++;
  801338:	ff 4d 10             	decl   0x10(%ebp)
  80133b:	ff 45 08             	incl   0x8(%ebp)
  80133e:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  801341:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801345:	74 17                	je     80135e <strncmp+0x2b>
  801347:	8b 45 08             	mov    0x8(%ebp),%eax
  80134a:	8a 00                	mov    (%eax),%al
  80134c:	84 c0                	test   %al,%al
  80134e:	74 0e                	je     80135e <strncmp+0x2b>
  801350:	8b 45 08             	mov    0x8(%ebp),%eax
  801353:	8a 10                	mov    (%eax),%dl
  801355:	8b 45 0c             	mov    0xc(%ebp),%eax
  801358:	8a 00                	mov    (%eax),%al
  80135a:	38 c2                	cmp    %al,%dl
  80135c:	74 da                	je     801338 <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  80135e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801362:	75 07                	jne    80136b <strncmp+0x38>
		return 0;
  801364:	b8 00 00 00 00       	mov    $0x0,%eax
  801369:	eb 14                	jmp    80137f <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  80136b:	8b 45 08             	mov    0x8(%ebp),%eax
  80136e:	8a 00                	mov    (%eax),%al
  801370:	0f b6 d0             	movzbl %al,%edx
  801373:	8b 45 0c             	mov    0xc(%ebp),%eax
  801376:	8a 00                	mov    (%eax),%al
  801378:	0f b6 c0             	movzbl %al,%eax
  80137b:	29 c2                	sub    %eax,%edx
  80137d:	89 d0                	mov    %edx,%eax
}
  80137f:	5d                   	pop    %ebp
  801380:	c3                   	ret    

00801381 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  801381:	55                   	push   %ebp
  801382:	89 e5                	mov    %esp,%ebp
  801384:	83 ec 04             	sub    $0x4,%esp
  801387:	8b 45 0c             	mov    0xc(%ebp),%eax
  80138a:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  80138d:	eb 12                	jmp    8013a1 <strchr+0x20>
		if (*s == c)
  80138f:	8b 45 08             	mov    0x8(%ebp),%eax
  801392:	8a 00                	mov    (%eax),%al
  801394:	3a 45 fc             	cmp    -0x4(%ebp),%al
  801397:	75 05                	jne    80139e <strchr+0x1d>
			return (char *) s;
  801399:	8b 45 08             	mov    0x8(%ebp),%eax
  80139c:	eb 11                	jmp    8013af <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  80139e:	ff 45 08             	incl   0x8(%ebp)
  8013a1:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a4:	8a 00                	mov    (%eax),%al
  8013a6:	84 c0                	test   %al,%al
  8013a8:	75 e5                	jne    80138f <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  8013aa:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8013af:	c9                   	leave  
  8013b0:	c3                   	ret    

008013b1 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  8013b1:	55                   	push   %ebp
  8013b2:	89 e5                	mov    %esp,%ebp
  8013b4:	83 ec 04             	sub    $0x4,%esp
  8013b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013ba:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  8013bd:	eb 0d                	jmp    8013cc <strfind+0x1b>
		if (*s == c)
  8013bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c2:	8a 00                	mov    (%eax),%al
  8013c4:	3a 45 fc             	cmp    -0x4(%ebp),%al
  8013c7:	74 0e                	je     8013d7 <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  8013c9:	ff 45 08             	incl   0x8(%ebp)
  8013cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8013cf:	8a 00                	mov    (%eax),%al
  8013d1:	84 c0                	test   %al,%al
  8013d3:	75 ea                	jne    8013bf <strfind+0xe>
  8013d5:	eb 01                	jmp    8013d8 <strfind+0x27>
		if (*s == c)
			break;
  8013d7:	90                   	nop
	return (char *) s;
  8013d8:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8013db:	c9                   	leave  
  8013dc:	c3                   	ret    

008013dd <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  8013dd:	55                   	push   %ebp
  8013de:	89 e5                	mov    %esp,%ebp
  8013e0:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  8013e3:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e6:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  8013e9:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8013ed:	76 63                	jbe    801452 <memset+0x75>
		uint64 data_block = c;
  8013ef:	8b 45 0c             	mov    0xc(%ebp),%eax
  8013f2:	99                   	cltd   
  8013f3:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8013f6:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  8013f9:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8013fc:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8013ff:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801403:	c1 e0 08             	shl    $0x8,%eax
  801406:	09 45 f0             	or     %eax,-0x10(%ebp)
  801409:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  80140c:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80140f:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801412:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  801416:	c1 e0 10             	shl    $0x10,%eax
  801419:	09 45 f0             	or     %eax,-0x10(%ebp)
  80141c:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  80141f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801422:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801425:	89 c2                	mov    %eax,%edx
  801427:	b8 00 00 00 00       	mov    $0x0,%eax
  80142c:	09 45 f0             	or     %eax,-0x10(%ebp)
  80142f:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  801432:	eb 18                	jmp    80144c <memset+0x6f>
			*p64++ = data_block, n -= 8;
  801434:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801437:	8d 41 08             	lea    0x8(%ecx),%eax
  80143a:	89 45 fc             	mov    %eax,-0x4(%ebp)
  80143d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801440:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801443:	89 01                	mov    %eax,(%ecx)
  801445:	89 51 04             	mov    %edx,0x4(%ecx)
  801448:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  80144c:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801450:	77 e2                	ja     801434 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  801452:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801456:	74 23                	je     80147b <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  801458:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80145b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  80145e:	eb 0e                	jmp    80146e <memset+0x91>
			*p8++ = (uint8)c;
  801460:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801463:	8d 50 01             	lea    0x1(%eax),%edx
  801466:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801469:	8b 55 0c             	mov    0xc(%ebp),%edx
  80146c:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  80146e:	8b 45 10             	mov    0x10(%ebp),%eax
  801471:	8d 50 ff             	lea    -0x1(%eax),%edx
  801474:	89 55 10             	mov    %edx,0x10(%ebp)
  801477:	85 c0                	test   %eax,%eax
  801479:	75 e5                	jne    801460 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  80147b:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80147e:	c9                   	leave  
  80147f:	c3                   	ret    

00801480 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  801480:	55                   	push   %ebp
  801481:	89 e5                	mov    %esp,%ebp
  801483:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  801486:	8b 45 0c             	mov    0xc(%ebp),%eax
  801489:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  80148c:	8b 45 08             	mov    0x8(%ebp),%eax
  80148f:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801492:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801496:	76 24                	jbe    8014bc <memcpy+0x3c>
		while(n >= 8){
  801498:	eb 1c                	jmp    8014b6 <memcpy+0x36>
			*d64 = *s64;
  80149a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80149d:	8b 50 04             	mov    0x4(%eax),%edx
  8014a0:	8b 00                	mov    (%eax),%eax
  8014a2:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  8014a5:	89 01                	mov    %eax,(%ecx)
  8014a7:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  8014aa:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  8014ae:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  8014b2:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  8014b6:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8014ba:	77 de                	ja     80149a <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  8014bc:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014c0:	74 31                	je     8014f3 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  8014c2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8014c5:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  8014c8:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8014cb:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  8014ce:	eb 16                	jmp    8014e6 <memcpy+0x66>
			*d8++ = *s8++;
  8014d0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8014d3:	8d 50 01             	lea    0x1(%eax),%edx
  8014d6:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8014d9:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8014dc:	8d 4a 01             	lea    0x1(%edx),%ecx
  8014df:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  8014e2:	8a 12                	mov    (%edx),%dl
  8014e4:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  8014e6:	8b 45 10             	mov    0x10(%ebp),%eax
  8014e9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8014ec:	89 55 10             	mov    %edx,0x10(%ebp)
  8014ef:	85 c0                	test   %eax,%eax
  8014f1:	75 dd                	jne    8014d0 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  8014f3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8014f6:	c9                   	leave  
  8014f7:	c3                   	ret    

008014f8 <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  8014f8:	55                   	push   %ebp
  8014f9:	89 e5                	mov    %esp,%ebp
  8014fb:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  8014fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  801501:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801504:	8b 45 08             	mov    0x8(%ebp),%eax
  801507:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80150a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80150d:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801510:	73 50                	jae    801562 <memmove+0x6a>
  801512:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801515:	8b 45 10             	mov    0x10(%ebp),%eax
  801518:	01 d0                	add    %edx,%eax
  80151a:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  80151d:	76 43                	jbe    801562 <memmove+0x6a>
		s += n;
  80151f:	8b 45 10             	mov    0x10(%ebp),%eax
  801522:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801525:	8b 45 10             	mov    0x10(%ebp),%eax
  801528:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80152b:	eb 10                	jmp    80153d <memmove+0x45>
			*--d = *--s;
  80152d:	ff 4d f8             	decl   -0x8(%ebp)
  801530:	ff 4d fc             	decl   -0x4(%ebp)
  801533:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801536:	8a 10                	mov    (%eax),%dl
  801538:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80153b:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  80153d:	8b 45 10             	mov    0x10(%ebp),%eax
  801540:	8d 50 ff             	lea    -0x1(%eax),%edx
  801543:	89 55 10             	mov    %edx,0x10(%ebp)
  801546:	85 c0                	test   %eax,%eax
  801548:	75 e3                	jne    80152d <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  80154a:	eb 23                	jmp    80156f <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  80154c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80154f:	8d 50 01             	lea    0x1(%eax),%edx
  801552:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801555:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801558:	8d 4a 01             	lea    0x1(%edx),%ecx
  80155b:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  80155e:	8a 12                	mov    (%edx),%dl
  801560:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  801562:	8b 45 10             	mov    0x10(%ebp),%eax
  801565:	8d 50 ff             	lea    -0x1(%eax),%edx
  801568:	89 55 10             	mov    %edx,0x10(%ebp)
  80156b:	85 c0                	test   %eax,%eax
  80156d:	75 dd                	jne    80154c <memmove+0x54>
			*d++ = *s++;

	return dst;
  80156f:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801572:	c9                   	leave  
  801573:	c3                   	ret    

00801574 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  801574:	55                   	push   %ebp
  801575:	89 e5                	mov    %esp,%ebp
  801577:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  80157a:	8b 45 08             	mov    0x8(%ebp),%eax
  80157d:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  801580:	8b 45 0c             	mov    0xc(%ebp),%eax
  801583:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  801586:	eb 2a                	jmp    8015b2 <memcmp+0x3e>
		if (*s1 != *s2)
  801588:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80158b:	8a 10                	mov    (%eax),%dl
  80158d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801590:	8a 00                	mov    (%eax),%al
  801592:	38 c2                	cmp    %al,%dl
  801594:	74 16                	je     8015ac <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  801596:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801599:	8a 00                	mov    (%eax),%al
  80159b:	0f b6 d0             	movzbl %al,%edx
  80159e:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015a1:	8a 00                	mov    (%eax),%al
  8015a3:	0f b6 c0             	movzbl %al,%eax
  8015a6:	29 c2                	sub    %eax,%edx
  8015a8:	89 d0                	mov    %edx,%eax
  8015aa:	eb 18                	jmp    8015c4 <memcmp+0x50>
		s1++, s2++;
  8015ac:	ff 45 fc             	incl   -0x4(%ebp)
  8015af:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  8015b2:	8b 45 10             	mov    0x10(%ebp),%eax
  8015b5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015b8:	89 55 10             	mov    %edx,0x10(%ebp)
  8015bb:	85 c0                	test   %eax,%eax
  8015bd:	75 c9                	jne    801588 <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  8015bf:	b8 00 00 00 00       	mov    $0x0,%eax
}
  8015c4:	c9                   	leave  
  8015c5:	c3                   	ret    

008015c6 <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  8015c6:	55                   	push   %ebp
  8015c7:	89 e5                	mov    %esp,%ebp
  8015c9:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  8015cc:	8b 55 08             	mov    0x8(%ebp),%edx
  8015cf:	8b 45 10             	mov    0x10(%ebp),%eax
  8015d2:	01 d0                	add    %edx,%eax
  8015d4:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  8015d7:	eb 15                	jmp    8015ee <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  8015d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8015dc:	8a 00                	mov    (%eax),%al
  8015de:	0f b6 d0             	movzbl %al,%edx
  8015e1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015e4:	0f b6 c0             	movzbl %al,%eax
  8015e7:	39 c2                	cmp    %eax,%edx
  8015e9:	74 0d                	je     8015f8 <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  8015eb:	ff 45 08             	incl   0x8(%ebp)
  8015ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8015f1:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8015f4:	72 e3                	jb     8015d9 <memfind+0x13>
  8015f6:	eb 01                	jmp    8015f9 <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  8015f8:	90                   	nop
	return (void *) s;
  8015f9:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015fc:	c9                   	leave  
  8015fd:	c3                   	ret    

008015fe <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  8015fe:	55                   	push   %ebp
  8015ff:	89 e5                	mov    %esp,%ebp
  801601:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801604:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80160b:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801612:	eb 03                	jmp    801617 <strtol+0x19>
		s++;
  801614:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801617:	8b 45 08             	mov    0x8(%ebp),%eax
  80161a:	8a 00                	mov    (%eax),%al
  80161c:	3c 20                	cmp    $0x20,%al
  80161e:	74 f4                	je     801614 <strtol+0x16>
  801620:	8b 45 08             	mov    0x8(%ebp),%eax
  801623:	8a 00                	mov    (%eax),%al
  801625:	3c 09                	cmp    $0x9,%al
  801627:	74 eb                	je     801614 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  801629:	8b 45 08             	mov    0x8(%ebp),%eax
  80162c:	8a 00                	mov    (%eax),%al
  80162e:	3c 2b                	cmp    $0x2b,%al
  801630:	75 05                	jne    801637 <strtol+0x39>
		s++;
  801632:	ff 45 08             	incl   0x8(%ebp)
  801635:	eb 13                	jmp    80164a <strtol+0x4c>
	else if (*s == '-')
  801637:	8b 45 08             	mov    0x8(%ebp),%eax
  80163a:	8a 00                	mov    (%eax),%al
  80163c:	3c 2d                	cmp    $0x2d,%al
  80163e:	75 0a                	jne    80164a <strtol+0x4c>
		s++, neg = 1;
  801640:	ff 45 08             	incl   0x8(%ebp)
  801643:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  80164a:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80164e:	74 06                	je     801656 <strtol+0x58>
  801650:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  801654:	75 20                	jne    801676 <strtol+0x78>
  801656:	8b 45 08             	mov    0x8(%ebp),%eax
  801659:	8a 00                	mov    (%eax),%al
  80165b:	3c 30                	cmp    $0x30,%al
  80165d:	75 17                	jne    801676 <strtol+0x78>
  80165f:	8b 45 08             	mov    0x8(%ebp),%eax
  801662:	40                   	inc    %eax
  801663:	8a 00                	mov    (%eax),%al
  801665:	3c 78                	cmp    $0x78,%al
  801667:	75 0d                	jne    801676 <strtol+0x78>
		s += 2, base = 16;
  801669:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  80166d:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  801674:	eb 28                	jmp    80169e <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  801676:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  80167a:	75 15                	jne    801691 <strtol+0x93>
  80167c:	8b 45 08             	mov    0x8(%ebp),%eax
  80167f:	8a 00                	mov    (%eax),%al
  801681:	3c 30                	cmp    $0x30,%al
  801683:	75 0c                	jne    801691 <strtol+0x93>
		s++, base = 8;
  801685:	ff 45 08             	incl   0x8(%ebp)
  801688:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  80168f:	eb 0d                	jmp    80169e <strtol+0xa0>
	else if (base == 0)
  801691:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801695:	75 07                	jne    80169e <strtol+0xa0>
		base = 10;
  801697:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  80169e:	8b 45 08             	mov    0x8(%ebp),%eax
  8016a1:	8a 00                	mov    (%eax),%al
  8016a3:	3c 2f                	cmp    $0x2f,%al
  8016a5:	7e 19                	jle    8016c0 <strtol+0xc2>
  8016a7:	8b 45 08             	mov    0x8(%ebp),%eax
  8016aa:	8a 00                	mov    (%eax),%al
  8016ac:	3c 39                	cmp    $0x39,%al
  8016ae:	7f 10                	jg     8016c0 <strtol+0xc2>
			dig = *s - '0';
  8016b0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016b3:	8a 00                	mov    (%eax),%al
  8016b5:	0f be c0             	movsbl %al,%eax
  8016b8:	83 e8 30             	sub    $0x30,%eax
  8016bb:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016be:	eb 42                	jmp    801702 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  8016c0:	8b 45 08             	mov    0x8(%ebp),%eax
  8016c3:	8a 00                	mov    (%eax),%al
  8016c5:	3c 60                	cmp    $0x60,%al
  8016c7:	7e 19                	jle    8016e2 <strtol+0xe4>
  8016c9:	8b 45 08             	mov    0x8(%ebp),%eax
  8016cc:	8a 00                	mov    (%eax),%al
  8016ce:	3c 7a                	cmp    $0x7a,%al
  8016d0:	7f 10                	jg     8016e2 <strtol+0xe4>
			dig = *s - 'a' + 10;
  8016d2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016d5:	8a 00                	mov    (%eax),%al
  8016d7:	0f be c0             	movsbl %al,%eax
  8016da:	83 e8 57             	sub    $0x57,%eax
  8016dd:	89 45 f4             	mov    %eax,-0xc(%ebp)
  8016e0:	eb 20                	jmp    801702 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  8016e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8016e5:	8a 00                	mov    (%eax),%al
  8016e7:	3c 40                	cmp    $0x40,%al
  8016e9:	7e 39                	jle    801724 <strtol+0x126>
  8016eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8016ee:	8a 00                	mov    (%eax),%al
  8016f0:	3c 5a                	cmp    $0x5a,%al
  8016f2:	7f 30                	jg     801724 <strtol+0x126>
			dig = *s - 'A' + 10;
  8016f4:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f7:	8a 00                	mov    (%eax),%al
  8016f9:	0f be c0             	movsbl %al,%eax
  8016fc:	83 e8 37             	sub    $0x37,%eax
  8016ff:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801702:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801705:	3b 45 10             	cmp    0x10(%ebp),%eax
  801708:	7d 19                	jge    801723 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80170a:	ff 45 08             	incl   0x8(%ebp)
  80170d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801710:	0f af 45 10          	imul   0x10(%ebp),%eax
  801714:	89 c2                	mov    %eax,%edx
  801716:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801719:	01 d0                	add    %edx,%eax
  80171b:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  80171e:	e9 7b ff ff ff       	jmp    80169e <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801723:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801724:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  801728:	74 08                	je     801732 <strtol+0x134>
		*endptr = (char *) s;
  80172a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80172d:	8b 55 08             	mov    0x8(%ebp),%edx
  801730:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  801732:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  801736:	74 07                	je     80173f <strtol+0x141>
  801738:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80173b:	f7 d8                	neg    %eax
  80173d:	eb 03                	jmp    801742 <strtol+0x144>
  80173f:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801742:	c9                   	leave  
  801743:	c3                   	ret    

00801744 <ltostr>:

void
ltostr(long value, char *str)
{
  801744:	55                   	push   %ebp
  801745:	89 e5                	mov    %esp,%ebp
  801747:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  80174a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  801751:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  801758:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80175c:	79 13                	jns    801771 <ltostr+0x2d>
	{
		neg = 1;
  80175e:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  801765:	8b 45 0c             	mov    0xc(%ebp),%eax
  801768:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  80176b:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  80176e:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  801771:	8b 45 08             	mov    0x8(%ebp),%eax
  801774:	b9 0a 00 00 00       	mov    $0xa,%ecx
  801779:	99                   	cltd   
  80177a:	f7 f9                	idiv   %ecx
  80177c:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  80177f:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801782:	8d 50 01             	lea    0x1(%eax),%edx
  801785:	89 55 f8             	mov    %edx,-0x8(%ebp)
  801788:	89 c2                	mov    %eax,%edx
  80178a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80178d:	01 d0                	add    %edx,%eax
  80178f:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801792:	83 c2 30             	add    $0x30,%edx
  801795:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  801797:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80179a:	b8 67 66 66 66       	mov    $0x66666667,%eax
  80179f:	f7 e9                	imul   %ecx
  8017a1:	c1 fa 02             	sar    $0x2,%edx
  8017a4:	89 c8                	mov    %ecx,%eax
  8017a6:	c1 f8 1f             	sar    $0x1f,%eax
  8017a9:	29 c2                	sub    %eax,%edx
  8017ab:	89 d0                	mov    %edx,%eax
  8017ad:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  8017b0:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8017b4:	75 bb                	jne    801771 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  8017b6:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  8017bd:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8017c0:	48                   	dec    %eax
  8017c1:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  8017c4:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8017c8:	74 3d                	je     801807 <ltostr+0xc3>
		start = 1 ;
  8017ca:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  8017d1:	eb 34                	jmp    801807 <ltostr+0xc3>
	{
		char tmp = str[start] ;
  8017d3:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017d6:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017d9:	01 d0                	add    %edx,%eax
  8017db:	8a 00                	mov    (%eax),%al
  8017dd:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  8017e0:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8017e3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017e6:	01 c2                	add    %eax,%edx
  8017e8:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  8017eb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017ee:	01 c8                	add    %ecx,%eax
  8017f0:	8a 00                	mov    (%eax),%al
  8017f2:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  8017f4:	8b 55 f0             	mov    -0x10(%ebp),%edx
  8017f7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8017fa:	01 c2                	add    %eax,%edx
  8017fc:	8a 45 eb             	mov    -0x15(%ebp),%al
  8017ff:	88 02                	mov    %al,(%edx)
		start++ ;
  801801:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801804:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  801807:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80180a:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  80180d:	7c c4                	jl     8017d3 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  80180f:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801812:	8b 45 0c             	mov    0xc(%ebp),%eax
  801815:	01 d0                	add    %edx,%eax
  801817:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80181a:	90                   	nop
  80181b:	c9                   	leave  
  80181c:	c3                   	ret    

0080181d <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  80181d:	55                   	push   %ebp
  80181e:	89 e5                	mov    %esp,%ebp
  801820:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801823:	ff 75 08             	pushl  0x8(%ebp)
  801826:	e8 c4 f9 ff ff       	call   8011ef <strlen>
  80182b:	83 c4 04             	add    $0x4,%esp
  80182e:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  801831:	ff 75 0c             	pushl  0xc(%ebp)
  801834:	e8 b6 f9 ff ff       	call   8011ef <strlen>
  801839:	83 c4 04             	add    $0x4,%esp
  80183c:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  80183f:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  801846:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80184d:	eb 17                	jmp    801866 <strcconcat+0x49>
		final[s] = str1[s] ;
  80184f:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801852:	8b 45 10             	mov    0x10(%ebp),%eax
  801855:	01 c2                	add    %eax,%edx
  801857:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  80185a:	8b 45 08             	mov    0x8(%ebp),%eax
  80185d:	01 c8                	add    %ecx,%eax
  80185f:	8a 00                	mov    (%eax),%al
  801861:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  801863:	ff 45 fc             	incl   -0x4(%ebp)
  801866:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801869:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  80186c:	7c e1                	jl     80184f <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  80186e:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  801875:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  80187c:	eb 1f                	jmp    80189d <strcconcat+0x80>
		final[s++] = str2[i] ;
  80187e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801881:	8d 50 01             	lea    0x1(%eax),%edx
  801884:	89 55 fc             	mov    %edx,-0x4(%ebp)
  801887:	89 c2                	mov    %eax,%edx
  801889:	8b 45 10             	mov    0x10(%ebp),%eax
  80188c:	01 c2                	add    %eax,%edx
  80188e:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801891:	8b 45 0c             	mov    0xc(%ebp),%eax
  801894:	01 c8                	add    %ecx,%eax
  801896:	8a 00                	mov    (%eax),%al
  801898:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  80189a:	ff 45 f8             	incl   -0x8(%ebp)
  80189d:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018a0:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  8018a3:	7c d9                	jl     80187e <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  8018a5:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8018a8:	8b 45 10             	mov    0x10(%ebp),%eax
  8018ab:	01 d0                	add    %edx,%eax
  8018ad:	c6 00 00             	movb   $0x0,(%eax)
}
  8018b0:	90                   	nop
  8018b1:	c9                   	leave  
  8018b2:	c3                   	ret    

008018b3 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  8018b3:	55                   	push   %ebp
  8018b4:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  8018b6:	8b 45 14             	mov    0x14(%ebp),%eax
  8018b9:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  8018bf:	8b 45 14             	mov    0x14(%ebp),%eax
  8018c2:	8b 00                	mov    (%eax),%eax
  8018c4:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8018cb:	8b 45 10             	mov    0x10(%ebp),%eax
  8018ce:	01 d0                	add    %edx,%eax
  8018d0:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018d6:	eb 0c                	jmp    8018e4 <strsplit+0x31>
			*string++ = 0;
  8018d8:	8b 45 08             	mov    0x8(%ebp),%eax
  8018db:	8d 50 01             	lea    0x1(%eax),%edx
  8018de:	89 55 08             	mov    %edx,0x8(%ebp)
  8018e1:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  8018e4:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e7:	8a 00                	mov    (%eax),%al
  8018e9:	84 c0                	test   %al,%al
  8018eb:	74 18                	je     801905 <strsplit+0x52>
  8018ed:	8b 45 08             	mov    0x8(%ebp),%eax
  8018f0:	8a 00                	mov    (%eax),%al
  8018f2:	0f be c0             	movsbl %al,%eax
  8018f5:	50                   	push   %eax
  8018f6:	ff 75 0c             	pushl  0xc(%ebp)
  8018f9:	e8 83 fa ff ff       	call   801381 <strchr>
  8018fe:	83 c4 08             	add    $0x8,%esp
  801901:	85 c0                	test   %eax,%eax
  801903:	75 d3                	jne    8018d8 <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801905:	8b 45 08             	mov    0x8(%ebp),%eax
  801908:	8a 00                	mov    (%eax),%al
  80190a:	84 c0                	test   %al,%al
  80190c:	74 5a                	je     801968 <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  80190e:	8b 45 14             	mov    0x14(%ebp),%eax
  801911:	8b 00                	mov    (%eax),%eax
  801913:	83 f8 0f             	cmp    $0xf,%eax
  801916:	75 07                	jne    80191f <strsplit+0x6c>
		{
			return 0;
  801918:	b8 00 00 00 00       	mov    $0x0,%eax
  80191d:	eb 66                	jmp    801985 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  80191f:	8b 45 14             	mov    0x14(%ebp),%eax
  801922:	8b 00                	mov    (%eax),%eax
  801924:	8d 48 01             	lea    0x1(%eax),%ecx
  801927:	8b 55 14             	mov    0x14(%ebp),%edx
  80192a:	89 0a                	mov    %ecx,(%edx)
  80192c:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801933:	8b 45 10             	mov    0x10(%ebp),%eax
  801936:	01 c2                	add    %eax,%edx
  801938:	8b 45 08             	mov    0x8(%ebp),%eax
  80193b:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  80193d:	eb 03                	jmp    801942 <strsplit+0x8f>
			string++;
  80193f:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801942:	8b 45 08             	mov    0x8(%ebp),%eax
  801945:	8a 00                	mov    (%eax),%al
  801947:	84 c0                	test   %al,%al
  801949:	74 8b                	je     8018d6 <strsplit+0x23>
  80194b:	8b 45 08             	mov    0x8(%ebp),%eax
  80194e:	8a 00                	mov    (%eax),%al
  801950:	0f be c0             	movsbl %al,%eax
  801953:	50                   	push   %eax
  801954:	ff 75 0c             	pushl  0xc(%ebp)
  801957:	e8 25 fa ff ff       	call   801381 <strchr>
  80195c:	83 c4 08             	add    $0x8,%esp
  80195f:	85 c0                	test   %eax,%eax
  801961:	74 dc                	je     80193f <strsplit+0x8c>
			string++;
	}
  801963:	e9 6e ff ff ff       	jmp    8018d6 <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801968:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801969:	8b 45 14             	mov    0x14(%ebp),%eax
  80196c:	8b 00                	mov    (%eax),%eax
  80196e:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801975:	8b 45 10             	mov    0x10(%ebp),%eax
  801978:	01 d0                	add    %edx,%eax
  80197a:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801980:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801985:	c9                   	leave  
  801986:	c3                   	ret    

00801987 <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801987:	55                   	push   %ebp
  801988:	89 e5                	mov    %esp,%ebp
  80198a:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  80198d:	8b 45 08             	mov    0x8(%ebp),%eax
  801990:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801993:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  80199a:	eb 4a                	jmp    8019e6 <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  80199c:	8b 55 fc             	mov    -0x4(%ebp),%edx
  80199f:	8b 45 08             	mov    0x8(%ebp),%eax
  8019a2:	01 c2                	add    %eax,%edx
  8019a4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019a7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019aa:	01 c8                	add    %ecx,%eax
  8019ac:	8a 00                	mov    (%eax),%al
  8019ae:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  8019b0:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019b3:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019b6:	01 d0                	add    %edx,%eax
  8019b8:	8a 00                	mov    (%eax),%al
  8019ba:	3c 40                	cmp    $0x40,%al
  8019bc:	7e 25                	jle    8019e3 <str2lower+0x5c>
  8019be:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019c1:	8b 45 0c             	mov    0xc(%ebp),%eax
  8019c4:	01 d0                	add    %edx,%eax
  8019c6:	8a 00                	mov    (%eax),%al
  8019c8:	3c 5a                	cmp    $0x5a,%al
  8019ca:	7f 17                	jg     8019e3 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  8019cc:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019cf:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d2:	01 d0                	add    %edx,%eax
  8019d4:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019d7:	8b 55 08             	mov    0x8(%ebp),%edx
  8019da:	01 ca                	add    %ecx,%edx
  8019dc:	8a 12                	mov    (%edx),%dl
  8019de:	83 c2 20             	add    $0x20,%edx
  8019e1:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  8019e3:	ff 45 fc             	incl   -0x4(%ebp)
  8019e6:	ff 75 0c             	pushl  0xc(%ebp)
  8019e9:	e8 01 f8 ff ff       	call   8011ef <strlen>
  8019ee:	83 c4 04             	add    $0x4,%esp
  8019f1:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  8019f4:	7f a6                	jg     80199c <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  8019f6:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8019f9:	c9                   	leave  
  8019fa:	c3                   	ret    

008019fb <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  8019fb:	55                   	push   %ebp
  8019fc:	89 e5                	mov    %esp,%ebp
  8019fe:	57                   	push   %edi
  8019ff:	56                   	push   %esi
  801a00:	53                   	push   %ebx
  801a01:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  801a04:	8b 45 08             	mov    0x8(%ebp),%eax
  801a07:	8b 55 0c             	mov    0xc(%ebp),%edx
  801a0a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801a0d:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801a10:	8b 7d 18             	mov    0x18(%ebp),%edi
  801a13:	8b 75 1c             	mov    0x1c(%ebp),%esi
  801a16:	cd 30                	int    $0x30
  801a18:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  801a1b:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801a1e:	83 c4 10             	add    $0x10,%esp
  801a21:	5b                   	pop    %ebx
  801a22:	5e                   	pop    %esi
  801a23:	5f                   	pop    %edi
  801a24:	5d                   	pop    %ebp
  801a25:	c3                   	ret    

00801a26 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  801a26:	55                   	push   %ebp
  801a27:	89 e5                	mov    %esp,%ebp
  801a29:	83 ec 04             	sub    $0x4,%esp
  801a2c:	8b 45 10             	mov    0x10(%ebp),%eax
  801a2f:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  801a32:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801a35:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801a39:	8b 45 08             	mov    0x8(%ebp),%eax
  801a3c:	6a 00                	push   $0x0
  801a3e:	51                   	push   %ecx
  801a3f:	52                   	push   %edx
  801a40:	ff 75 0c             	pushl  0xc(%ebp)
  801a43:	50                   	push   %eax
  801a44:	6a 00                	push   $0x0
  801a46:	e8 b0 ff ff ff       	call   8019fb <syscall>
  801a4b:	83 c4 18             	add    $0x18,%esp
}
  801a4e:	90                   	nop
  801a4f:	c9                   	leave  
  801a50:	c3                   	ret    

00801a51 <sys_cgetc>:

int
sys_cgetc(void)
{
  801a51:	55                   	push   %ebp
  801a52:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  801a54:	6a 00                	push   $0x0
  801a56:	6a 00                	push   $0x0
  801a58:	6a 00                	push   $0x0
  801a5a:	6a 00                	push   $0x0
  801a5c:	6a 00                	push   $0x0
  801a5e:	6a 02                	push   $0x2
  801a60:	e8 96 ff ff ff       	call   8019fb <syscall>
  801a65:	83 c4 18             	add    $0x18,%esp
}
  801a68:	c9                   	leave  
  801a69:	c3                   	ret    

00801a6a <sys_lock_cons>:

void sys_lock_cons(void)
{
  801a6a:	55                   	push   %ebp
  801a6b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  801a6d:	6a 00                	push   $0x0
  801a6f:	6a 00                	push   $0x0
  801a71:	6a 00                	push   $0x0
  801a73:	6a 00                	push   $0x0
  801a75:	6a 00                	push   $0x0
  801a77:	6a 03                	push   $0x3
  801a79:	e8 7d ff ff ff       	call   8019fb <syscall>
  801a7e:	83 c4 18             	add    $0x18,%esp
}
  801a81:	90                   	nop
  801a82:	c9                   	leave  
  801a83:	c3                   	ret    

00801a84 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  801a84:	55                   	push   %ebp
  801a85:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  801a87:	6a 00                	push   $0x0
  801a89:	6a 00                	push   $0x0
  801a8b:	6a 00                	push   $0x0
  801a8d:	6a 00                	push   $0x0
  801a8f:	6a 00                	push   $0x0
  801a91:	6a 04                	push   $0x4
  801a93:	e8 63 ff ff ff       	call   8019fb <syscall>
  801a98:	83 c4 18             	add    $0x18,%esp
}
  801a9b:	90                   	nop
  801a9c:	c9                   	leave  
  801a9d:	c3                   	ret    

00801a9e <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  801a9e:	55                   	push   %ebp
  801a9f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  801aa1:	8b 55 0c             	mov    0xc(%ebp),%edx
  801aa4:	8b 45 08             	mov    0x8(%ebp),%eax
  801aa7:	6a 00                	push   $0x0
  801aa9:	6a 00                	push   $0x0
  801aab:	6a 00                	push   $0x0
  801aad:	52                   	push   %edx
  801aae:	50                   	push   %eax
  801aaf:	6a 08                	push   $0x8
  801ab1:	e8 45 ff ff ff       	call   8019fb <syscall>
  801ab6:	83 c4 18             	add    $0x18,%esp
}
  801ab9:	c9                   	leave  
  801aba:	c3                   	ret    

00801abb <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  801abb:	55                   	push   %ebp
  801abc:	89 e5                	mov    %esp,%ebp
  801abe:	56                   	push   %esi
  801abf:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  801ac0:	8b 75 18             	mov    0x18(%ebp),%esi
  801ac3:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801ac6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801ac9:	8b 55 0c             	mov    0xc(%ebp),%edx
  801acc:	8b 45 08             	mov    0x8(%ebp),%eax
  801acf:	56                   	push   %esi
  801ad0:	53                   	push   %ebx
  801ad1:	51                   	push   %ecx
  801ad2:	52                   	push   %edx
  801ad3:	50                   	push   %eax
  801ad4:	6a 09                	push   $0x9
  801ad6:	e8 20 ff ff ff       	call   8019fb <syscall>
  801adb:	83 c4 18             	add    $0x18,%esp
}
  801ade:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801ae1:	5b                   	pop    %ebx
  801ae2:	5e                   	pop    %esi
  801ae3:	5d                   	pop    %ebp
  801ae4:	c3                   	ret    

00801ae5 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  801ae5:	55                   	push   %ebp
  801ae6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  801ae8:	6a 00                	push   $0x0
  801aea:	6a 00                	push   $0x0
  801aec:	6a 00                	push   $0x0
  801aee:	6a 00                	push   $0x0
  801af0:	ff 75 08             	pushl  0x8(%ebp)
  801af3:	6a 0a                	push   $0xa
  801af5:	e8 01 ff ff ff       	call   8019fb <syscall>
  801afa:	83 c4 18             	add    $0x18,%esp
}
  801afd:	c9                   	leave  
  801afe:	c3                   	ret    

00801aff <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  801aff:	55                   	push   %ebp
  801b00:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  801b02:	6a 00                	push   $0x0
  801b04:	6a 00                	push   $0x0
  801b06:	6a 00                	push   $0x0
  801b08:	ff 75 0c             	pushl  0xc(%ebp)
  801b0b:	ff 75 08             	pushl  0x8(%ebp)
  801b0e:	6a 0b                	push   $0xb
  801b10:	e8 e6 fe ff ff       	call   8019fb <syscall>
  801b15:	83 c4 18             	add    $0x18,%esp
}
  801b18:	c9                   	leave  
  801b19:	c3                   	ret    

00801b1a <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  801b1a:	55                   	push   %ebp
  801b1b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  801b1d:	6a 00                	push   $0x0
  801b1f:	6a 00                	push   $0x0
  801b21:	6a 00                	push   $0x0
  801b23:	6a 00                	push   $0x0
  801b25:	6a 00                	push   $0x0
  801b27:	6a 0c                	push   $0xc
  801b29:	e8 cd fe ff ff       	call   8019fb <syscall>
  801b2e:	83 c4 18             	add    $0x18,%esp
}
  801b31:	c9                   	leave  
  801b32:	c3                   	ret    

00801b33 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  801b33:	55                   	push   %ebp
  801b34:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  801b36:	6a 00                	push   $0x0
  801b38:	6a 00                	push   $0x0
  801b3a:	6a 00                	push   $0x0
  801b3c:	6a 00                	push   $0x0
  801b3e:	6a 00                	push   $0x0
  801b40:	6a 0d                	push   $0xd
  801b42:	e8 b4 fe ff ff       	call   8019fb <syscall>
  801b47:	83 c4 18             	add    $0x18,%esp
}
  801b4a:	c9                   	leave  
  801b4b:	c3                   	ret    

00801b4c <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  801b4c:	55                   	push   %ebp
  801b4d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  801b4f:	6a 00                	push   $0x0
  801b51:	6a 00                	push   $0x0
  801b53:	6a 00                	push   $0x0
  801b55:	6a 00                	push   $0x0
  801b57:	6a 00                	push   $0x0
  801b59:	6a 0e                	push   $0xe
  801b5b:	e8 9b fe ff ff       	call   8019fb <syscall>
  801b60:	83 c4 18             	add    $0x18,%esp
}
  801b63:	c9                   	leave  
  801b64:	c3                   	ret    

00801b65 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  801b65:	55                   	push   %ebp
  801b66:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  801b68:	6a 00                	push   $0x0
  801b6a:	6a 00                	push   $0x0
  801b6c:	6a 00                	push   $0x0
  801b6e:	6a 00                	push   $0x0
  801b70:	6a 00                	push   $0x0
  801b72:	6a 0f                	push   $0xf
  801b74:	e8 82 fe ff ff       	call   8019fb <syscall>
  801b79:	83 c4 18             	add    $0x18,%esp
}
  801b7c:	c9                   	leave  
  801b7d:	c3                   	ret    

00801b7e <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  801b7e:	55                   	push   %ebp
  801b7f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  801b81:	6a 00                	push   $0x0
  801b83:	6a 00                	push   $0x0
  801b85:	6a 00                	push   $0x0
  801b87:	6a 00                	push   $0x0
  801b89:	ff 75 08             	pushl  0x8(%ebp)
  801b8c:	6a 10                	push   $0x10
  801b8e:	e8 68 fe ff ff       	call   8019fb <syscall>
  801b93:	83 c4 18             	add    $0x18,%esp
}
  801b96:	c9                   	leave  
  801b97:	c3                   	ret    

00801b98 <sys_scarce_memory>:

void sys_scarce_memory()
{
  801b98:	55                   	push   %ebp
  801b99:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  801b9b:	6a 00                	push   $0x0
  801b9d:	6a 00                	push   $0x0
  801b9f:	6a 00                	push   $0x0
  801ba1:	6a 00                	push   $0x0
  801ba3:	6a 00                	push   $0x0
  801ba5:	6a 11                	push   $0x11
  801ba7:	e8 4f fe ff ff       	call   8019fb <syscall>
  801bac:	83 c4 18             	add    $0x18,%esp
}
  801baf:	90                   	nop
  801bb0:	c9                   	leave  
  801bb1:	c3                   	ret    

00801bb2 <sys_cputc>:

void
sys_cputc(const char c)
{
  801bb2:	55                   	push   %ebp
  801bb3:	89 e5                	mov    %esp,%ebp
  801bb5:	83 ec 04             	sub    $0x4,%esp
  801bb8:	8b 45 08             	mov    0x8(%ebp),%eax
  801bbb:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  801bbe:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801bc2:	6a 00                	push   $0x0
  801bc4:	6a 00                	push   $0x0
  801bc6:	6a 00                	push   $0x0
  801bc8:	6a 00                	push   $0x0
  801bca:	50                   	push   %eax
  801bcb:	6a 01                	push   $0x1
  801bcd:	e8 29 fe ff ff       	call   8019fb <syscall>
  801bd2:	83 c4 18             	add    $0x18,%esp
}
  801bd5:	90                   	nop
  801bd6:	c9                   	leave  
  801bd7:	c3                   	ret    

00801bd8 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  801bd8:	55                   	push   %ebp
  801bd9:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  801bdb:	6a 00                	push   $0x0
  801bdd:	6a 00                	push   $0x0
  801bdf:	6a 00                	push   $0x0
  801be1:	6a 00                	push   $0x0
  801be3:	6a 00                	push   $0x0
  801be5:	6a 14                	push   $0x14
  801be7:	e8 0f fe ff ff       	call   8019fb <syscall>
  801bec:	83 c4 18             	add    $0x18,%esp
}
  801bef:	90                   	nop
  801bf0:	c9                   	leave  
  801bf1:	c3                   	ret    

00801bf2 <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  801bf2:	55                   	push   %ebp
  801bf3:	89 e5                	mov    %esp,%ebp
  801bf5:	83 ec 04             	sub    $0x4,%esp
  801bf8:	8b 45 10             	mov    0x10(%ebp),%eax
  801bfb:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  801bfe:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801c01:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  801c05:	8b 45 08             	mov    0x8(%ebp),%eax
  801c08:	6a 00                	push   $0x0
  801c0a:	51                   	push   %ecx
  801c0b:	52                   	push   %edx
  801c0c:	ff 75 0c             	pushl  0xc(%ebp)
  801c0f:	50                   	push   %eax
  801c10:	6a 15                	push   $0x15
  801c12:	e8 e4 fd ff ff       	call   8019fb <syscall>
  801c17:	83 c4 18             	add    $0x18,%esp
}
  801c1a:	c9                   	leave  
  801c1b:	c3                   	ret    

00801c1c <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  801c1c:	55                   	push   %ebp
  801c1d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  801c1f:	8b 55 10             	mov    0x10(%ebp),%edx
  801c22:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c25:	6a 00                	push   $0x0
  801c27:	6a 00                	push   $0x0
  801c29:	52                   	push   %edx
  801c2a:	50                   	push   %eax
  801c2b:	ff 75 08             	pushl  0x8(%ebp)
  801c2e:	6a 16                	push   $0x16
  801c30:	e8 c6 fd ff ff       	call   8019fb <syscall>
  801c35:	83 c4 18             	add    $0x18,%esp
}
  801c38:	c9                   	leave  
  801c39:	c3                   	ret    

00801c3a <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  801c3a:	55                   	push   %ebp
  801c3b:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801c3d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c40:	8b 45 08             	mov    0x8(%ebp),%eax
  801c43:	6a 00                	push   $0x0
  801c45:	6a 00                	push   $0x0
  801c47:	6a 00                	push   $0x0
  801c49:	52                   	push   %edx
  801c4a:	50                   	push   %eax
  801c4b:	6a 17                	push   $0x17
  801c4d:	e8 a9 fd ff ff       	call   8019fb <syscall>
  801c52:	83 c4 18             	add    $0x18,%esp
}
  801c55:	c9                   	leave  
  801c56:	c3                   	ret    

00801c57 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  801c57:	55                   	push   %ebp
  801c58:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  801c5a:	8b 55 0c             	mov    0xc(%ebp),%edx
  801c5d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c60:	6a 00                	push   $0x0
  801c62:	6a 00                	push   $0x0
  801c64:	6a 00                	push   $0x0
  801c66:	52                   	push   %edx
  801c67:	50                   	push   %eax
  801c68:	6a 18                	push   $0x18
  801c6a:	e8 8c fd ff ff       	call   8019fb <syscall>
  801c6f:	83 c4 18             	add    $0x18,%esp
}
  801c72:	c9                   	leave  
  801c73:	c3                   	ret    

00801c74 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  801c74:	55                   	push   %ebp
  801c75:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  801c77:	8b 45 08             	mov    0x8(%ebp),%eax
  801c7a:	6a 00                	push   $0x0
  801c7c:	ff 75 14             	pushl  0x14(%ebp)
  801c7f:	ff 75 10             	pushl  0x10(%ebp)
  801c82:	ff 75 0c             	pushl  0xc(%ebp)
  801c85:	50                   	push   %eax
  801c86:	6a 19                	push   $0x19
  801c88:	e8 6e fd ff ff       	call   8019fb <syscall>
  801c8d:	83 c4 18             	add    $0x18,%esp
}
  801c90:	c9                   	leave  
  801c91:	c3                   	ret    

00801c92 <sys_run_env>:

void sys_run_env(int32 envId)
{
  801c92:	55                   	push   %ebp
  801c93:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  801c95:	8b 45 08             	mov    0x8(%ebp),%eax
  801c98:	6a 00                	push   $0x0
  801c9a:	6a 00                	push   $0x0
  801c9c:	6a 00                	push   $0x0
  801c9e:	6a 00                	push   $0x0
  801ca0:	50                   	push   %eax
  801ca1:	6a 1a                	push   $0x1a
  801ca3:	e8 53 fd ff ff       	call   8019fb <syscall>
  801ca8:	83 c4 18             	add    $0x18,%esp
}
  801cab:	90                   	nop
  801cac:	c9                   	leave  
  801cad:	c3                   	ret    

00801cae <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  801cae:	55                   	push   %ebp
  801caf:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  801cb1:	8b 45 08             	mov    0x8(%ebp),%eax
  801cb4:	6a 00                	push   $0x0
  801cb6:	6a 00                	push   $0x0
  801cb8:	6a 00                	push   $0x0
  801cba:	6a 00                	push   $0x0
  801cbc:	50                   	push   %eax
  801cbd:	6a 1b                	push   $0x1b
  801cbf:	e8 37 fd ff ff       	call   8019fb <syscall>
  801cc4:	83 c4 18             	add    $0x18,%esp
}
  801cc7:	c9                   	leave  
  801cc8:	c3                   	ret    

00801cc9 <sys_getenvid>:

int32 sys_getenvid(void)
{
  801cc9:	55                   	push   %ebp
  801cca:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  801ccc:	6a 00                	push   $0x0
  801cce:	6a 00                	push   $0x0
  801cd0:	6a 00                	push   $0x0
  801cd2:	6a 00                	push   $0x0
  801cd4:	6a 00                	push   $0x0
  801cd6:	6a 05                	push   $0x5
  801cd8:	e8 1e fd ff ff       	call   8019fb <syscall>
  801cdd:	83 c4 18             	add    $0x18,%esp
}
  801ce0:	c9                   	leave  
  801ce1:	c3                   	ret    

00801ce2 <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  801ce2:	55                   	push   %ebp
  801ce3:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  801ce5:	6a 00                	push   $0x0
  801ce7:	6a 00                	push   $0x0
  801ce9:	6a 00                	push   $0x0
  801ceb:	6a 00                	push   $0x0
  801ced:	6a 00                	push   $0x0
  801cef:	6a 06                	push   $0x6
  801cf1:	e8 05 fd ff ff       	call   8019fb <syscall>
  801cf6:	83 c4 18             	add    $0x18,%esp
}
  801cf9:	c9                   	leave  
  801cfa:	c3                   	ret    

00801cfb <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  801cfb:	55                   	push   %ebp
  801cfc:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  801cfe:	6a 00                	push   $0x0
  801d00:	6a 00                	push   $0x0
  801d02:	6a 00                	push   $0x0
  801d04:	6a 00                	push   $0x0
  801d06:	6a 00                	push   $0x0
  801d08:	6a 07                	push   $0x7
  801d0a:	e8 ec fc ff ff       	call   8019fb <syscall>
  801d0f:	83 c4 18             	add    $0x18,%esp
}
  801d12:	c9                   	leave  
  801d13:	c3                   	ret    

00801d14 <sys_exit_env>:


void sys_exit_env(void)
{
  801d14:	55                   	push   %ebp
  801d15:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  801d17:	6a 00                	push   $0x0
  801d19:	6a 00                	push   $0x0
  801d1b:	6a 00                	push   $0x0
  801d1d:	6a 00                	push   $0x0
  801d1f:	6a 00                	push   $0x0
  801d21:	6a 1c                	push   $0x1c
  801d23:	e8 d3 fc ff ff       	call   8019fb <syscall>
  801d28:	83 c4 18             	add    $0x18,%esp
}
  801d2b:	90                   	nop
  801d2c:	c9                   	leave  
  801d2d:	c3                   	ret    

00801d2e <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  801d2e:	55                   	push   %ebp
  801d2f:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  801d31:	6a 00                	push   $0x0
  801d33:	6a 00                	push   $0x0
  801d35:	ff 75 10             	pushl  0x10(%ebp)
  801d38:	ff 75 0c             	pushl  0xc(%ebp)
  801d3b:	ff 75 08             	pushl  0x8(%ebp)
  801d3e:	6a 13                	push   $0x13
  801d40:	e8 b6 fc ff ff       	call   8019fb <syscall>
  801d45:	83 c4 18             	add    $0x18,%esp
	return ;
  801d48:	90                   	nop
}
  801d49:	c9                   	leave  
  801d4a:	c3                   	ret    

00801d4b <sys_rcr2>:
uint32 sys_rcr2()
{
  801d4b:	55                   	push   %ebp
  801d4c:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  801d4e:	6a 00                	push   $0x0
  801d50:	6a 00                	push   $0x0
  801d52:	6a 00                	push   $0x0
  801d54:	6a 00                	push   $0x0
  801d56:	6a 00                	push   $0x0
  801d58:	6a 1e                	push   $0x1e
  801d5a:	e8 9c fc ff ff       	call   8019fb <syscall>
  801d5f:	83 c4 18             	add    $0x18,%esp
}
  801d62:	c9                   	leave  
  801d63:	c3                   	ret    

00801d64 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  801d64:	55                   	push   %ebp
  801d65:	89 e5                	mov    %esp,%ebp
  801d67:	83 ec 04             	sub    $0x4,%esp
  801d6a:	8b 45 08             	mov    0x8(%ebp),%eax
  801d6d:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  801d70:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  801d74:	6a 00                	push   $0x0
  801d76:	6a 00                	push   $0x0
  801d78:	6a 00                	push   $0x0
  801d7a:	6a 00                	push   $0x0
  801d7c:	50                   	push   %eax
  801d7d:	6a 1f                	push   $0x1f
  801d7f:	e8 77 fc ff ff       	call   8019fb <syscall>
  801d84:	83 c4 18             	add    $0x18,%esp
	return ;
  801d87:	90                   	nop
}
  801d88:	c9                   	leave  
  801d89:	c3                   	ret    

00801d8a <rsttst>:
void rsttst()
{
  801d8a:	55                   	push   %ebp
  801d8b:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  801d8d:	6a 00                	push   $0x0
  801d8f:	6a 00                	push   $0x0
  801d91:	6a 00                	push   $0x0
  801d93:	6a 00                	push   $0x0
  801d95:	6a 00                	push   $0x0
  801d97:	6a 21                	push   $0x21
  801d99:	e8 5d fc ff ff       	call   8019fb <syscall>
  801d9e:	83 c4 18             	add    $0x18,%esp
	return ;
  801da1:	90                   	nop
}
  801da2:	c9                   	leave  
  801da3:	c3                   	ret    

00801da4 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  801da4:	55                   	push   %ebp
  801da5:	89 e5                	mov    %esp,%ebp
  801da7:	83 ec 04             	sub    $0x4,%esp
  801daa:	8b 45 14             	mov    0x14(%ebp),%eax
  801dad:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  801db0:	8b 55 18             	mov    0x18(%ebp),%edx
  801db3:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  801db7:	52                   	push   %edx
  801db8:	50                   	push   %eax
  801db9:	ff 75 10             	pushl  0x10(%ebp)
  801dbc:	ff 75 0c             	pushl  0xc(%ebp)
  801dbf:	ff 75 08             	pushl  0x8(%ebp)
  801dc2:	6a 20                	push   $0x20
  801dc4:	e8 32 fc ff ff       	call   8019fb <syscall>
  801dc9:	83 c4 18             	add    $0x18,%esp
	return ;
  801dcc:	90                   	nop
}
  801dcd:	c9                   	leave  
  801dce:	c3                   	ret    

00801dcf <chktst>:
void chktst(uint32 n)
{
  801dcf:	55                   	push   %ebp
  801dd0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  801dd2:	6a 00                	push   $0x0
  801dd4:	6a 00                	push   $0x0
  801dd6:	6a 00                	push   $0x0
  801dd8:	6a 00                	push   $0x0
  801dda:	ff 75 08             	pushl  0x8(%ebp)
  801ddd:	6a 22                	push   $0x22
  801ddf:	e8 17 fc ff ff       	call   8019fb <syscall>
  801de4:	83 c4 18             	add    $0x18,%esp
	return ;
  801de7:	90                   	nop
}
  801de8:	c9                   	leave  
  801de9:	c3                   	ret    

00801dea <inctst>:

void inctst()
{
  801dea:	55                   	push   %ebp
  801deb:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  801ded:	6a 00                	push   $0x0
  801def:	6a 00                	push   $0x0
  801df1:	6a 00                	push   $0x0
  801df3:	6a 00                	push   $0x0
  801df5:	6a 00                	push   $0x0
  801df7:	6a 23                	push   $0x23
  801df9:	e8 fd fb ff ff       	call   8019fb <syscall>
  801dfe:	83 c4 18             	add    $0x18,%esp
	return ;
  801e01:	90                   	nop
}
  801e02:	c9                   	leave  
  801e03:	c3                   	ret    

00801e04 <gettst>:
uint32 gettst()
{
  801e04:	55                   	push   %ebp
  801e05:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  801e07:	6a 00                	push   $0x0
  801e09:	6a 00                	push   $0x0
  801e0b:	6a 00                	push   $0x0
  801e0d:	6a 00                	push   $0x0
  801e0f:	6a 00                	push   $0x0
  801e11:	6a 24                	push   $0x24
  801e13:	e8 e3 fb ff ff       	call   8019fb <syscall>
  801e18:	83 c4 18             	add    $0x18,%esp
}
  801e1b:	c9                   	leave  
  801e1c:	c3                   	ret    

00801e1d <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  801e1d:	55                   	push   %ebp
  801e1e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  801e20:	6a 00                	push   $0x0
  801e22:	6a 00                	push   $0x0
  801e24:	6a 00                	push   $0x0
  801e26:	6a 00                	push   $0x0
  801e28:	6a 00                	push   $0x0
  801e2a:	6a 25                	push   $0x25
  801e2c:	e8 ca fb ff ff       	call   8019fb <syscall>
  801e31:	83 c4 18             	add    $0x18,%esp
  801e34:	a3 48 30 80 00       	mov    %eax,0x803048
	return uheapPlaceStrategy ;
  801e39:	a1 48 30 80 00       	mov    0x803048,%eax
}
  801e3e:	c9                   	leave  
  801e3f:	c3                   	ret    

00801e40 <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  801e40:	55                   	push   %ebp
  801e41:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  801e43:	8b 45 08             	mov    0x8(%ebp),%eax
  801e46:	a3 48 30 80 00       	mov    %eax,0x803048
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  801e4b:	6a 00                	push   $0x0
  801e4d:	6a 00                	push   $0x0
  801e4f:	6a 00                	push   $0x0
  801e51:	6a 00                	push   $0x0
  801e53:	ff 75 08             	pushl  0x8(%ebp)
  801e56:	6a 26                	push   $0x26
  801e58:	e8 9e fb ff ff       	call   8019fb <syscall>
  801e5d:	83 c4 18             	add    $0x18,%esp
	return ;
  801e60:	90                   	nop
}
  801e61:	c9                   	leave  
  801e62:	c3                   	ret    

00801e63 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  801e63:	55                   	push   %ebp
  801e64:	89 e5                	mov    %esp,%ebp
  801e66:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  801e67:	8b 5d 14             	mov    0x14(%ebp),%ebx
  801e6a:	8b 4d 10             	mov    0x10(%ebp),%ecx
  801e6d:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e70:	8b 45 08             	mov    0x8(%ebp),%eax
  801e73:	6a 00                	push   $0x0
  801e75:	53                   	push   %ebx
  801e76:	51                   	push   %ecx
  801e77:	52                   	push   %edx
  801e78:	50                   	push   %eax
  801e79:	6a 27                	push   $0x27
  801e7b:	e8 7b fb ff ff       	call   8019fb <syscall>
  801e80:	83 c4 18             	add    $0x18,%esp
}
  801e83:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  801e86:	c9                   	leave  
  801e87:	c3                   	ret    

00801e88 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  801e88:	55                   	push   %ebp
  801e89:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  801e8b:	8b 55 0c             	mov    0xc(%ebp),%edx
  801e8e:	8b 45 08             	mov    0x8(%ebp),%eax
  801e91:	6a 00                	push   $0x0
  801e93:	6a 00                	push   $0x0
  801e95:	6a 00                	push   $0x0
  801e97:	52                   	push   %edx
  801e98:	50                   	push   %eax
  801e99:	6a 28                	push   $0x28
  801e9b:	e8 5b fb ff ff       	call   8019fb <syscall>
  801ea0:	83 c4 18             	add    $0x18,%esp
}
  801ea3:	c9                   	leave  
  801ea4:	c3                   	ret    

00801ea5 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  801ea5:	55                   	push   %ebp
  801ea6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  801ea8:	8b 4d 14             	mov    0x14(%ebp),%ecx
  801eab:	8b 55 0c             	mov    0xc(%ebp),%edx
  801eae:	8b 45 08             	mov    0x8(%ebp),%eax
  801eb1:	6a 00                	push   $0x0
  801eb3:	51                   	push   %ecx
  801eb4:	ff 75 10             	pushl  0x10(%ebp)
  801eb7:	52                   	push   %edx
  801eb8:	50                   	push   %eax
  801eb9:	6a 29                	push   $0x29
  801ebb:	e8 3b fb ff ff       	call   8019fb <syscall>
  801ec0:	83 c4 18             	add    $0x18,%esp
}
  801ec3:	c9                   	leave  
  801ec4:	c3                   	ret    

00801ec5 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  801ec5:	55                   	push   %ebp
  801ec6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  801ec8:	6a 00                	push   $0x0
  801eca:	6a 00                	push   $0x0
  801ecc:	ff 75 10             	pushl  0x10(%ebp)
  801ecf:	ff 75 0c             	pushl  0xc(%ebp)
  801ed2:	ff 75 08             	pushl  0x8(%ebp)
  801ed5:	6a 12                	push   $0x12
  801ed7:	e8 1f fb ff ff       	call   8019fb <syscall>
  801edc:	83 c4 18             	add    $0x18,%esp
	return ;
  801edf:	90                   	nop
}
  801ee0:	c9                   	leave  
  801ee1:	c3                   	ret    

00801ee2 <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  801ee2:	55                   	push   %ebp
  801ee3:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  801ee5:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ee8:	8b 45 08             	mov    0x8(%ebp),%eax
  801eeb:	6a 00                	push   $0x0
  801eed:	6a 00                	push   $0x0
  801eef:	6a 00                	push   $0x0
  801ef1:	52                   	push   %edx
  801ef2:	50                   	push   %eax
  801ef3:	6a 2a                	push   $0x2a
  801ef5:	e8 01 fb ff ff       	call   8019fb <syscall>
  801efa:	83 c4 18             	add    $0x18,%esp
	return;
  801efd:	90                   	nop
}
  801efe:	c9                   	leave  
  801eff:	c3                   	ret    

00801f00 <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  801f00:	55                   	push   %ebp
  801f01:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  801f03:	6a 00                	push   $0x0
  801f05:	6a 00                	push   $0x0
  801f07:	6a 00                	push   $0x0
  801f09:	6a 00                	push   $0x0
  801f0b:	6a 00                	push   $0x0
  801f0d:	6a 2b                	push   $0x2b
  801f0f:	e8 e7 fa ff ff       	call   8019fb <syscall>
  801f14:	83 c4 18             	add    $0x18,%esp
}
  801f17:	c9                   	leave  
  801f18:	c3                   	ret    

00801f19 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  801f19:	55                   	push   %ebp
  801f1a:	89 e5                	mov    %esp,%ebp
  801f1c:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  801f1f:	83 ec 04             	sub    $0x4,%esp
  801f22:	68 e8 2a 80 00       	push   $0x802ae8
  801f27:	68 0a 01 00 00       	push   $0x10a
  801f2c:	68 f8 2a 80 00       	push   $0x802af8
  801f31:	e8 12 e9 ff ff       	call   800848 <_panic>

00801f36 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  801f36:	55                   	push   %ebp
  801f37:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  801f39:	6a 00                	push   $0x0
  801f3b:	6a 00                	push   $0x0
  801f3d:	6a 00                	push   $0x0
  801f3f:	ff 75 0c             	pushl  0xc(%ebp)
  801f42:	ff 75 08             	pushl  0x8(%ebp)
  801f45:	6a 33                	push   $0x33
  801f47:	e8 af fa ff ff       	call   8019fb <syscall>
  801f4c:	83 c4 18             	add    $0x18,%esp
	return;
  801f4f:	90                   	nop
}
  801f50:	c9                   	leave  
  801f51:	c3                   	ret    

00801f52 <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  801f52:	55                   	push   %ebp
  801f53:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  801f55:	6a 00                	push   $0x0
  801f57:	6a 00                	push   $0x0
  801f59:	6a 00                	push   $0x0
  801f5b:	ff 75 0c             	pushl  0xc(%ebp)
  801f5e:	ff 75 08             	pushl  0x8(%ebp)
  801f61:	6a 34                	push   $0x34
  801f63:	e8 93 fa ff ff       	call   8019fb <syscall>
  801f68:	83 c4 18             	add    $0x18,%esp
	return ;
  801f6b:	90                   	nop
}
  801f6c:	c9                   	leave  
  801f6d:	c3                   	ret    
  801f6e:	66 90                	xchg   %ax,%ax

00801f70 <__udivdi3>:
  801f70:	55                   	push   %ebp
  801f71:	57                   	push   %edi
  801f72:	56                   	push   %esi
  801f73:	53                   	push   %ebx
  801f74:	83 ec 1c             	sub    $0x1c,%esp
  801f77:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  801f7b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  801f7f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  801f83:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  801f87:	89 ca                	mov    %ecx,%edx
  801f89:	89 f8                	mov    %edi,%eax
  801f8b:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  801f8f:	85 f6                	test   %esi,%esi
  801f91:	75 2d                	jne    801fc0 <__udivdi3+0x50>
  801f93:	39 cf                	cmp    %ecx,%edi
  801f95:	77 65                	ja     801ffc <__udivdi3+0x8c>
  801f97:	89 fd                	mov    %edi,%ebp
  801f99:	85 ff                	test   %edi,%edi
  801f9b:	75 0b                	jne    801fa8 <__udivdi3+0x38>
  801f9d:	b8 01 00 00 00       	mov    $0x1,%eax
  801fa2:	31 d2                	xor    %edx,%edx
  801fa4:	f7 f7                	div    %edi
  801fa6:	89 c5                	mov    %eax,%ebp
  801fa8:	31 d2                	xor    %edx,%edx
  801faa:	89 c8                	mov    %ecx,%eax
  801fac:	f7 f5                	div    %ebp
  801fae:	89 c1                	mov    %eax,%ecx
  801fb0:	89 d8                	mov    %ebx,%eax
  801fb2:	f7 f5                	div    %ebp
  801fb4:	89 cf                	mov    %ecx,%edi
  801fb6:	89 fa                	mov    %edi,%edx
  801fb8:	83 c4 1c             	add    $0x1c,%esp
  801fbb:	5b                   	pop    %ebx
  801fbc:	5e                   	pop    %esi
  801fbd:	5f                   	pop    %edi
  801fbe:	5d                   	pop    %ebp
  801fbf:	c3                   	ret    
  801fc0:	39 ce                	cmp    %ecx,%esi
  801fc2:	77 28                	ja     801fec <__udivdi3+0x7c>
  801fc4:	0f bd fe             	bsr    %esi,%edi
  801fc7:	83 f7 1f             	xor    $0x1f,%edi
  801fca:	75 40                	jne    80200c <__udivdi3+0x9c>
  801fcc:	39 ce                	cmp    %ecx,%esi
  801fce:	72 0a                	jb     801fda <__udivdi3+0x6a>
  801fd0:	3b 44 24 08          	cmp    0x8(%esp),%eax
  801fd4:	0f 87 9e 00 00 00    	ja     802078 <__udivdi3+0x108>
  801fda:	b8 01 00 00 00       	mov    $0x1,%eax
  801fdf:	89 fa                	mov    %edi,%edx
  801fe1:	83 c4 1c             	add    $0x1c,%esp
  801fe4:	5b                   	pop    %ebx
  801fe5:	5e                   	pop    %esi
  801fe6:	5f                   	pop    %edi
  801fe7:	5d                   	pop    %ebp
  801fe8:	c3                   	ret    
  801fe9:	8d 76 00             	lea    0x0(%esi),%esi
  801fec:	31 ff                	xor    %edi,%edi
  801fee:	31 c0                	xor    %eax,%eax
  801ff0:	89 fa                	mov    %edi,%edx
  801ff2:	83 c4 1c             	add    $0x1c,%esp
  801ff5:	5b                   	pop    %ebx
  801ff6:	5e                   	pop    %esi
  801ff7:	5f                   	pop    %edi
  801ff8:	5d                   	pop    %ebp
  801ff9:	c3                   	ret    
  801ffa:	66 90                	xchg   %ax,%ax
  801ffc:	89 d8                	mov    %ebx,%eax
  801ffe:	f7 f7                	div    %edi
  802000:	31 ff                	xor    %edi,%edi
  802002:	89 fa                	mov    %edi,%edx
  802004:	83 c4 1c             	add    $0x1c,%esp
  802007:	5b                   	pop    %ebx
  802008:	5e                   	pop    %esi
  802009:	5f                   	pop    %edi
  80200a:	5d                   	pop    %ebp
  80200b:	c3                   	ret    
  80200c:	bd 20 00 00 00       	mov    $0x20,%ebp
  802011:	89 eb                	mov    %ebp,%ebx
  802013:	29 fb                	sub    %edi,%ebx
  802015:	89 f9                	mov    %edi,%ecx
  802017:	d3 e6                	shl    %cl,%esi
  802019:	89 c5                	mov    %eax,%ebp
  80201b:	88 d9                	mov    %bl,%cl
  80201d:	d3 ed                	shr    %cl,%ebp
  80201f:	89 e9                	mov    %ebp,%ecx
  802021:	09 f1                	or     %esi,%ecx
  802023:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  802027:	89 f9                	mov    %edi,%ecx
  802029:	d3 e0                	shl    %cl,%eax
  80202b:	89 c5                	mov    %eax,%ebp
  80202d:	89 d6                	mov    %edx,%esi
  80202f:	88 d9                	mov    %bl,%cl
  802031:	d3 ee                	shr    %cl,%esi
  802033:	89 f9                	mov    %edi,%ecx
  802035:	d3 e2                	shl    %cl,%edx
  802037:	8b 44 24 08          	mov    0x8(%esp),%eax
  80203b:	88 d9                	mov    %bl,%cl
  80203d:	d3 e8                	shr    %cl,%eax
  80203f:	09 c2                	or     %eax,%edx
  802041:	89 d0                	mov    %edx,%eax
  802043:	89 f2                	mov    %esi,%edx
  802045:	f7 74 24 0c          	divl   0xc(%esp)
  802049:	89 d6                	mov    %edx,%esi
  80204b:	89 c3                	mov    %eax,%ebx
  80204d:	f7 e5                	mul    %ebp
  80204f:	39 d6                	cmp    %edx,%esi
  802051:	72 19                	jb     80206c <__udivdi3+0xfc>
  802053:	74 0b                	je     802060 <__udivdi3+0xf0>
  802055:	89 d8                	mov    %ebx,%eax
  802057:	31 ff                	xor    %edi,%edi
  802059:	e9 58 ff ff ff       	jmp    801fb6 <__udivdi3+0x46>
  80205e:	66 90                	xchg   %ax,%ax
  802060:	8b 54 24 08          	mov    0x8(%esp),%edx
  802064:	89 f9                	mov    %edi,%ecx
  802066:	d3 e2                	shl    %cl,%edx
  802068:	39 c2                	cmp    %eax,%edx
  80206a:	73 e9                	jae    802055 <__udivdi3+0xe5>
  80206c:	8d 43 ff             	lea    -0x1(%ebx),%eax
  80206f:	31 ff                	xor    %edi,%edi
  802071:	e9 40 ff ff ff       	jmp    801fb6 <__udivdi3+0x46>
  802076:	66 90                	xchg   %ax,%ax
  802078:	31 c0                	xor    %eax,%eax
  80207a:	e9 37 ff ff ff       	jmp    801fb6 <__udivdi3+0x46>
  80207f:	90                   	nop

00802080 <__umoddi3>:
  802080:	55                   	push   %ebp
  802081:	57                   	push   %edi
  802082:	56                   	push   %esi
  802083:	53                   	push   %ebx
  802084:	83 ec 1c             	sub    $0x1c,%esp
  802087:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  80208b:	8b 74 24 34          	mov    0x34(%esp),%esi
  80208f:	8b 7c 24 38          	mov    0x38(%esp),%edi
  802093:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  802097:	89 44 24 0c          	mov    %eax,0xc(%esp)
  80209b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  80209f:	89 f3                	mov    %esi,%ebx
  8020a1:	89 fa                	mov    %edi,%edx
  8020a3:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8020a7:	89 34 24             	mov    %esi,(%esp)
  8020aa:	85 c0                	test   %eax,%eax
  8020ac:	75 1a                	jne    8020c8 <__umoddi3+0x48>
  8020ae:	39 f7                	cmp    %esi,%edi
  8020b0:	0f 86 a2 00 00 00    	jbe    802158 <__umoddi3+0xd8>
  8020b6:	89 c8                	mov    %ecx,%eax
  8020b8:	89 f2                	mov    %esi,%edx
  8020ba:	f7 f7                	div    %edi
  8020bc:	89 d0                	mov    %edx,%eax
  8020be:	31 d2                	xor    %edx,%edx
  8020c0:	83 c4 1c             	add    $0x1c,%esp
  8020c3:	5b                   	pop    %ebx
  8020c4:	5e                   	pop    %esi
  8020c5:	5f                   	pop    %edi
  8020c6:	5d                   	pop    %ebp
  8020c7:	c3                   	ret    
  8020c8:	39 f0                	cmp    %esi,%eax
  8020ca:	0f 87 ac 00 00 00    	ja     80217c <__umoddi3+0xfc>
  8020d0:	0f bd e8             	bsr    %eax,%ebp
  8020d3:	83 f5 1f             	xor    $0x1f,%ebp
  8020d6:	0f 84 ac 00 00 00    	je     802188 <__umoddi3+0x108>
  8020dc:	bf 20 00 00 00       	mov    $0x20,%edi
  8020e1:	29 ef                	sub    %ebp,%edi
  8020e3:	89 fe                	mov    %edi,%esi
  8020e5:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8020e9:	89 e9                	mov    %ebp,%ecx
  8020eb:	d3 e0                	shl    %cl,%eax
  8020ed:	89 d7                	mov    %edx,%edi
  8020ef:	89 f1                	mov    %esi,%ecx
  8020f1:	d3 ef                	shr    %cl,%edi
  8020f3:	09 c7                	or     %eax,%edi
  8020f5:	89 e9                	mov    %ebp,%ecx
  8020f7:	d3 e2                	shl    %cl,%edx
  8020f9:	89 14 24             	mov    %edx,(%esp)
  8020fc:	89 d8                	mov    %ebx,%eax
  8020fe:	d3 e0                	shl    %cl,%eax
  802100:	89 c2                	mov    %eax,%edx
  802102:	8b 44 24 08          	mov    0x8(%esp),%eax
  802106:	d3 e0                	shl    %cl,%eax
  802108:	89 44 24 04          	mov    %eax,0x4(%esp)
  80210c:	8b 44 24 08          	mov    0x8(%esp),%eax
  802110:	89 f1                	mov    %esi,%ecx
  802112:	d3 e8                	shr    %cl,%eax
  802114:	09 d0                	or     %edx,%eax
  802116:	d3 eb                	shr    %cl,%ebx
  802118:	89 da                	mov    %ebx,%edx
  80211a:	f7 f7                	div    %edi
  80211c:	89 d3                	mov    %edx,%ebx
  80211e:	f7 24 24             	mull   (%esp)
  802121:	89 c6                	mov    %eax,%esi
  802123:	89 d1                	mov    %edx,%ecx
  802125:	39 d3                	cmp    %edx,%ebx
  802127:	0f 82 87 00 00 00    	jb     8021b4 <__umoddi3+0x134>
  80212d:	0f 84 91 00 00 00    	je     8021c4 <__umoddi3+0x144>
  802133:	8b 54 24 04          	mov    0x4(%esp),%edx
  802137:	29 f2                	sub    %esi,%edx
  802139:	19 cb                	sbb    %ecx,%ebx
  80213b:	89 d8                	mov    %ebx,%eax
  80213d:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  802141:	d3 e0                	shl    %cl,%eax
  802143:	89 e9                	mov    %ebp,%ecx
  802145:	d3 ea                	shr    %cl,%edx
  802147:	09 d0                	or     %edx,%eax
  802149:	89 e9                	mov    %ebp,%ecx
  80214b:	d3 eb                	shr    %cl,%ebx
  80214d:	89 da                	mov    %ebx,%edx
  80214f:	83 c4 1c             	add    $0x1c,%esp
  802152:	5b                   	pop    %ebx
  802153:	5e                   	pop    %esi
  802154:	5f                   	pop    %edi
  802155:	5d                   	pop    %ebp
  802156:	c3                   	ret    
  802157:	90                   	nop
  802158:	89 fd                	mov    %edi,%ebp
  80215a:	85 ff                	test   %edi,%edi
  80215c:	75 0b                	jne    802169 <__umoddi3+0xe9>
  80215e:	b8 01 00 00 00       	mov    $0x1,%eax
  802163:	31 d2                	xor    %edx,%edx
  802165:	f7 f7                	div    %edi
  802167:	89 c5                	mov    %eax,%ebp
  802169:	89 f0                	mov    %esi,%eax
  80216b:	31 d2                	xor    %edx,%edx
  80216d:	f7 f5                	div    %ebp
  80216f:	89 c8                	mov    %ecx,%eax
  802171:	f7 f5                	div    %ebp
  802173:	89 d0                	mov    %edx,%eax
  802175:	e9 44 ff ff ff       	jmp    8020be <__umoddi3+0x3e>
  80217a:	66 90                	xchg   %ax,%ax
  80217c:	89 c8                	mov    %ecx,%eax
  80217e:	89 f2                	mov    %esi,%edx
  802180:	83 c4 1c             	add    $0x1c,%esp
  802183:	5b                   	pop    %ebx
  802184:	5e                   	pop    %esi
  802185:	5f                   	pop    %edi
  802186:	5d                   	pop    %ebp
  802187:	c3                   	ret    
  802188:	3b 04 24             	cmp    (%esp),%eax
  80218b:	72 06                	jb     802193 <__umoddi3+0x113>
  80218d:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  802191:	77 0f                	ja     8021a2 <__umoddi3+0x122>
  802193:	89 f2                	mov    %esi,%edx
  802195:	29 f9                	sub    %edi,%ecx
  802197:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  80219b:	89 14 24             	mov    %edx,(%esp)
  80219e:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  8021a2:	8b 44 24 04          	mov    0x4(%esp),%eax
  8021a6:	8b 14 24             	mov    (%esp),%edx
  8021a9:	83 c4 1c             	add    $0x1c,%esp
  8021ac:	5b                   	pop    %ebx
  8021ad:	5e                   	pop    %esi
  8021ae:	5f                   	pop    %edi
  8021af:	5d                   	pop    %ebp
  8021b0:	c3                   	ret    
  8021b1:	8d 76 00             	lea    0x0(%esi),%esi
  8021b4:	2b 04 24             	sub    (%esp),%eax
  8021b7:	19 fa                	sbb    %edi,%edx
  8021b9:	89 d1                	mov    %edx,%ecx
  8021bb:	89 c6                	mov    %eax,%esi
  8021bd:	e9 71 ff ff ff       	jmp    802133 <__umoddi3+0xb3>
  8021c2:	66 90                	xchg   %ax,%ax
  8021c4:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8021c8:	72 ea                	jb     8021b4 <__umoddi3+0x134>
  8021ca:	89 d9                	mov    %ebx,%ecx
  8021cc:	e9 62 ff ff ff       	jmp    802133 <__umoddi3+0xb3>
