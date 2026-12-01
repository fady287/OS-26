
obj/user/sc_ms_noleak:     file format elf32-i386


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
  800031:	e8 25 07 00 00       	call   80075b <libmain>
1:      jmp 1b
  800036:	eb fe                	jmp    800036 <args_exist+0x5>

00800038 <_main>:
void Merge(int* A, int p, int q, int r);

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
		//2012: lock the interrupt
		sys_lock_cons();
  800041:	e8 71 23 00 00       	call   8023b7 <sys_lock_cons>

		cprintf("\n");
  800046:	83 ec 0c             	sub    $0xc,%esp
  800049:	68 e0 32 80 00       	push   $0x8032e0
  80004e:	e8 37 0c 00 00       	call   800c8a <cprintf>
  800053:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800056:	83 ec 0c             	sub    $0xc,%esp
  800059:	68 e2 32 80 00       	push   $0x8032e2
  80005e:	e8 27 0c 00 00       	call   800c8a <cprintf>
  800063:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!! MERGE SORT !!!!\n");
  800066:	83 ec 0c             	sub    $0xc,%esp
  800069:	68 f8 32 80 00       	push   $0x8032f8
  80006e:	e8 17 0c 00 00       	call   800c8a <cprintf>
  800073:	83 c4 10             	add    $0x10,%esp
		cprintf("!!!!!!!!!!!!!!!!!!!!\n");
  800076:	83 ec 0c             	sub    $0xc,%esp
  800079:	68 e2 32 80 00       	push   $0x8032e2
  80007e:	e8 07 0c 00 00       	call   800c8a <cprintf>
  800083:	83 c4 10             	add    $0x10,%esp
		cprintf("\n");
  800086:	83 ec 0c             	sub    $0xc,%esp
  800089:	68 e0 32 80 00       	push   $0x8032e0
  80008e:	e8 f7 0b 00 00       	call   800c8a <cprintf>
  800093:	83 c4 10             	add    $0x10,%esp
		//readline("Enter the number of elements: ", Line);
		int NumOfElements = 100000 ;
  800096:	c7 45 f0 a0 86 01 00 	movl   $0x186a0,-0x10(%ebp)
		cprintf("Enter the number of elements: %d\n", NumOfElements) ;
  80009d:	83 ec 08             	sub    $0x8,%esp
  8000a0:	ff 75 f0             	pushl  -0x10(%ebp)
  8000a3:	68 10 33 80 00       	push   $0x803310
  8000a8:	e8 dd 0b 00 00       	call   800c8a <cprintf>
  8000ad:	83 c4 10             	add    $0x10,%esp

		cprintf("Chose the initialization method:\n") ;
  8000b0:	83 ec 0c             	sub    $0xc,%esp
  8000b3:	68 34 33 80 00       	push   $0x803334
  8000b8:	e8 cd 0b 00 00       	call   800c8a <cprintf>
  8000bd:	83 c4 10             	add    $0x10,%esp
		cprintf("a) Ascending\n") ;
  8000c0:	83 ec 0c             	sub    $0xc,%esp
  8000c3:	68 56 33 80 00       	push   $0x803356
  8000c8:	e8 bd 0b 00 00       	call   800c8a <cprintf>
  8000cd:	83 c4 10             	add    $0x10,%esp
		cprintf("b) Descending\n") ;
  8000d0:	83 ec 0c             	sub    $0xc,%esp
  8000d3:	68 64 33 80 00       	push   $0x803364
  8000d8:	e8 ad 0b 00 00       	call   800c8a <cprintf>
  8000dd:	83 c4 10             	add    $0x10,%esp
		cprintf("c) Semi random\n");
  8000e0:	83 ec 0c             	sub    $0xc,%esp
  8000e3:	68 73 33 80 00       	push   $0x803373
  8000e8:	e8 9d 0b 00 00       	call   800c8a <cprintf>
  8000ed:	83 c4 10             	add    $0x10,%esp
		do
		{
			cprintf("Select: ") ;
  8000f0:	83 ec 0c             	sub    $0xc,%esp
  8000f3:	68 83 33 80 00       	push   $0x803383
  8000f8:	e8 8d 0b 00 00       	call   800c8a <cprintf>
  8000fd:	83 c4 10             	add    $0x10,%esp
			//Chose = getchar() ;
			Chose = 'c';
  800100:	c6 45 f7 63          	movb   $0x63,-0x9(%ebp)
			cputchar(Chose);
  800104:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800108:	83 ec 0c             	sub    $0xc,%esp
  80010b:	50                   	push   %eax
  80010c:	e8 08 06 00 00       	call   800719 <cputchar>
  800111:	83 c4 10             	add    $0x10,%esp
			cputchar('\n');
  800114:	83 ec 0c             	sub    $0xc,%esp
  800117:	6a 0a                	push   $0xa
  800119:	e8 fb 05 00 00       	call   800719 <cputchar>
  80011e:	83 c4 10             	add    $0x10,%esp
		} while (Chose != 'a' && Chose != 'b' && Chose != 'c');
  800121:	80 7d f7 61          	cmpb   $0x61,-0x9(%ebp)
  800125:	74 0c                	je     800133 <_main+0xfb>
  800127:	80 7d f7 62          	cmpb   $0x62,-0x9(%ebp)
  80012b:	74 06                	je     800133 <_main+0xfb>
  80012d:	80 7d f7 63          	cmpb   $0x63,-0x9(%ebp)
  800131:	75 bd                	jne    8000f0 <_main+0xb8>

		//2012: lock the interrupt
		sys_unlock_cons();
  800133:	e8 99 22 00 00       	call   8023d1 <sys_unlock_cons>

		int *Elements = malloc(sizeof(int) * NumOfElements) ;
  800138:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80013b:	c1 e0 02             	shl    $0x2,%eax
  80013e:	83 ec 0c             	sub    $0xc,%esp
  800141:	50                   	push   %eax
  800142:	e8 35 1c 00 00       	call   801d7c <malloc>
  800147:	83 c4 10             	add    $0x10,%esp
  80014a:	89 45 ec             	mov    %eax,-0x14(%ebp)

		int  i ;
		switch (Chose)
  80014d:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800151:	83 f8 62             	cmp    $0x62,%eax
  800154:	74 1d                	je     800173 <_main+0x13b>
  800156:	83 f8 63             	cmp    $0x63,%eax
  800159:	74 2b                	je     800186 <_main+0x14e>
  80015b:	83 f8 61             	cmp    $0x61,%eax
  80015e:	75 39                	jne    800199 <_main+0x161>
		{
		case 'a':
			InitializeAscending(Elements, NumOfElements);
  800160:	83 ec 08             	sub    $0x8,%esp
  800163:	ff 75 f0             	pushl  -0x10(%ebp)
  800166:	ff 75 ec             	pushl  -0x14(%ebp)
  800169:	e8 f5 01 00 00       	call   800363 <InitializeAscending>
  80016e:	83 c4 10             	add    $0x10,%esp
			break ;
  800171:	eb 37                	jmp    8001aa <_main+0x172>
		case 'b':
			InitializeIdentical(Elements, NumOfElements);
  800173:	83 ec 08             	sub    $0x8,%esp
  800176:	ff 75 f0             	pushl  -0x10(%ebp)
  800179:	ff 75 ec             	pushl  -0x14(%ebp)
  80017c:	e8 13 02 00 00       	call   800394 <InitializeIdentical>
  800181:	83 c4 10             	add    $0x10,%esp
			break ;
  800184:	eb 24                	jmp    8001aa <_main+0x172>
		case 'c':
			InitializeSemiRandom(Elements, NumOfElements);
  800186:	83 ec 08             	sub    $0x8,%esp
  800189:	ff 75 f0             	pushl  -0x10(%ebp)
  80018c:	ff 75 ec             	pushl  -0x14(%ebp)
  80018f:	e8 35 02 00 00       	call   8003c9 <InitializeSemiRandom>
  800194:	83 c4 10             	add    $0x10,%esp
			break ;
  800197:	eb 11                	jmp    8001aa <_main+0x172>
		default:
			InitializeSemiRandom(Elements, NumOfElements);
  800199:	83 ec 08             	sub    $0x8,%esp
  80019c:	ff 75 f0             	pushl  -0x10(%ebp)
  80019f:	ff 75 ec             	pushl  -0x14(%ebp)
  8001a2:	e8 22 02 00 00       	call   8003c9 <InitializeSemiRandom>
  8001a7:	83 c4 10             	add    $0x10,%esp
		}

		MSort(Elements, 1, NumOfElements);
  8001aa:	83 ec 04             	sub    $0x4,%esp
  8001ad:	ff 75 f0             	pushl  -0x10(%ebp)
  8001b0:	6a 01                	push   $0x1
  8001b2:	ff 75 ec             	pushl  -0x14(%ebp)
  8001b5:	e8 ee 02 00 00       	call   8004a8 <MSort>
  8001ba:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  8001bd:	e8 f5 21 00 00       	call   8023b7 <sys_lock_cons>
		cprintf("Sorting is Finished!!!!it'll be checked now....\n") ;
  8001c2:	83 ec 0c             	sub    $0xc,%esp
  8001c5:	68 8c 33 80 00       	push   $0x80338c
  8001ca:	e8 bb 0a 00 00       	call   800c8a <cprintf>
  8001cf:	83 c4 10             	add    $0x10,%esp
		//PrintElements(Elements, NumOfElements);
		sys_unlock_cons();
  8001d2:	e8 fa 21 00 00       	call   8023d1 <sys_unlock_cons>

		uint32 Sorted = CheckSorted(Elements, NumOfElements);
  8001d7:	83 ec 08             	sub    $0x8,%esp
  8001da:	ff 75 f0             	pushl  -0x10(%ebp)
  8001dd:	ff 75 ec             	pushl  -0x14(%ebp)
  8001e0:	e8 d4 00 00 00       	call   8002b9 <CheckSorted>
  8001e5:	83 c4 10             	add    $0x10,%esp
  8001e8:	89 45 e8             	mov    %eax,-0x18(%ebp)

		if(Sorted == 0) panic("The array is NOT sorted correctly") ;
  8001eb:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8001ef:	75 14                	jne    800205 <_main+0x1cd>
  8001f1:	83 ec 04             	sub    $0x4,%esp
  8001f4:	68 c0 33 80 00       	push   $0x8033c0
  8001f9:	6a 4e                	push   $0x4e
  8001fb:	68 e2 33 80 00       	push   $0x8033e2
  800200:	e8 b7 07 00 00       	call   8009bc <_panic>
		else
		{
			sys_lock_cons();
  800205:	e8 ad 21 00 00       	call   8023b7 <sys_lock_cons>
			cprintf("===============================================\n") ;
  80020a:	83 ec 0c             	sub    $0xc,%esp
  80020d:	68 f8 33 80 00       	push   $0x8033f8
  800212:	e8 73 0a 00 00       	call   800c8a <cprintf>
  800217:	83 c4 10             	add    $0x10,%esp
			cprintf("Congratulations!! The array is sorted correctly\n") ;
  80021a:	83 ec 0c             	sub    $0xc,%esp
  80021d:	68 2c 34 80 00       	push   $0x80342c
  800222:	e8 63 0a 00 00       	call   800c8a <cprintf>
  800227:	83 c4 10             	add    $0x10,%esp
			cprintf("===============================================\n\n") ;
  80022a:	83 ec 0c             	sub    $0xc,%esp
  80022d:	68 60 34 80 00       	push   $0x803460
  800232:	e8 53 0a 00 00       	call   800c8a <cprintf>
  800237:	83 c4 10             	add    $0x10,%esp
			sys_unlock_cons();
  80023a:	e8 92 21 00 00       	call   8023d1 <sys_unlock_cons>
		}

		free(Elements) ;
  80023f:	83 ec 0c             	sub    $0xc,%esp
  800242:	ff 75 ec             	pushl  -0x14(%ebp)
  800245:	e8 78 1d 00 00       	call   801fc2 <free>
  80024a:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  80024d:	e8 65 21 00 00       	call   8023b7 <sys_lock_cons>
			Chose = 0 ;
  800252:	c6 45 f7 00          	movb   $0x0,-0x9(%ebp)
			while (Chose != 'y' && Chose != 'n')
  800256:	eb 3e                	jmp    800296 <_main+0x25e>
			{
				cprintf("Do you want to repeat (y/n): ") ;
  800258:	83 ec 0c             	sub    $0xc,%esp
  80025b:	68 92 34 80 00       	push   $0x803492
  800260:	e8 25 0a 00 00       	call   800c8a <cprintf>
  800265:	83 c4 10             	add    $0x10,%esp
				Chose = 'n' ;
  800268:	c6 45 f7 6e          	movb   $0x6e,-0x9(%ebp)
				cputchar(Chose);
  80026c:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800270:	83 ec 0c             	sub    $0xc,%esp
  800273:	50                   	push   %eax
  800274:	e8 a0 04 00 00       	call   800719 <cputchar>
  800279:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  80027c:	83 ec 0c             	sub    $0xc,%esp
  80027f:	6a 0a                	push   $0xa
  800281:	e8 93 04 00 00       	call   800719 <cputchar>
  800286:	83 c4 10             	add    $0x10,%esp
				cputchar('\n');
  800289:	83 ec 0c             	sub    $0xc,%esp
  80028c:	6a 0a                	push   $0xa
  80028e:	e8 86 04 00 00       	call   800719 <cputchar>
  800293:	83 c4 10             	add    $0x10,%esp

		free(Elements) ;

		sys_lock_cons();
			Chose = 0 ;
			while (Chose != 'y' && Chose != 'n')
  800296:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  80029a:	74 06                	je     8002a2 <_main+0x26a>
  80029c:	80 7d f7 6e          	cmpb   $0x6e,-0x9(%ebp)
  8002a0:	75 b6                	jne    800258 <_main+0x220>
				Chose = 'n' ;
				cputchar(Chose);
				cputchar('\n');
				cputchar('\n');
			}
		sys_unlock_cons();
  8002a2:	e8 2a 21 00 00       	call   8023d1 <sys_unlock_cons>

	} while (Chose == 'y');
  8002a7:	80 7d f7 79          	cmpb   $0x79,-0x9(%ebp)
  8002ab:	0f 84 90 fd ff ff    	je     800041 <_main+0x9>

	//To indicate that it's completed successfully
	inctst();
  8002b1:	e8 81 24 00 00       	call   802737 <inctst>

}
  8002b6:	90                   	nop
  8002b7:	c9                   	leave  
  8002b8:	c3                   	ret    

008002b9 <CheckSorted>:


uint32 CheckSorted(int *Elements, int NumOfElements)
{
  8002b9:	55                   	push   %ebp
  8002ba:	89 e5                	mov    %esp,%ebp
  8002bc:	83 ec 10             	sub    $0x10,%esp
	uint32 Sorted = 1 ;
  8002bf:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002c6:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8002cd:	eb 33                	jmp    800302 <CheckSorted+0x49>
	{
		if (Elements[i] > Elements[i+1])
  8002cf:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002d2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8002d9:	8b 45 08             	mov    0x8(%ebp),%eax
  8002dc:	01 d0                	add    %edx,%eax
  8002de:	8b 10                	mov    (%eax),%edx
  8002e0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8002e3:	40                   	inc    %eax
  8002e4:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8002eb:	8b 45 08             	mov    0x8(%ebp),%eax
  8002ee:	01 c8                	add    %ecx,%eax
  8002f0:	8b 00                	mov    (%eax),%eax
  8002f2:	39 c2                	cmp    %eax,%edx
  8002f4:	7e 09                	jle    8002ff <CheckSorted+0x46>
		{
			Sorted = 0 ;
  8002f6:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
			break;
  8002fd:	eb 0c                	jmp    80030b <CheckSorted+0x52>

uint32 CheckSorted(int *Elements, int NumOfElements)
{
	uint32 Sorted = 1 ;
	int i ;
	for (i = 0 ; i < NumOfElements - 1; i++)
  8002ff:	ff 45 f8             	incl   -0x8(%ebp)
  800302:	8b 45 0c             	mov    0xc(%ebp),%eax
  800305:	48                   	dec    %eax
  800306:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  800309:	7f c4                	jg     8002cf <CheckSorted+0x16>
		{
			Sorted = 0 ;
			break;
		}
	}
	return Sorted ;
  80030b:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  80030e:	c9                   	leave  
  80030f:	c3                   	ret    

00800310 <Swap>:

///Private Functions


void Swap(int *Elements, int First, int Second)
{
  800310:	55                   	push   %ebp
  800311:	89 e5                	mov    %esp,%ebp
  800313:	83 ec 10             	sub    $0x10,%esp
	int Tmp = Elements[First] ;
  800316:	8b 45 0c             	mov    0xc(%ebp),%eax
  800319:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800320:	8b 45 08             	mov    0x8(%ebp),%eax
  800323:	01 d0                	add    %edx,%eax
  800325:	8b 00                	mov    (%eax),%eax
  800327:	89 45 fc             	mov    %eax,-0x4(%ebp)
	Elements[First] = Elements[Second] ;
  80032a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80032d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800334:	8b 45 08             	mov    0x8(%ebp),%eax
  800337:	01 c2                	add    %eax,%edx
  800339:	8b 45 10             	mov    0x10(%ebp),%eax
  80033c:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800343:	8b 45 08             	mov    0x8(%ebp),%eax
  800346:	01 c8                	add    %ecx,%eax
  800348:	8b 00                	mov    (%eax),%eax
  80034a:	89 02                	mov    %eax,(%edx)
	Elements[Second] = Tmp ;
  80034c:	8b 45 10             	mov    0x10(%ebp),%eax
  80034f:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800356:	8b 45 08             	mov    0x8(%ebp),%eax
  800359:	01 c2                	add    %eax,%edx
  80035b:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80035e:	89 02                	mov    %eax,(%edx)
}
  800360:	90                   	nop
  800361:	c9                   	leave  
  800362:	c3                   	ret    

00800363 <InitializeAscending>:

void InitializeAscending(int *Elements, int NumOfElements)
{
  800363:	55                   	push   %ebp
  800364:	89 e5                	mov    %esp,%ebp
  800366:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800369:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  800370:	eb 17                	jmp    800389 <InitializeAscending+0x26>
	{
		(Elements)[i] = i ;
  800372:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800375:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80037c:	8b 45 08             	mov    0x8(%ebp),%eax
  80037f:	01 c2                	add    %eax,%edx
  800381:	8b 45 fc             	mov    -0x4(%ebp),%eax
  800384:	89 02                	mov    %eax,(%edx)
}

void InitializeAscending(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  800386:	ff 45 fc             	incl   -0x4(%ebp)
  800389:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80038c:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80038f:	7c e1                	jl     800372 <InitializeAscending+0xf>
	{
		(Elements)[i] = i ;
	}

}
  800391:	90                   	nop
  800392:	c9                   	leave  
  800393:	c3                   	ret    

00800394 <InitializeIdentical>:

void InitializeIdentical(int *Elements, int NumOfElements)
{
  800394:	55                   	push   %ebp
  800395:	89 e5                	mov    %esp,%ebp
  800397:	83 ec 10             	sub    $0x10,%esp
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  80039a:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003a1:	eb 1b                	jmp    8003be <InitializeIdentical+0x2a>
	{
		Elements[i] = NumOfElements - i - 1 ;
  8003a3:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003a6:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8003ad:	8b 45 08             	mov    0x8(%ebp),%eax
  8003b0:	01 c2                	add    %eax,%edx
  8003b2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8003b5:	2b 45 fc             	sub    -0x4(%ebp),%eax
  8003b8:	48                   	dec    %eax
  8003b9:	89 02                	mov    %eax,(%edx)
}

void InitializeIdentical(int *Elements, int NumOfElements)
{
	int i ;
	for (i = 0 ; i < NumOfElements ; i++)
  8003bb:	ff 45 fc             	incl   -0x4(%ebp)
  8003be:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003c1:	3b 45 0c             	cmp    0xc(%ebp),%eax
  8003c4:	7c dd                	jl     8003a3 <InitializeIdentical+0xf>
	{
		Elements[i] = NumOfElements - i - 1 ;
	}

}
  8003c6:	90                   	nop
  8003c7:	c9                   	leave  
  8003c8:	c3                   	ret    

008003c9 <InitializeSemiRandom>:

void InitializeSemiRandom(int *Elements, int NumOfElements)
{
  8003c9:	55                   	push   %ebp
  8003ca:	89 e5                	mov    %esp,%ebp
  8003cc:	83 ec 10             	sub    $0x10,%esp
	int i ;
	int Repetition = NumOfElements / 3 ;
  8003cf:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  8003d2:	b8 56 55 55 55       	mov    $0x55555556,%eax
  8003d7:	f7 e9                	imul   %ecx
  8003d9:	c1 f9 1f             	sar    $0x1f,%ecx
  8003dc:	89 d0                	mov    %edx,%eax
  8003de:	29 c8                	sub    %ecx,%eax
  8003e0:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (Repetition == 0)
  8003e3:	83 7d f8 00          	cmpl   $0x0,-0x8(%ebp)
  8003e7:	75 07                	jne    8003f0 <InitializeSemiRandom+0x27>
			Repetition = 3;
  8003e9:	c7 45 f8 03 00 00 00 	movl   $0x3,-0x8(%ebp)
	for (i = 0 ; i < NumOfElements ; i++)
  8003f0:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8003f7:	eb 1e                	jmp    800417 <InitializeSemiRandom+0x4e>
	{
		Elements[i] = i % Repetition ;
  8003f9:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8003fc:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800403:	8b 45 08             	mov    0x8(%ebp),%eax
  800406:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800409:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80040c:	99                   	cltd   
  80040d:	f7 7d f8             	idivl  -0x8(%ebp)
  800410:	89 d0                	mov    %edx,%eax
  800412:	89 01                	mov    %eax,(%ecx)
{
	int i ;
	int Repetition = NumOfElements / 3 ;
	if (Repetition == 0)
			Repetition = 3;
	for (i = 0 ; i < NumOfElements ; i++)
  800414:	ff 45 fc             	incl   -0x4(%ebp)
  800417:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80041a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  80041d:	7c da                	jl     8003f9 <InitializeSemiRandom+0x30>
	{
		Elements[i] = i % Repetition ;
		//	cprintf("i=%d\n",i);
	}

}
  80041f:	90                   	nop
  800420:	c9                   	leave  
  800421:	c3                   	ret    

00800422 <PrintElements>:

void PrintElements(int *Elements, int NumOfElements)
{
  800422:	55                   	push   %ebp
  800423:	89 e5                	mov    %esp,%ebp
  800425:	83 ec 18             	sub    $0x18,%esp
	int i ;
	int NumsPerLine = 20 ;
  800428:	c7 45 f0 14 00 00 00 	movl   $0x14,-0x10(%ebp)
	for (i = 0 ; i < NumOfElements-1 ; i++)
  80042f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
  800436:	eb 42                	jmp    80047a <PrintElements+0x58>
	{
		if (i%NumsPerLine == 0)
  800438:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80043b:	99                   	cltd   
  80043c:	f7 7d f0             	idivl  -0x10(%ebp)
  80043f:	89 d0                	mov    %edx,%eax
  800441:	85 c0                	test   %eax,%eax
  800443:	75 10                	jne    800455 <PrintElements+0x33>
			cprintf("\n");
  800445:	83 ec 0c             	sub    $0xc,%esp
  800448:	68 e0 32 80 00       	push   $0x8032e0
  80044d:	e8 38 08 00 00       	call   800c8a <cprintf>
  800452:	83 c4 10             	add    $0x10,%esp
		cprintf("%d, ",Elements[i]);
  800455:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800458:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80045f:	8b 45 08             	mov    0x8(%ebp),%eax
  800462:	01 d0                	add    %edx,%eax
  800464:	8b 00                	mov    (%eax),%eax
  800466:	83 ec 08             	sub    $0x8,%esp
  800469:	50                   	push   %eax
  80046a:	68 b0 34 80 00       	push   $0x8034b0
  80046f:	e8 16 08 00 00       	call   800c8a <cprintf>
  800474:	83 c4 10             	add    $0x10,%esp

void PrintElements(int *Elements, int NumOfElements)
{
	int i ;
	int NumsPerLine = 20 ;
	for (i = 0 ; i < NumOfElements-1 ; i++)
  800477:	ff 45 f4             	incl   -0xc(%ebp)
  80047a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80047d:	48                   	dec    %eax
  80047e:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  800481:	7f b5                	jg     800438 <PrintElements+0x16>
	{
		if (i%NumsPerLine == 0)
			cprintf("\n");
		cprintf("%d, ",Elements[i]);
	}
	cprintf("%d\n",Elements[i]);
  800483:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800486:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80048d:	8b 45 08             	mov    0x8(%ebp),%eax
  800490:	01 d0                	add    %edx,%eax
  800492:	8b 00                	mov    (%eax),%eax
  800494:	83 ec 08             	sub    $0x8,%esp
  800497:	50                   	push   %eax
  800498:	68 b5 34 80 00       	push   $0x8034b5
  80049d:	e8 e8 07 00 00       	call   800c8a <cprintf>
  8004a2:	83 c4 10             	add    $0x10,%esp

}
  8004a5:	90                   	nop
  8004a6:	c9                   	leave  
  8004a7:	c3                   	ret    

008004a8 <MSort>:


void MSort(int* A, int p, int r)
{
  8004a8:	55                   	push   %ebp
  8004a9:	89 e5                	mov    %esp,%ebp
  8004ab:	83 ec 18             	sub    $0x18,%esp
	if (p >= r)
  8004ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8004b1:	3b 45 10             	cmp    0x10(%ebp),%eax
  8004b4:	7d 54                	jge    80050a <MSort+0x62>
	{
		return;
	}

	int q = (p + r) / 2;
  8004b6:	8b 55 0c             	mov    0xc(%ebp),%edx
  8004b9:	8b 45 10             	mov    0x10(%ebp),%eax
  8004bc:	01 d0                	add    %edx,%eax
  8004be:	89 c2                	mov    %eax,%edx
  8004c0:	c1 ea 1f             	shr    $0x1f,%edx
  8004c3:	01 d0                	add    %edx,%eax
  8004c5:	d1 f8                	sar    %eax
  8004c7:	89 45 f4             	mov    %eax,-0xc(%ebp)

	MSort(A, p, q);
  8004ca:	83 ec 04             	sub    $0x4,%esp
  8004cd:	ff 75 f4             	pushl  -0xc(%ebp)
  8004d0:	ff 75 0c             	pushl  0xc(%ebp)
  8004d3:	ff 75 08             	pushl  0x8(%ebp)
  8004d6:	e8 cd ff ff ff       	call   8004a8 <MSort>
  8004db:	83 c4 10             	add    $0x10,%esp

	MSort(A, q + 1, r);
  8004de:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8004e1:	40                   	inc    %eax
  8004e2:	83 ec 04             	sub    $0x4,%esp
  8004e5:	ff 75 10             	pushl  0x10(%ebp)
  8004e8:	50                   	push   %eax
  8004e9:	ff 75 08             	pushl  0x8(%ebp)
  8004ec:	e8 b7 ff ff ff       	call   8004a8 <MSort>
  8004f1:	83 c4 10             	add    $0x10,%esp

	Merge(A, p, q, r);
  8004f4:	ff 75 10             	pushl  0x10(%ebp)
  8004f7:	ff 75 f4             	pushl  -0xc(%ebp)
  8004fa:	ff 75 0c             	pushl  0xc(%ebp)
  8004fd:	ff 75 08             	pushl  0x8(%ebp)
  800500:	e8 08 00 00 00       	call   80050d <Merge>
  800505:	83 c4 10             	add    $0x10,%esp
  800508:	eb 01                	jmp    80050b <MSort+0x63>

void MSort(int* A, int p, int r)
{
	if (p >= r)
	{
		return;
  80050a:	90                   	nop

	MSort(A, q + 1, r);

	Merge(A, p, q, r);

}
  80050b:	c9                   	leave  
  80050c:	c3                   	ret    

0080050d <Merge>:

void Merge(int* A, int p, int q, int r)
{
  80050d:	55                   	push   %ebp
  80050e:	89 e5                	mov    %esp,%ebp
  800510:	83 ec 38             	sub    $0x38,%esp
	int leftCapacity = q - p + 1;
  800513:	8b 45 10             	mov    0x10(%ebp),%eax
  800516:	2b 45 0c             	sub    0xc(%ebp),%eax
  800519:	40                   	inc    %eax
  80051a:	89 45 e0             	mov    %eax,-0x20(%ebp)

	int rightCapacity = r - q;
  80051d:	8b 45 14             	mov    0x14(%ebp),%eax
  800520:	2b 45 10             	sub    0x10(%ebp),%eax
  800523:	89 45 dc             	mov    %eax,-0x24(%ebp)

	int leftIndex = 0;
  800526:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	int rightIndex = 0;
  80052d:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)

	int* Left = malloc(sizeof(int) * leftCapacity);
  800534:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800537:	c1 e0 02             	shl    $0x2,%eax
  80053a:	83 ec 0c             	sub    $0xc,%esp
  80053d:	50                   	push   %eax
  80053e:	e8 39 18 00 00       	call   801d7c <malloc>
  800543:	83 c4 10             	add    $0x10,%esp
  800546:	89 45 d8             	mov    %eax,-0x28(%ebp)

	int* Right = malloc(sizeof(int) * rightCapacity);
  800549:	8b 45 dc             	mov    -0x24(%ebp),%eax
  80054c:	c1 e0 02             	shl    $0x2,%eax
  80054f:	83 ec 0c             	sub    $0xc,%esp
  800552:	50                   	push   %eax
  800553:	e8 24 18 00 00       	call   801d7c <malloc>
  800558:	83 c4 10             	add    $0x10,%esp
  80055b:	89 45 d4             	mov    %eax,-0x2c(%ebp)

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  80055e:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
  800565:	eb 2f                	jmp    800596 <Merge+0x89>
	{
		Left[i] = A[p + i - 1];
  800567:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80056a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800571:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800574:	01 c2                	add    %eax,%edx
  800576:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800579:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80057c:	01 c8                	add    %ecx,%eax
  80057e:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800583:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  80058a:	8b 45 08             	mov    0x8(%ebp),%eax
  80058d:	01 c8                	add    %ecx,%eax
  80058f:	8b 00                	mov    (%eax),%eax
  800591:	89 02                	mov    %eax,(%edx)
	int* Left = malloc(sizeof(int) * leftCapacity);

	int* Right = malloc(sizeof(int) * rightCapacity);

	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
  800593:	ff 45 ec             	incl   -0x14(%ebp)
  800596:	8b 45 ec             	mov    -0x14(%ebp),%eax
  800599:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80059c:	7c c9                	jl     800567 <Merge+0x5a>
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  80059e:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  8005a5:	eb 2a                	jmp    8005d1 <Merge+0xc4>
	{
		Right[j] = A[q + j];
  8005a7:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005aa:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8005b1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8005b4:	01 c2                	add    %eax,%edx
  8005b6:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8005b9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005bc:	01 c8                	add    %ecx,%eax
  8005be:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  8005c5:	8b 45 08             	mov    0x8(%ebp),%eax
  8005c8:	01 c8                	add    %ecx,%eax
  8005ca:	8b 00                	mov    (%eax),%eax
  8005cc:	89 02                	mov    %eax,(%edx)
	int i, j, k;
	for (i = 0; i < leftCapacity; i++)
	{
		Left[i] = A[p + i - 1];
	}
	for (j = 0; j < rightCapacity; j++)
  8005ce:	ff 45 e8             	incl   -0x18(%ebp)
  8005d1:	8b 45 e8             	mov    -0x18(%ebp),%eax
  8005d4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005d7:	7c ce                	jl     8005a7 <Merge+0x9a>
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8005d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8005dc:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8005df:	e9 0a 01 00 00       	jmp    8006ee <Merge+0x1e1>
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
  8005e4:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005e7:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8005ea:	0f 8d 95 00 00 00    	jge    800685 <Merge+0x178>
  8005f0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8005f3:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8005f6:	0f 8d 89 00 00 00    	jge    800685 <Merge+0x178>
		{
			if (Left[leftIndex] < Right[rightIndex] )
  8005fc:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8005ff:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800606:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800609:	01 d0                	add    %edx,%eax
  80060b:	8b 10                	mov    (%eax),%edx
  80060d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800610:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800617:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80061a:	01 c8                	add    %ecx,%eax
  80061c:	8b 00                	mov    (%eax),%eax
  80061e:	39 c2                	cmp    %eax,%edx
  800620:	7d 33                	jge    800655 <Merge+0x148>
			{
				A[k - 1] = Left[leftIndex++];
  800622:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800625:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80062a:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800631:	8b 45 08             	mov    0x8(%ebp),%eax
  800634:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  800637:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80063a:	8d 50 01             	lea    0x1(%eax),%edx
  80063d:	89 55 f4             	mov    %edx,-0xc(%ebp)
  800640:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800647:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80064a:	01 d0                	add    %edx,%eax
  80064c:	8b 00                	mov    (%eax),%eax
  80064e:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800650:	e9 96 00 00 00       	jmp    8006eb <Merge+0x1de>
			{
				A[k - 1] = Left[leftIndex++];
			}
			else
			{
				A[k - 1] = Right[rightIndex++];
  800655:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800658:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  80065d:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800664:	8b 45 08             	mov    0x8(%ebp),%eax
  800667:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  80066a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80066d:	8d 50 01             	lea    0x1(%eax),%edx
  800670:	89 55 f0             	mov    %edx,-0x10(%ebp)
  800673:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80067a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  80067d:	01 d0                	add    %edx,%eax
  80067f:	8b 00                	mov    (%eax),%eax
  800681:	89 01                	mov    %eax,(%ecx)

	for ( k = p; k <= r; k++)
	{
		if (leftIndex < leftCapacity && rightIndex < rightCapacity)
		{
			if (Left[leftIndex] < Right[rightIndex] )
  800683:	eb 66                	jmp    8006eb <Merge+0x1de>
			else
			{
				A[k - 1] = Right[rightIndex++];
			}
		}
		else if (leftIndex < leftCapacity)
  800685:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800688:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  80068b:	7d 30                	jge    8006bd <Merge+0x1b0>
		{
			A[k - 1] = Left[leftIndex++];
  80068d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  800690:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  800695:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  80069c:	8b 45 08             	mov    0x8(%ebp),%eax
  80069f:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006a2:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8006a5:	8d 50 01             	lea    0x1(%eax),%edx
  8006a8:	89 55 f4             	mov    %edx,-0xc(%ebp)
  8006ab:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006b2:	8b 45 d8             	mov    -0x28(%ebp),%eax
  8006b5:	01 d0                	add    %edx,%eax
  8006b7:	8b 00                	mov    (%eax),%eax
  8006b9:	89 01                	mov    %eax,(%ecx)
  8006bb:	eb 2e                	jmp    8006eb <Merge+0x1de>
		}
		else
		{
			A[k - 1] = Right[rightIndex++];
  8006bd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006c0:	05 ff ff ff 3f       	add    $0x3fffffff,%eax
  8006c5:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006cc:	8b 45 08             	mov    0x8(%ebp),%eax
  8006cf:	8d 0c 02             	lea    (%edx,%eax,1),%ecx
  8006d2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8006d5:	8d 50 01             	lea    0x1(%eax),%edx
  8006d8:	89 55 f0             	mov    %edx,-0x10(%ebp)
  8006db:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  8006e2:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8006e5:	01 d0                	add    %edx,%eax
  8006e7:	8b 00                	mov    (%eax),%eax
  8006e9:	89 01                	mov    %eax,(%ecx)
	for (j = 0; j < rightCapacity; j++)
	{
		Right[j] = A[q + j];
	}

	for ( k = p; k <= r; k++)
  8006eb:	ff 45 e4             	incl   -0x1c(%ebp)
  8006ee:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8006f1:	3b 45 14             	cmp    0x14(%ebp),%eax
  8006f4:	0f 8e ea fe ff ff    	jle    8005e4 <Merge+0xd7>
		{
			A[k - 1] = Right[rightIndex++];
		}
	}

	free(Left);
  8006fa:	83 ec 0c             	sub    $0xc,%esp
  8006fd:	ff 75 d8             	pushl  -0x28(%ebp)
  800700:	e8 bd 18 00 00       	call   801fc2 <free>
  800705:	83 c4 10             	add    $0x10,%esp
	free(Right);
  800708:	83 ec 0c             	sub    $0xc,%esp
  80070b:	ff 75 d4             	pushl  -0x2c(%ebp)
  80070e:	e8 af 18 00 00       	call   801fc2 <free>
  800713:	83 c4 10             	add    $0x10,%esp

}
  800716:	90                   	nop
  800717:	c9                   	leave  
  800718:	c3                   	ret    

00800719 <cputchar>:
#include <inc/lib.h>


void
cputchar(int ch)
{
  800719:	55                   	push   %ebp
  80071a:	89 e5                	mov    %esp,%ebp
  80071c:	83 ec 18             	sub    $0x18,%esp
	char c = ch;
  80071f:	8b 45 08             	mov    0x8(%ebp),%eax
  800722:	88 45 f7             	mov    %al,-0x9(%ebp)

	// Unlike standard Unix's putchar,
	// the cputchar function _always_ outputs to the system console.
	//sys_cputs(&c, 1);

	sys_cputc(c);
  800725:	0f be 45 f7          	movsbl -0x9(%ebp),%eax
  800729:	83 ec 0c             	sub    $0xc,%esp
  80072c:	50                   	push   %eax
  80072d:	e8 cd 1d 00 00       	call   8024ff <sys_cputc>
  800732:	83 c4 10             	add    $0x10,%esp
}
  800735:	90                   	nop
  800736:	c9                   	leave  
  800737:	c3                   	ret    

00800738 <getchar>:


int
getchar(void)
{
  800738:	55                   	push   %ebp
  800739:	89 e5                	mov    %esp,%ebp
  80073b:	83 ec 18             	sub    $0x18,%esp
	int c;
	while ((c = sys_cgetc()) == 0);
  80073e:	e8 5b 1c 00 00       	call   80239e <sys_cgetc>
  800743:	89 45 f4             	mov    %eax,-0xc(%ebp)
  800746:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  80074a:	74 f2                	je     80073e <getchar+0x6>
	return c;
  80074c:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  80074f:	c9                   	leave  
  800750:	c3                   	ret    

00800751 <iscons>:

int iscons(int fdnum)
{
  800751:	55                   	push   %ebp
  800752:	89 e5                	mov    %esp,%ebp
	// used by readline
	return 1;
  800754:	b8 01 00 00 00       	mov    $0x1,%eax
}
  800759:	5d                   	pop    %ebp
  80075a:	c3                   	ret    

0080075b <libmain>:
volatile bool printStats = 1;

volatile char *binaryname = "(PROGRAM NAME UNKNOWN)";
void
libmain(int argc, char **argv)
{
  80075b:	55                   	push   %ebp
  80075c:	89 e5                	mov    %esp,%ebp
  80075e:	57                   	push   %edi
  80075f:	56                   	push   %esi
  800760:	53                   	push   %ebx
  800761:	81 ec ec 00 00 00    	sub    $0xec,%esp
	//printStats = 1;
	int envIndex = sys_getenvindex();
  800767:	e8 c3 1e 00 00       	call   80262f <sys_getenvindex>
  80076c:	89 45 e0             	mov    %eax,-0x20(%ebp)

	myEnv = &(envs[envIndex]);
  80076f:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800772:	89 d0                	mov    %edx,%eax
  800774:	c1 e0 03             	shl    $0x3,%eax
  800777:	01 d0                	add    %edx,%eax
  800779:	c1 e0 07             	shl    $0x7,%eax
  80077c:	01 d0                	add    %edx,%eax
  80077e:	c1 e0 02             	shl    $0x2,%eax
  800781:	05 00 00 c0 ee       	add    $0xeec00000,%eax
  800786:	a3 24 40 80 00       	mov    %eax,0x804024

	//SET THE PROGRAM NAME
	if (myEnv->prog_name[0] != '\0')
  80078b:	a1 24 40 80 00       	mov    0x804024,%eax
  800790:	8a 40 18             	mov    0x18(%eax),%al
  800793:	84 c0                	test   %al,%al
  800795:	74 0d                	je     8007a4 <libmain+0x49>
		binaryname = myEnv->prog_name;
  800797:	a1 24 40 80 00       	mov    0x804024,%eax
  80079c:	83 c0 18             	add    $0x18,%eax
  80079f:	a3 04 40 80 00       	mov    %eax,0x804004

	// set env to point at our env structure in envs[].
	// env = envs;

	// save the name of the program so that panic() can use it
	if (argc > 0)
  8007a4:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8007a8:	7e 0a                	jle    8007b4 <libmain+0x59>
		binaryname = argv[0];
  8007aa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8007ad:	8b 00                	mov    (%eax),%eax
  8007af:	a3 04 40 80 00       	mov    %eax,0x804004

	// call user main routine
	_main(argc, argv);
  8007b4:	83 ec 08             	sub    $0x8,%esp
  8007b7:	ff 75 0c             	pushl  0xc(%ebp)
  8007ba:	ff 75 08             	pushl  0x8(%ebp)
  8007bd:	e8 76 f8 ff ff       	call   800038 <_main>
  8007c2:	83 c4 10             	add    $0x10,%esp

	if (printStats)
  8007c5:	a1 00 40 80 00       	mov    0x804000,%eax
  8007ca:	85 c0                	test   %eax,%eax
  8007cc:	0f 84 b8 01 00 00    	je     80098a <libmain+0x22f>
	{
		char isOPTReplCmd[100] = "__IsOPTRepl__" ;
  8007d2:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  8007d8:	bb f8 35 80 00       	mov    $0x8035f8,%ebx
  8007dd:	ba 0e 00 00 00       	mov    $0xe,%edx
  8007e2:	89 c7                	mov    %eax,%edi
  8007e4:	89 de                	mov    %ebx,%esi
  8007e6:	89 d1                	mov    %edx,%ecx
  8007e8:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  8007ea:	8d 95 1e ff ff ff    	lea    -0xe2(%ebp),%edx
  8007f0:	b9 56 00 00 00       	mov    $0x56,%ecx
  8007f5:	b0 00                	mov    $0x0,%al
  8007f7:	89 d7                	mov    %edx,%edi
  8007f9:	f3 aa                	rep stos %al,%es:(%edi)
		int isOPTRepl = 0;
  8007fb:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
		sys_utilities(isOPTReplCmd, (uint32)(&isOPTRepl));
  800802:	8d 45 d8             	lea    -0x28(%ebp),%eax
  800805:	83 ec 08             	sub    $0x8,%esp
  800808:	50                   	push   %eax
  800809:	8d 85 10 ff ff ff    	lea    -0xf0(%ebp),%eax
  80080f:	50                   	push   %eax
  800810:	e8 1a 20 00 00       	call   80282f <sys_utilities>
  800815:	83 c4 10             	add    $0x10,%esp

		sys_lock_cons();
  800818:	e8 9a 1b 00 00       	call   8023b7 <sys_lock_cons>
		{
			cprintf("**************************************\n");
  80081d:	83 ec 0c             	sub    $0xc,%esp
  800820:	68 d4 34 80 00       	push   $0x8034d4
  800825:	e8 60 04 00 00       	call   800c8a <cprintf>
  80082a:	83 c4 10             	add    $0x10,%esp
			if (isOPTRepl)
  80082d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  800830:	85 c0                	test   %eax,%eax
  800832:	74 58                	je     80088c <libmain+0x131>
			{
				int optNumOfFaults = sys_get_optimal_num_faults();
  800834:	e8 14 20 00 00       	call   80284d <sys_get_optimal_num_faults>
  800839:	89 45 dc             	mov    %eax,-0x24(%ebp)
				char setOPTFaultsCmd[100] = "__SetOptFaults__" ;
  80083c:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  800842:	bb 5c 36 80 00       	mov    $0x80365c,%ebx
  800847:	ba 11 00 00 00       	mov    $0x11,%edx
  80084c:	89 c7                	mov    %eax,%edi
  80084e:	89 de                	mov    %ebx,%esi
  800850:	89 d1                	mov    %edx,%ecx
  800852:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
  800854:	8d 55 85             	lea    -0x7b(%ebp),%edx
  800857:	b9 53 00 00 00       	mov    $0x53,%ecx
  80085c:	b0 00                	mov    $0x0,%al
  80085e:	89 d7                	mov    %edx,%edi
  800860:	f3 aa                	rep stos %al,%es:(%edi)
				sys_utilities(setOPTFaultsCmd, optNumOfFaults);
  800862:	83 ec 08             	sub    $0x8,%esp
  800865:	ff 75 dc             	pushl  -0x24(%ebp)
  800868:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
  80086e:	50                   	push   %eax
  80086f:	e8 bb 1f 00 00       	call   80282f <sys_utilities>
  800874:	83 c4 10             	add    $0x10,%esp

				cprintf("OPTIMAL number of page faults = %d\n", optNumOfFaults);
  800877:	83 ec 08             	sub    $0x8,%esp
  80087a:	ff 75 dc             	pushl  -0x24(%ebp)
  80087d:	68 fc 34 80 00       	push   $0x8034fc
  800882:	e8 03 04 00 00       	call   800c8a <cprintf>
  800887:	83 c4 10             	add    $0x10,%esp
  80088a:	eb 59                	jmp    8008e5 <libmain+0x18a>
			}
			else
			{
				cprintf("Num of PAGE faults = %d, modif = %d\n", myEnv->pageFaultsCounter, myEnv->nModifiedPages);
  80088c:	a1 24 40 80 00       	mov    0x804024,%eax
  800891:	8b 90 fc 11 00 00    	mov    0x11fc(%eax),%edx
  800897:	a1 24 40 80 00       	mov    0x804024,%eax
  80089c:	8b 80 e0 11 00 00    	mov    0x11e0(%eax),%eax
  8008a2:	83 ec 04             	sub    $0x4,%esp
  8008a5:	52                   	push   %edx
  8008a6:	50                   	push   %eax
  8008a7:	68 20 35 80 00       	push   $0x803520
  8008ac:	e8 d9 03 00 00       	call   800c8a <cprintf>
  8008b1:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
  8008b4:	a1 24 40 80 00       	mov    0x804024,%eax
  8008b9:	8b 88 ec 11 00 00    	mov    0x11ec(%eax),%ecx
  8008bf:	a1 24 40 80 00       	mov    0x804024,%eax
  8008c4:	8b 90 e8 11 00 00    	mov    0x11e8(%eax),%edx
  8008ca:	a1 24 40 80 00       	mov    0x804024,%eax
  8008cf:	8b 80 e4 11 00 00    	mov    0x11e4(%eax),%eax
  8008d5:	51                   	push   %ecx
  8008d6:	52                   	push   %edx
  8008d7:	50                   	push   %eax
  8008d8:	68 48 35 80 00       	push   $0x803548
  8008dd:	e8 a8 03 00 00       	call   800c8a <cprintf>
  8008e2:	83 c4 10             	add    $0x10,%esp
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
  8008e5:	a1 24 40 80 00       	mov    0x804024,%eax
  8008ea:	8b 80 d4 11 00 00    	mov    0x11d4(%eax),%eax
  8008f0:	83 ec 08             	sub    $0x8,%esp
  8008f3:	50                   	push   %eax
  8008f4:	68 a0 35 80 00       	push   $0x8035a0
  8008f9:	e8 8c 03 00 00       	call   800c8a <cprintf>
  8008fe:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of schedules/CPU: ");
  800901:	83 ec 0c             	sub    $0xc,%esp
  800904:	68 b4 35 80 00       	push   $0x8035b4
  800909:	e8 7c 03 00 00       	call   800c8a <cprintf>
  80090e:	83 c4 10             	add    $0x10,%esp
			for (int cp = 0; cp < NCPUS; ++cp) {
  800911:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
  800918:	eb 29                	jmp    800943 <libmain+0x1e8>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
  80091a:	a1 24 40 80 00       	mov    0x804024,%eax
  80091f:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  800922:	81 c2 74 04 00 00    	add    $0x474,%edx
  800928:	8b 44 90 08          	mov    0x8(%eax,%edx,4),%eax
  80092c:	83 ec 04             	sub    $0x4,%esp
  80092f:	50                   	push   %eax
  800930:	ff 75 e4             	pushl  -0x1c(%ebp)
  800933:	68 cb 35 80 00       	push   $0x8035cb
  800938:	e8 4d 03 00 00       	call   800c8a <cprintf>
  80093d:	83 c4 10             	add    $0x10,%esp
				cprintf("# PAGE IN (from disk) = %d, # PAGE OUT (on disk) = %d, # NEW PAGE ADDED (on disk) = %d\n", myEnv->nPageIn, myEnv->nPageOut,myEnv->nNewPageAdded);
			}
			//cprintf("Num of freeing scarce memory = %d, freeing full working set = %d\n", myEnv->freeingScarceMemCounter, myEnv->freeingFullWSCounter);
			cprintf("Num of clocks = %d\n", myEnv->nClocks);
			cprintf("Num of schedules/CPU: ");
			for (int cp = 0; cp < NCPUS; ++cp) {
  800940:	ff 45 e4             	incl   -0x1c(%ebp)
  800943:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800947:	7e d1                	jle    80091a <libmain+0x1bf>
				cprintf("%~CPU[%d]: %d ", cp, myEnv->nSchedPerCPU[cp]);
			}
			cprintf("%~\n");
  800949:	83 ec 0c             	sub    $0xc,%esp
  80094c:	68 da 35 80 00       	push   $0x8035da
  800951:	e8 34 03 00 00       	call   800c8a <cprintf>
  800956:	83 c4 10             	add    $0x10,%esp
			cprintf("Num of system calls = %d\n", myEnv->nSysCalls);
  800959:	a1 24 40 80 00       	mov    0x804024,%eax
  80095e:	8b 80 dc 11 00 00    	mov    0x11dc(%eax),%eax
  800964:	83 ec 08             	sub    $0x8,%esp
  800967:	50                   	push   %eax
  800968:	68 de 35 80 00       	push   $0x8035de
  80096d:	e8 18 03 00 00       	call   800c8a <cprintf>
  800972:	83 c4 10             	add    $0x10,%esp
			cprintf("**************************************\n");
  800975:	83 ec 0c             	sub    $0xc,%esp
  800978:	68 d4 34 80 00       	push   $0x8034d4
  80097d:	e8 08 03 00 00       	call   800c8a <cprintf>
  800982:	83 c4 10             	add    $0x10,%esp
		}
		sys_unlock_cons();
  800985:	e8 47 1a 00 00       	call   8023d1 <sys_unlock_cons>
	}

	// exit gracefully
	exit();
  80098a:	e8 1f 00 00 00       	call   8009ae <exit>
}
  80098f:	90                   	nop
  800990:	8d 65 f4             	lea    -0xc(%ebp),%esp
  800993:	5b                   	pop    %ebx
  800994:	5e                   	pop    %esi
  800995:	5f                   	pop    %edi
  800996:	5d                   	pop    %ebp
  800997:	c3                   	ret    

00800998 <destroy>:

#include <inc/lib.h>

void
destroy(void)
{
  800998:	55                   	push   %ebp
  800999:	89 e5                	mov    %esp,%ebp
  80099b:	83 ec 08             	sub    $0x8,%esp
	sys_destroy_env(0);
  80099e:	83 ec 0c             	sub    $0xc,%esp
  8009a1:	6a 00                	push   $0x0
  8009a3:	e8 53 1c 00 00       	call   8025fb <sys_destroy_env>
  8009a8:	83 c4 10             	add    $0x10,%esp
}
  8009ab:	90                   	nop
  8009ac:	c9                   	leave  
  8009ad:	c3                   	ret    

008009ae <exit>:

void
exit(void)
{
  8009ae:	55                   	push   %ebp
  8009af:	89 e5                	mov    %esp,%ebp
  8009b1:	83 ec 08             	sub    $0x8,%esp
	sys_exit_env();
  8009b4:	e8 a8 1c 00 00       	call   802661 <sys_exit_env>
}
  8009b9:	90                   	nop
  8009ba:	c9                   	leave  
  8009bb:	c3                   	ret    

008009bc <_panic>:
 * It prints "panic: <message>", then causes a breakpoint exception,
 * which causes FOS to enter the FOS kernel monitor.
 */
void
_panic(const char *file, int line, const char *fmt,...)
{
  8009bc:	55                   	push   %ebp
  8009bd:	89 e5                	mov    %esp,%ebp
  8009bf:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	va_start(ap, fmt);
  8009c2:	8d 45 10             	lea    0x10(%ebp),%eax
  8009c5:	83 c0 04             	add    $0x4,%eax
  8009c8:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// Print the panic message
	if (argv0)
  8009cb:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8009d0:	85 c0                	test   %eax,%eax
  8009d2:	74 16                	je     8009ea <_panic+0x2e>
		cprintf("%s: ", argv0);
  8009d4:	a1 a8 41 a0 00       	mov    0xa041a8,%eax
  8009d9:	83 ec 08             	sub    $0x8,%esp
  8009dc:	50                   	push   %eax
  8009dd:	68 c0 36 80 00       	push   $0x8036c0
  8009e2:	e8 a3 02 00 00       	call   800c8a <cprintf>
  8009e7:	83 c4 10             	add    $0x10,%esp
	cprintf_colored(TEXT_PANIC_CLR, "user [EVAL_FINAL]panic in %s at %s:%d: ", binaryname, file, line);
  8009ea:	a1 04 40 80 00       	mov    0x804004,%eax
  8009ef:	83 ec 0c             	sub    $0xc,%esp
  8009f2:	ff 75 0c             	pushl  0xc(%ebp)
  8009f5:	ff 75 08             	pushl  0x8(%ebp)
  8009f8:	50                   	push   %eax
  8009f9:	68 c8 36 80 00       	push   $0x8036c8
  8009fe:	6a 74                	push   $0x74
  800a00:	e8 b2 02 00 00       	call   800cb7 <cprintf_colored>
  800a05:	83 c4 20             	add    $0x20,%esp
	vcprintf(fmt, ap);
  800a08:	8b 45 10             	mov    0x10(%ebp),%eax
  800a0b:	83 ec 08             	sub    $0x8,%esp
  800a0e:	ff 75 f4             	pushl  -0xc(%ebp)
  800a11:	50                   	push   %eax
  800a12:	e8 04 02 00 00       	call   800c1b <vcprintf>
  800a17:	83 c4 10             	add    $0x10,%esp
	vcprintf("\n", NULL);
  800a1a:	83 ec 08             	sub    $0x8,%esp
  800a1d:	6a 00                	push   $0x0
  800a1f:	68 f0 36 80 00       	push   $0x8036f0
  800a24:	e8 f2 01 00 00       	call   800c1b <vcprintf>
  800a29:	83 c4 10             	add    $0x10,%esp
	// Cause a breakpoint exception
//	while (1);
//		asm volatile("int3");

	//2013: exit the panic env only
	exit() ;
  800a2c:	e8 7d ff ff ff       	call   8009ae <exit>

	// should not return here
	while (1) ;
  800a31:	eb fe                	jmp    800a31 <_panic+0x75>

00800a33 <CheckWSArrayWithoutLastIndex>:
}

void CheckWSArrayWithoutLastIndex(uint32 *expectedPages, int arraySize)
{
  800a33:	55                   	push   %ebp
  800a34:	89 e5                	mov    %esp,%ebp
  800a36:	83 ec 28             	sub    $0x28,%esp
	if (arraySize != myEnv->page_WS_max_size)
  800a39:	a1 24 40 80 00       	mov    0x804024,%eax
  800a3e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800a44:	8b 45 0c             	mov    0xc(%ebp),%eax
  800a47:	39 c2                	cmp    %eax,%edx
  800a49:	74 14                	je     800a5f <CheckWSArrayWithoutLastIndex+0x2c>
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
  800a4b:	83 ec 04             	sub    $0x4,%esp
  800a4e:	68 f4 36 80 00       	push   $0x8036f4
  800a53:	6a 26                	push   $0x26
  800a55:	68 40 37 80 00       	push   $0x803740
  800a5a:	e8 5d ff ff ff       	call   8009bc <_panic>
	}
	int expectedNumOfEmptyLocs = 0;
  800a5f:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	for (int e = 0; e < arraySize; e++) {
  800a66:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
  800a6d:	e9 c5 00 00 00       	jmp    800b37 <CheckWSArrayWithoutLastIndex+0x104>
		if (expectedPages[e] == 0) {
  800a72:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800a75:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  800a7c:	8b 45 08             	mov    0x8(%ebp),%eax
  800a7f:	01 d0                	add    %edx,%eax
  800a81:	8b 00                	mov    (%eax),%eax
  800a83:	85 c0                	test   %eax,%eax
  800a85:	75 08                	jne    800a8f <CheckWSArrayWithoutLastIndex+0x5c>
			expectedNumOfEmptyLocs++;
  800a87:	ff 45 f4             	incl   -0xc(%ebp)
			continue;
  800a8a:	e9 a5 00 00 00       	jmp    800b34 <CheckWSArrayWithoutLastIndex+0x101>
		}
		int found = 0;
  800a8f:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800a96:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
  800a9d:	eb 69                	jmp    800b08 <CheckWSArrayWithoutLastIndex+0xd5>
			if (myEnv->__uptr_pws[w].empty == 0) {
  800a9f:	a1 24 40 80 00       	mov    0x804024,%eax
  800aa4:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800aaa:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800aad:	89 d0                	mov    %edx,%eax
  800aaf:	01 c0                	add    %eax,%eax
  800ab1:	01 d0                	add    %edx,%eax
  800ab3:	c1 e0 03             	shl    $0x3,%eax
  800ab6:	01 c8                	add    %ecx,%eax
  800ab8:	8a 40 04             	mov    0x4(%eax),%al
  800abb:	84 c0                	test   %al,%al
  800abd:	75 46                	jne    800b05 <CheckWSArrayWithoutLastIndex+0xd2>
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800abf:	a1 24 40 80 00       	mov    0x804024,%eax
  800ac4:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800aca:	8b 55 e8             	mov    -0x18(%ebp),%edx
  800acd:	89 d0                	mov    %edx,%eax
  800acf:	01 c0                	add    %eax,%eax
  800ad1:	01 d0                	add    %edx,%eax
  800ad3:	c1 e0 03             	shl    $0x3,%eax
  800ad6:	01 c8                	add    %ecx,%eax
  800ad8:	8b 00                	mov    (%eax),%eax
  800ada:	89 45 dc             	mov    %eax,-0x24(%ebp)
  800add:	8b 45 dc             	mov    -0x24(%ebp),%eax
  800ae0:	25 00 f0 ff ff       	and    $0xfffff000,%eax
  800ae5:	89 c2                	mov    %eax,%edx
						== expectedPages[e]) {
  800ae7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800aea:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
  800af1:	8b 45 08             	mov    0x8(%ebp),%eax
  800af4:	01 c8                	add    %ecx,%eax
  800af6:	8b 00                	mov    (%eax),%eax
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
			if (myEnv->__uptr_pws[w].empty == 0) {
				if (ROUNDDOWN(myEnv->__uptr_pws[w].virtual_address, PAGE_SIZE)
  800af8:	39 c2                	cmp    %eax,%edx
  800afa:	75 09                	jne    800b05 <CheckWSArrayWithoutLastIndex+0xd2>
						== expectedPages[e]) {
					found = 1;
  800afc:	c7 45 ec 01 00 00 00 	movl   $0x1,-0x14(%ebp)
					break;
  800b03:	eb 15                	jmp    800b1a <CheckWSArrayWithoutLastIndex+0xe7>
		if (expectedPages[e] == 0) {
			expectedNumOfEmptyLocs++;
			continue;
		}
		int found = 0;
		for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b05:	ff 45 e8             	incl   -0x18(%ebp)
  800b08:	a1 24 40 80 00       	mov    0x804024,%eax
  800b0d:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b13:	8b 45 e8             	mov    -0x18(%ebp),%eax
  800b16:	39 c2                	cmp    %eax,%edx
  800b18:	77 85                	ja     800a9f <CheckWSArrayWithoutLastIndex+0x6c>
					found = 1;
					break;
				}
			}
		}
		if (!found)
  800b1a:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  800b1e:	75 14                	jne    800b34 <CheckWSArrayWithoutLastIndex+0x101>
			panic(
  800b20:	83 ec 04             	sub    $0x4,%esp
  800b23:	68 4c 37 80 00       	push   $0x80374c
  800b28:	6a 3a                	push   $0x3a
  800b2a:	68 40 37 80 00       	push   $0x803740
  800b2f:	e8 88 fe ff ff       	call   8009bc <_panic>
	if (arraySize != myEnv->page_WS_max_size)
	{
		panic("number of expected pages SHOULD BE EQUAL to max WS size... review your TA!!");
	}
	int expectedNumOfEmptyLocs = 0;
	for (int e = 0; e < arraySize; e++) {
  800b34:	ff 45 f0             	incl   -0x10(%ebp)
  800b37:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800b3a:	3b 45 0c             	cmp    0xc(%ebp),%eax
  800b3d:	0f 8c 2f ff ff ff    	jl     800a72 <CheckWSArrayWithoutLastIndex+0x3f>
		}
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
  800b43:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b4a:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
  800b51:	eb 26                	jmp    800b79 <CheckWSArrayWithoutLastIndex+0x146>
		if (myEnv->__uptr_pws[w].empty == 1) {
  800b53:	a1 24 40 80 00       	mov    0x804024,%eax
  800b58:	8b 88 84 05 00 00    	mov    0x584(%eax),%ecx
  800b5e:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800b61:	89 d0                	mov    %edx,%eax
  800b63:	01 c0                	add    %eax,%eax
  800b65:	01 d0                	add    %edx,%eax
  800b67:	c1 e0 03             	shl    $0x3,%eax
  800b6a:	01 c8                	add    %ecx,%eax
  800b6c:	8a 40 04             	mov    0x4(%eax),%al
  800b6f:	3c 01                	cmp    $0x1,%al
  800b71:	75 03                	jne    800b76 <CheckWSArrayWithoutLastIndex+0x143>
			actualNumOfEmptyLocs++;
  800b73:	ff 45 e4             	incl   -0x1c(%ebp)
		if (!found)
			panic(
					"PAGE WS entry checking failed... trace it by printing page WS before & after fault");
	}
	int actualNumOfEmptyLocs = 0;
	for (int w = 0; w < myEnv->page_WS_max_size; w++) {
  800b76:	ff 45 e0             	incl   -0x20(%ebp)
  800b79:	a1 24 40 80 00       	mov    0x804024,%eax
  800b7e:	8b 90 ac 00 00 00    	mov    0xac(%eax),%edx
  800b84:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800b87:	39 c2                	cmp    %eax,%edx
  800b89:	77 c8                	ja     800b53 <CheckWSArrayWithoutLastIndex+0x120>
		if (myEnv->__uptr_pws[w].empty == 1) {
			actualNumOfEmptyLocs++;
		}
	}
	if (expectedNumOfEmptyLocs != actualNumOfEmptyLocs)
  800b8b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  800b8e:	3b 45 e4             	cmp    -0x1c(%ebp),%eax
  800b91:	74 14                	je     800ba7 <CheckWSArrayWithoutLastIndex+0x174>
		panic(
  800b93:	83 ec 04             	sub    $0x4,%esp
  800b96:	68 a0 37 80 00       	push   $0x8037a0
  800b9b:	6a 44                	push   $0x44
  800b9d:	68 40 37 80 00       	push   $0x803740
  800ba2:	e8 15 fe ff ff       	call   8009bc <_panic>
				"PAGE WS entry checking failed... number of empty locations is not correct");
}
  800ba7:	90                   	nop
  800ba8:	c9                   	leave  
  800ba9:	c3                   	ret    

00800baa <putch>:
	int idx; // current buffer index
	int cnt; // total bytes printed so far
	char buf[256];
};

static void putch(int ch, struct printbuf *b) {
  800baa:	55                   	push   %ebp
  800bab:	89 e5                	mov    %esp,%ebp
  800bad:	53                   	push   %ebx
  800bae:	83 ec 04             	sub    $0x4,%esp
	b->buf[b->idx++] = ch;
  800bb1:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bb4:	8b 00                	mov    (%eax),%eax
  800bb6:	8d 48 01             	lea    0x1(%eax),%ecx
  800bb9:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bbc:	89 0a                	mov    %ecx,(%edx)
  800bbe:	8b 55 08             	mov    0x8(%ebp),%edx
  800bc1:	88 d1                	mov    %dl,%cl
  800bc3:	8b 55 0c             	mov    0xc(%ebp),%edx
  800bc6:	88 4c 02 08          	mov    %cl,0x8(%edx,%eax,1)
	if (b->idx == 256 - 1) {
  800bca:	8b 45 0c             	mov    0xc(%ebp),%eax
  800bcd:	8b 00                	mov    (%eax),%eax
  800bcf:	3d ff 00 00 00       	cmp    $0xff,%eax
  800bd4:	75 30                	jne    800c06 <putch+0x5c>
		sys_cputs(b->buf, b->idx, printProgName, curTextClr);
  800bd6:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800bdc:	a0 40 40 80 00       	mov    0x804040,%al
  800be1:	0f b6 c0             	movzbl %al,%eax
  800be4:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800be7:	8b 09                	mov    (%ecx),%ecx
  800be9:	89 cb                	mov    %ecx,%ebx
  800beb:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  800bee:	83 c1 08             	add    $0x8,%ecx
  800bf1:	52                   	push   %edx
  800bf2:	50                   	push   %eax
  800bf3:	53                   	push   %ebx
  800bf4:	51                   	push   %ecx
  800bf5:	e8 79 17 00 00       	call   802373 <sys_cputs>
  800bfa:	83 c4 10             	add    $0x10,%esp
		b->idx = 0;
  800bfd:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c00:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	}
	b->cnt++;
  800c06:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c09:	8b 40 04             	mov    0x4(%eax),%eax
  800c0c:	8d 50 01             	lea    0x1(%eax),%edx
  800c0f:	8b 45 0c             	mov    0xc(%ebp),%eax
  800c12:	89 50 04             	mov    %edx,0x4(%eax)
}
  800c15:	90                   	nop
  800c16:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800c19:	c9                   	leave  
  800c1a:	c3                   	ret    

00800c1b <vcprintf>:

int vcprintf(const char *fmt, va_list ap) {
  800c1b:	55                   	push   %ebp
  800c1c:	89 e5                	mov    %esp,%ebp
  800c1e:	81 ec 18 01 00 00    	sub    $0x118,%esp
	struct printbuf b;

	b.idx = 0;
  800c24:	c7 85 f0 fe ff ff 00 	movl   $0x0,-0x110(%ebp)
  800c2b:	00 00 00 
	b.cnt = 0;
  800c2e:	c7 85 f4 fe ff ff 00 	movl   $0x0,-0x10c(%ebp)
  800c35:	00 00 00 
	vprintfmt((void*) putch, &b, fmt, ap);
  800c38:	ff 75 0c             	pushl  0xc(%ebp)
  800c3b:	ff 75 08             	pushl  0x8(%ebp)
  800c3e:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c44:	50                   	push   %eax
  800c45:	68 aa 0b 80 00       	push   $0x800baa
  800c4a:	e8 5a 02 00 00       	call   800ea9 <vprintfmt>
  800c4f:	83 c4 10             	add    $0x10,%esp
	sys_cputs(b.buf, b.idx, printProgName, curTextClr);
  800c52:	8b 15 ac 41 a0 00    	mov    0xa041ac,%edx
  800c58:	a0 40 40 80 00       	mov    0x804040,%al
  800c5d:	0f b6 c0             	movzbl %al,%eax
  800c60:	8b 8d f0 fe ff ff    	mov    -0x110(%ebp),%ecx
  800c66:	52                   	push   %edx
  800c67:	50                   	push   %eax
  800c68:	51                   	push   %ecx
  800c69:	8d 85 f0 fe ff ff    	lea    -0x110(%ebp),%eax
  800c6f:	83 c0 08             	add    $0x8,%eax
  800c72:	50                   	push   %eax
  800c73:	e8 fb 16 00 00       	call   802373 <sys_cputs>
  800c78:	83 c4 10             	add    $0x10,%esp

	printProgName = 0;
  800c7b:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
	return b.cnt;
  800c82:	8b 85 f4 fe ff ff    	mov    -0x10c(%ebp),%eax
}
  800c88:	c9                   	leave  
  800c89:	c3                   	ret    

00800c8a <cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf(const char *fmt, ...) {
  800c8a:	55                   	push   %ebp
  800c8b:	89 e5                	mov    %esp,%ebp
  800c8d:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800c90:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	va_start(ap, fmt);
  800c97:	8d 45 0c             	lea    0xc(%ebp),%eax
  800c9a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800c9d:	8b 45 08             	mov    0x8(%ebp),%eax
  800ca0:	83 ec 08             	sub    $0x8,%esp
  800ca3:	ff 75 f4             	pushl  -0xc(%ebp)
  800ca6:	50                   	push   %eax
  800ca7:	e8 6f ff ff ff       	call   800c1b <vcprintf>
  800cac:	83 c4 10             	add    $0x10,%esp
  800caf:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return cnt;
  800cb2:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cb5:	c9                   	leave  
  800cb6:	c3                   	ret    

00800cb7 <cprintf_colored>:

// *************** This text coloring feature is implemented by *************
// ********** Abd-Alrahman Zedan From Team Frozen-Bytes - FCIS'24-25 ********
//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int cprintf_colored(int textClr, const char *fmt, ...) {
  800cb7:	55                   	push   %ebp
  800cb8:	89 e5                	mov    %esp,%ebp
  800cba:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int cnt;
	printProgName = 1 ;
  800cbd:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
	curTextClr = (textClr << 8) ; //set text color by the given value
  800cc4:	8b 45 08             	mov    0x8(%ebp),%eax
  800cc7:	c1 e0 08             	shl    $0x8,%eax
  800cca:	a3 ac 41 a0 00       	mov    %eax,0xa041ac
	va_start(ap, fmt);
  800ccf:	8d 45 0c             	lea    0xc(%ebp),%eax
  800cd2:	83 c0 04             	add    $0x4,%eax
  800cd5:	89 45 f4             	mov    %eax,-0xc(%ebp)
	cnt = vcprintf(fmt, ap);
  800cd8:	8b 45 0c             	mov    0xc(%ebp),%eax
  800cdb:	83 ec 08             	sub    $0x8,%esp
  800cde:	ff 75 f4             	pushl  -0xc(%ebp)
  800ce1:	50                   	push   %eax
  800ce2:	e8 34 ff ff ff       	call   800c1b <vcprintf>
  800ce7:	83 c4 10             	add    $0x10,%esp
  800cea:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);
	curTextClr = TEXT_DEFAULT_CLR; //restore default color
  800ced:	c7 05 ac 41 a0 00 00 	movl   $0x700,0xa041ac
  800cf4:	07 00 00 

	return cnt;
  800cf7:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800cfa:	c9                   	leave  
  800cfb:	c3                   	ret    

00800cfc <atomic_cprintf>:

//%@: to print the program name, ID & current CPU before the message
//%~: to print the message directly
int atomic_cprintf(const char *fmt, ...)
{
  800cfc:	55                   	push   %ebp
  800cfd:	89 e5                	mov    %esp,%ebp
  800cff:	83 ec 18             	sub    $0x18,%esp
	int cnt;
	sys_lock_cons();
  800d02:	e8 b0 16 00 00       	call   8023b7 <sys_lock_cons>
	{
		va_list ap;
		va_start(ap, fmt);
  800d07:	8d 45 0c             	lea    0xc(%ebp),%eax
  800d0a:	89 45 f4             	mov    %eax,-0xc(%ebp)
		cnt = vcprintf(fmt, ap);
  800d0d:	8b 45 08             	mov    0x8(%ebp),%eax
  800d10:	83 ec 08             	sub    $0x8,%esp
  800d13:	ff 75 f4             	pushl  -0xc(%ebp)
  800d16:	50                   	push   %eax
  800d17:	e8 ff fe ff ff       	call   800c1b <vcprintf>
  800d1c:	83 c4 10             	add    $0x10,%esp
  800d1f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		va_end(ap);
	}
	sys_unlock_cons();
  800d22:	e8 aa 16 00 00       	call   8023d1 <sys_unlock_cons>
	return cnt;
  800d27:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  800d2a:	c9                   	leave  
  800d2b:	c3                   	ret    

00800d2c <printnum>:
 * using specified putch function and associated pointer putdat.
 */
static void
printnum(void (*putch)(int, void*), void *putdat,
	 unsigned long long num, unsigned base, int width, int padc)
{
  800d2c:	55                   	push   %ebp
  800d2d:	89 e5                	mov    %esp,%ebp
  800d2f:	53                   	push   %ebx
  800d30:	83 ec 14             	sub    $0x14,%esp
  800d33:	8b 45 10             	mov    0x10(%ebp),%eax
  800d36:	89 45 f0             	mov    %eax,-0x10(%ebp)
  800d39:	8b 45 14             	mov    0x14(%ebp),%eax
  800d3c:	89 45 f4             	mov    %eax,-0xc(%ebp)
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
  800d3f:	8b 45 18             	mov    0x18(%ebp),%eax
  800d42:	ba 00 00 00 00       	mov    $0x0,%edx
  800d47:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d4a:	77 55                	ja     800da1 <printnum+0x75>
  800d4c:	3b 55 f4             	cmp    -0xc(%ebp),%edx
  800d4f:	72 05                	jb     800d56 <printnum+0x2a>
  800d51:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  800d54:	77 4b                	ja     800da1 <printnum+0x75>
		printnum(putch, putdat, num / base, base, width - 1, padc);
  800d56:	8b 45 1c             	mov    0x1c(%ebp),%eax
  800d59:	8d 58 ff             	lea    -0x1(%eax),%ebx
  800d5c:	8b 45 18             	mov    0x18(%ebp),%eax
  800d5f:	ba 00 00 00 00       	mov    $0x0,%edx
  800d64:	52                   	push   %edx
  800d65:	50                   	push   %eax
  800d66:	ff 75 f4             	pushl  -0xc(%ebp)
  800d69:	ff 75 f0             	pushl  -0x10(%ebp)
  800d6c:	e8 f7 22 00 00       	call   803068 <__udivdi3>
  800d71:	83 c4 10             	add    $0x10,%esp
  800d74:	83 ec 04             	sub    $0x4,%esp
  800d77:	ff 75 20             	pushl  0x20(%ebp)
  800d7a:	53                   	push   %ebx
  800d7b:	ff 75 18             	pushl  0x18(%ebp)
  800d7e:	52                   	push   %edx
  800d7f:	50                   	push   %eax
  800d80:	ff 75 0c             	pushl  0xc(%ebp)
  800d83:	ff 75 08             	pushl  0x8(%ebp)
  800d86:	e8 a1 ff ff ff       	call   800d2c <printnum>
  800d8b:	83 c4 20             	add    $0x20,%esp
  800d8e:	eb 1a                	jmp    800daa <printnum+0x7e>
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
			putch(padc, putdat);
  800d90:	83 ec 08             	sub    $0x8,%esp
  800d93:	ff 75 0c             	pushl  0xc(%ebp)
  800d96:	ff 75 20             	pushl  0x20(%ebp)
  800d99:	8b 45 08             	mov    0x8(%ebp),%eax
  800d9c:	ff d0                	call   *%eax
  800d9e:	83 c4 10             	add    $0x10,%esp
	// first recursively print all preceding (more significant) digits
	if (num >= base) {
		printnum(putch, putdat, num / base, base, width - 1, padc);
	} else {
		// print any needed pad characters before first digit
		while (--width > 0)
  800da1:	ff 4d 1c             	decl   0x1c(%ebp)
  800da4:	83 7d 1c 00          	cmpl   $0x0,0x1c(%ebp)
  800da8:	7f e6                	jg     800d90 <printnum+0x64>
			putch(padc, putdat);
	}

	// then print this (the least significant) digit
	putch("0123456789abcdef"[num % base], putdat);
  800daa:	8b 4d 18             	mov    0x18(%ebp),%ecx
  800dad:	bb 00 00 00 00       	mov    $0x0,%ebx
  800db2:	8b 45 f0             	mov    -0x10(%ebp),%eax
  800db5:	8b 55 f4             	mov    -0xc(%ebp),%edx
  800db8:	53                   	push   %ebx
  800db9:	51                   	push   %ecx
  800dba:	52                   	push   %edx
  800dbb:	50                   	push   %eax
  800dbc:	e8 b7 23 00 00       	call   803178 <__umoddi3>
  800dc1:	83 c4 10             	add    $0x10,%esp
  800dc4:	05 14 3a 80 00       	add    $0x803a14,%eax
  800dc9:	8a 00                	mov    (%eax),%al
  800dcb:	0f be c0             	movsbl %al,%eax
  800dce:	83 ec 08             	sub    $0x8,%esp
  800dd1:	ff 75 0c             	pushl  0xc(%ebp)
  800dd4:	50                   	push   %eax
  800dd5:	8b 45 08             	mov    0x8(%ebp),%eax
  800dd8:	ff d0                	call   *%eax
  800dda:	83 c4 10             	add    $0x10,%esp
}
  800ddd:	90                   	nop
  800dde:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  800de1:	c9                   	leave  
  800de2:	c3                   	ret    

00800de3 <getuint>:

// Get an unsigned int of various possible sizes from a varargs list,
// depending on the lflag parameter.
static unsigned long long
getuint(va_list *ap, int lflag)
{
  800de3:	55                   	push   %ebp
  800de4:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800de6:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800dea:	7e 1c                	jle    800e08 <getuint+0x25>
		return va_arg(*ap, unsigned long long);
  800dec:	8b 45 08             	mov    0x8(%ebp),%eax
  800def:	8b 00                	mov    (%eax),%eax
  800df1:	8d 50 08             	lea    0x8(%eax),%edx
  800df4:	8b 45 08             	mov    0x8(%ebp),%eax
  800df7:	89 10                	mov    %edx,(%eax)
  800df9:	8b 45 08             	mov    0x8(%ebp),%eax
  800dfc:	8b 00                	mov    (%eax),%eax
  800dfe:	83 e8 08             	sub    $0x8,%eax
  800e01:	8b 50 04             	mov    0x4(%eax),%edx
  800e04:	8b 00                	mov    (%eax),%eax
  800e06:	eb 40                	jmp    800e48 <getuint+0x65>
	else if (lflag)
  800e08:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e0c:	74 1e                	je     800e2c <getuint+0x49>
		return va_arg(*ap, unsigned long);
  800e0e:	8b 45 08             	mov    0x8(%ebp),%eax
  800e11:	8b 00                	mov    (%eax),%eax
  800e13:	8d 50 04             	lea    0x4(%eax),%edx
  800e16:	8b 45 08             	mov    0x8(%ebp),%eax
  800e19:	89 10                	mov    %edx,(%eax)
  800e1b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e1e:	8b 00                	mov    (%eax),%eax
  800e20:	83 e8 04             	sub    $0x4,%eax
  800e23:	8b 00                	mov    (%eax),%eax
  800e25:	ba 00 00 00 00       	mov    $0x0,%edx
  800e2a:	eb 1c                	jmp    800e48 <getuint+0x65>
	else
		return va_arg(*ap, unsigned int);
  800e2c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e2f:	8b 00                	mov    (%eax),%eax
  800e31:	8d 50 04             	lea    0x4(%eax),%edx
  800e34:	8b 45 08             	mov    0x8(%ebp),%eax
  800e37:	89 10                	mov    %edx,(%eax)
  800e39:	8b 45 08             	mov    0x8(%ebp),%eax
  800e3c:	8b 00                	mov    (%eax),%eax
  800e3e:	83 e8 04             	sub    $0x4,%eax
  800e41:	8b 00                	mov    (%eax),%eax
  800e43:	ba 00 00 00 00       	mov    $0x0,%edx
}
  800e48:	5d                   	pop    %ebp
  800e49:	c3                   	ret    

00800e4a <getint>:

// Same as getuint but signed - can't use getuint
// because of sign extension
static long long
getint(va_list *ap, int lflag)
{
  800e4a:	55                   	push   %ebp
  800e4b:	89 e5                	mov    %esp,%ebp
	if (lflag >= 2)
  800e4d:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
  800e51:	7e 1c                	jle    800e6f <getint+0x25>
		return va_arg(*ap, long long);
  800e53:	8b 45 08             	mov    0x8(%ebp),%eax
  800e56:	8b 00                	mov    (%eax),%eax
  800e58:	8d 50 08             	lea    0x8(%eax),%edx
  800e5b:	8b 45 08             	mov    0x8(%ebp),%eax
  800e5e:	89 10                	mov    %edx,(%eax)
  800e60:	8b 45 08             	mov    0x8(%ebp),%eax
  800e63:	8b 00                	mov    (%eax),%eax
  800e65:	83 e8 08             	sub    $0x8,%eax
  800e68:	8b 50 04             	mov    0x4(%eax),%edx
  800e6b:	8b 00                	mov    (%eax),%eax
  800e6d:	eb 38                	jmp    800ea7 <getint+0x5d>
	else if (lflag)
  800e6f:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  800e73:	74 1a                	je     800e8f <getint+0x45>
		return va_arg(*ap, long);
  800e75:	8b 45 08             	mov    0x8(%ebp),%eax
  800e78:	8b 00                	mov    (%eax),%eax
  800e7a:	8d 50 04             	lea    0x4(%eax),%edx
  800e7d:	8b 45 08             	mov    0x8(%ebp),%eax
  800e80:	89 10                	mov    %edx,(%eax)
  800e82:	8b 45 08             	mov    0x8(%ebp),%eax
  800e85:	8b 00                	mov    (%eax),%eax
  800e87:	83 e8 04             	sub    $0x4,%eax
  800e8a:	8b 00                	mov    (%eax),%eax
  800e8c:	99                   	cltd   
  800e8d:	eb 18                	jmp    800ea7 <getint+0x5d>
	else
		return va_arg(*ap, int);
  800e8f:	8b 45 08             	mov    0x8(%ebp),%eax
  800e92:	8b 00                	mov    (%eax),%eax
  800e94:	8d 50 04             	lea    0x4(%eax),%edx
  800e97:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9a:	89 10                	mov    %edx,(%eax)
  800e9c:	8b 45 08             	mov    0x8(%ebp),%eax
  800e9f:	8b 00                	mov    (%eax),%eax
  800ea1:	83 e8 04             	sub    $0x4,%eax
  800ea4:	8b 00                	mov    (%eax),%eax
  800ea6:	99                   	cltd   
}
  800ea7:	5d                   	pop    %ebp
  800ea8:	c3                   	ret    

00800ea9 <vprintfmt>:
// Main function to format and print a string.
void printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...);

void
vprintfmt(void (*putch)(int, void*), void *putdat, const char *fmt, va_list ap)
{
  800ea9:	55                   	push   %ebp
  800eaa:	89 e5                	mov    %esp,%ebp
  800eac:	56                   	push   %esi
  800ead:	53                   	push   %ebx
  800eae:	83 ec 20             	sub    $0x20,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800eb1:	eb 17                	jmp    800eca <vprintfmt+0x21>
			if (ch == '\0')
  800eb3:	85 db                	test   %ebx,%ebx
  800eb5:	0f 84 c1 03 00 00    	je     80127c <vprintfmt+0x3d3>
				return;
			putch(ch, putdat);
  800ebb:	83 ec 08             	sub    $0x8,%esp
  800ebe:	ff 75 0c             	pushl  0xc(%ebp)
  800ec1:	53                   	push   %ebx
  800ec2:	8b 45 08             	mov    0x8(%ebp),%eax
  800ec5:	ff d0                	call   *%eax
  800ec7:	83 c4 10             	add    $0x10,%esp
	unsigned long long num;
	int base, lflag, width, precision, altflag;
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
  800eca:	8b 45 10             	mov    0x10(%ebp),%eax
  800ecd:	8d 50 01             	lea    0x1(%eax),%edx
  800ed0:	89 55 10             	mov    %edx,0x10(%ebp)
  800ed3:	8a 00                	mov    (%eax),%al
  800ed5:	0f b6 d8             	movzbl %al,%ebx
  800ed8:	83 fb 25             	cmp    $0x25,%ebx
  800edb:	75 d6                	jne    800eb3 <vprintfmt+0xa>
				return;
			putch(ch, putdat);
		}

		// Process a %-escape sequence
		padc = ' ';
  800edd:	c6 45 db 20          	movb   $0x20,-0x25(%ebp)
		width = -1;
  800ee1:	c7 45 e4 ff ff ff ff 	movl   $0xffffffff,-0x1c(%ebp)
		precision = -1;
  800ee8:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
		lflag = 0;
  800eef:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
		altflag = 0;
  800ef6:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
	reswitch:
		switch (ch = *(unsigned char *) fmt++) {
  800efd:	8b 45 10             	mov    0x10(%ebp),%eax
  800f00:	8d 50 01             	lea    0x1(%eax),%edx
  800f03:	89 55 10             	mov    %edx,0x10(%ebp)
  800f06:	8a 00                	mov    (%eax),%al
  800f08:	0f b6 d8             	movzbl %al,%ebx
  800f0b:	8d 43 dd             	lea    -0x23(%ebx),%eax
  800f0e:	83 f8 5b             	cmp    $0x5b,%eax
  800f11:	0f 87 3d 03 00 00    	ja     801254 <vprintfmt+0x3ab>
  800f17:	8b 04 85 38 3a 80 00 	mov    0x803a38(,%eax,4),%eax
  800f1e:	ff e0                	jmp    *%eax

		// flag to pad on the right
		case '-':
			padc = '-';
  800f20:	c6 45 db 2d          	movb   $0x2d,-0x25(%ebp)
			goto reswitch;
  800f24:	eb d7                	jmp    800efd <vprintfmt+0x54>

		// flag to pad with 0's instead of spaces
		case '0':
			padc = '0';
  800f26:	c6 45 db 30          	movb   $0x30,-0x25(%ebp)
			goto reswitch;
  800f2a:	eb d1                	jmp    800efd <vprintfmt+0x54>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f2c:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
				precision = precision * 10 + ch - '0';
  800f33:	8b 55 e0             	mov    -0x20(%ebp),%edx
  800f36:	89 d0                	mov    %edx,%eax
  800f38:	c1 e0 02             	shl    $0x2,%eax
  800f3b:	01 d0                	add    %edx,%eax
  800f3d:	01 c0                	add    %eax,%eax
  800f3f:	01 d8                	add    %ebx,%eax
  800f41:	83 e8 30             	sub    $0x30,%eax
  800f44:	89 45 e0             	mov    %eax,-0x20(%ebp)
				ch = *fmt;
  800f47:	8b 45 10             	mov    0x10(%ebp),%eax
  800f4a:	8a 00                	mov    (%eax),%al
  800f4c:	0f be d8             	movsbl %al,%ebx
				if (ch < '0' || ch > '9')
  800f4f:	83 fb 2f             	cmp    $0x2f,%ebx
  800f52:	7e 3e                	jle    800f92 <vprintfmt+0xe9>
  800f54:	83 fb 39             	cmp    $0x39,%ebx
  800f57:	7f 39                	jg     800f92 <vprintfmt+0xe9>
		case '5':
		case '6':
		case '7':
		case '8':
		case '9':
			for (precision = 0; ; ++fmt) {
  800f59:	ff 45 10             	incl   0x10(%ebp)
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
  800f5c:	eb d5                	jmp    800f33 <vprintfmt+0x8a>
			goto process_precision;

		case '*':
			precision = va_arg(ap, int);
  800f5e:	8b 45 14             	mov    0x14(%ebp),%eax
  800f61:	83 c0 04             	add    $0x4,%eax
  800f64:	89 45 14             	mov    %eax,0x14(%ebp)
  800f67:	8b 45 14             	mov    0x14(%ebp),%eax
  800f6a:	83 e8 04             	sub    $0x4,%eax
  800f6d:	8b 00                	mov    (%eax),%eax
  800f6f:	89 45 e0             	mov    %eax,-0x20(%ebp)
			goto process_precision;
  800f72:	eb 1f                	jmp    800f93 <vprintfmt+0xea>

		case '.':
			if (width < 0)
  800f74:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f78:	79 83                	jns    800efd <vprintfmt+0x54>
				width = 0;
  800f7a:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
			goto reswitch;
  800f81:	e9 77 ff ff ff       	jmp    800efd <vprintfmt+0x54>

		case '#':
			altflag = 1;
  800f86:	c7 45 dc 01 00 00 00 	movl   $0x1,-0x24(%ebp)
			goto reswitch;
  800f8d:	e9 6b ff ff ff       	jmp    800efd <vprintfmt+0x54>
				precision = precision * 10 + ch - '0';
				ch = *fmt;
				if (ch < '0' || ch > '9')
					break;
			}
			goto process_precision;
  800f92:	90                   	nop
		case '#':
			altflag = 1;
			goto reswitch;

		process_precision:
			if (width < 0)
  800f93:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  800f97:	0f 89 60 ff ff ff    	jns    800efd <vprintfmt+0x54>
				width = precision, precision = -1;
  800f9d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  800fa0:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  800fa3:	c7 45 e0 ff ff ff ff 	movl   $0xffffffff,-0x20(%ebp)
			goto reswitch;
  800faa:	e9 4e ff ff ff       	jmp    800efd <vprintfmt+0x54>

		// long flag (doubled for long long)
		case 'l':
			lflag++;
  800faf:	ff 45 e8             	incl   -0x18(%ebp)
			goto reswitch;
  800fb2:	e9 46 ff ff ff       	jmp    800efd <vprintfmt+0x54>

		// character
		case 'c':
			putch(va_arg(ap, int), putdat);
  800fb7:	8b 45 14             	mov    0x14(%ebp),%eax
  800fba:	83 c0 04             	add    $0x4,%eax
  800fbd:	89 45 14             	mov    %eax,0x14(%ebp)
  800fc0:	8b 45 14             	mov    0x14(%ebp),%eax
  800fc3:	83 e8 04             	sub    $0x4,%eax
  800fc6:	8b 00                	mov    (%eax),%eax
  800fc8:	83 ec 08             	sub    $0x8,%esp
  800fcb:	ff 75 0c             	pushl  0xc(%ebp)
  800fce:	50                   	push   %eax
  800fcf:	8b 45 08             	mov    0x8(%ebp),%eax
  800fd2:	ff d0                	call   *%eax
  800fd4:	83 c4 10             	add    $0x10,%esp
			break;
  800fd7:	e9 9b 02 00 00       	jmp    801277 <vprintfmt+0x3ce>

		// error message
		case 'e':
			err = va_arg(ap, int);
  800fdc:	8b 45 14             	mov    0x14(%ebp),%eax
  800fdf:	83 c0 04             	add    $0x4,%eax
  800fe2:	89 45 14             	mov    %eax,0x14(%ebp)
  800fe5:	8b 45 14             	mov    0x14(%ebp),%eax
  800fe8:	83 e8 04             	sub    $0x4,%eax
  800feb:	8b 18                	mov    (%eax),%ebx
			if (err < 0)
  800fed:	85 db                	test   %ebx,%ebx
  800fef:	79 02                	jns    800ff3 <vprintfmt+0x14a>
				err = -err;
  800ff1:	f7 db                	neg    %ebx
			if (err > MAXERROR || (p = error_string[err]) == NULL)
  800ff3:	83 fb 64             	cmp    $0x64,%ebx
  800ff6:	7f 0b                	jg     801003 <vprintfmt+0x15a>
  800ff8:	8b 34 9d 80 38 80 00 	mov    0x803880(,%ebx,4),%esi
  800fff:	85 f6                	test   %esi,%esi
  801001:	75 19                	jne    80101c <vprintfmt+0x173>
				printfmt(putch, putdat, "error %d", err);
  801003:	53                   	push   %ebx
  801004:	68 25 3a 80 00       	push   $0x803a25
  801009:	ff 75 0c             	pushl  0xc(%ebp)
  80100c:	ff 75 08             	pushl  0x8(%ebp)
  80100f:	e8 70 02 00 00       	call   801284 <printfmt>
  801014:	83 c4 10             	add    $0x10,%esp
			else
				printfmt(putch, putdat, "%s", p);
			break;
  801017:	e9 5b 02 00 00       	jmp    801277 <vprintfmt+0x3ce>
			if (err < 0)
				err = -err;
			if (err > MAXERROR || (p = error_string[err]) == NULL)
				printfmt(putch, putdat, "error %d", err);
			else
				printfmt(putch, putdat, "%s", p);
  80101c:	56                   	push   %esi
  80101d:	68 2e 3a 80 00       	push   $0x803a2e
  801022:	ff 75 0c             	pushl  0xc(%ebp)
  801025:	ff 75 08             	pushl  0x8(%ebp)
  801028:	e8 57 02 00 00       	call   801284 <printfmt>
  80102d:	83 c4 10             	add    $0x10,%esp
			break;
  801030:	e9 42 02 00 00       	jmp    801277 <vprintfmt+0x3ce>

		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
  801035:	8b 45 14             	mov    0x14(%ebp),%eax
  801038:	83 c0 04             	add    $0x4,%eax
  80103b:	89 45 14             	mov    %eax,0x14(%ebp)
  80103e:	8b 45 14             	mov    0x14(%ebp),%eax
  801041:	83 e8 04             	sub    $0x4,%eax
  801044:	8b 30                	mov    (%eax),%esi
  801046:	85 f6                	test   %esi,%esi
  801048:	75 05                	jne    80104f <vprintfmt+0x1a6>
				p = "(null)";
  80104a:	be 31 3a 80 00       	mov    $0x803a31,%esi
			if (width > 0 && padc != '-')
  80104f:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  801053:	7e 6d                	jle    8010c2 <vprintfmt+0x219>
  801055:	80 7d db 2d          	cmpb   $0x2d,-0x25(%ebp)
  801059:	74 67                	je     8010c2 <vprintfmt+0x219>
				for (width -= strnlen(p, precision); width > 0; width--)
  80105b:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80105e:	83 ec 08             	sub    $0x8,%esp
  801061:	50                   	push   %eax
  801062:	56                   	push   %esi
  801063:	e8 1e 03 00 00       	call   801386 <strnlen>
  801068:	83 c4 10             	add    $0x10,%esp
  80106b:	29 45 e4             	sub    %eax,-0x1c(%ebp)
  80106e:	eb 16                	jmp    801086 <vprintfmt+0x1dd>
					putch(padc, putdat);
  801070:	0f be 45 db          	movsbl -0x25(%ebp),%eax
  801074:	83 ec 08             	sub    $0x8,%esp
  801077:	ff 75 0c             	pushl  0xc(%ebp)
  80107a:	50                   	push   %eax
  80107b:	8b 45 08             	mov    0x8(%ebp),%eax
  80107e:	ff d0                	call   *%eax
  801080:	83 c4 10             	add    $0x10,%esp
		// string
		case 's':
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
  801083:	ff 4d e4             	decl   -0x1c(%ebp)
  801086:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80108a:	7f e4                	jg     801070 <vprintfmt+0x1c7>
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  80108c:	eb 34                	jmp    8010c2 <vprintfmt+0x219>
				if (altflag && (ch < ' ' || ch > '~'))
  80108e:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  801092:	74 1c                	je     8010b0 <vprintfmt+0x207>
  801094:	83 fb 1f             	cmp    $0x1f,%ebx
  801097:	7e 05                	jle    80109e <vprintfmt+0x1f5>
  801099:	83 fb 7e             	cmp    $0x7e,%ebx
  80109c:	7e 12                	jle    8010b0 <vprintfmt+0x207>
					putch('?', putdat);
  80109e:	83 ec 08             	sub    $0x8,%esp
  8010a1:	ff 75 0c             	pushl  0xc(%ebp)
  8010a4:	6a 3f                	push   $0x3f
  8010a6:	8b 45 08             	mov    0x8(%ebp),%eax
  8010a9:	ff d0                	call   *%eax
  8010ab:	83 c4 10             	add    $0x10,%esp
  8010ae:	eb 0f                	jmp    8010bf <vprintfmt+0x216>
				else
					putch(ch, putdat);
  8010b0:	83 ec 08             	sub    $0x8,%esp
  8010b3:	ff 75 0c             	pushl  0xc(%ebp)
  8010b6:	53                   	push   %ebx
  8010b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ba:	ff d0                	call   *%eax
  8010bc:	83 c4 10             	add    $0x10,%esp
			if ((p = va_arg(ap, char *)) == NULL)
				p = "(null)";
			if (width > 0 && padc != '-')
				for (width -= strnlen(p, precision); width > 0; width--)
					putch(padc, putdat);
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
  8010bf:	ff 4d e4             	decl   -0x1c(%ebp)
  8010c2:	89 f0                	mov    %esi,%eax
  8010c4:	8d 70 01             	lea    0x1(%eax),%esi
  8010c7:	8a 00                	mov    (%eax),%al
  8010c9:	0f be d8             	movsbl %al,%ebx
  8010cc:	85 db                	test   %ebx,%ebx
  8010ce:	74 24                	je     8010f4 <vprintfmt+0x24b>
  8010d0:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010d4:	78 b8                	js     80108e <vprintfmt+0x1e5>
  8010d6:	ff 4d e0             	decl   -0x20(%ebp)
  8010d9:	83 7d e0 00          	cmpl   $0x0,-0x20(%ebp)
  8010dd:	79 af                	jns    80108e <vprintfmt+0x1e5>
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010df:	eb 13                	jmp    8010f4 <vprintfmt+0x24b>
				putch(' ', putdat);
  8010e1:	83 ec 08             	sub    $0x8,%esp
  8010e4:	ff 75 0c             	pushl  0xc(%ebp)
  8010e7:	6a 20                	push   $0x20
  8010e9:	8b 45 08             	mov    0x8(%ebp),%eax
  8010ec:	ff d0                	call   *%eax
  8010ee:	83 c4 10             	add    $0x10,%esp
			for (; (ch = *p++) != '\0' && (precision < 0 || --precision >= 0); width--)
				if (altflag && (ch < ' ' || ch > '~'))
					putch('?', putdat);
				else
					putch(ch, putdat);
			for (; width > 0; width--)
  8010f1:	ff 4d e4             	decl   -0x1c(%ebp)
  8010f4:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  8010f8:	7f e7                	jg     8010e1 <vprintfmt+0x238>
				putch(' ', putdat);
			break;
  8010fa:	e9 78 01 00 00       	jmp    801277 <vprintfmt+0x3ce>

		// (signed) decimal
		case 'd':
			num = getint(&ap, lflag);
  8010ff:	83 ec 08             	sub    $0x8,%esp
  801102:	ff 75 e8             	pushl  -0x18(%ebp)
  801105:	8d 45 14             	lea    0x14(%ebp),%eax
  801108:	50                   	push   %eax
  801109:	e8 3c fd ff ff       	call   800e4a <getint>
  80110e:	83 c4 10             	add    $0x10,%esp
  801111:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801114:	89 55 f4             	mov    %edx,-0xc(%ebp)
			if ((long long) num < 0) {
  801117:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80111a:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80111d:	85 d2                	test   %edx,%edx
  80111f:	79 23                	jns    801144 <vprintfmt+0x29b>
				putch('-', putdat);
  801121:	83 ec 08             	sub    $0x8,%esp
  801124:	ff 75 0c             	pushl  0xc(%ebp)
  801127:	6a 2d                	push   $0x2d
  801129:	8b 45 08             	mov    0x8(%ebp),%eax
  80112c:	ff d0                	call   *%eax
  80112e:	83 c4 10             	add    $0x10,%esp
				num = -(long long) num;
  801131:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801134:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801137:	f7 d8                	neg    %eax
  801139:	83 d2 00             	adc    $0x0,%edx
  80113c:	f7 da                	neg    %edx
  80113e:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801141:	89 55 f4             	mov    %edx,-0xc(%ebp)
			}
			base = 10;
  801144:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80114b:	e9 bc 00 00 00       	jmp    80120c <vprintfmt+0x363>

		// unsigned decimal
		case 'u':
			num = getuint(&ap, lflag);
  801150:	83 ec 08             	sub    $0x8,%esp
  801153:	ff 75 e8             	pushl  -0x18(%ebp)
  801156:	8d 45 14             	lea    0x14(%ebp),%eax
  801159:	50                   	push   %eax
  80115a:	e8 84 fc ff ff       	call   800de3 <getuint>
  80115f:	83 c4 10             	add    $0x10,%esp
  801162:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801165:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 10;
  801168:	c7 45 ec 0a 00 00 00 	movl   $0xa,-0x14(%ebp)
			goto number;
  80116f:	e9 98 00 00 00       	jmp    80120c <vprintfmt+0x363>

		// (unsigned) octal
		case 'o':
			// Replace this with your code.
			putch('X', putdat);
  801174:	83 ec 08             	sub    $0x8,%esp
  801177:	ff 75 0c             	pushl  0xc(%ebp)
  80117a:	6a 58                	push   $0x58
  80117c:	8b 45 08             	mov    0x8(%ebp),%eax
  80117f:	ff d0                	call   *%eax
  801181:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801184:	83 ec 08             	sub    $0x8,%esp
  801187:	ff 75 0c             	pushl  0xc(%ebp)
  80118a:	6a 58                	push   $0x58
  80118c:	8b 45 08             	mov    0x8(%ebp),%eax
  80118f:	ff d0                	call   *%eax
  801191:	83 c4 10             	add    $0x10,%esp
			putch('X', putdat);
  801194:	83 ec 08             	sub    $0x8,%esp
  801197:	ff 75 0c             	pushl  0xc(%ebp)
  80119a:	6a 58                	push   $0x58
  80119c:	8b 45 08             	mov    0x8(%ebp),%eax
  80119f:	ff d0                	call   *%eax
  8011a1:	83 c4 10             	add    $0x10,%esp
			break;
  8011a4:	e9 ce 00 00 00       	jmp    801277 <vprintfmt+0x3ce>

		// pointer
		case 'p':
			putch('0', putdat);
  8011a9:	83 ec 08             	sub    $0x8,%esp
  8011ac:	ff 75 0c             	pushl  0xc(%ebp)
  8011af:	6a 30                	push   $0x30
  8011b1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011b4:	ff d0                	call   *%eax
  8011b6:	83 c4 10             	add    $0x10,%esp
			putch('x', putdat);
  8011b9:	83 ec 08             	sub    $0x8,%esp
  8011bc:	ff 75 0c             	pushl  0xc(%ebp)
  8011bf:	6a 78                	push   $0x78
  8011c1:	8b 45 08             	mov    0x8(%ebp),%eax
  8011c4:	ff d0                	call   *%eax
  8011c6:	83 c4 10             	add    $0x10,%esp
			num = (unsigned long long)
				(uint32) va_arg(ap, void *);
  8011c9:	8b 45 14             	mov    0x14(%ebp),%eax
  8011cc:	83 c0 04             	add    $0x4,%eax
  8011cf:	89 45 14             	mov    %eax,0x14(%ebp)
  8011d2:	8b 45 14             	mov    0x14(%ebp),%eax
  8011d5:	83 e8 04             	sub    $0x4,%eax
  8011d8:	8b 00                	mov    (%eax),%eax

		// pointer
		case 'p':
			putch('0', putdat);
			putch('x', putdat);
			num = (unsigned long long)
  8011da:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8011dd:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
				(uint32) va_arg(ap, void *);
			base = 16;
  8011e4:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
			goto number;
  8011eb:	eb 1f                	jmp    80120c <vprintfmt+0x363>

		// (unsigned) hexadecimal
		case 'x':
			num = getuint(&ap, lflag);
  8011ed:	83 ec 08             	sub    $0x8,%esp
  8011f0:	ff 75 e8             	pushl  -0x18(%ebp)
  8011f3:	8d 45 14             	lea    0x14(%ebp),%eax
  8011f6:	50                   	push   %eax
  8011f7:	e8 e7 fb ff ff       	call   800de3 <getuint>
  8011fc:	83 c4 10             	add    $0x10,%esp
  8011ff:	89 45 f0             	mov    %eax,-0x10(%ebp)
  801202:	89 55 f4             	mov    %edx,-0xc(%ebp)
			base = 16;
  801205:	c7 45 ec 10 00 00 00 	movl   $0x10,-0x14(%ebp)
		number:
			printnum(putch, putdat, num, base, width, padc);
  80120c:	0f be 55 db          	movsbl -0x25(%ebp),%edx
  801210:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801213:	83 ec 04             	sub    $0x4,%esp
  801216:	52                   	push   %edx
  801217:	ff 75 e4             	pushl  -0x1c(%ebp)
  80121a:	50                   	push   %eax
  80121b:	ff 75 f4             	pushl  -0xc(%ebp)
  80121e:	ff 75 f0             	pushl  -0x10(%ebp)
  801221:	ff 75 0c             	pushl  0xc(%ebp)
  801224:	ff 75 08             	pushl  0x8(%ebp)
  801227:	e8 00 fb ff ff       	call   800d2c <printnum>
  80122c:	83 c4 20             	add    $0x20,%esp
			break;
  80122f:	eb 46                	jmp    801277 <vprintfmt+0x3ce>

		// escaped '%' character
		case '%':
			putch(ch, putdat);
  801231:	83 ec 08             	sub    $0x8,%esp
  801234:	ff 75 0c             	pushl  0xc(%ebp)
  801237:	53                   	push   %ebx
  801238:	8b 45 08             	mov    0x8(%ebp),%eax
  80123b:	ff d0                	call   *%eax
  80123d:	83 c4 10             	add    $0x10,%esp
			break;
  801240:	eb 35                	jmp    801277 <vprintfmt+0x3ce>

		/**********************************/
		/*2023*/
		// DON'T Print Program Name & UD
		case '~':
			printProgName = 0;
  801242:	c6 05 40 40 80 00 00 	movb   $0x0,0x804040
			break;
  801249:	eb 2c                	jmp    801277 <vprintfmt+0x3ce>
		// Print Program Name & UD
		case '@':
			printProgName = 1;
  80124b:	c6 05 40 40 80 00 01 	movb   $0x1,0x804040
			break;
  801252:	eb 23                	jmp    801277 <vprintfmt+0x3ce>
		/**********************************/

		// unrecognized escape sequence - just print it literally
		default:
			putch('%', putdat);
  801254:	83 ec 08             	sub    $0x8,%esp
  801257:	ff 75 0c             	pushl  0xc(%ebp)
  80125a:	6a 25                	push   $0x25
  80125c:	8b 45 08             	mov    0x8(%ebp),%eax
  80125f:	ff d0                	call   *%eax
  801261:	83 c4 10             	add    $0x10,%esp
			for (fmt--; fmt[-1] != '%'; fmt--)
  801264:	ff 4d 10             	decl   0x10(%ebp)
  801267:	eb 03                	jmp    80126c <vprintfmt+0x3c3>
  801269:	ff 4d 10             	decl   0x10(%ebp)
  80126c:	8b 45 10             	mov    0x10(%ebp),%eax
  80126f:	48                   	dec    %eax
  801270:	8a 00                	mov    (%eax),%al
  801272:	3c 25                	cmp    $0x25,%al
  801274:	75 f3                	jne    801269 <vprintfmt+0x3c0>
				/* do nothing */;
			break;
  801276:	90                   	nop
		}
	}
  801277:	e9 35 fc ff ff       	jmp    800eb1 <vprintfmt+0x8>
	char padc;

	while (1) {
		while ((ch = *(unsigned char *) fmt++) != '%') {
			if (ch == '\0')
				return;
  80127c:	90                   	nop
			for (fmt--; fmt[-1] != '%'; fmt--)
				/* do nothing */;
			break;
		}
	}
}
  80127d:	8d 65 f8             	lea    -0x8(%ebp),%esp
  801280:	5b                   	pop    %ebx
  801281:	5e                   	pop    %esi
  801282:	5d                   	pop    %ebp
  801283:	c3                   	ret    

00801284 <printfmt>:

void
printfmt(void (*putch)(int, void*), void *putdat, const char *fmt, ...)
{
  801284:	55                   	push   %ebp
  801285:	89 e5                	mov    %esp,%ebp
  801287:	83 ec 18             	sub    $0x18,%esp
	va_list ap;

	va_start(ap, fmt);
  80128a:	8d 45 10             	lea    0x10(%ebp),%eax
  80128d:	83 c0 04             	add    $0x4,%eax
  801290:	89 45 f4             	mov    %eax,-0xc(%ebp)
	vprintfmt(putch, putdat, fmt, ap);
  801293:	8b 45 10             	mov    0x10(%ebp),%eax
  801296:	ff 75 f4             	pushl  -0xc(%ebp)
  801299:	50                   	push   %eax
  80129a:	ff 75 0c             	pushl  0xc(%ebp)
  80129d:	ff 75 08             	pushl  0x8(%ebp)
  8012a0:	e8 04 fc ff ff       	call   800ea9 <vprintfmt>
  8012a5:	83 c4 10             	add    $0x10,%esp
	va_end(ap);
}
  8012a8:	90                   	nop
  8012a9:	c9                   	leave  
  8012aa:	c3                   	ret    

008012ab <sprintputch>:
	int cnt;
};

static void
sprintputch(int ch, struct sprintbuf *b)
{
  8012ab:	55                   	push   %ebp
  8012ac:	89 e5                	mov    %esp,%ebp
	b->cnt++;
  8012ae:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012b1:	8b 40 08             	mov    0x8(%eax),%eax
  8012b4:	8d 50 01             	lea    0x1(%eax),%edx
  8012b7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012ba:	89 50 08             	mov    %edx,0x8(%eax)
	if (b->buf < b->ebuf)
  8012bd:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c0:	8b 10                	mov    (%eax),%edx
  8012c2:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012c5:	8b 40 04             	mov    0x4(%eax),%eax
  8012c8:	39 c2                	cmp    %eax,%edx
  8012ca:	73 12                	jae    8012de <sprintputch+0x33>
		*b->buf++ = ch;
  8012cc:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012cf:	8b 00                	mov    (%eax),%eax
  8012d1:	8d 48 01             	lea    0x1(%eax),%ecx
  8012d4:	8b 55 0c             	mov    0xc(%ebp),%edx
  8012d7:	89 0a                	mov    %ecx,(%edx)
  8012d9:	8b 55 08             	mov    0x8(%ebp),%edx
  8012dc:	88 10                	mov    %dl,(%eax)
}
  8012de:	90                   	nop
  8012df:	5d                   	pop    %ebp
  8012e0:	c3                   	ret    

008012e1 <vsnprintf>:

int
vsnprintf(char *buf, int n, const char *fmt, va_list ap)
{
  8012e1:	55                   	push   %ebp
  8012e2:	89 e5                	mov    %esp,%ebp
  8012e4:	83 ec 18             	sub    $0x18,%esp
	struct sprintbuf b = {buf, buf+n-1, 0};
  8012e7:	8b 45 08             	mov    0x8(%ebp),%eax
  8012ea:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8012ed:	8b 45 0c             	mov    0xc(%ebp),%eax
  8012f0:	8d 50 ff             	lea    -0x1(%eax),%edx
  8012f3:	8b 45 08             	mov    0x8(%ebp),%eax
  8012f6:	01 d0                	add    %edx,%eax
  8012f8:	89 45 f0             	mov    %eax,-0x10(%ebp)
  8012fb:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)

	if (buf == NULL || n < 1)
  801302:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801306:	74 06                	je     80130e <vsnprintf+0x2d>
  801308:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80130c:	7f 07                	jg     801315 <vsnprintf+0x34>
		return -E_INVAL;
  80130e:	b8 03 00 00 00       	mov    $0x3,%eax
  801313:	eb 20                	jmp    801335 <vsnprintf+0x54>

	// print the string to the buffer
	vprintfmt((void*)sprintputch, &b, fmt, ap);
  801315:	ff 75 14             	pushl  0x14(%ebp)
  801318:	ff 75 10             	pushl  0x10(%ebp)
  80131b:	8d 45 ec             	lea    -0x14(%ebp),%eax
  80131e:	50                   	push   %eax
  80131f:	68 ab 12 80 00       	push   $0x8012ab
  801324:	e8 80 fb ff ff       	call   800ea9 <vprintfmt>
  801329:	83 c4 10             	add    $0x10,%esp

	// null terminate the buffer
	*b.buf = '\0';
  80132c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  80132f:	c6 00 00             	movb   $0x0,(%eax)

	return b.cnt;
  801332:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801335:	c9                   	leave  
  801336:	c3                   	ret    

00801337 <snprintf>:

int
snprintf(char *buf, int n, const char *fmt, ...)
{
  801337:	55                   	push   %ebp
  801338:	89 e5                	mov    %esp,%ebp
  80133a:	83 ec 18             	sub    $0x18,%esp
	va_list ap;
	int rc;

	va_start(ap, fmt);
  80133d:	8d 45 10             	lea    0x10(%ebp),%eax
  801340:	83 c0 04             	add    $0x4,%eax
  801343:	89 45 f4             	mov    %eax,-0xc(%ebp)
	rc = vsnprintf(buf, n, fmt, ap);
  801346:	8b 45 10             	mov    0x10(%ebp),%eax
  801349:	ff 75 f4             	pushl  -0xc(%ebp)
  80134c:	50                   	push   %eax
  80134d:	ff 75 0c             	pushl  0xc(%ebp)
  801350:	ff 75 08             	pushl  0x8(%ebp)
  801353:	e8 89 ff ff ff       	call   8012e1 <vsnprintf>
  801358:	83 c4 10             	add    $0x10,%esp
  80135b:	89 45 f0             	mov    %eax,-0x10(%ebp)
	va_end(ap);

	return rc;
  80135e:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  801361:	c9                   	leave  
  801362:	c3                   	ret    

00801363 <strlen>:

#include <inc/string.h>

int
strlen(const char *s)
{
  801363:	55                   	push   %ebp
  801364:	89 e5                	mov    %esp,%ebp
  801366:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; *s != '\0'; s++)
  801369:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801370:	eb 06                	jmp    801378 <strlen+0x15>
		n++;
  801372:	ff 45 fc             	incl   -0x4(%ebp)
int
strlen(const char *s)
{
	int n;

	for (n = 0; *s != '\0'; s++)
  801375:	ff 45 08             	incl   0x8(%ebp)
  801378:	8b 45 08             	mov    0x8(%ebp),%eax
  80137b:	8a 00                	mov    (%eax),%al
  80137d:	84 c0                	test   %al,%al
  80137f:	75 f1                	jne    801372 <strlen+0xf>
		n++;
	return n;
  801381:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  801384:	c9                   	leave  
  801385:	c3                   	ret    

00801386 <strnlen>:

int
strnlen(const char *s, uint32 size)
{
  801386:	55                   	push   %ebp
  801387:	89 e5                	mov    %esp,%ebp
  801389:	83 ec 10             	sub    $0x10,%esp
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  80138c:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801393:	eb 09                	jmp    80139e <strnlen+0x18>
		n++;
  801395:	ff 45 fc             	incl   -0x4(%ebp)
int
strnlen(const char *s, uint32 size)
{
	int n;

	for (n = 0; size > 0 && *s != '\0'; s++, size--)
  801398:	ff 45 08             	incl   0x8(%ebp)
  80139b:	ff 4d 0c             	decl   0xc(%ebp)
  80139e:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8013a2:	74 09                	je     8013ad <strnlen+0x27>
  8013a4:	8b 45 08             	mov    0x8(%ebp),%eax
  8013a7:	8a 00                	mov    (%eax),%al
  8013a9:	84 c0                	test   %al,%al
  8013ab:	75 e8                	jne    801395 <strnlen+0xf>
		n++;
	return n;
  8013ad:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013b0:	c9                   	leave  
  8013b1:	c3                   	ret    

008013b2 <strcpy>:

char *
strcpy(char *dst, const char *src)
{
  8013b2:	55                   	push   %ebp
  8013b3:	89 e5                	mov    %esp,%ebp
  8013b5:	83 ec 10             	sub    $0x10,%esp
	char *ret;

	ret = dst;
  8013b8:	8b 45 08             	mov    0x8(%ebp),%eax
  8013bb:	89 45 fc             	mov    %eax,-0x4(%ebp)
	while ((*dst++ = *src++) != '\0')
  8013be:	90                   	nop
  8013bf:	8b 45 08             	mov    0x8(%ebp),%eax
  8013c2:	8d 50 01             	lea    0x1(%eax),%edx
  8013c5:	89 55 08             	mov    %edx,0x8(%ebp)
  8013c8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8013cb:	8d 4a 01             	lea    0x1(%edx),%ecx
  8013ce:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  8013d1:	8a 12                	mov    (%edx),%dl
  8013d3:	88 10                	mov    %dl,(%eax)
  8013d5:	8a 00                	mov    (%eax),%al
  8013d7:	84 c0                	test   %al,%al
  8013d9:	75 e4                	jne    8013bf <strcpy+0xd>
		/* do nothing */;
	return ret;
  8013db:	8b 45 fc             	mov    -0x4(%ebp),%eax
}
  8013de:	c9                   	leave  
  8013df:	c3                   	ret    

008013e0 <strncpy>:

char *
strncpy(char *dst, const char *src, uint32 size) {
  8013e0:	55                   	push   %ebp
  8013e1:	89 e5                	mov    %esp,%ebp
  8013e3:	83 ec 10             	sub    $0x10,%esp
	uint32 i;
	char *ret;

	ret = dst;
  8013e6:	8b 45 08             	mov    0x8(%ebp),%eax
  8013e9:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (i = 0; i < size; i++) {
  8013ec:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8013f3:	eb 1f                	jmp    801414 <strncpy+0x34>
		*dst++ = *src;
  8013f5:	8b 45 08             	mov    0x8(%ebp),%eax
  8013f8:	8d 50 01             	lea    0x1(%eax),%edx
  8013fb:	89 55 08             	mov    %edx,0x8(%ebp)
  8013fe:	8b 55 0c             	mov    0xc(%ebp),%edx
  801401:	8a 12                	mov    (%edx),%dl
  801403:	88 10                	mov    %dl,(%eax)
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
  801405:	8b 45 0c             	mov    0xc(%ebp),%eax
  801408:	8a 00                	mov    (%eax),%al
  80140a:	84 c0                	test   %al,%al
  80140c:	74 03                	je     801411 <strncpy+0x31>
			src++;
  80140e:	ff 45 0c             	incl   0xc(%ebp)
strncpy(char *dst, const char *src, uint32 size) {
	uint32 i;
	char *ret;

	ret = dst;
	for (i = 0; i < size; i++) {
  801411:	ff 45 fc             	incl   -0x4(%ebp)
  801414:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801417:	3b 45 10             	cmp    0x10(%ebp),%eax
  80141a:	72 d9                	jb     8013f5 <strncpy+0x15>
		*dst++ = *src;
		// If strlen(src) < size, null-pad 'dst' out to 'size' chars
		if (*src != '\0')
			src++;
	}
	return ret;
  80141c:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  80141f:	c9                   	leave  
  801420:	c3                   	ret    

00801421 <strlcpy>:

uint32
strlcpy(char *dst, const char *src, uint32 size)
{
  801421:	55                   	push   %ebp
  801422:	89 e5                	mov    %esp,%ebp
  801424:	83 ec 10             	sub    $0x10,%esp
	char *dst_in;

	dst_in = dst;
  801427:	8b 45 08             	mov    0x8(%ebp),%eax
  80142a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if (size > 0) {
  80142d:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801431:	74 30                	je     801463 <strlcpy+0x42>
		while (--size > 0 && *src != '\0')
  801433:	eb 16                	jmp    80144b <strlcpy+0x2a>
			*dst++ = *src++;
  801435:	8b 45 08             	mov    0x8(%ebp),%eax
  801438:	8d 50 01             	lea    0x1(%eax),%edx
  80143b:	89 55 08             	mov    %edx,0x8(%ebp)
  80143e:	8b 55 0c             	mov    0xc(%ebp),%edx
  801441:	8d 4a 01             	lea    0x1(%edx),%ecx
  801444:	89 4d 0c             	mov    %ecx,0xc(%ebp)
  801447:	8a 12                	mov    (%edx),%dl
  801449:	88 10                	mov    %dl,(%eax)
{
	char *dst_in;

	dst_in = dst;
	if (size > 0) {
		while (--size > 0 && *src != '\0')
  80144b:	ff 4d 10             	decl   0x10(%ebp)
  80144e:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801452:	74 09                	je     80145d <strlcpy+0x3c>
  801454:	8b 45 0c             	mov    0xc(%ebp),%eax
  801457:	8a 00                	mov    (%eax),%al
  801459:	84 c0                	test   %al,%al
  80145b:	75 d8                	jne    801435 <strlcpy+0x14>
			*dst++ = *src++;
		*dst = '\0';
  80145d:	8b 45 08             	mov    0x8(%ebp),%eax
  801460:	c6 00 00             	movb   $0x0,(%eax)
	}
	return dst - dst_in;
  801463:	8b 55 08             	mov    0x8(%ebp),%edx
  801466:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801469:	29 c2                	sub    %eax,%edx
  80146b:	89 d0                	mov    %edx,%eax
}
  80146d:	c9                   	leave  
  80146e:	c3                   	ret    

0080146f <strcmp>:

int
strcmp(const char *p, const char *q)
{
  80146f:	55                   	push   %ebp
  801470:	89 e5                	mov    %esp,%ebp
	while (*p && *p == *q)
  801472:	eb 06                	jmp    80147a <strcmp+0xb>
		p++, q++;
  801474:	ff 45 08             	incl   0x8(%ebp)
  801477:	ff 45 0c             	incl   0xc(%ebp)
}

int
strcmp(const char *p, const char *q)
{
	while (*p && *p == *q)
  80147a:	8b 45 08             	mov    0x8(%ebp),%eax
  80147d:	8a 00                	mov    (%eax),%al
  80147f:	84 c0                	test   %al,%al
  801481:	74 0e                	je     801491 <strcmp+0x22>
  801483:	8b 45 08             	mov    0x8(%ebp),%eax
  801486:	8a 10                	mov    (%eax),%dl
  801488:	8b 45 0c             	mov    0xc(%ebp),%eax
  80148b:	8a 00                	mov    (%eax),%al
  80148d:	38 c2                	cmp    %al,%dl
  80148f:	74 e3                	je     801474 <strcmp+0x5>
		p++, q++;
	return (int) ((unsigned char) *p - (unsigned char) *q);
  801491:	8b 45 08             	mov    0x8(%ebp),%eax
  801494:	8a 00                	mov    (%eax),%al
  801496:	0f b6 d0             	movzbl %al,%edx
  801499:	8b 45 0c             	mov    0xc(%ebp),%eax
  80149c:	8a 00                	mov    (%eax),%al
  80149e:	0f b6 c0             	movzbl %al,%eax
  8014a1:	29 c2                	sub    %eax,%edx
  8014a3:	89 d0                	mov    %edx,%eax
}
  8014a5:	5d                   	pop    %ebp
  8014a6:	c3                   	ret    

008014a7 <strncmp>:

int
strncmp(const char *p, const char *q, uint32 n)
{
  8014a7:	55                   	push   %ebp
  8014a8:	89 e5                	mov    %esp,%ebp
	while (n > 0 && *p && *p == *q)
  8014aa:	eb 09                	jmp    8014b5 <strncmp+0xe>
		n--, p++, q++;
  8014ac:	ff 4d 10             	decl   0x10(%ebp)
  8014af:	ff 45 08             	incl   0x8(%ebp)
  8014b2:	ff 45 0c             	incl   0xc(%ebp)
}

int
strncmp(const char *p, const char *q, uint32 n)
{
	while (n > 0 && *p && *p == *q)
  8014b5:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014b9:	74 17                	je     8014d2 <strncmp+0x2b>
  8014bb:	8b 45 08             	mov    0x8(%ebp),%eax
  8014be:	8a 00                	mov    (%eax),%al
  8014c0:	84 c0                	test   %al,%al
  8014c2:	74 0e                	je     8014d2 <strncmp+0x2b>
  8014c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8014c7:	8a 10                	mov    (%eax),%dl
  8014c9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014cc:	8a 00                	mov    (%eax),%al
  8014ce:	38 c2                	cmp    %al,%dl
  8014d0:	74 da                	je     8014ac <strncmp+0x5>
		n--, p++, q++;
	if (n == 0)
  8014d2:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8014d6:	75 07                	jne    8014df <strncmp+0x38>
		return 0;
  8014d8:	b8 00 00 00 00       	mov    $0x0,%eax
  8014dd:	eb 14                	jmp    8014f3 <strncmp+0x4c>
	else
		return (int) ((unsigned char) *p - (unsigned char) *q);
  8014df:	8b 45 08             	mov    0x8(%ebp),%eax
  8014e2:	8a 00                	mov    (%eax),%al
  8014e4:	0f b6 d0             	movzbl %al,%edx
  8014e7:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014ea:	8a 00                	mov    (%eax),%al
  8014ec:	0f b6 c0             	movzbl %al,%eax
  8014ef:	29 c2                	sub    %eax,%edx
  8014f1:	89 d0                	mov    %edx,%eax
}
  8014f3:	5d                   	pop    %ebp
  8014f4:	c3                   	ret    

008014f5 <strchr>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
  8014f5:	55                   	push   %ebp
  8014f6:	89 e5                	mov    %esp,%ebp
  8014f8:	83 ec 04             	sub    $0x4,%esp
  8014fb:	8b 45 0c             	mov    0xc(%ebp),%eax
  8014fe:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801501:	eb 12                	jmp    801515 <strchr+0x20>
		if (*s == c)
  801503:	8b 45 08             	mov    0x8(%ebp),%eax
  801506:	8a 00                	mov    (%eax),%al
  801508:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80150b:	75 05                	jne    801512 <strchr+0x1d>
			return (char *) s;
  80150d:	8b 45 08             	mov    0x8(%ebp),%eax
  801510:	eb 11                	jmp    801523 <strchr+0x2e>
// Return a pointer to the first occurrence of 'c' in 's',
// or a null pointer if the string has no 'c'.
char *
strchr(const char *s, char c)
{
	for (; *s; s++)
  801512:	ff 45 08             	incl   0x8(%ebp)
  801515:	8b 45 08             	mov    0x8(%ebp),%eax
  801518:	8a 00                	mov    (%eax),%al
  80151a:	84 c0                	test   %al,%al
  80151c:	75 e5                	jne    801503 <strchr+0xe>
		if (*s == c)
			return (char *) s;
	return 0;
  80151e:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801523:	c9                   	leave  
  801524:	c3                   	ret    

00801525 <strfind>:

// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
  801525:	55                   	push   %ebp
  801526:	89 e5                	mov    %esp,%ebp
  801528:	83 ec 04             	sub    $0x4,%esp
  80152b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80152e:	88 45 fc             	mov    %al,-0x4(%ebp)
	for (; *s; s++)
  801531:	eb 0d                	jmp    801540 <strfind+0x1b>
		if (*s == c)
  801533:	8b 45 08             	mov    0x8(%ebp),%eax
  801536:	8a 00                	mov    (%eax),%al
  801538:	3a 45 fc             	cmp    -0x4(%ebp),%al
  80153b:	74 0e                	je     80154b <strfind+0x26>
// Return a pointer to the first occurrence of 'c' in 's',
// or a pointer to the string-ending null character if the string has no 'c'.
char *
strfind(const char *s, char c)
{
	for (; *s; s++)
  80153d:	ff 45 08             	incl   0x8(%ebp)
  801540:	8b 45 08             	mov    0x8(%ebp),%eax
  801543:	8a 00                	mov    (%eax),%al
  801545:	84 c0                	test   %al,%al
  801547:	75 ea                	jne    801533 <strfind+0xe>
  801549:	eb 01                	jmp    80154c <strfind+0x27>
		if (*s == c)
			break;
  80154b:	90                   	nop
	return (char *) s;
  80154c:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80154f:	c9                   	leave  
  801550:	c3                   	ret    

00801551 <memset>:

// *************** The faster implementation of memset & memcpy is implemented by *************
// ****************** Team80 (Yahia Khaled, Malek Ahmed et al) - FCIS'24-25 *******************
void *
memset(void *v, int c, uint32 n)
{
  801551:	55                   	push   %ebp
  801552:	89 e5                	mov    %esp,%ebp
  801554:	83 ec 10             	sub    $0x10,%esp
//	m = n;
//	while (--m >= 0)
//		*p++ = c;

	/*Faster Implementation*/
	uint64* p64 = (uint64*)v;
  801557:	8b 45 08             	mov    0x8(%ebp),%eax
  80155a:	89 45 fc             	mov    %eax,-0x4(%ebp)
	if(n >= 8){
  80155d:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  801561:	76 63                	jbe    8015c6 <memset+0x75>
		uint64 data_block = c;
  801563:	8b 45 0c             	mov    0xc(%ebp),%eax
  801566:	99                   	cltd   
  801567:	89 45 f0             	mov    %eax,-0x10(%ebp)
  80156a:	89 55 f4             	mov    %edx,-0xc(%ebp)
		data_block |= data_block << 8;
  80156d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801570:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801573:	0f a4 c2 08          	shld   $0x8,%eax,%edx
  801577:	c1 e0 08             	shl    $0x8,%eax
  80157a:	09 45 f0             	or     %eax,-0x10(%ebp)
  80157d:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 16;
  801580:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801583:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801586:	0f a4 c2 10          	shld   $0x10,%eax,%edx
  80158a:	c1 e0 10             	shl    $0x10,%eax
  80158d:	09 45 f0             	or     %eax,-0x10(%ebp)
  801590:	09 55 f4             	or     %edx,-0xc(%ebp)
		data_block |= data_block << 32;
  801593:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801596:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801599:	89 c2                	mov    %eax,%edx
  80159b:	b8 00 00 00 00       	mov    $0x0,%eax
  8015a0:	09 45 f0             	or     %eax,-0x10(%ebp)
  8015a3:	09 55 f4             	or     %edx,-0xc(%ebp)

		while(n >= 8)
  8015a6:	eb 18                	jmp    8015c0 <memset+0x6f>
			*p64++ = data_block, n -= 8;
  8015a8:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8015ab:	8d 41 08             	lea    0x8(%ecx),%eax
  8015ae:	89 45 fc             	mov    %eax,-0x4(%ebp)
  8015b1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8015b4:	8b 55 f4             	mov    -0xc(%ebp),%edx
  8015b7:	89 01                	mov    %eax,(%ecx)
  8015b9:	89 51 04             	mov    %edx,0x4(%ecx)
  8015bc:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
		uint64 data_block = c;
		data_block |= data_block << 8;
		data_block |= data_block << 16;
		data_block |= data_block << 32;

		while(n >= 8)
  8015c0:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  8015c4:	77 e2                	ja     8015a8 <memset+0x57>
			*p64++ = data_block, n -= 8;
	}

	if(n){
  8015c6:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8015ca:	74 23                	je     8015ef <memset+0x9e>
		uint8* p8 = (uint8*)p64;
  8015cc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8015cf:	89 45 f8             	mov    %eax,-0x8(%ebp)
		while (n-- > 0)
  8015d2:	eb 0e                	jmp    8015e2 <memset+0x91>
			*p8++ = (uint8)c;
  8015d4:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8015d7:	8d 50 01             	lea    0x1(%eax),%edx
  8015da:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8015dd:	8b 55 0c             	mov    0xc(%ebp),%edx
  8015e0:	88 10                	mov    %dl,(%eax)
			*p64++ = data_block, n -= 8;
	}

	if(n){
		uint8* p8 = (uint8*)p64;
		while (n-- > 0)
  8015e2:	8b 45 10             	mov    0x10(%ebp),%eax
  8015e5:	8d 50 ff             	lea    -0x1(%eax),%edx
  8015e8:	89 55 10             	mov    %edx,0x10(%ebp)
  8015eb:	85 c0                	test   %eax,%eax
  8015ed:	75 e5                	jne    8015d4 <memset+0x83>
			*p8++ = (uint8)c;
	}

	return v;
  8015ef:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8015f2:	c9                   	leave  
  8015f3:	c3                   	ret    

008015f4 <memcpy>:

void *
memcpy(void *dst, const void *src, uint32 n)
{
  8015f4:	55                   	push   %ebp
  8015f5:	89 e5                	mov    %esp,%ebp
  8015f7:	83 ec 10             	sub    $0x10,%esp
	//	s = src;
	//	d = dst;
	//	while (n-- > 0)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
  8015fa:	8b 45 0c             	mov    0xc(%ebp),%eax
  8015fd:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint64* d64 = (uint64*)dst;
  801600:	8b 45 08             	mov    0x8(%ebp),%eax
  801603:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if(n >= 8){
  801606:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80160a:	76 24                	jbe    801630 <memcpy+0x3c>
		while(n >= 8){
  80160c:	eb 1c                	jmp    80162a <memcpy+0x36>
			*d64 = *s64;
  80160e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801611:	8b 50 04             	mov    0x4(%eax),%edx
  801614:	8b 00                	mov    (%eax),%eax
  801616:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801619:	89 01                	mov    %eax,(%ecx)
  80161b:	89 51 04             	mov    %edx,0x4(%ecx)
			n -= 8;
  80161e:	83 6d 10 08          	subl   $0x8,0x10(%ebp)
			++s64;
  801622:	83 45 fc 08          	addl   $0x8,-0x4(%ebp)
			++d64;
  801626:	83 45 f8 08          	addl   $0x8,-0x8(%ebp)
	//		*d++ = *s++;
	/*Faster Implementation*/
	uint64* s64 = (uint64*)src;
	uint64* d64 = (uint64*)dst;
	if(n >= 8){
		while(n >= 8){
  80162a:	83 7d 10 07          	cmpl   $0x7,0x10(%ebp)
  80162e:	77 de                	ja     80160e <memcpy+0x1a>
			++s64;
			++d64;
		}
	}

	if(n){
  801630:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801634:	74 31                	je     801667 <memcpy+0x73>
		uint8* s8 = (uint8*)s64;
  801636:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801639:	89 45 f4             	mov    %eax,-0xc(%ebp)
		uint8* d8 = (uint8*)d64;
  80163c:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80163f:	89 45 f0             	mov    %eax,-0x10(%ebp)
		while (n-- > 0)
  801642:	eb 16                	jmp    80165a <memcpy+0x66>
			*d8++ = *s8++;
  801644:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801647:	8d 50 01             	lea    0x1(%eax),%edx
  80164a:	89 55 f0             	mov    %edx,-0x10(%ebp)
  80164d:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801650:	8d 4a 01             	lea    0x1(%edx),%ecx
  801653:	89 4d f4             	mov    %ecx,-0xc(%ebp)
  801656:	8a 12                	mov    (%edx),%dl
  801658:	88 10                	mov    %dl,(%eax)
	}

	if(n){
		uint8* s8 = (uint8*)s64;
		uint8* d8 = (uint8*)d64;
		while (n-- > 0)
  80165a:	8b 45 10             	mov    0x10(%ebp),%eax
  80165d:	8d 50 ff             	lea    -0x1(%eax),%edx
  801660:	89 55 10             	mov    %edx,0x10(%ebp)
  801663:	85 c0                	test   %eax,%eax
  801665:	75 dd                	jne    801644 <memcpy+0x50>
			*d8++ = *s8++;
	}
	return dst;
  801667:	8b 45 08             	mov    0x8(%ebp),%eax
}
  80166a:	c9                   	leave  
  80166b:	c3                   	ret    

0080166c <memmove>:

void *
memmove(void *dst, const void *src, uint32 n)
{
  80166c:	55                   	push   %ebp
  80166d:	89 e5                	mov    %esp,%ebp
  80166f:	83 ec 10             	sub    $0x10,%esp
	const char *s;
	char *d;

	s = src;
  801672:	8b 45 0c             	mov    0xc(%ebp),%eax
  801675:	89 45 fc             	mov    %eax,-0x4(%ebp)
	d = dst;
  801678:	8b 45 08             	mov    0x8(%ebp),%eax
  80167b:	89 45 f8             	mov    %eax,-0x8(%ebp)
	if (s < d && s + n > d) {
  80167e:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801681:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801684:	73 50                	jae    8016d6 <memmove+0x6a>
  801686:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801689:	8b 45 10             	mov    0x10(%ebp),%eax
  80168c:	01 d0                	add    %edx,%eax
  80168e:	3b 45 f8             	cmp    -0x8(%ebp),%eax
  801691:	76 43                	jbe    8016d6 <memmove+0x6a>
		s += n;
  801693:	8b 45 10             	mov    0x10(%ebp),%eax
  801696:	01 45 fc             	add    %eax,-0x4(%ebp)
		d += n;
  801699:	8b 45 10             	mov    0x10(%ebp),%eax
  80169c:	01 45 f8             	add    %eax,-0x8(%ebp)
		while (n-- > 0)
  80169f:	eb 10                	jmp    8016b1 <memmove+0x45>
			*--d = *--s;
  8016a1:	ff 4d f8             	decl   -0x8(%ebp)
  8016a4:	ff 4d fc             	decl   -0x4(%ebp)
  8016a7:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016aa:	8a 10                	mov    (%eax),%dl
  8016ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016af:	88 10                	mov    %dl,(%eax)
	s = src;
	d = dst;
	if (s < d && s + n > d) {
		s += n;
		d += n;
		while (n-- > 0)
  8016b1:	8b 45 10             	mov    0x10(%ebp),%eax
  8016b4:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016b7:	89 55 10             	mov    %edx,0x10(%ebp)
  8016ba:	85 c0                	test   %eax,%eax
  8016bc:	75 e3                	jne    8016a1 <memmove+0x35>
	const char *s;
	char *d;

	s = src;
	d = dst;
	if (s < d && s + n > d) {
  8016be:	eb 23                	jmp    8016e3 <memmove+0x77>
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
			*d++ = *s++;
  8016c0:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8016c3:	8d 50 01             	lea    0x1(%eax),%edx
  8016c6:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8016c9:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8016cc:	8d 4a 01             	lea    0x1(%edx),%ecx
  8016cf:	89 4d fc             	mov    %ecx,-0x4(%ebp)
  8016d2:	8a 12                	mov    (%edx),%dl
  8016d4:	88 10                	mov    %dl,(%eax)
		s += n;
		d += n;
		while (n-- > 0)
			*--d = *--s;
	} else
		while (n-- > 0)
  8016d6:	8b 45 10             	mov    0x10(%ebp),%eax
  8016d9:	8d 50 ff             	lea    -0x1(%eax),%edx
  8016dc:	89 55 10             	mov    %edx,0x10(%ebp)
  8016df:	85 c0                	test   %eax,%eax
  8016e1:	75 dd                	jne    8016c0 <memmove+0x54>
			*d++ = *s++;

	return dst;
  8016e3:	8b 45 08             	mov    0x8(%ebp),%eax
}
  8016e6:	c9                   	leave  
  8016e7:	c3                   	ret    

008016e8 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint32 n)
{
  8016e8:	55                   	push   %ebp
  8016e9:	89 e5                	mov    %esp,%ebp
  8016eb:	83 ec 10             	sub    $0x10,%esp
	const uint8 *s1 = (const uint8 *) v1;
  8016ee:	8b 45 08             	mov    0x8(%ebp),%eax
  8016f1:	89 45 fc             	mov    %eax,-0x4(%ebp)
	const uint8 *s2 = (const uint8 *) v2;
  8016f4:	8b 45 0c             	mov    0xc(%ebp),%eax
  8016f7:	89 45 f8             	mov    %eax,-0x8(%ebp)

	while (n-- > 0) {
  8016fa:	eb 2a                	jmp    801726 <memcmp+0x3e>
		if (*s1 != *s2)
  8016fc:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8016ff:	8a 10                	mov    (%eax),%dl
  801701:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801704:	8a 00                	mov    (%eax),%al
  801706:	38 c2                	cmp    %al,%dl
  801708:	74 16                	je     801720 <memcmp+0x38>
			return (int) *s1 - (int) *s2;
  80170a:	8b 45 fc             	mov    -0x4(%ebp),%eax
  80170d:	8a 00                	mov    (%eax),%al
  80170f:	0f b6 d0             	movzbl %al,%edx
  801712:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801715:	8a 00                	mov    (%eax),%al
  801717:	0f b6 c0             	movzbl %al,%eax
  80171a:	29 c2                	sub    %eax,%edx
  80171c:	89 d0                	mov    %edx,%eax
  80171e:	eb 18                	jmp    801738 <memcmp+0x50>
		s1++, s2++;
  801720:	ff 45 fc             	incl   -0x4(%ebp)
  801723:	ff 45 f8             	incl   -0x8(%ebp)
memcmp(const void *v1, const void *v2, uint32 n)
{
	const uint8 *s1 = (const uint8 *) v1;
	const uint8 *s2 = (const uint8 *) v2;

	while (n-- > 0) {
  801726:	8b 45 10             	mov    0x10(%ebp),%eax
  801729:	8d 50 ff             	lea    -0x1(%eax),%edx
  80172c:	89 55 10             	mov    %edx,0x10(%ebp)
  80172f:	85 c0                	test   %eax,%eax
  801731:	75 c9                	jne    8016fc <memcmp+0x14>
		if (*s1 != *s2)
			return (int) *s1 - (int) *s2;
		s1++, s2++;
	}

	return 0;
  801733:	b8 00 00 00 00       	mov    $0x0,%eax
}
  801738:	c9                   	leave  
  801739:	c3                   	ret    

0080173a <memfind>:

void *
memfind(const void *s, int c, uint32 n)
{
  80173a:	55                   	push   %ebp
  80173b:	89 e5                	mov    %esp,%ebp
  80173d:	83 ec 10             	sub    $0x10,%esp
	const void *ends = (const char *) s + n;
  801740:	8b 55 08             	mov    0x8(%ebp),%edx
  801743:	8b 45 10             	mov    0x10(%ebp),%eax
  801746:	01 d0                	add    %edx,%eax
  801748:	89 45 fc             	mov    %eax,-0x4(%ebp)
	for (; s < ends; s++)
  80174b:	eb 15                	jmp    801762 <memfind+0x28>
		if (*(const unsigned char *) s == (unsigned char) c)
  80174d:	8b 45 08             	mov    0x8(%ebp),%eax
  801750:	8a 00                	mov    (%eax),%al
  801752:	0f b6 d0             	movzbl %al,%edx
  801755:	8b 45 0c             	mov    0xc(%ebp),%eax
  801758:	0f b6 c0             	movzbl %al,%eax
  80175b:	39 c2                	cmp    %eax,%edx
  80175d:	74 0d                	je     80176c <memfind+0x32>

void *
memfind(const void *s, int c, uint32 n)
{
	const void *ends = (const char *) s + n;
	for (; s < ends; s++)
  80175f:	ff 45 08             	incl   0x8(%ebp)
  801762:	8b 45 08             	mov    0x8(%ebp),%eax
  801765:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801768:	72 e3                	jb     80174d <memfind+0x13>
  80176a:	eb 01                	jmp    80176d <memfind+0x33>
		if (*(const unsigned char *) s == (unsigned char) c)
			break;
  80176c:	90                   	nop
	return (void *) s;
  80176d:	8b 45 08             	mov    0x8(%ebp),%eax
}
  801770:	c9                   	leave  
  801771:	c3                   	ret    

00801772 <strtol>:

long
strtol(const char *s, char **endptr, int base)
{
  801772:	55                   	push   %ebp
  801773:	89 e5                	mov    %esp,%ebp
  801775:	83 ec 10             	sub    $0x10,%esp
	int neg = 0;
  801778:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	long val = 0;
  80177f:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  801786:	eb 03                	jmp    80178b <strtol+0x19>
		s++;
  801788:	ff 45 08             	incl   0x8(%ebp)
{
	int neg = 0;
	long val = 0;

	// gobble initial whitespace
	while (*s == ' ' || *s == '\t')
  80178b:	8b 45 08             	mov    0x8(%ebp),%eax
  80178e:	8a 00                	mov    (%eax),%al
  801790:	3c 20                	cmp    $0x20,%al
  801792:	74 f4                	je     801788 <strtol+0x16>
  801794:	8b 45 08             	mov    0x8(%ebp),%eax
  801797:	8a 00                	mov    (%eax),%al
  801799:	3c 09                	cmp    $0x9,%al
  80179b:	74 eb                	je     801788 <strtol+0x16>
		s++;

	// plus/minus sign
	if (*s == '+')
  80179d:	8b 45 08             	mov    0x8(%ebp),%eax
  8017a0:	8a 00                	mov    (%eax),%al
  8017a2:	3c 2b                	cmp    $0x2b,%al
  8017a4:	75 05                	jne    8017ab <strtol+0x39>
		s++;
  8017a6:	ff 45 08             	incl   0x8(%ebp)
  8017a9:	eb 13                	jmp    8017be <strtol+0x4c>
	else if (*s == '-')
  8017ab:	8b 45 08             	mov    0x8(%ebp),%eax
  8017ae:	8a 00                	mov    (%eax),%al
  8017b0:	3c 2d                	cmp    $0x2d,%al
  8017b2:	75 0a                	jne    8017be <strtol+0x4c>
		s++, neg = 1;
  8017b4:	ff 45 08             	incl   0x8(%ebp)
  8017b7:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)

	// hex or octal base prefix
	if ((base == 0 || base == 16) && (s[0] == '0' && s[1] == 'x'))
  8017be:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017c2:	74 06                	je     8017ca <strtol+0x58>
  8017c4:	83 7d 10 10          	cmpl   $0x10,0x10(%ebp)
  8017c8:	75 20                	jne    8017ea <strtol+0x78>
  8017ca:	8b 45 08             	mov    0x8(%ebp),%eax
  8017cd:	8a 00                	mov    (%eax),%al
  8017cf:	3c 30                	cmp    $0x30,%al
  8017d1:	75 17                	jne    8017ea <strtol+0x78>
  8017d3:	8b 45 08             	mov    0x8(%ebp),%eax
  8017d6:	40                   	inc    %eax
  8017d7:	8a 00                	mov    (%eax),%al
  8017d9:	3c 78                	cmp    $0x78,%al
  8017db:	75 0d                	jne    8017ea <strtol+0x78>
		s += 2, base = 16;
  8017dd:	83 45 08 02          	addl   $0x2,0x8(%ebp)
  8017e1:	c7 45 10 10 00 00 00 	movl   $0x10,0x10(%ebp)
  8017e8:	eb 28                	jmp    801812 <strtol+0xa0>
	else if (base == 0 && s[0] == '0')
  8017ea:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  8017ee:	75 15                	jne    801805 <strtol+0x93>
  8017f0:	8b 45 08             	mov    0x8(%ebp),%eax
  8017f3:	8a 00                	mov    (%eax),%al
  8017f5:	3c 30                	cmp    $0x30,%al
  8017f7:	75 0c                	jne    801805 <strtol+0x93>
		s++, base = 8;
  8017f9:	ff 45 08             	incl   0x8(%ebp)
  8017fc:	c7 45 10 08 00 00 00 	movl   $0x8,0x10(%ebp)
  801803:	eb 0d                	jmp    801812 <strtol+0xa0>
	else if (base == 0)
  801805:	83 7d 10 00          	cmpl   $0x0,0x10(%ebp)
  801809:	75 07                	jne    801812 <strtol+0xa0>
		base = 10;
  80180b:	c7 45 10 0a 00 00 00 	movl   $0xa,0x10(%ebp)

	// digits
	while (1) {
		int dig;

		if (*s >= '0' && *s <= '9')
  801812:	8b 45 08             	mov    0x8(%ebp),%eax
  801815:	8a 00                	mov    (%eax),%al
  801817:	3c 2f                	cmp    $0x2f,%al
  801819:	7e 19                	jle    801834 <strtol+0xc2>
  80181b:	8b 45 08             	mov    0x8(%ebp),%eax
  80181e:	8a 00                	mov    (%eax),%al
  801820:	3c 39                	cmp    $0x39,%al
  801822:	7f 10                	jg     801834 <strtol+0xc2>
			dig = *s - '0';
  801824:	8b 45 08             	mov    0x8(%ebp),%eax
  801827:	8a 00                	mov    (%eax),%al
  801829:	0f be c0             	movsbl %al,%eax
  80182c:	83 e8 30             	sub    $0x30,%eax
  80182f:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801832:	eb 42                	jmp    801876 <strtol+0x104>
		else if (*s >= 'a' && *s <= 'z')
  801834:	8b 45 08             	mov    0x8(%ebp),%eax
  801837:	8a 00                	mov    (%eax),%al
  801839:	3c 60                	cmp    $0x60,%al
  80183b:	7e 19                	jle    801856 <strtol+0xe4>
  80183d:	8b 45 08             	mov    0x8(%ebp),%eax
  801840:	8a 00                	mov    (%eax),%al
  801842:	3c 7a                	cmp    $0x7a,%al
  801844:	7f 10                	jg     801856 <strtol+0xe4>
			dig = *s - 'a' + 10;
  801846:	8b 45 08             	mov    0x8(%ebp),%eax
  801849:	8a 00                	mov    (%eax),%al
  80184b:	0f be c0             	movsbl %al,%eax
  80184e:	83 e8 57             	sub    $0x57,%eax
  801851:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801854:	eb 20                	jmp    801876 <strtol+0x104>
		else if (*s >= 'A' && *s <= 'Z')
  801856:	8b 45 08             	mov    0x8(%ebp),%eax
  801859:	8a 00                	mov    (%eax),%al
  80185b:	3c 40                	cmp    $0x40,%al
  80185d:	7e 39                	jle    801898 <strtol+0x126>
  80185f:	8b 45 08             	mov    0x8(%ebp),%eax
  801862:	8a 00                	mov    (%eax),%al
  801864:	3c 5a                	cmp    $0x5a,%al
  801866:	7f 30                	jg     801898 <strtol+0x126>
			dig = *s - 'A' + 10;
  801868:	8b 45 08             	mov    0x8(%ebp),%eax
  80186b:	8a 00                	mov    (%eax),%al
  80186d:	0f be c0             	movsbl %al,%eax
  801870:	83 e8 37             	sub    $0x37,%eax
  801873:	89 45 f4             	mov    %eax,-0xc(%ebp)
		else
			break;
		if (dig >= base)
  801876:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801879:	3b 45 10             	cmp    0x10(%ebp),%eax
  80187c:	7d 19                	jge    801897 <strtol+0x125>
			break;
		s++, val = (val * base) + dig;
  80187e:	ff 45 08             	incl   0x8(%ebp)
  801881:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801884:	0f af 45 10          	imul   0x10(%ebp),%eax
  801888:	89 c2                	mov    %eax,%edx
  80188a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80188d:	01 d0                	add    %edx,%eax
  80188f:	89 45 f8             	mov    %eax,-0x8(%ebp)
		// we don't properly detect overflow!
	}
  801892:	e9 7b ff ff ff       	jmp    801812 <strtol+0xa0>
		else if (*s >= 'A' && *s <= 'Z')
			dig = *s - 'A' + 10;
		else
			break;
		if (dig >= base)
			break;
  801897:	90                   	nop
		s++, val = (val * base) + dig;
		// we don't properly detect overflow!
	}

	if (endptr)
  801898:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  80189c:	74 08                	je     8018a6 <strtol+0x134>
		*endptr = (char *) s;
  80189e:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018a1:	8b 55 08             	mov    0x8(%ebp),%edx
  8018a4:	89 10                	mov    %edx,(%eax)
	return (neg ? -val : val);
  8018a6:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  8018aa:	74 07                	je     8018b3 <strtol+0x141>
  8018ac:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018af:	f7 d8                	neg    %eax
  8018b1:	eb 03                	jmp    8018b6 <strtol+0x144>
  8018b3:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  8018b6:	c9                   	leave  
  8018b7:	c3                   	ret    

008018b8 <ltostr>:

void
ltostr(long value, char *str)
{
  8018b8:	55                   	push   %ebp
  8018b9:	89 e5                	mov    %esp,%ebp
  8018bb:	83 ec 20             	sub    $0x20,%esp
	int neg = 0;
  8018be:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	int s = 0 ;
  8018c5:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)

	// plus/minus sign
	if (value < 0)
  8018cc:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  8018d0:	79 13                	jns    8018e5 <ltostr+0x2d>
	{
		neg = 1;
  8018d2:	c7 45 fc 01 00 00 00 	movl   $0x1,-0x4(%ebp)
		str[0] = '-';
  8018d9:	8b 45 0c             	mov    0xc(%ebp),%eax
  8018dc:	c6 00 2d             	movb   $0x2d,(%eax)
		value = value * -1 ;
  8018df:	f7 5d 08             	negl   0x8(%ebp)
		s++ ;
  8018e2:	ff 45 f8             	incl   -0x8(%ebp)
	}
	do
	{
		int mod = value % 10 ;
  8018e5:	8b 45 08             	mov    0x8(%ebp),%eax
  8018e8:	b9 0a 00 00 00       	mov    $0xa,%ecx
  8018ed:	99                   	cltd   
  8018ee:	f7 f9                	idiv   %ecx
  8018f0:	89 55 ec             	mov    %edx,-0x14(%ebp)
		str[s++] = mod + '0' ;
  8018f3:	8b 45 f8             	mov    -0x8(%ebp),%eax
  8018f6:	8d 50 01             	lea    0x1(%eax),%edx
  8018f9:	89 55 f8             	mov    %edx,-0x8(%ebp)
  8018fc:	89 c2                	mov    %eax,%edx
  8018fe:	8b 45 0c             	mov    0xc(%ebp),%eax
  801901:	01 d0                	add    %edx,%eax
  801903:	8b 55 ec             	mov    -0x14(%ebp),%edx
  801906:	83 c2 30             	add    $0x30,%edx
  801909:	88 10                	mov    %dl,(%eax)
		value = value / 10 ;
  80190b:	8b 4d 08             	mov    0x8(%ebp),%ecx
  80190e:	b8 67 66 66 66       	mov    $0x66666667,%eax
  801913:	f7 e9                	imul   %ecx
  801915:	c1 fa 02             	sar    $0x2,%edx
  801918:	89 c8                	mov    %ecx,%eax
  80191a:	c1 f8 1f             	sar    $0x1f,%eax
  80191d:	29 c2                	sub    %eax,%edx
  80191f:	89 d0                	mov    %edx,%eax
  801921:	89 45 08             	mov    %eax,0x8(%ebp)
		/*2023 FIX el7 :)*/
		//} while (value % 10 != 0);
	} while (value != 0);
  801924:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801928:	75 bb                	jne    8018e5 <ltostr+0x2d>

	//reverse the string
	int start = 0 ;
  80192a:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
	int end = s-1 ;
  801931:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801934:	48                   	dec    %eax
  801935:	89 45 f0             	mov    %eax,-0x10(%ebp)
	if (neg)
  801938:	83 7d fc 00          	cmpl   $0x0,-0x4(%ebp)
  80193c:	74 3d                	je     80197b <ltostr+0xc3>
		start = 1 ;
  80193e:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%ebp)
	while(start<end)
  801945:	eb 34                	jmp    80197b <ltostr+0xc3>
	{
		char tmp = str[start] ;
  801947:	8b 55 f4             	mov    -0xc(%ebp),%edx
  80194a:	8b 45 0c             	mov    0xc(%ebp),%eax
  80194d:	01 d0                	add    %edx,%eax
  80194f:	8a 00                	mov    (%eax),%al
  801951:	88 45 eb             	mov    %al,-0x15(%ebp)
		str[start] = str[end] ;
  801954:	8b 55 f4             	mov    -0xc(%ebp),%edx
  801957:	8b 45 0c             	mov    0xc(%ebp),%eax
  80195a:	01 c2                	add    %eax,%edx
  80195c:	8b 4d f0             	mov    -0x10(%ebp),%ecx
  80195f:	8b 45 0c             	mov    0xc(%ebp),%eax
  801962:	01 c8                	add    %ecx,%eax
  801964:	8a 00                	mov    (%eax),%al
  801966:	88 02                	mov    %al,(%edx)
		str[end] = tmp;
  801968:	8b 55 f0             	mov    -0x10(%ebp),%edx
  80196b:	8b 45 0c             	mov    0xc(%ebp),%eax
  80196e:	01 c2                	add    %eax,%edx
  801970:	8a 45 eb             	mov    -0x15(%ebp),%al
  801973:	88 02                	mov    %al,(%edx)
		start++ ;
  801975:	ff 45 f4             	incl   -0xc(%ebp)
		end-- ;
  801978:	ff 4d f0             	decl   -0x10(%ebp)
	//reverse the string
	int start = 0 ;
	int end = s-1 ;
	if (neg)
		start = 1 ;
	while(start<end)
  80197b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80197e:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801981:	7c c4                	jl     801947 <ltostr+0x8f>
		str[end] = tmp;
		start++ ;
		end-- ;
	}

	str[s] = 0 ;
  801983:	8b 55 f8             	mov    -0x8(%ebp),%edx
  801986:	8b 45 0c             	mov    0xc(%ebp),%eax
  801989:	01 d0                	add    %edx,%eax
  80198b:	c6 00 00             	movb   $0x0,(%eax)
	// we don't properly detect overflow!

}
  80198e:	90                   	nop
  80198f:	c9                   	leave  
  801990:	c3                   	ret    

00801991 <strcconcat>:

void
strcconcat(const char *str1, const char *str2, char *final)
{
  801991:	55                   	push   %ebp
  801992:	89 e5                	mov    %esp,%ebp
  801994:	83 ec 10             	sub    $0x10,%esp
	int len1 = strlen(str1);
  801997:	ff 75 08             	pushl  0x8(%ebp)
  80199a:	e8 c4 f9 ff ff       	call   801363 <strlen>
  80199f:	83 c4 04             	add    $0x4,%esp
  8019a2:	89 45 f4             	mov    %eax,-0xc(%ebp)
	int len2 = strlen(str2);
  8019a5:	ff 75 0c             	pushl  0xc(%ebp)
  8019a8:	e8 b6 f9 ff ff       	call   801363 <strlen>
  8019ad:	83 c4 04             	add    $0x4,%esp
  8019b0:	89 45 f0             	mov    %eax,-0x10(%ebp)
	int s = 0 ;
  8019b3:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
	for (s=0 ; s < len1 ; s++)
  8019ba:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  8019c1:	eb 17                	jmp    8019da <strcconcat+0x49>
		final[s] = str1[s] ;
  8019c3:	8b 55 fc             	mov    -0x4(%ebp),%edx
  8019c6:	8b 45 10             	mov    0x10(%ebp),%eax
  8019c9:	01 c2                	add    %eax,%edx
  8019cb:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  8019ce:	8b 45 08             	mov    0x8(%ebp),%eax
  8019d1:	01 c8                	add    %ecx,%eax
  8019d3:	8a 00                	mov    (%eax),%al
  8019d5:	88 02                	mov    %al,(%edx)
strcconcat(const char *str1, const char *str2, char *final)
{
	int len1 = strlen(str1);
	int len2 = strlen(str2);
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
  8019d7:	ff 45 fc             	incl   -0x4(%ebp)
  8019da:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019dd:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  8019e0:	7c e1                	jl     8019c3 <strcconcat+0x32>
		final[s] = str1[s] ;

	int i = 0 ;
  8019e2:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
	for (i=0 ; i < len2 ; i++)
  8019e9:	c7 45 f8 00 00 00 00 	movl   $0x0,-0x8(%ebp)
  8019f0:	eb 1f                	jmp    801a11 <strcconcat+0x80>
		final[s++] = str2[i] ;
  8019f2:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8019f5:	8d 50 01             	lea    0x1(%eax),%edx
  8019f8:	89 55 fc             	mov    %edx,-0x4(%ebp)
  8019fb:	89 c2                	mov    %eax,%edx
  8019fd:	8b 45 10             	mov    0x10(%ebp),%eax
  801a00:	01 c2                	add    %eax,%edx
  801a02:	8b 4d f8             	mov    -0x8(%ebp),%ecx
  801a05:	8b 45 0c             	mov    0xc(%ebp),%eax
  801a08:	01 c8                	add    %ecx,%eax
  801a0a:	8a 00                	mov    (%eax),%al
  801a0c:	88 02                	mov    %al,(%edx)
	int s = 0 ;
	for (s=0 ; s < len1 ; s++)
		final[s] = str1[s] ;

	int i = 0 ;
	for (i=0 ; i < len2 ; i++)
  801a0e:	ff 45 f8             	incl   -0x8(%ebp)
  801a11:	8b 45 f8             	mov    -0x8(%ebp),%eax
  801a14:	3b 45 f0             	cmp    -0x10(%ebp),%eax
  801a17:	7c d9                	jl     8019f2 <strcconcat+0x61>
		final[s++] = str2[i] ;

	final[s] = 0;
  801a19:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801a1c:	8b 45 10             	mov    0x10(%ebp),%eax
  801a1f:	01 d0                	add    %edx,%eax
  801a21:	c6 00 00             	movb   $0x0,(%eax)
}
  801a24:	90                   	nop
  801a25:	c9                   	leave  
  801a26:	c3                   	ret    

00801a27 <strsplit>:
int strsplit(char *string, char *SPLIT_CHARS, char **argv, int * argc)
{
  801a27:	55                   	push   %ebp
  801a28:	89 e5                	mov    %esp,%ebp
	// Parse the command string into splitchars-separated arguments
	*argc = 0;
  801a2a:	8b 45 14             	mov    0x14(%ebp),%eax
  801a2d:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	(argv)[*argc] = 0;
  801a33:	8b 45 14             	mov    0x14(%ebp),%eax
  801a36:	8b 00                	mov    (%eax),%eax
  801a38:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801a3f:	8b 45 10             	mov    0x10(%ebp),%eax
  801a42:	01 d0                	add    %edx,%eax
  801a44:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a4a:	eb 0c                	jmp    801a58 <strsplit+0x31>
			*string++ = 0;
  801a4c:	8b 45 08             	mov    0x8(%ebp),%eax
  801a4f:	8d 50 01             	lea    0x1(%eax),%edx
  801a52:	89 55 08             	mov    %edx,0x8(%ebp)
  801a55:	c6 00 00             	movb   $0x0,(%eax)
	*argc = 0;
	(argv)[*argc] = 0;
	while (1)
	{
		// trim splitchars
		while (*string && strchr(SPLIT_CHARS, *string))
  801a58:	8b 45 08             	mov    0x8(%ebp),%eax
  801a5b:	8a 00                	mov    (%eax),%al
  801a5d:	84 c0                	test   %al,%al
  801a5f:	74 18                	je     801a79 <strsplit+0x52>
  801a61:	8b 45 08             	mov    0x8(%ebp),%eax
  801a64:	8a 00                	mov    (%eax),%al
  801a66:	0f be c0             	movsbl %al,%eax
  801a69:	50                   	push   %eax
  801a6a:	ff 75 0c             	pushl  0xc(%ebp)
  801a6d:	e8 83 fa ff ff       	call   8014f5 <strchr>
  801a72:	83 c4 08             	add    $0x8,%esp
  801a75:	85 c0                	test   %eax,%eax
  801a77:	75 d3                	jne    801a4c <strsplit+0x25>
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
  801a79:	8b 45 08             	mov    0x8(%ebp),%eax
  801a7c:	8a 00                	mov    (%eax),%al
  801a7e:	84 c0                	test   %al,%al
  801a80:	74 5a                	je     801adc <strsplit+0xb5>
			break;

		//check current number of arguments
		if (*argc == MAX_ARGUMENTS-1)
  801a82:	8b 45 14             	mov    0x14(%ebp),%eax
  801a85:	8b 00                	mov    (%eax),%eax
  801a87:	83 f8 0f             	cmp    $0xf,%eax
  801a8a:	75 07                	jne    801a93 <strsplit+0x6c>
		{
			return 0;
  801a8c:	b8 00 00 00 00       	mov    $0x0,%eax
  801a91:	eb 66                	jmp    801af9 <strsplit+0xd2>
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
  801a93:	8b 45 14             	mov    0x14(%ebp),%eax
  801a96:	8b 00                	mov    (%eax),%eax
  801a98:	8d 48 01             	lea    0x1(%eax),%ecx
  801a9b:	8b 55 14             	mov    0x14(%ebp),%edx
  801a9e:	89 0a                	mov    %ecx,(%edx)
  801aa0:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801aa7:	8b 45 10             	mov    0x10(%ebp),%eax
  801aaa:	01 c2                	add    %eax,%edx
  801aac:	8b 45 08             	mov    0x8(%ebp),%eax
  801aaf:	89 02                	mov    %eax,(%edx)
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ab1:	eb 03                	jmp    801ab6 <strsplit+0x8f>
			string++;
  801ab3:	ff 45 08             	incl   0x8(%ebp)
			return 0;
		}

		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
  801ab6:	8b 45 08             	mov    0x8(%ebp),%eax
  801ab9:	8a 00                	mov    (%eax),%al
  801abb:	84 c0                	test   %al,%al
  801abd:	74 8b                	je     801a4a <strsplit+0x23>
  801abf:	8b 45 08             	mov    0x8(%ebp),%eax
  801ac2:	8a 00                	mov    (%eax),%al
  801ac4:	0f be c0             	movsbl %al,%eax
  801ac7:	50                   	push   %eax
  801ac8:	ff 75 0c             	pushl  0xc(%ebp)
  801acb:	e8 25 fa ff ff       	call   8014f5 <strchr>
  801ad0:	83 c4 08             	add    $0x8,%esp
  801ad3:	85 c0                	test   %eax,%eax
  801ad5:	74 dc                	je     801ab3 <strsplit+0x8c>
			string++;
	}
  801ad7:	e9 6e ff ff ff       	jmp    801a4a <strsplit+0x23>
		while (*string && strchr(SPLIT_CHARS, *string))
			*string++ = 0;

		//if the command string is finished, then break the loop
		if (*string == 0)
			break;
  801adc:	90                   	nop
		// save the previous argument and scan past next arg
		(argv)[(*argc)++] = string;
		while (*string && !strchr(SPLIT_CHARS, *string))
			string++;
	}
	(argv)[*argc] = 0;
  801add:	8b 45 14             	mov    0x14(%ebp),%eax
  801ae0:	8b 00                	mov    (%eax),%eax
  801ae2:	8d 14 85 00 00 00 00 	lea    0x0(,%eax,4),%edx
  801ae9:	8b 45 10             	mov    0x10(%ebp),%eax
  801aec:	01 d0                	add    %edx,%eax
  801aee:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
	return 1 ;
  801af4:	b8 01 00 00 00       	mov    $0x1,%eax
}
  801af9:	c9                   	leave  
  801afa:	c3                   	ret    

00801afb <str2lower>:


/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
  801afb:	55                   	push   %ebp
  801afc:	89 e5                	mov    %esp,%ebp
  801afe:	83 ec 10             	sub    $0x10,%esp
	char* ret = dst;
  801b01:	8b 45 08             	mov    0x8(%ebp),%eax
  801b04:	89 45 f8             	mov    %eax,-0x8(%ebp)
	for (int i = 0; i < strlen(src); ++i)
  801b07:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%ebp)
  801b0e:	eb 4a                	jmp    801b5a <str2lower+0x5f>
	{
		dst[i] = src[i] ;
  801b10:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b13:	8b 45 08             	mov    0x8(%ebp),%eax
  801b16:	01 c2                	add    %eax,%edx
  801b18:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b1b:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b1e:	01 c8                	add    %ecx,%eax
  801b20:	8a 00                	mov    (%eax),%al
  801b22:	88 02                	mov    %al,(%edx)
		if (src[i] >= 'A' && src[i] <= 'Z')
  801b24:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b27:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b2a:	01 d0                	add    %edx,%eax
  801b2c:	8a 00                	mov    (%eax),%al
  801b2e:	3c 40                	cmp    $0x40,%al
  801b30:	7e 25                	jle    801b57 <str2lower+0x5c>
  801b32:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b35:	8b 45 0c             	mov    0xc(%ebp),%eax
  801b38:	01 d0                	add    %edx,%eax
  801b3a:	8a 00                	mov    (%eax),%al
  801b3c:	3c 5a                	cmp    $0x5a,%al
  801b3e:	7f 17                	jg     801b57 <str2lower+0x5c>
		{
			dst[i] += 32 ;
  801b40:	8b 55 fc             	mov    -0x4(%ebp),%edx
  801b43:	8b 45 08             	mov    0x8(%ebp),%eax
  801b46:	01 d0                	add    %edx,%eax
  801b48:	8b 4d fc             	mov    -0x4(%ebp),%ecx
  801b4b:	8b 55 08             	mov    0x8(%ebp),%edx
  801b4e:	01 ca                	add    %ecx,%edx
  801b50:	8a 12                	mov    (%edx),%dl
  801b52:	83 c2 20             	add    $0x20,%edx
  801b55:	88 10                	mov    %dl,(%eax)
/*2024*/
//to_lower(...) Convert all alphabet chars of a given string to lower case
char* str2lower(char *dst, const char *src)
{
	char* ret = dst;
	for (int i = 0; i < strlen(src); ++i)
  801b57:	ff 45 fc             	incl   -0x4(%ebp)
  801b5a:	ff 75 0c             	pushl  0xc(%ebp)
  801b5d:	e8 01 f8 ff ff       	call   801363 <strlen>
  801b62:	83 c4 04             	add    $0x4,%esp
  801b65:	3b 45 fc             	cmp    -0x4(%ebp),%eax
  801b68:	7f a6                	jg     801b10 <str2lower+0x15>
		if (src[i] >= 'A' && src[i] <= 'Z')
		{
			dst[i] += 32 ;
		}
	}
	return ret;
  801b6a:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801b6d:	c9                   	leave  
  801b6e:	c3                   	ret    

00801b6f <uheap_init>:
//============================== GIVEN FUNCTIONS ===================================//
//==================================================================================//
//TODO: [PROJECT'26.IM#2] USER HEAP - [0] GIVEN FUNCTION
int __firstTimeFlag = 1;
void uheap_init()
{
  801b6f:	55                   	push   %ebp
  801b70:	89 e5                	mov    %esp,%ebp
  801b72:	83 ec 08             	sub    $0x8,%esp
	if(__firstTimeFlag)
  801b75:	a1 10 40 80 00       	mov    0x804010,%eax
  801b7a:	85 c0                	test   %eax,%eax
  801b7c:	74 2d                	je     801bab <uheap_init+0x3c>
	{
		buddy_init();
  801b7e:	e8 38 0d 00 00       	call   8028bb <buddy_init>
		uheapPlaceStrategy = sys_get_uheap_strategy();
  801b83:	e8 e2 0b 00 00       	call   80276a <sys_get_uheap_strategy>
  801b88:	a3 b8 40 98 00       	mov    %eax,0x9840b8
		uheapPageAllocStart = USER_HEAP_START;
  801b8d:	c7 05 a0 41 a0 00 00 	movl   $0x80000000,0xa041a0
  801b94:	00 00 80 
		uheapPageAllocBreak = USER_HEAP_START;
  801b97:	c7 05 d4 40 a0 00 00 	movl   $0x80000000,0xa040d4
  801b9e:	00 00 80 
		__firstTimeFlag = 0;
  801ba1:	c7 05 10 40 80 00 00 	movl   $0x0,0x804010
  801ba8:	00 00 00 
	}
}
  801bab:	90                   	nop
  801bac:	c9                   	leave  
  801bad:	c3                   	ret    

00801bae <ugetindex>:
/************************************************************************************/

uint32 ugetindex(void *va){
  801bae:	55                   	push   %ebp
  801baf:	89 e5                	mov    %esp,%ebp
  801bb1:	83 ec 10             	sub    $0x10,%esp
	uint32 add = (uint32)va;
  801bb4:	8b 45 08             	mov    0x8(%ebp),%eax
  801bb7:	89 45 fc             	mov    %eax,-0x4(%ebp)
	uint32 index = (add-USER_HEAP_START)/PAGE_SIZE;
  801bba:	8b 45 fc             	mov    -0x4(%ebp),%eax
  801bbd:	05 00 00 00 80       	add    $0x80000000,%eax
  801bc2:	c1 e8 0c             	shr    $0xc,%eax
  801bc5:	89 45 f8             	mov    %eax,-0x8(%ebp)
	return index;
  801bc8:	8b 45 f8             	mov    -0x8(%ebp),%eax
}
  801bcb:	c9                   	leave  
  801bcc:	c3                   	ret    

00801bcd <ugetaddr>:

uint32 ugetaddr(uint32 index)
{
  801bcd:	55                   	push   %ebp
  801bce:	89 e5                	mov    %esp,%ebp
    return USER_HEAP_START + index * PAGE_SIZE;
  801bd0:	8b 45 08             	mov    0x8(%ebp),%eax
  801bd3:	05 00 00 08 00       	add    $0x80000,%eax
  801bd8:	c1 e0 0c             	shl    $0xc,%eax
}
  801bdb:	5d                   	pop    %ebp
  801bdc:	c3                   	ret    

00801bdd <uremgap>:

void uremgap(uint32 curgap)
{
  801bdd:	55                   	push   %ebp
  801bde:	89 e5                	mov    %esp,%ebp
    if (unext[curgap] != UMAXXING)
  801be0:	8b 45 08             	mov    0x8(%ebp),%eax
  801be3:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801bea:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801bef:	74 1d                	je     801c0e <uremgap+0x31>
        uprev[unext[curgap]] = uprev[curgap];
  801bf1:	8b 45 08             	mov    0x8(%ebp),%eax
  801bf4:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801bfb:	8b 55 08             	mov    0x8(%ebp),%edx
  801bfe:	8b 14 95 a0 40 90 00 	mov    0x9040a0(,%edx,4),%edx
  801c05:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
  801c0c:	eb 0f                	jmp    801c1d <uremgap+0x40>
    else
        ULastGap = uprev[curgap];
  801c0e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c11:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c18:	a3 0c 40 80 00       	mov    %eax,0x80400c

    if (uprev[curgap] != UMAXXING)
  801c1d:	8b 45 08             	mov    0x8(%ebp),%eax
  801c20:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c27:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801c2c:	74 1d                	je     801c4b <uremgap+0x6e>
        unext[uprev[curgap]] = unext[curgap];
  801c2e:	8b 45 08             	mov    0x8(%ebp),%eax
  801c31:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801c38:	8b 55 08             	mov    0x8(%ebp),%edx
  801c3b:	8b 14 95 80 40 88 00 	mov    0x884080(,%edx,4),%edx
  801c42:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
  801c49:	eb 0f                	jmp    801c5a <uremgap+0x7d>
    else
        UFirstGap = unext[curgap];
  801c4b:	8b 45 08             	mov    0x8(%ebp),%eax
  801c4e:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801c55:	a3 08 40 80 00       	mov    %eax,0x804008

    unext[curgap] = UMAXXING;
  801c5a:	8b 45 08             	mov    0x8(%ebp),%eax
  801c5d:	c7 04 85 80 40 88 00 	movl   $0xa0000000,0x884080(,%eax,4)
  801c64:	00 00 00 a0 
    uprev[curgap] = UMAXXING;
  801c68:	8b 45 08             	mov    0x8(%ebp),%eax
  801c6b:	c7 04 85 a0 40 90 00 	movl   $0xa0000000,0x9040a0(,%eax,4)
  801c72:	00 00 00 a0 
}
  801c76:	90                   	nop
  801c77:	5d                   	pop    %ebp
  801c78:	c3                   	ret    

00801c79 <uaddgap>:

void uaddgap(uint32 idxafter, uint32 curgap)
{
  801c79:	55                   	push   %ebp
  801c7a:	89 e5                	mov    %esp,%ebp
    uprev[curgap] = idxafter;
  801c7c:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c7f:	8b 55 08             	mov    0x8(%ebp),%edx
  801c82:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)

    if (idxafter == UMAXXING)
  801c89:	81 7d 08 00 00 00 a0 	cmpl   $0xa0000000,0x8(%ebp)
  801c90:	75 1a                	jne    801cac <uaddgap+0x33>
    {
        unext[curgap] = UFirstGap;
  801c92:	8b 15 08 40 80 00    	mov    0x804008,%edx
  801c98:	8b 45 0c             	mov    0xc(%ebp),%eax
  801c9b:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        UFirstGap = curgap;
  801ca2:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ca5:	a3 08 40 80 00       	mov    %eax,0x804008
  801caa:	eb 21                	jmp    801ccd <uaddgap+0x54>
    }
    else
    {
        unext[curgap] = unext[idxafter];
  801cac:	8b 45 08             	mov    0x8(%ebp),%eax
  801caf:	8b 14 85 80 40 88 00 	mov    0x884080(,%eax,4),%edx
  801cb6:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cb9:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
        unext[idxafter] = curgap;
  801cc0:	8b 45 08             	mov    0x8(%ebp),%eax
  801cc3:	8b 55 0c             	mov    0xc(%ebp),%edx
  801cc6:	89 14 85 80 40 88 00 	mov    %edx,0x884080(,%eax,4)
    }

    if (unext[curgap] != UMAXXING)
  801ccd:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cd0:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801cd7:	3d 00 00 00 a0       	cmp    $0xa0000000,%eax
  801cdc:	74 16                	je     801cf4 <uaddgap+0x7b>
        uprev[unext[curgap]] = curgap;
  801cde:	8b 45 0c             	mov    0xc(%ebp),%eax
  801ce1:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801ce8:	8b 55 0c             	mov    0xc(%ebp),%edx
  801ceb:	89 14 85 a0 40 90 00 	mov    %edx,0x9040a0(,%eax,4)
    else
        ULastGap = curgap;
}
  801cf2:	eb 08                	jmp    801cfc <uaddgap+0x83>
    }

    if (unext[curgap] != UMAXXING)
        uprev[unext[curgap]] = curgap;
    else
        ULastGap = curgap;
  801cf4:	8b 45 0c             	mov    0xc(%ebp),%eax
  801cf7:	a3 0c 40 80 00       	mov    %eax,0x80400c
}
  801cfc:	90                   	nop
  801cfd:	5d                   	pop    %ebp
  801cfe:	c3                   	ret    

00801cff <create_buddy_space>:
/**************************************************/
//=================================
// [1] CREATE NEW BUDDY SPACE:
//=================================
void* create_buddy_space()
{
  801cff:	55                   	push   %ebp
  801d00:	89 e5                	mov    %esp,%ebp
  801d02:	83 ec 18             	sub    $0x18,%esp
	void* va = malloc(PAGE_SIZE);
  801d05:	83 ec 0c             	sub    $0xc,%esp
  801d08:	68 00 10 00 00       	push   $0x1000
  801d0d:	e8 6a 00 00 00       	call   801d7c <malloc>
  801d12:	83 c4 10             	add    $0x10,%esp
  801d15:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(va == NULL) return NULL;
  801d18:	83 7d f4 00          	cmpl   $0x0,-0xc(%ebp)
  801d1c:	75 07                	jne    801d25 <create_buddy_space+0x26>
  801d1e:	b8 00 00 00 00       	mov    $0x0,%eax
  801d23:	eb 22                	jmp    801d47 <create_buddy_space+0x48>
	uint32 index = ugetindex(va);
  801d25:	83 ec 0c             	sub    $0xc,%esp
  801d28:	ff 75 f4             	pushl  -0xc(%ebp)
  801d2b:	e8 7e fe ff ff       	call   801bae <ugetindex>
  801d30:	83 c4 10             	add    $0x10,%esp
  801d33:	89 45 f0             	mov    %eax,-0x10(%ebp)
	ubuddy_system_block[index] = 1;
  801d36:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801d39:	c7 04 85 c0 40 98 00 	movl   $0x1,0x9840c0(,%eax,4)
  801d40:	01 00 00 00 
	return va;
  801d44:	8b 45 f4             	mov    -0xc(%ebp),%eax
}
  801d47:	c9                   	leave  
  801d48:	c3                   	ret    

00801d49 <delete_buddy_space>:
//=================================
// [2] DELETE EXISTING BUDDY SPACE:
//=================================
void  delete_buddy_space(void *va)
{
  801d49:	55                   	push   %ebp
  801d4a:	89 e5                	mov    %esp,%ebp
  801d4c:	83 ec 18             	sub    $0x18,%esp
	uint32 index = ugetindex(va);
  801d4f:	ff 75 08             	pushl  0x8(%ebp)
  801d52:	e8 57 fe ff ff       	call   801bae <ugetindex>
  801d57:	83 c4 04             	add    $0x4,%esp
  801d5a:	89 45 f4             	mov    %eax,-0xc(%ebp)
	ubuddy_system_block[index] = 0;
  801d5d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801d60:	c7 04 85 c0 40 98 00 	movl   $0x0,0x9840c0(,%eax,4)
  801d67:	00 00 00 00 
	free(va);
  801d6b:	83 ec 0c             	sub    $0xc,%esp
  801d6e:	ff 75 08             	pushl  0x8(%ebp)
  801d71:	e8 4c 02 00 00       	call   801fc2 <free>
  801d76:	83 c4 10             	add    $0x10,%esp
}
  801d79:	90                   	nop
  801d7a:	c9                   	leave  
  801d7b:	c3                   	ret    

00801d7c <malloc>:
//=================================
// [3] ALLOCATE SPACE IN USER HEAP:
//=================================

void* malloc(uint32 size)
{
  801d7c:	55                   	push   %ebp
  801d7d:	89 e5                	mov    %esp,%ebp
  801d7f:	83 ec 38             	sub    $0x38,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  801d82:	e8 e8 fd ff ff       	call   801b6f <uheap_init>
	if (size == 0) return NULL ;
  801d87:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  801d8b:	75 0a                	jne    801d97 <malloc+0x1b>
  801d8d:	b8 00 00 00 00       	mov    $0x0,%eax
  801d92:	e9 29 02 00 00       	jmp    801fc0 <malloc+0x244>
	//==============================================================
	//TODO: [PROJECT'26.IM#2] USER HEAP - [3] malloc
	//Your code is here
	//Comment the following line
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
  801d97:	81 7d 08 00 08 00 00 	cmpl   $0x800,0x8(%ebp)
  801d9e:	77 13                	ja     801db3 <malloc+0x37>
  801da0:	83 ec 0c             	sub    $0xc,%esp
  801da3:	ff 75 08             	pushl  0x8(%ebp)
  801da6:	e8 ca 0b 00 00       	call   802975 <alloc_block>
  801dab:	83 c4 10             	add    $0x10,%esp
  801dae:	e9 0d 02 00 00       	jmp    801fc0 <malloc+0x244>
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
  801db3:	81 7d 08 00 00 00 20 	cmpl   $0x20000000,0x8(%ebp)
  801dba:	76 0a                	jbe    801dc6 <malloc+0x4a>
  801dbc:	b8 00 00 00 00       	mov    $0x0,%eax
  801dc1:	e9 fa 01 00 00       	jmp    801fc0 <malloc+0x244>
	size = ROUNDUP(size, PAGE_SIZE);
  801dc6:	c7 45 ec 00 10 00 00 	movl   $0x1000,-0x14(%ebp)
  801dcd:	8b 55 08             	mov    0x8(%ebp),%edx
  801dd0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801dd3:	01 d0                	add    %edx,%eax
  801dd5:	48                   	dec    %eax
  801dd6:	89 45 e8             	mov    %eax,-0x18(%ebp)
  801dd9:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801ddc:	ba 00 00 00 00       	mov    $0x0,%edx
  801de1:	f7 75 ec             	divl   -0x14(%ebp)
  801de4:	8b 45 e8             	mov    -0x18(%ebp),%eax
  801de7:	29 d0                	sub    %edx,%eax
  801de9:	89 45 08             	mov    %eax,0x8(%ebp)
	uint32 cur, mx = UMAXXING;
  801dec:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801df3:	a1 08 40 80 00       	mov    0x804008,%eax
  801df8:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801dfb:	eb 4b                	jmp    801e48 <malloc+0xcc>
	{
		if(usz[cur] == size){
  801dfd:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e00:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e07:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e0a:	75 08                	jne    801e14 <malloc+0x98>
			mx = cur;
  801e0c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e0f:	89 45 f0             	mov    %eax,-0x10(%ebp)
			break;
  801e12:	eb 3d                	jmp    801e51 <malloc+0xd5>
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
  801e14:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e1b:	74 18                	je     801e35 <malloc+0xb9>
  801e1d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e20:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  801e27:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e2a:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e31:	39 c2                	cmp    %eax,%edx
  801e33:	73 06                	jae    801e3b <malloc+0xbf>
  801e35:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e38:	89 45 f0             	mov    %eax,-0x10(%ebp)
	//panic("malloc() is not implemented yet...!!");
	if(size <= DYN_ALLOC_MAX_BLOCK_SIZE) return alloc_block(size);
	if(size > USER_HEAP_MAX-USER_HEAP_START) return NULL;
	size = ROUNDUP(size, PAGE_SIZE);
	uint32 cur, mx = UMAXXING;
	for(cur = UFirstGap; cur != UMAXXING; cur = unext[cur])
  801e3b:	8b 45 f4             	mov    -0xc(%ebp),%eax
  801e3e:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  801e45:	89 45 f4             	mov    %eax,-0xc(%ebp)
  801e48:	81 7d f4 00 00 00 a0 	cmpl   $0xa0000000,-0xc(%ebp)
  801e4f:	75 ac                	jne    801dfd <malloc+0x81>
			mx = cur;
			break;
		}
		if(mx == UMAXXING || usz[mx] < usz[cur]) mx = cur;
	}
	if(mx != UMAXXING && usz[mx] > size){
  801e51:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801e58:	0f 84 a3 00 00 00    	je     801f01 <malloc+0x185>
  801e5e:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e61:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801e68:	3b 45 08             	cmp    0x8(%ebp),%eax
  801e6b:	0f 86 90 00 00 00    	jbe    801f01 <malloc+0x185>
		uint32 ret = ugetaddr(mx);
  801e71:	83 ec 0c             	sub    $0xc,%esp
  801e74:	ff 75 f0             	pushl  -0x10(%ebp)
  801e77:	e8 51 fd ff ff       	call   801bcd <ugetaddr>
  801e7c:	83 c4 10             	add    $0x10,%esp
  801e7f:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		uint32 newsz = usz[mx]-size;
  801e82:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801e85:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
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
  801ea5:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  801eac:	89 45 d8             	mov    %eax,-0x28(%ebp)
		uremgap(mx);
  801eaf:	83 ec 0c             	sub    $0xc,%esp
  801eb2:	ff 75 f0             	pushl  -0x10(%ebp)
  801eb5:	e8 23 fd ff ff       	call   801bdd <uremgap>
  801eba:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801ebd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801ec0:	8b 55 08             	mov    0x8(%ebp),%edx
  801ec3:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		usz[newadd] = newsz;
  801eca:	8b 45 dc             	mov    -0x24(%ebp),%eax
  801ecd:	8b 55 e0             	mov    -0x20(%ebp),%edx
  801ed0:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uaddgap(prv, newadd);
  801ed7:	83 ec 08             	sub    $0x8,%esp
  801eda:	ff 75 dc             	pushl  -0x24(%ebp)
  801edd:	ff 75 d8             	pushl  -0x28(%ebp)
  801ee0:	e8 94 fd ff ff       	call   801c79 <uaddgap>
  801ee5:	83 c4 10             	add    $0x10,%esp
		sys_allocate_user_mem(ret, size);
  801ee8:	83 ec 08             	sub    $0x8,%esp
  801eeb:	ff 75 08             	pushl  0x8(%ebp)
  801eee:	ff 75 e4             	pushl  -0x1c(%ebp)
  801ef1:	e8 a9 09 00 00       	call   80289f <sys_allocate_user_mem>
  801ef6:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801ef9:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  801efc:	e9 bf 00 00 00       	jmp    801fc0 <malloc+0x244>
	}
	else if(mx != UMAXXING && usz[mx] == size){
  801f01:	81 7d f0 00 00 00 a0 	cmpl   $0xa0000000,-0x10(%ebp)
  801f08:	74 51                	je     801f5b <malloc+0x1df>
  801f0a:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f0d:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  801f14:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f17:	75 42                	jne    801f5b <malloc+0x1df>
		uint32 ret = ugetaddr(mx);
  801f19:	83 ec 0c             	sub    $0xc,%esp
  801f1c:	ff 75 f0             	pushl  -0x10(%ebp)
  801f1f:	e8 a9 fc ff ff       	call   801bcd <ugetaddr>
  801f24:	83 c4 10             	add    $0x10,%esp
  801f27:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uremgap(mx);
  801f2a:	83 ec 0c             	sub    $0xc,%esp
  801f2d:	ff 75 f0             	pushl  -0x10(%ebp)
  801f30:	e8 a8 fc ff ff       	call   801bdd <uremgap>
  801f35:	83 c4 10             	add    $0x10,%esp
		usz[mx] = size;
  801f38:	8b 45 f0             	mov    -0x10(%ebp),%eax
  801f3b:	8b 55 08             	mov    0x8(%ebp),%edx
  801f3e:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		sys_allocate_user_mem(ret, size);
  801f45:	83 ec 08             	sub    $0x8,%esp
  801f48:	ff 75 08             	pushl  0x8(%ebp)
  801f4b:	ff 75 d4             	pushl  -0x2c(%ebp)
  801f4e:	e8 4c 09 00 00       	call   80289f <sys_allocate_user_mem>
  801f53:	83 c4 10             	add    $0x10,%esp
		return (void*)ret;
  801f56:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  801f59:	eb 65                	jmp    801fc0 <malloc+0x244>
	}
	else{
		if(USER_HEAP_MAX-uheapPageAllocBreak < size) return NULL;
  801f5b:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801f60:	ba 00 00 00 a0       	mov    $0xa0000000,%edx
  801f65:	29 c2                	sub    %eax,%edx
  801f67:	89 d0                	mov    %edx,%eax
  801f69:	3b 45 08             	cmp    0x8(%ebp),%eax
  801f6c:	73 07                	jae    801f75 <malloc+0x1f9>
  801f6e:	b8 00 00 00 00       	mov    $0x0,%eax
  801f73:	eb 4b                	jmp    801fc0 <malloc+0x244>
		uint32 ret = uheapPageAllocBreak;
  801f75:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801f7a:	89 45 d0             	mov    %eax,-0x30(%ebp)
		uint32 index = ugetindex((void*)ret);
  801f7d:	8b 45 d0             	mov    -0x30(%ebp),%eax
  801f80:	83 ec 0c             	sub    $0xc,%esp
  801f83:	50                   	push   %eax
  801f84:	e8 25 fc ff ff       	call   801bae <ugetindex>
  801f89:	83 c4 10             	add    $0x10,%esp
  801f8c:	89 45 cc             	mov    %eax,-0x34(%ebp)
		usz[index] = size;
  801f8f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  801f92:	8b 55 08             	mov    0x8(%ebp),%edx
  801f95:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
		uheapPageAllocBreak += size;
  801f9c:	8b 15 d4 40 a0 00    	mov    0xa040d4,%edx
  801fa2:	8b 45 08             	mov    0x8(%ebp),%eax
  801fa5:	01 d0                	add    %edx,%eax
  801fa7:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		sys_allocate_user_mem(ret, size);
  801fac:	83 ec 08             	sub    $0x8,%esp
  801faf:	ff 75 08             	pushl  0x8(%ebp)
  801fb2:	ff 75 d0             	pushl  -0x30(%ebp)
  801fb5:	e8 e5 08 00 00       	call   80289f <sys_allocate_user_mem>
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
  801fd9:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  801fde:	39 45 ec             	cmp    %eax,-0x14(%ebp)
  801fe1:	0f 83 ef 01 00 00    	jae    8021d6 <free+0x214>
  801fe7:	83 7d ec 00          	cmpl   $0x0,-0x14(%ebp)
  801feb:	0f 84 e5 01 00 00    	je     8021d6 <free+0x214>
	uint32 index = ugetindex((void*)va);
  801ff1:	8b 45 ec             	mov    -0x14(%ebp),%eax
  801ff4:	50                   	push   %eax
  801ff5:	e8 b4 fb ff ff       	call   801bae <ugetindex>
  801ffa:	83 c4 04             	add    $0x4,%esp
  801ffd:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(ubuddy_system_block[index]){
  802000:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802003:	8b 04 85 c0 40 98 00 	mov    0x9840c0(,%eax,4),%eax
  80200a:	85 c0                	test   %eax,%eax
  80200c:	74 13                	je     802021 <free+0x5f>
		free_block(virtual_address);
  80200e:	83 ec 0c             	sub    $0xc,%esp
  802011:	ff 75 08             	pushl  0x8(%ebp)
  802014:	e8 12 0e 00 00       	call   802e2b <free_block>
  802019:	83 c4 10             	add    $0x10,%esp
		return;
  80201c:	e9 b9 01 00 00       	jmp    8021da <free+0x218>
	}
	uint32 size = usz[index];
  802021:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802024:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80202b:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	uint32 cur = index;
  80202e:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802031:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 forcur, insertidx = UMAXXING;
  802034:	c7 45 f0 00 00 00 a0 	movl   $0xa0000000,-0x10(%ebp)
	for(forcur = UFirstGap; forcur != UMAXXING; forcur = unext[forcur]){
  80203b:	a1 08 40 80 00       	mov    0x804008,%eax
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
  802056:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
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
  802075:	e8 ff fb ff ff       	call   801c79 <uaddgap>
  80207a:	83 c4 10             	add    $0x10,%esp
	uint32 nxt = unext[cur];
  80207d:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802080:	8b 04 85 80 40 88 00 	mov    0x884080(,%eax,4),%eax
  802087:	89 45 dc             	mov    %eax,-0x24(%ebp)
	uint32 prv = uprev[cur];
  80208a:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80208d:	8b 04 85 a0 40 90 00 	mov    0x9040a0(,%eax,4),%eax
  802094:	89 45 d8             	mov    %eax,-0x28(%ebp)
	if(nxt != UMAXXING){
  802097:	81 7d dc 00 00 00 a0 	cmpl   $0xa0000000,-0x24(%ebp)
  80209e:	74 55                	je     8020f5 <free+0x133>
		if(cur+usz[cur]/PAGE_SIZE == nxt){
  8020a0:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020a3:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020aa:	c1 e8 0c             	shr    $0xc,%eax
  8020ad:	89 c2                	mov    %eax,%edx
  8020af:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020b2:	01 d0                	add    %edx,%eax
  8020b4:	3b 45 dc             	cmp    -0x24(%ebp),%eax
  8020b7:	75 3c                	jne    8020f5 <free+0x133>
			usz[cur] += usz[nxt];
  8020b9:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020bc:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  8020c3:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020c6:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  8020cd:	01 c2                	add    %eax,%edx
  8020cf:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8020d2:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[nxt] = 0;
  8020d9:	8b 45 dc             	mov    -0x24(%ebp),%eax
  8020dc:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8020e3:	00 00 00 00 
			uremgap(nxt);
  8020e7:	83 ec 0c             	sub    $0xc,%esp
  8020ea:	ff 75 dc             	pushl  -0x24(%ebp)
  8020ed:	e8 eb fa ff ff       	call   801bdd <uremgap>
  8020f2:	83 c4 10             	add    $0x10,%esp
		}
	}
	if(prv != UMAXXING){
  8020f5:	81 7d d8 00 00 00 a0 	cmpl   $0xa0000000,-0x28(%ebp)
  8020fc:	74 5b                	je     802159 <free+0x197>
		if(prv+usz[prv]/PAGE_SIZE == cur){
  8020fe:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802101:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  802108:	c1 e8 0c             	shr    $0xc,%eax
  80210b:	89 c2                	mov    %eax,%edx
  80210d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802110:	01 d0                	add    %edx,%eax
  802112:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  802115:	75 42                	jne    802159 <free+0x197>
			usz[prv] += usz[cur];
  802117:	8b 45 d8             	mov    -0x28(%ebp),%eax
  80211a:	8b 14 85 60 40 80 00 	mov    0x804060(,%eax,4),%edx
  802121:	8b 45 e0             	mov    -0x20(%ebp),%eax
  802124:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80212b:	01 c2                	add    %eax,%edx
  80212d:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802130:	89 14 85 60 40 80 00 	mov    %edx,0x804060(,%eax,4)
			usz[cur] = 0;
  802137:	8b 45 e0             	mov    -0x20(%ebp),%eax
  80213a:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  802141:	00 00 00 00 
			uremgap(cur);
  802145:	83 ec 0c             	sub    $0xc,%esp
  802148:	ff 75 e0             	pushl  -0x20(%ebp)
  80214b:	e8 8d fa ff ff       	call   801bdd <uremgap>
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
  802162:	e8 1c 07 00 00       	call   802883 <sys_free_user_mem>
  802167:	83 c4 10             	add    $0x10,%esp
	while(ULastGap != UMAXXING){
  80216a:	eb 5c                	jmp    8021c8 <free+0x206>
		uint32 tmp = ULastGap;
  80216c:	a1 0c 40 80 00       	mov    0x80400c,%eax
  802171:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		if(ugetaddr(tmp)+usz[tmp] != uheapPageAllocBreak) break;
  802174:	83 ec 0c             	sub    $0xc,%esp
  802177:	ff 75 d4             	pushl  -0x2c(%ebp)
  80217a:	e8 4e fa ff ff       	call   801bcd <ugetaddr>
  80217f:	83 c4 10             	add    $0x10,%esp
  802182:	89 c2                	mov    %eax,%edx
  802184:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802187:	8b 04 85 60 40 80 00 	mov    0x804060(,%eax,4),%eax
  80218e:	01 c2                	add    %eax,%edx
  802190:	a1 d4 40 a0 00       	mov    0xa040d4,%eax
  802195:	39 c2                	cmp    %eax,%edx
  802197:	75 40                	jne    8021d9 <free+0x217>
		uheapPageAllocBreak = ugetaddr(tmp);
  802199:	83 ec 0c             	sub    $0xc,%esp
  80219c:	ff 75 d4             	pushl  -0x2c(%ebp)
  80219f:	e8 29 fa ff ff       	call   801bcd <ugetaddr>
  8021a4:	83 c4 10             	add    $0x10,%esp
  8021a7:	a3 d4 40 a0 00       	mov    %eax,0xa040d4
		uremgap(tmp);
  8021ac:	83 ec 0c             	sub    $0xc,%esp
  8021af:	ff 75 d4             	pushl  -0x2c(%ebp)
  8021b2:	e8 26 fa ff ff       	call   801bdd <uremgap>
  8021b7:	83 c4 10             	add    $0x10,%esp
		usz[tmp] = 0;
  8021ba:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  8021bd:	c7 04 85 60 40 80 00 	movl   $0x0,0x804060(,%eax,4)
  8021c4:	00 00 00 00 
			uremgap(cur);
			cur = prv;
		}
	}
	sys_free_user_mem(va, size);
	while(ULastGap != UMAXXING){
  8021c8:	a1 0c 40 80 00       	mov    0x80400c,%eax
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
  8021e8:	e8 82 f9 ff ff       	call   801b6f <uheap_init>
	if (size == 0) return NULL ;
  8021ed:	83 7d 0c 00          	cmpl   $0x0,0xc(%ebp)
  8021f1:	75 0a                	jne    8021fd <smalloc+0x21>
  8021f3:	b8 00 00 00 00       	mov    $0x0,%eax
  8021f8:	e9 87 00 00 00       	jmp    802284 <smalloc+0xa8>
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
  802229:	e8 4e fb ff ff       	call   801d7c <malloc>
  80222e:	83 c4 10             	add    $0x10,%esp
  802231:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  802234:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  802238:	75 07                	jne    802241 <smalloc+0x65>
  80223a:	b8 00 00 00 00       	mov    $0x0,%eax
  80223f:	eb 43                	jmp    802284 <smalloc+0xa8>
	int ret = sys_create_shared_object(sharedVarName, size, isWritable, va);
  802241:	0f b6 45 d4          	movzbl -0x2c(%ebp),%eax
  802245:	ff 75 e8             	pushl  -0x18(%ebp)
  802248:	50                   	push   %eax
  802249:	ff 75 0c             	pushl  0xc(%ebp)
  80224c:	ff 75 08             	pushl  0x8(%ebp)
  80224f:	e8 eb 02 00 00       	call   80253f <sys_create_shared_object>
  802254:	83 c4 10             	add    $0x10,%esp
  802257:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(ret == E_SHARED_MEM_EXISTS || ret == E_NO_SHARE || ret == E_NO_SHARE_HANDLE){
  80225a:	83 7d e4 f0          	cmpl   $0xfffffff0,-0x1c(%ebp)
  80225e:	74 0c                	je     80226c <smalloc+0x90>
  802260:	83 7d e4 f2          	cmpl   $0xfffffff2,-0x1c(%ebp)
  802264:	74 06                	je     80226c <smalloc+0x90>
  802266:	83 7d e4 f1          	cmpl   $0xfffffff1,-0x1c(%ebp)
  80226a:	75 15                	jne    802281 <smalloc+0xa5>
		free(va);
  80226c:	83 ec 0c             	sub    $0xc,%esp
  80226f:	ff 75 e8             	pushl  -0x18(%ebp)
  802272:	e8 4b fd ff ff       	call   801fc2 <free>
  802277:	83 c4 10             	add    $0x10,%esp
		return NULL;
  80227a:	b8 00 00 00 00       	mov    $0x0,%eax
  80227f:	eb 03                	jmp    802284 <smalloc+0xa8>
	}
	return va;
  802281:	8b 45 e8             	mov    -0x18(%ebp),%eax
}
  802284:	c9                   	leave  
  802285:	c3                   	ret    

00802286 <sget>:

//========================================
// [6] SHARE ON ALLOCATED SHARED VARIABLE:
//========================================
void* sget(int32 ownerEnvID, char *sharedVarName)
{
  802286:	55                   	push   %ebp
  802287:	89 e5                	mov    %esp,%ebp
  802289:	83 ec 28             	sub    $0x28,%esp
	//==============================================================
	//DON'T CHANGE THIS CODE========================================
	uheap_init();
  80228c:	e8 de f8 ff ff       	call   801b6f <uheap_init>
	//==============================================================
	int size = 0;
  802291:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
	int objID = sys_get_share_info(ownerEnvID, sharedVarName, &size);
  802298:	8b 45 08             	mov    0x8(%ebp),%eax
  80229b:	83 ec 04             	sub    $0x4,%esp
  80229e:	8d 55 e0             	lea    -0x20(%ebp),%edx
  8022a1:	52                   	push   %edx
  8022a2:	ff 75 0c             	pushl  0xc(%ebp)
  8022a5:	50                   	push   %eax
  8022a6:	e8 be 02 00 00       	call   802569 <sys_get_share_info>
  8022ab:	83 c4 10             	add    $0x10,%esp
  8022ae:	89 45 f4             	mov    %eax,-0xc(%ebp)
	if(objID == E_SHARED_MEM_NOT_EXISTS) return NULL;
  8022b1:	83 7d f4 ef          	cmpl   $0xffffffef,-0xc(%ebp)
  8022b5:	75 07                	jne    8022be <sget+0x38>
  8022b7:	b8 00 00 00 00       	mov    $0x0,%eax
  8022bc:	eb 6b                	jmp    802329 <sget+0xa3>
	size = ROUNDUP(size, PAGE_SIZE);
  8022be:	c7 45 f0 00 10 00 00 	movl   $0x1000,-0x10(%ebp)
  8022c5:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022c8:	89 c2                	mov    %eax,%edx
  8022ca:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8022cd:	01 d0                	add    %edx,%eax
  8022cf:	48                   	dec    %eax
  8022d0:	89 45 ec             	mov    %eax,-0x14(%ebp)
  8022d3:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022d6:	ba 00 00 00 00       	mov    $0x0,%edx
  8022db:	f7 75 f0             	divl   -0x10(%ebp)
  8022de:	8b 45 ec             	mov    -0x14(%ebp),%eax
  8022e1:	29 d0                	sub    %edx,%eax
  8022e3:	89 45 e0             	mov    %eax,-0x20(%ebp)
	void* va = malloc(size);
  8022e6:	8b 45 e0             	mov    -0x20(%ebp),%eax
  8022e9:	83 ec 0c             	sub    $0xc,%esp
  8022ec:	50                   	push   %eax
  8022ed:	e8 8a fa ff ff       	call   801d7c <malloc>
  8022f2:	83 c4 10             	add    $0x10,%esp
  8022f5:	89 45 e8             	mov    %eax,-0x18(%ebp)
	if(va == NULL) return NULL;
  8022f8:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8022fc:	75 07                	jne    802305 <sget+0x7f>
  8022fe:	b8 00 00 00 00       	mov    $0x0,%eax
  802303:	eb 24                	jmp    802329 <sget+0xa3>
	int ret = sys_get_shared_object(objID, va);
  802305:	83 ec 08             	sub    $0x8,%esp
  802308:	ff 75 e8             	pushl  -0x18(%ebp)
  80230b:	ff 75 f4             	pushl  -0xc(%ebp)
  80230e:	e8 74 02 00 00       	call   802587 <sys_get_shared_object>
  802313:	83 c4 10             	add    $0x10,%esp
  802316:	89 45 e4             	mov    %eax,-0x1c(%ebp)
	if(!ret) return va;
  802319:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  80231d:	75 05                	jne    802324 <sget+0x9e>
  80231f:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802322:	eb 05                	jmp    802329 <sget+0xa3>
	else return NULL;
  802324:	b8 00 00 00 00       	mov    $0x0,%eax
}
  802329:	c9                   	leave  
  80232a:	c3                   	ret    

0080232b <sfree>:
//==================================================================================//
//=================================
// FREE SHARED VARIABLE:
//=================================
void sfree(void* virtual_address)
{
  80232b:	55                   	push   %ebp
  80232c:	89 e5                	mov    %esp,%ebp
  80232e:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#4] EXIT #2 - [3] Free Shared Variables (sfree)
	//Your code is here
	//Comment the following line
	panic("sfree() is not implemented yet...!!");
  802331:	83 ec 04             	sub    $0x4,%esp
  802334:	68 a8 3b 80 00       	push   $0x803ba8
  802339:	68 0b 01 00 00       	push   $0x10b
  80233e:	68 cc 3b 80 00       	push   $0x803bcc
  802343:	e8 74 e6 ff ff       	call   8009bc <_panic>

00802348 <syscall>:

#include <inc/syscall.h>
#include <inc/lib.h>

inline uint32 syscall(uint32 num, uint32 a1, uint32 a2, uint32 a3, uint32 a4, uint32 a5)
{
  802348:	55                   	push   %ebp
  802349:	89 e5                	mov    %esp,%ebp
  80234b:	57                   	push   %edi
  80234c:	56                   	push   %esi
  80234d:	53                   	push   %ebx
  80234e:	83 ec 10             	sub    $0x10,%esp
	//
	// The last clause tells the assembler that this can
	// potentially change the condition codes and arbitrary
	// memory locations.

	asm volatile("int %1\n"
  802351:	8b 45 08             	mov    0x8(%ebp),%eax
  802354:	8b 55 0c             	mov    0xc(%ebp),%edx
  802357:	8b 4d 10             	mov    0x10(%ebp),%ecx
  80235a:	8b 5d 14             	mov    0x14(%ebp),%ebx
  80235d:	8b 7d 18             	mov    0x18(%ebp),%edi
  802360:	8b 75 1c             	mov    0x1c(%ebp),%esi
  802363:	cd 30                	int    $0x30
  802365:	89 45 f0             	mov    %eax,-0x10(%ebp)
		  "b" (a3),
		  "D" (a4),
		  "S" (a5)
		: "cc", "memory");

	return ret;
  802368:	8b 45 f0             	mov    -0x10(%ebp),%eax
}
  80236b:	83 c4 10             	add    $0x10,%esp
  80236e:	5b                   	pop    %ebx
  80236f:	5e                   	pop    %esi
  802370:	5f                   	pop    %edi
  802371:	5d                   	pop    %ebp
  802372:	c3                   	ret    

00802373 <sys_cputs>:

void
sys_cputs(const char *s, uint32 len, uint8 printProgName, int color)
{
  802373:	55                   	push   %ebp
  802374:	89 e5                	mov    %esp,%ebp
  802376:	83 ec 04             	sub    $0x4,%esp
  802379:	8b 45 10             	mov    0x10(%ebp),%eax
  80237c:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputs, (uint32) s, len, (uint32)printProgName, color, 0);
  80237f:	8b 4d 14             	mov    0x14(%ebp),%ecx
  802382:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802386:	8b 45 08             	mov    0x8(%ebp),%eax
  802389:	6a 00                	push   $0x0
  80238b:	51                   	push   %ecx
  80238c:	52                   	push   %edx
  80238d:	ff 75 0c             	pushl  0xc(%ebp)
  802390:	50                   	push   %eax
  802391:	6a 00                	push   $0x0
  802393:	e8 b0 ff ff ff       	call   802348 <syscall>
  802398:	83 c4 18             	add    $0x18,%esp
}
  80239b:	90                   	nop
  80239c:	c9                   	leave  
  80239d:	c3                   	ret    

0080239e <sys_cgetc>:

int
sys_cgetc(void)
{
  80239e:	55                   	push   %ebp
  80239f:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_cgetc, 0, 0, 0, 0, 0);
  8023a1:	6a 00                	push   $0x0
  8023a3:	6a 00                	push   $0x0
  8023a5:	6a 00                	push   $0x0
  8023a7:	6a 00                	push   $0x0
  8023a9:	6a 00                	push   $0x0
  8023ab:	6a 02                	push   $0x2
  8023ad:	e8 96 ff ff ff       	call   802348 <syscall>
  8023b2:	83 c4 18             	add    $0x18,%esp
}
  8023b5:	c9                   	leave  
  8023b6:	c3                   	ret    

008023b7 <sys_lock_cons>:

void sys_lock_cons(void)
{
  8023b7:	55                   	push   %ebp
  8023b8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_lock_cons, 0, 0, 0, 0, 0);
  8023ba:	6a 00                	push   $0x0
  8023bc:	6a 00                	push   $0x0
  8023be:	6a 00                	push   $0x0
  8023c0:	6a 00                	push   $0x0
  8023c2:	6a 00                	push   $0x0
  8023c4:	6a 03                	push   $0x3
  8023c6:	e8 7d ff ff ff       	call   802348 <syscall>
  8023cb:	83 c4 18             	add    $0x18,%esp
}
  8023ce:	90                   	nop
  8023cf:	c9                   	leave  
  8023d0:	c3                   	ret    

008023d1 <sys_unlock_cons>:
void sys_unlock_cons(void)
{
  8023d1:	55                   	push   %ebp
  8023d2:	89 e5                	mov    %esp,%ebp
	syscall(SYS_unlock_cons, 0, 0, 0, 0, 0);
  8023d4:	6a 00                	push   $0x0
  8023d6:	6a 00                	push   $0x0
  8023d8:	6a 00                	push   $0x0
  8023da:	6a 00                	push   $0x0
  8023dc:	6a 00                	push   $0x0
  8023de:	6a 04                	push   $0x4
  8023e0:	e8 63 ff ff ff       	call   802348 <syscall>
  8023e5:	83 c4 18             	add    $0x18,%esp
}
  8023e8:	90                   	nop
  8023e9:	c9                   	leave  
  8023ea:	c3                   	ret    

008023eb <__sys_allocate_page>:

int __sys_allocate_page(void *va, int perm)
{
  8023eb:	55                   	push   %ebp
  8023ec:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_allocate_page, (uint32) va, perm, 0 , 0, 0);
  8023ee:	8b 55 0c             	mov    0xc(%ebp),%edx
  8023f1:	8b 45 08             	mov    0x8(%ebp),%eax
  8023f4:	6a 00                	push   $0x0
  8023f6:	6a 00                	push   $0x0
  8023f8:	6a 00                	push   $0x0
  8023fa:	52                   	push   %edx
  8023fb:	50                   	push   %eax
  8023fc:	6a 08                	push   $0x8
  8023fe:	e8 45 ff ff ff       	call   802348 <syscall>
  802403:	83 c4 18             	add    $0x18,%esp
}
  802406:	c9                   	leave  
  802407:	c3                   	ret    

00802408 <__sys_map_frame>:

int __sys_map_frame(int32 srcenv, void *srcva, int32 dstenv, void *dstva, int perm)
{
  802408:	55                   	push   %ebp
  802409:	89 e5                	mov    %esp,%ebp
  80240b:	56                   	push   %esi
  80240c:	53                   	push   %ebx
	return syscall(SYS_map_frame, srcenv, (uint32) srcva, dstenv, (uint32) dstva, perm);
  80240d:	8b 75 18             	mov    0x18(%ebp),%esi
  802410:	8b 5d 14             	mov    0x14(%ebp),%ebx
  802413:	8b 4d 10             	mov    0x10(%ebp),%ecx
  802416:	8b 55 0c             	mov    0xc(%ebp),%edx
  802419:	8b 45 08             	mov    0x8(%ebp),%eax
  80241c:	56                   	push   %esi
  80241d:	53                   	push   %ebx
  80241e:	51                   	push   %ecx
  80241f:	52                   	push   %edx
  802420:	50                   	push   %eax
  802421:	6a 09                	push   $0x9
  802423:	e8 20 ff ff ff       	call   802348 <syscall>
  802428:	83 c4 18             	add    $0x18,%esp
}
  80242b:	8d 65 f8             	lea    -0x8(%ebp),%esp
  80242e:	5b                   	pop    %ebx
  80242f:	5e                   	pop    %esi
  802430:	5d                   	pop    %ebp
  802431:	c3                   	ret    

00802432 <__sys_unmap_frame>:

int __sys_unmap_frame(uint32 va)
{
  802432:	55                   	push   %ebp
  802433:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_unmap_frame, va, 0, 0, 0, 0);
  802435:	6a 00                	push   $0x0
  802437:	6a 00                	push   $0x0
  802439:	6a 00                	push   $0x0
  80243b:	6a 00                	push   $0x0
  80243d:	ff 75 08             	pushl  0x8(%ebp)
  802440:	6a 0a                	push   $0xa
  802442:	e8 01 ff ff ff       	call   802348 <syscall>
  802447:	83 c4 18             	add    $0x18,%esp
}
  80244a:	c9                   	leave  
  80244b:	c3                   	ret    

0080244c <sys_calculate_required_frames>:

uint32 sys_calculate_required_frames(uint32 start_virtual_address, uint32 size)
{
  80244c:	55                   	push   %ebp
  80244d:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_req_frames, start_virtual_address, (uint32) size, 0, 0, 0);
  80244f:	6a 00                	push   $0x0
  802451:	6a 00                	push   $0x0
  802453:	6a 00                	push   $0x0
  802455:	ff 75 0c             	pushl  0xc(%ebp)
  802458:	ff 75 08             	pushl  0x8(%ebp)
  80245b:	6a 0b                	push   $0xb
  80245d:	e8 e6 fe ff ff       	call   802348 <syscall>
  802462:	83 c4 18             	add    $0x18,%esp
}
  802465:	c9                   	leave  
  802466:	c3                   	ret    

00802467 <sys_calculate_free_frames>:

uint32 sys_calculate_free_frames()
{
  802467:	55                   	push   %ebp
  802468:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_free_frames, 0, 0, 0, 0, 0);
  80246a:	6a 00                	push   $0x0
  80246c:	6a 00                	push   $0x0
  80246e:	6a 00                	push   $0x0
  802470:	6a 00                	push   $0x0
  802472:	6a 00                	push   $0x0
  802474:	6a 0c                	push   $0xc
  802476:	e8 cd fe ff ff       	call   802348 <syscall>
  80247b:	83 c4 18             	add    $0x18,%esp
}
  80247e:	c9                   	leave  
  80247f:	c3                   	ret    

00802480 <sys_calculate_modified_frames>:
uint32 sys_calculate_modified_frames()
{
  802480:	55                   	push   %ebp
  802481:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_modified_frames, 0, 0, 0, 0, 0);
  802483:	6a 00                	push   $0x0
  802485:	6a 00                	push   $0x0
  802487:	6a 00                	push   $0x0
  802489:	6a 00                	push   $0x0
  80248b:	6a 00                	push   $0x0
  80248d:	6a 0d                	push   $0xd
  80248f:	e8 b4 fe ff ff       	call   802348 <syscall>
  802494:	83 c4 18             	add    $0x18,%esp
}
  802497:	c9                   	leave  
  802498:	c3                   	ret    

00802499 <sys_calculate_notmod_frames>:

uint32 sys_calculate_notmod_frames()
{
  802499:	55                   	push   %ebp
  80249a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calc_notmod_frames, 0, 0, 0, 0, 0);
  80249c:	6a 00                	push   $0x0
  80249e:	6a 00                	push   $0x0
  8024a0:	6a 00                	push   $0x0
  8024a2:	6a 00                	push   $0x0
  8024a4:	6a 00                	push   $0x0
  8024a6:	6a 0e                	push   $0xe
  8024a8:	e8 9b fe ff ff       	call   802348 <syscall>
  8024ad:	83 c4 18             	add    $0x18,%esp
}
  8024b0:	c9                   	leave  
  8024b1:	c3                   	ret    

008024b2 <sys_pf_calculate_allocated_pages>:

int sys_pf_calculate_allocated_pages()
{
  8024b2:	55                   	push   %ebp
  8024b3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_pf_calc_allocated_pages, 0,0,0,0,0);
  8024b5:	6a 00                	push   $0x0
  8024b7:	6a 00                	push   $0x0
  8024b9:	6a 00                	push   $0x0
  8024bb:	6a 00                	push   $0x0
  8024bd:	6a 00                	push   $0x0
  8024bf:	6a 0f                	push   $0xf
  8024c1:	e8 82 fe ff ff       	call   802348 <syscall>
  8024c6:	83 c4 18             	add    $0x18,%esp
}
  8024c9:	c9                   	leave  
  8024ca:	c3                   	ret    

008024cb <sys_calculate_pages_tobe_removed_ready_exit>:

int sys_calculate_pages_tobe_removed_ready_exit(uint32 WS_or_MEMORY_flag)
{
  8024cb:	55                   	push   %ebp
  8024cc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_calculate_pages_tobe_removed_ready_exit, WS_or_MEMORY_flag,0,0,0,0);
  8024ce:	6a 00                	push   $0x0
  8024d0:	6a 00                	push   $0x0
  8024d2:	6a 00                	push   $0x0
  8024d4:	6a 00                	push   $0x0
  8024d6:	ff 75 08             	pushl  0x8(%ebp)
  8024d9:	6a 10                	push   $0x10
  8024db:	e8 68 fe ff ff       	call   802348 <syscall>
  8024e0:	83 c4 18             	add    $0x18,%esp
}
  8024e3:	c9                   	leave  
  8024e4:	c3                   	ret    

008024e5 <sys_scarce_memory>:

void sys_scarce_memory()
{
  8024e5:	55                   	push   %ebp
  8024e6:	89 e5                	mov    %esp,%ebp
	syscall(SYS_scarce_memory,0,0,0,0,0);
  8024e8:	6a 00                	push   $0x0
  8024ea:	6a 00                	push   $0x0
  8024ec:	6a 00                	push   $0x0
  8024ee:	6a 00                	push   $0x0
  8024f0:	6a 00                	push   $0x0
  8024f2:	6a 11                	push   $0x11
  8024f4:	e8 4f fe ff ff       	call   802348 <syscall>
  8024f9:	83 c4 18             	add    $0x18,%esp
}
  8024fc:	90                   	nop
  8024fd:	c9                   	leave  
  8024fe:	c3                   	ret    

008024ff <sys_cputc>:

void
sys_cputc(const char c)
{
  8024ff:	55                   	push   %ebp
  802500:	89 e5                	mov    %esp,%ebp
  802502:	83 ec 04             	sub    $0x4,%esp
  802505:	8b 45 08             	mov    0x8(%ebp),%eax
  802508:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_cputc, (uint32) c, 0, 0, 0, 0);
  80250b:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  80250f:	6a 00                	push   $0x0
  802511:	6a 00                	push   $0x0
  802513:	6a 00                	push   $0x0
  802515:	6a 00                	push   $0x0
  802517:	50                   	push   %eax
  802518:	6a 01                	push   $0x1
  80251a:	e8 29 fe ff ff       	call   802348 <syscall>
  80251f:	83 c4 18             	add    $0x18,%esp
}
  802522:	90                   	nop
  802523:	c9                   	leave  
  802524:	c3                   	ret    

00802525 <sys_clear_ffl>:


//NEW'12: BONUS2 Testing
void
sys_clear_ffl()
{
  802525:	55                   	push   %ebp
  802526:	89 e5                	mov    %esp,%ebp
	syscall(SYS_clearFFL,0, 0, 0, 0, 0);
  802528:	6a 00                	push   $0x0
  80252a:	6a 00                	push   $0x0
  80252c:	6a 00                	push   $0x0
  80252e:	6a 00                	push   $0x0
  802530:	6a 00                	push   $0x0
  802532:	6a 14                	push   $0x14
  802534:	e8 0f fe ff ff       	call   802348 <syscall>
  802539:	83 c4 18             	add    $0x18,%esp
}
  80253c:	90                   	nop
  80253d:	c9                   	leave  
  80253e:	c3                   	ret    

0080253f <sys_create_shared_object>:

int sys_create_shared_object(char* shareName, uint32 size, uint8 isWritable, void* startVA)
{
  80253f:	55                   	push   %ebp
  802540:	89 e5                	mov    %esp,%ebp
  802542:	83 ec 04             	sub    $0x4,%esp
  802545:	8b 45 10             	mov    0x10(%ebp),%eax
  802548:	88 45 fc             	mov    %al,-0x4(%ebp)
	return  syscall(SYS_create_shared_object,(uint32)shareName, (uint32)size, isWritable, (uint32)startVA,  0);
  80254b:	8b 4d 14             	mov    0x14(%ebp),%ecx
  80254e:	0f b6 55 fc          	movzbl -0x4(%ebp),%edx
  802552:	8b 45 08             	mov    0x8(%ebp),%eax
  802555:	6a 00                	push   $0x0
  802557:	51                   	push   %ecx
  802558:	52                   	push   %edx
  802559:	ff 75 0c             	pushl  0xc(%ebp)
  80255c:	50                   	push   %eax
  80255d:	6a 15                	push   $0x15
  80255f:	e8 e4 fd ff ff       	call   802348 <syscall>
  802564:	83 c4 18             	add    $0x18,%esp
}
  802567:	c9                   	leave  
  802568:	c3                   	ret    

00802569 <sys_get_share_info>:

int sys_get_share_info(uint32 ownerID, char* shareName, int *size)
{
  802569:	55                   	push   %ebp
  80256a:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_share_info, ownerID, (uint32)shareName,(uint32)size, 0, 0);
  80256c:	8b 55 10             	mov    0x10(%ebp),%edx
  80256f:	8b 45 0c             	mov    0xc(%ebp),%eax
  802572:	6a 00                	push   $0x0
  802574:	6a 00                	push   $0x0
  802576:	52                   	push   %edx
  802577:	50                   	push   %eax
  802578:	ff 75 08             	pushl  0x8(%ebp)
  80257b:	6a 16                	push   $0x16
  80257d:	e8 c6 fd ff ff       	call   802348 <syscall>
  802582:	83 c4 18             	add    $0x18,%esp
}
  802585:	c9                   	leave  
  802586:	c3                   	ret    

00802587 <sys_get_shared_object>:

int sys_get_shared_object(int shareID, void* startVA)
{
  802587:	55                   	push   %ebp
  802588:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  80258a:	8b 55 0c             	mov    0xc(%ebp),%edx
  80258d:	8b 45 08             	mov    0x8(%ebp),%eax
  802590:	6a 00                	push   $0x0
  802592:	6a 00                	push   $0x0
  802594:	6a 00                	push   $0x0
  802596:	52                   	push   %edx
  802597:	50                   	push   %eax
  802598:	6a 17                	push   $0x17
  80259a:	e8 a9 fd ff ff       	call   802348 <syscall>
  80259f:	83 c4 18             	add    $0x18,%esp
}
  8025a2:	c9                   	leave  
  8025a3:	c3                   	ret    

008025a4 <sys_delete_shared_object>:

int sys_delete_shared_object(int shareID, void *startVA)
{
  8025a4:	55                   	push   %ebp
  8025a5:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_free_shared_object,(uint32) shareID, (uint32)startVA, 0, 0, 0);
  8025a7:	8b 55 0c             	mov    0xc(%ebp),%edx
  8025aa:	8b 45 08             	mov    0x8(%ebp),%eax
  8025ad:	6a 00                	push   $0x0
  8025af:	6a 00                	push   $0x0
  8025b1:	6a 00                	push   $0x0
  8025b3:	52                   	push   %edx
  8025b4:	50                   	push   %eax
  8025b5:	6a 18                	push   $0x18
  8025b7:	e8 8c fd ff ff       	call   802348 <syscall>
  8025bc:	83 c4 18             	add    $0x18,%esp
}
  8025bf:	c9                   	leave  
  8025c0:	c3                   	ret    

008025c1 <sys_create_env>:

int sys_create_env(char* programName, unsigned int page_WS_size,unsigned int LRU_second_list_size,unsigned int percent_WS_pages_to_remove)
{
  8025c1:	55                   	push   %ebp
  8025c2:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_create_env,(uint32)programName, (uint32)page_WS_size,(uint32)LRU_second_list_size, (uint32)percent_WS_pages_to_remove, 0);
  8025c4:	8b 45 08             	mov    0x8(%ebp),%eax
  8025c7:	6a 00                	push   $0x0
  8025c9:	ff 75 14             	pushl  0x14(%ebp)
  8025cc:	ff 75 10             	pushl  0x10(%ebp)
  8025cf:	ff 75 0c             	pushl  0xc(%ebp)
  8025d2:	50                   	push   %eax
  8025d3:	6a 19                	push   $0x19
  8025d5:	e8 6e fd ff ff       	call   802348 <syscall>
  8025da:	83 c4 18             	add    $0x18,%esp
}
  8025dd:	c9                   	leave  
  8025de:	c3                   	ret    

008025df <sys_run_env>:

void sys_run_env(int32 envId)
{
  8025df:	55                   	push   %ebp
  8025e0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_run_env, (int32)envId, 0, 0, 0, 0);
  8025e2:	8b 45 08             	mov    0x8(%ebp),%eax
  8025e5:	6a 00                	push   $0x0
  8025e7:	6a 00                	push   $0x0
  8025e9:	6a 00                	push   $0x0
  8025eb:	6a 00                	push   $0x0
  8025ed:	50                   	push   %eax
  8025ee:	6a 1a                	push   $0x1a
  8025f0:	e8 53 fd ff ff       	call   802348 <syscall>
  8025f5:	83 c4 18             	add    $0x18,%esp
}
  8025f8:	90                   	nop
  8025f9:	c9                   	leave  
  8025fa:	c3                   	ret    

008025fb <sys_destroy_env>:

int sys_destroy_env(int32  envid)
{
  8025fb:	55                   	push   %ebp
  8025fc:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_destroy_env, envid, 0, 0, 0, 0);
  8025fe:	8b 45 08             	mov    0x8(%ebp),%eax
  802601:	6a 00                	push   $0x0
  802603:	6a 00                	push   $0x0
  802605:	6a 00                	push   $0x0
  802607:	6a 00                	push   $0x0
  802609:	50                   	push   %eax
  80260a:	6a 1b                	push   $0x1b
  80260c:	e8 37 fd ff ff       	call   802348 <syscall>
  802611:	83 c4 18             	add    $0x18,%esp
}
  802614:	c9                   	leave  
  802615:	c3                   	ret    

00802616 <sys_getenvid>:

int32 sys_getenvid(void)
{
  802616:	55                   	push   %ebp
  802617:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvid, 0, 0, 0, 0, 0);
  802619:	6a 00                	push   $0x0
  80261b:	6a 00                	push   $0x0
  80261d:	6a 00                	push   $0x0
  80261f:	6a 00                	push   $0x0
  802621:	6a 00                	push   $0x0
  802623:	6a 05                	push   $0x5
  802625:	e8 1e fd ff ff       	call   802348 <syscall>
  80262a:	83 c4 18             	add    $0x18,%esp
}
  80262d:	c9                   	leave  
  80262e:	c3                   	ret    

0080262f <sys_getenvindex>:

//2017
int32 sys_getenvindex(void)
{
  80262f:	55                   	push   %ebp
  802630:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getenvindex, 0, 0, 0, 0, 0);
  802632:	6a 00                	push   $0x0
  802634:	6a 00                	push   $0x0
  802636:	6a 00                	push   $0x0
  802638:	6a 00                	push   $0x0
  80263a:	6a 00                	push   $0x0
  80263c:	6a 06                	push   $0x6
  80263e:	e8 05 fd ff ff       	call   802348 <syscall>
  802643:	83 c4 18             	add    $0x18,%esp
}
  802646:	c9                   	leave  
  802647:	c3                   	ret    

00802648 <sys_getparentenvid>:

int32 sys_getparentenvid(void)
{
  802648:	55                   	push   %ebp
  802649:	89 e5                	mov    %esp,%ebp
	 return syscall(SYS_getparentenvid, 0, 0, 0, 0, 0);
  80264b:	6a 00                	push   $0x0
  80264d:	6a 00                	push   $0x0
  80264f:	6a 00                	push   $0x0
  802651:	6a 00                	push   $0x0
  802653:	6a 00                	push   $0x0
  802655:	6a 07                	push   $0x7
  802657:	e8 ec fc ff ff       	call   802348 <syscall>
  80265c:	83 c4 18             	add    $0x18,%esp
}
  80265f:	c9                   	leave  
  802660:	c3                   	ret    

00802661 <sys_exit_env>:


void sys_exit_env(void)
{
  802661:	55                   	push   %ebp
  802662:	89 e5                	mov    %esp,%ebp
	syscall(SYS_exit_env, 0, 0, 0, 0, 0);
  802664:	6a 00                	push   $0x0
  802666:	6a 00                	push   $0x0
  802668:	6a 00                	push   $0x0
  80266a:	6a 00                	push   $0x0
  80266c:	6a 00                	push   $0x0
  80266e:	6a 1c                	push   $0x1c
  802670:	e8 d3 fc ff ff       	call   802348 <syscall>
  802675:	83 c4 18             	add    $0x18,%esp
}
  802678:	90                   	nop
  802679:	c9                   	leave  
  80267a:	c3                   	ret    

0080267b <sys_move_user_mem>:

// 2014
void sys_move_user_mem(uint32 src_virtual_address, uint32 dst_virtual_address, uint32 size)
{
  80267b:	55                   	push   %ebp
  80267c:	89 e5                	mov    %esp,%ebp
	syscall(SYS_move_user_mem, src_virtual_address, dst_virtual_address, size, 0, 0);
  80267e:	6a 00                	push   $0x0
  802680:	6a 00                	push   $0x0
  802682:	ff 75 10             	pushl  0x10(%ebp)
  802685:	ff 75 0c             	pushl  0xc(%ebp)
  802688:	ff 75 08             	pushl  0x8(%ebp)
  80268b:	6a 13                	push   $0x13
  80268d:	e8 b6 fc ff ff       	call   802348 <syscall>
  802692:	83 c4 18             	add    $0x18,%esp
	return ;
  802695:	90                   	nop
}
  802696:	c9                   	leave  
  802697:	c3                   	ret    

00802698 <sys_rcr2>:
uint32 sys_rcr2()
{
  802698:	55                   	push   %ebp
  802699:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_rcr2, 0, 0, 0, 0, 0);
  80269b:	6a 00                	push   $0x0
  80269d:	6a 00                	push   $0x0
  80269f:	6a 00                	push   $0x0
  8026a1:	6a 00                	push   $0x0
  8026a3:	6a 00                	push   $0x0
  8026a5:	6a 1e                	push   $0x1e
  8026a7:	e8 9c fc ff ff       	call   802348 <syscall>
  8026ac:	83 c4 18             	add    $0x18,%esp
}
  8026af:	c9                   	leave  
  8026b0:	c3                   	ret    

008026b1 <sys_bypassPageFault>:

void sys_bypassPageFault(uint8 instrLength)
{
  8026b1:	55                   	push   %ebp
  8026b2:	89 e5                	mov    %esp,%ebp
  8026b4:	83 ec 04             	sub    $0x4,%esp
  8026b7:	8b 45 08             	mov    0x8(%ebp),%eax
  8026ba:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_bypassPageFault, instrLength, 0, 0, 0, 0);
  8026bd:	0f b6 45 fc          	movzbl -0x4(%ebp),%eax
  8026c1:	6a 00                	push   $0x0
  8026c3:	6a 00                	push   $0x0
  8026c5:	6a 00                	push   $0x0
  8026c7:	6a 00                	push   $0x0
  8026c9:	50                   	push   %eax
  8026ca:	6a 1f                	push   $0x1f
  8026cc:	e8 77 fc ff ff       	call   802348 <syscall>
  8026d1:	83 c4 18             	add    $0x18,%esp
	return ;
  8026d4:	90                   	nop
}
  8026d5:	c9                   	leave  
  8026d6:	c3                   	ret    

008026d7 <rsttst>:
void rsttst()
{
  8026d7:	55                   	push   %ebp
  8026d8:	89 e5                	mov    %esp,%ebp
	syscall(SYS_rsttst, 0, 0, 0, 0, 0);
  8026da:	6a 00                	push   $0x0
  8026dc:	6a 00                	push   $0x0
  8026de:	6a 00                	push   $0x0
  8026e0:	6a 00                	push   $0x0
  8026e2:	6a 00                	push   $0x0
  8026e4:	6a 21                	push   $0x21
  8026e6:	e8 5d fc ff ff       	call   802348 <syscall>
  8026eb:	83 c4 18             	add    $0x18,%esp
	return ;
  8026ee:	90                   	nop
}
  8026ef:	c9                   	leave  
  8026f0:	c3                   	ret    

008026f1 <tst>:
void tst(uint32 n, uint32 v1, uint32 v2, char c, int inv)
{
  8026f1:	55                   	push   %ebp
  8026f2:	89 e5                	mov    %esp,%ebp
  8026f4:	83 ec 04             	sub    $0x4,%esp
  8026f7:	8b 45 14             	mov    0x14(%ebp),%eax
  8026fa:	88 45 fc             	mov    %al,-0x4(%ebp)
	syscall(SYS_testNum, n, v1, v2, c, inv);
  8026fd:	8b 55 18             	mov    0x18(%ebp),%edx
  802700:	0f be 45 fc          	movsbl -0x4(%ebp),%eax
  802704:	52                   	push   %edx
  802705:	50                   	push   %eax
  802706:	ff 75 10             	pushl  0x10(%ebp)
  802709:	ff 75 0c             	pushl  0xc(%ebp)
  80270c:	ff 75 08             	pushl  0x8(%ebp)
  80270f:	6a 20                	push   $0x20
  802711:	e8 32 fc ff ff       	call   802348 <syscall>
  802716:	83 c4 18             	add    $0x18,%esp
	return ;
  802719:	90                   	nop
}
  80271a:	c9                   	leave  
  80271b:	c3                   	ret    

0080271c <chktst>:
void chktst(uint32 n)
{
  80271c:	55                   	push   %ebp
  80271d:	89 e5                	mov    %esp,%ebp
	syscall(SYS_chktst, n, 0, 0, 0, 0);
  80271f:	6a 00                	push   $0x0
  802721:	6a 00                	push   $0x0
  802723:	6a 00                	push   $0x0
  802725:	6a 00                	push   $0x0
  802727:	ff 75 08             	pushl  0x8(%ebp)
  80272a:	6a 22                	push   $0x22
  80272c:	e8 17 fc ff ff       	call   802348 <syscall>
  802731:	83 c4 18             	add    $0x18,%esp
	return ;
  802734:	90                   	nop
}
  802735:	c9                   	leave  
  802736:	c3                   	ret    

00802737 <inctst>:

void inctst()
{
  802737:	55                   	push   %ebp
  802738:	89 e5                	mov    %esp,%ebp
	syscall(SYS_inctst, 0, 0, 0, 0, 0);
  80273a:	6a 00                	push   $0x0
  80273c:	6a 00                	push   $0x0
  80273e:	6a 00                	push   $0x0
  802740:	6a 00                	push   $0x0
  802742:	6a 00                	push   $0x0
  802744:	6a 23                	push   $0x23
  802746:	e8 fd fb ff ff       	call   802348 <syscall>
  80274b:	83 c4 18             	add    $0x18,%esp
	return ;
  80274e:	90                   	nop
}
  80274f:	c9                   	leave  
  802750:	c3                   	ret    

00802751 <gettst>:
uint32 gettst()
{
  802751:	55                   	push   %ebp
  802752:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_gettst, 0, 0, 0, 0, 0);
  802754:	6a 00                	push   $0x0
  802756:	6a 00                	push   $0x0
  802758:	6a 00                	push   $0x0
  80275a:	6a 00                	push   $0x0
  80275c:	6a 00                	push   $0x0
  80275e:	6a 24                	push   $0x24
  802760:	e8 e3 fb ff ff       	call   802348 <syscall>
  802765:	83 c4 18             	add    $0x18,%esp
}
  802768:	c9                   	leave  
  802769:	c3                   	ret    

0080276a <sys_get_uheap_strategy>:

/*2025*/
uint32 sys_get_uheap_strategy()
{
  80276a:	55                   	push   %ebp
  80276b:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = syscall(SYS_get_heap_strategy, 0, 0, 0, 0, 0);
  80276d:	6a 00                	push   $0x0
  80276f:	6a 00                	push   $0x0
  802771:	6a 00                	push   $0x0
  802773:	6a 00                	push   $0x0
  802775:	6a 00                	push   $0x0
  802777:	6a 25                	push   $0x25
  802779:	e8 ca fb ff ff       	call   802348 <syscall>
  80277e:	83 c4 18             	add    $0x18,%esp
  802781:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	return uheapPlaceStrategy ;
  802786:	a1 b8 40 98 00       	mov    0x9840b8,%eax
}
  80278b:	c9                   	leave  
  80278c:	c3                   	ret    

0080278d <sys_set_uheap_strategy>:

void sys_set_uheap_strategy(uint32 heapStrategy)
{
  80278d:	55                   	push   %ebp
  80278e:	89 e5                	mov    %esp,%ebp
	uheapPlaceStrategy = heapStrategy;
  802790:	8b 45 08             	mov    0x8(%ebp),%eax
  802793:	a3 b8 40 98 00       	mov    %eax,0x9840b8
	syscall(SYS_set_heap_strategy, heapStrategy, 0, 0, 0, 0);
  802798:	6a 00                	push   $0x0
  80279a:	6a 00                	push   $0x0
  80279c:	6a 00                	push   $0x0
  80279e:	6a 00                	push   $0x0
  8027a0:	ff 75 08             	pushl  0x8(%ebp)
  8027a3:	6a 26                	push   $0x26
  8027a5:	e8 9e fb ff ff       	call   802348 <syscall>
  8027aa:	83 c4 18             	add    $0x18,%esp
	return ;
  8027ad:	90                   	nop
}
  8027ae:	c9                   	leave  
  8027af:	c3                   	ret    

008027b0 <sys_check_LRU_lists>:

//2020
int sys_check_LRU_lists(uint32* active_list_content, uint32* second_list_content, int actual_active_list_size, int actual_second_list_size)
{
  8027b0:	55                   	push   %ebp
  8027b1:	89 e5                	mov    %esp,%ebp
  8027b3:	53                   	push   %ebx
	return syscall(SYS_check_LRU_lists, (uint32)active_list_content, (uint32)second_list_content, (uint32)actual_active_list_size, (uint32)actual_second_list_size, 0);
  8027b4:	8b 5d 14             	mov    0x14(%ebp),%ebx
  8027b7:	8b 4d 10             	mov    0x10(%ebp),%ecx
  8027ba:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027bd:	8b 45 08             	mov    0x8(%ebp),%eax
  8027c0:	6a 00                	push   $0x0
  8027c2:	53                   	push   %ebx
  8027c3:	51                   	push   %ecx
  8027c4:	52                   	push   %edx
  8027c5:	50                   	push   %eax
  8027c6:	6a 27                	push   $0x27
  8027c8:	e8 7b fb ff ff       	call   802348 <syscall>
  8027cd:	83 c4 18             	add    $0x18,%esp
}
  8027d0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
  8027d3:	c9                   	leave  
  8027d4:	c3                   	ret    

008027d5 <sys_check_LRU_lists_free>:

int sys_check_LRU_lists_free(uint32* list_content, int list_size)
{
  8027d5:	55                   	push   %ebp
  8027d6:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_LRU_lists_free, (uint32)list_content, (uint32)list_size , 0, 0, 0);
  8027d8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027db:	8b 45 08             	mov    0x8(%ebp),%eax
  8027de:	6a 00                	push   $0x0
  8027e0:	6a 00                	push   $0x0
  8027e2:	6a 00                	push   $0x0
  8027e4:	52                   	push   %edx
  8027e5:	50                   	push   %eax
  8027e6:	6a 28                	push   $0x28
  8027e8:	e8 5b fb ff ff       	call   802348 <syscall>
  8027ed:	83 c4 18             	add    $0x18,%esp
}
  8027f0:	c9                   	leave  
  8027f1:	c3                   	ret    

008027f2 <sys_check_WS_list>:

int sys_check_WS_list(uint32* WS_list_content, int actual_WS_list_size, uint32 last_WS_element_content, bool chk_in_order)
{
  8027f2:	55                   	push   %ebp
  8027f3:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_check_WS_list, (uint32)WS_list_content, (uint32)actual_WS_list_size , last_WS_element_content, (uint32)chk_in_order, 0);
  8027f5:	8b 4d 14             	mov    0x14(%ebp),%ecx
  8027f8:	8b 55 0c             	mov    0xc(%ebp),%edx
  8027fb:	8b 45 08             	mov    0x8(%ebp),%eax
  8027fe:	6a 00                	push   $0x0
  802800:	51                   	push   %ecx
  802801:	ff 75 10             	pushl  0x10(%ebp)
  802804:	52                   	push   %edx
  802805:	50                   	push   %eax
  802806:	6a 29                	push   $0x29
  802808:	e8 3b fb ff ff       	call   802348 <syscall>
  80280d:	83 c4 18             	add    $0x18,%esp
}
  802810:	c9                   	leave  
  802811:	c3                   	ret    

00802812 <sys_allocate_chunk>:
void sys_allocate_chunk(uint32 virtual_address, uint32 size, uint32 perms)
{
  802812:	55                   	push   %ebp
  802813:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_chunk_in_mem, virtual_address, size, perms, 0, 0);
  802815:	6a 00                	push   $0x0
  802817:	6a 00                	push   $0x0
  802819:	ff 75 10             	pushl  0x10(%ebp)
  80281c:	ff 75 0c             	pushl  0xc(%ebp)
  80281f:	ff 75 08             	pushl  0x8(%ebp)
  802822:	6a 12                	push   $0x12
  802824:	e8 1f fb ff ff       	call   802348 <syscall>
  802829:	83 c4 18             	add    $0x18,%esp
	return ;
  80282c:	90                   	nop
}
  80282d:	c9                   	leave  
  80282e:	c3                   	ret    

0080282f <sys_utilities>:
void sys_utilities(char* utilityName, int value)
{
  80282f:	55                   	push   %ebp
  802830:	89 e5                	mov    %esp,%ebp
	syscall(SYS_utilities, (uint32)utilityName, value, 0, 0, 0);
  802832:	8b 55 0c             	mov    0xc(%ebp),%edx
  802835:	8b 45 08             	mov    0x8(%ebp),%eax
  802838:	6a 00                	push   $0x0
  80283a:	6a 00                	push   $0x0
  80283c:	6a 00                	push   $0x0
  80283e:	52                   	push   %edx
  80283f:	50                   	push   %eax
  802840:	6a 2a                	push   $0x2a
  802842:	e8 01 fb ff ff       	call   802348 <syscall>
  802847:	83 c4 18             	add    $0x18,%esp
	return;
  80284a:	90                   	nop
}
  80284b:	c9                   	leave  
  80284c:	c3                   	ret    

0080284d <sys_get_optimal_num_faults>:
/*2025*/
int sys_get_optimal_num_faults()
{
  80284d:	55                   	push   %ebp
  80284e:	89 e5                	mov    %esp,%ebp
	return syscall(SYS_get_optimal_num_faults, 0, 0, 0, 0, 0);
  802850:	6a 00                	push   $0x0
  802852:	6a 00                	push   $0x0
  802854:	6a 00                	push   $0x0
  802856:	6a 00                	push   $0x0
  802858:	6a 00                	push   $0x0
  80285a:	6a 2b                	push   $0x2b
  80285c:	e8 e7 fa ff ff       	call   802348 <syscall>
  802861:	83 c4 18             	add    $0x18,%esp
}
  802864:	c9                   	leave  
  802865:	c3                   	ret    

00802866 <sys_sbrk>:

void* sys_sbrk(int numOfPages)
{
  802866:	55                   	push   %ebp
  802867:	89 e5                	mov    %esp,%ebp
  802869:	83 ec 08             	sub    $0x8,%esp
	panic("not implemented");
  80286c:	83 ec 04             	sub    $0x4,%esp
  80286f:	68 d8 3b 80 00       	push   $0x803bd8
  802874:	68 0a 01 00 00       	push   $0x10a
  802879:	68 e8 3b 80 00       	push   $0x803be8
  80287e:	e8 39 e1 ff ff       	call   8009bc <_panic>

00802883 <sys_free_user_mem>:
}

void sys_free_user_mem(uint32 virtual_address, uint32 size)
{
  802883:	55                   	push   %ebp
  802884:	89 e5                	mov    %esp,%ebp
	syscall(SYS_free_user_mem, virtual_address, size, 0, 0, 0);
  802886:	6a 00                	push   $0x0
  802888:	6a 00                	push   $0x0
  80288a:	6a 00                	push   $0x0
  80288c:	ff 75 0c             	pushl  0xc(%ebp)
  80288f:	ff 75 08             	pushl  0x8(%ebp)
  802892:	6a 33                	push   $0x33
  802894:	e8 af fa ff ff       	call   802348 <syscall>
  802899:	83 c4 18             	add    $0x18,%esp
	return;
  80289c:	90                   	nop
}
  80289d:	c9                   	leave  
  80289e:	c3                   	ret    

0080289f <sys_allocate_user_mem>:

void sys_allocate_user_mem(uint32 virtual_address, uint32 size)
{
  80289f:	55                   	push   %ebp
  8028a0:	89 e5                	mov    %esp,%ebp
	syscall(SYS_allocate_user_mem, virtual_address, size, 0, 0, 0);
  8028a2:	6a 00                	push   $0x0
  8028a4:	6a 00                	push   $0x0
  8028a6:	6a 00                	push   $0x0
  8028a8:	ff 75 0c             	pushl  0xc(%ebp)
  8028ab:	ff 75 08             	pushl  0x8(%ebp)
  8028ae:	6a 34                	push   $0x34
  8028b0:	e8 93 fa ff ff       	call   802348 <syscall>
  8028b5:	83 c4 18             	add    $0x18,%esp
	return ;
  8028b8:	90                   	nop
}
  8028b9:	c9                   	leave  
  8028ba:	c3                   	ret    

008028bb <buddy_init>:
//TODO: [PROJECT'26.GM#1] DYNAMIC ALLOCATOR - [0] GIVEN FUNCTIONS
//==================================
// [1] INITIALIZE BUDDY FREE LISTS:
//==================================
void buddy_init()
{
  8028bb:	55                   	push   %ebp
  8028bc:	89 e5                	mov    %esp,%ebp
  8028be:	83 ec 10             	sub    $0x10,%esp
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028c1:	c7 45 fc 04 00 00 00 	movl   $0x4,-0x4(%ebp)
  8028c8:	eb 36                	jmp    802900 <buddy_init+0x45>
	{
		LIST_INIT(&(freeBlockLists[l]));
  8028ca:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028cd:	c1 e0 04             	shl    $0x4,%eax
  8028d0:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  8028d5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028db:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028de:	c1 e0 04             	shl    $0x4,%eax
  8028e1:	05 e4 40 a0 00       	add    $0xa040e4,%eax
  8028e6:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
  8028ec:	8b 45 fc             	mov    -0x4(%ebp),%eax
  8028ef:	c1 e0 04             	shl    $0x4,%eax
  8028f2:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8028f7:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
//==================================
void buddy_init()
{
	//panic("buddy_init is not implemented yet");

	for (int l = BUDDY_LOWER_LEVEL; l <= BUDDY_UPPER_LEVEL; ++l)
  8028fd:	ff 45 fc             	incl   -0x4(%ebp)
  802900:	83 7d fc 0b          	cmpl   $0xb,-0x4(%ebp)
  802904:	7e c4                	jle    8028ca <buddy_init+0xf>
	{
		LIST_INIT(&(freeBlockLists[l]));
	}
}
  802906:	90                   	nop
  802907:	c9                   	leave  
  802908:	c3                   	ret    

00802909 <PrintFreeBlockLists>:
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
  802909:	55                   	push   %ebp
  80290a:	89 e5                	mov    %esp,%ebp
  80290c:	83 ec 18             	sub    $0x18,%esp
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  80290f:	c7 45 f4 04 00 00 00 	movl   $0x4,-0xc(%ebp)
  802916:	eb 24                	jmp    80293c <PrintFreeBlockLists+0x33>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
  802918:	8b 45 f4             	mov    -0xc(%ebp),%eax
  80291b:	c1 e0 04             	shl    $0x4,%eax
  80291e:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802923:	8b 00                	mov    (%eax),%eax
  802925:	83 ec 04             	sub    $0x4,%esp
  802928:	50                   	push   %eax
  802929:	ff 75 f4             	pushl  -0xc(%ebp)
  80292c:	68 f8 3b 80 00       	push   $0x803bf8
  802931:	e8 54 e3 ff ff       	call   800c8a <cprintf>
  802936:	83 c4 10             	add    $0x10,%esp
//====================================
// [2] PRINT SIZE OF FREE LISTS:
//====================================
void PrintFreeBlockLists()
{
	for (int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL; ++i)
  802939:	ff 45 f4             	incl   -0xc(%ebp)
  80293c:	83 7d f4 0b          	cmpl   $0xb,-0xc(%ebp)
  802940:	7e d6                	jle    802918 <PrintFreeBlockLists+0xf>
	{
		cprintf("Level#%d: %d\n", i, LIST_SIZE(&freeBlockLists[i]));
	}
}
  802942:	90                   	nop
  802943:	c9                   	leave  
  802944:	c3                   	ret    

00802945 <get_block_size>:
//==================================================================================//
//===========================
// [1] GET BLOCK SIZE:
//===========================
__inline__ uint32 get_block_size(void *va)
{
  802945:	55                   	push   %ebp
  802946:	89 e5                	mov    %esp,%ebp
  802948:	83 ec 10             	sub    $0x10,%esp
	uint32 meta = (uint32) va - META_DATA_SIZE;
  80294b:	8b 45 08             	mov    0x8(%ebp),%eax
  80294e:	83 e8 0a             	sub    $0xa,%eax
  802951:	89 45 fc             	mov    %eax,-0x4(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)meta;
  802954:	8b 45 fc             	mov    -0x4(%ebp),%eax
  802957:	89 45 f8             	mov    %eax,-0x8(%ebp)
	uint32 lvl = cur->level;
  80295a:	8b 45 f8             	mov    -0x8(%ebp),%eax
  80295d:	8a 00                	mov    (%eax),%al
  80295f:	0f b6 c0             	movzbl %al,%eax
  802962:	89 45 f4             	mov    %eax,-0xc(%ebp)
	return BLOCK_SIZE(lvl);
  802965:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802968:	ba 01 00 00 00       	mov    $0x1,%edx
  80296d:	88 c1                	mov    %al,%cl
  80296f:	d3 e2                	shl    %cl,%edx
  802971:	89 d0                	mov    %edx,%eax

}
  802973:	c9                   	leave  
  802974:	c3                   	ret    

00802975 <alloc_block>:
//===========================
// [2] ALLOCATE BLOCK:
//===========================
void *alloc_block(uint32 requiredSize)
{
  802975:	55                   	push   %ebp
  802976:	89 e5                	mov    %esp,%ebp
  802978:	83 ec 48             	sub    $0x48,%esp
	if(requiredSize==0) return NULL;
  80297b:	83 7d 08 00          	cmpl   $0x0,0x8(%ebp)
  80297f:	75 0a                	jne    80298b <alloc_block+0x16>
  802981:	b8 00 00 00 00       	mov    $0x0,%eax
  802986:	e9 9e 04 00 00       	jmp    802e29 <alloc_block+0x4b4>
	uint32 realsize = requiredSize + META_DATA_SIZE;
  80298b:	8b 45 08             	mov    0x8(%ebp),%eax
  80298e:	83 c0 0a             	add    $0xa,%eax
  802991:	89 45 e0             	mov    %eax,-0x20(%ebp)
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  802994:	c7 45 f0 04 00 00 00 	movl   $0x4,-0x10(%ebp)
  80299b:	eb 1e                	jmp    8029bb <alloc_block+0x46>
		if(BLOCK_SIZE(i)>=realsize){
  80299d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029a0:	ba 01 00 00 00       	mov    $0x1,%edx
  8029a5:	88 c1                	mov    %al,%cl
  8029a7:	d3 e2                	shl    %cl,%edx
  8029a9:	89 d0                	mov    %edx,%eax
  8029ab:	3b 45 e0             	cmp    -0x20(%ebp),%eax
  8029ae:	72 08                	jb     8029b8 <alloc_block+0x43>
			level=i;
  8029b0:	8b 45 f0             	mov    -0x10(%ebp),%eax
  8029b3:	89 45 f4             	mov    %eax,-0xc(%ebp)
			break;
  8029b6:	eb 09                	jmp    8029c1 <alloc_block+0x4c>
void *alloc_block(uint32 requiredSize)
{
	if(requiredSize==0) return NULL;
	uint32 realsize = requiredSize + META_DATA_SIZE;
	uint32 level;
	for(int i = BUDDY_LOWER_LEVEL; i <= BUDDY_UPPER_LEVEL;i++){
  8029b8:	ff 45 f0             	incl   -0x10(%ebp)
  8029bb:	83 7d f0 0b          	cmpl   $0xb,-0x10(%ebp)
  8029bf:	7e dc                	jle    80299d <alloc_block+0x28>
			level=i;
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
  8029c1:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8029c8:	8b 45 f4             	mov    -0xc(%ebp),%eax
  8029cb:	89 45 e4             	mov    %eax,-0x1c(%ebp)
  8029ce:	eb 23                	jmp    8029f3 <alloc_block+0x7e>
		if(LIST_SIZE(&freeBlockLists[i])>0){
  8029d0:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029d3:	c1 e0 04             	shl    $0x4,%eax
  8029d6:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  8029db:	8b 00                	mov    (%eax),%eax
  8029dd:	85 c0                	test   %eax,%eax
  8029df:	74 0f                	je     8029f0 <alloc_block+0x7b>
			found = 1;
  8029e1:	c7 45 e8 01 00 00 00 	movl   $0x1,-0x18(%ebp)
			first_free_level=i;
  8029e8:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  8029eb:	89 45 ec             	mov    %eax,-0x14(%ebp)
			break;
  8029ee:	eb 09                	jmp    8029f9 <alloc_block+0x84>
			break;
		}
	}
	uint32 first_free_level;
	bool found = 0;
	for(int i =level;i<=BUDDY_UPPER_LEVEL;i++){
  8029f0:	ff 45 e4             	incl   -0x1c(%ebp)
  8029f3:	83 7d e4 0b          	cmpl   $0xb,-0x1c(%ebp)
  8029f7:	7e d7                	jle    8029d0 <alloc_block+0x5b>
			found = 1;
			first_free_level=i;
			break;
		}
	}
	if(found==0){
  8029f9:	83 7d e8 00          	cmpl   $0x0,-0x18(%ebp)
  8029fd:	0f 85 4e 03 00 00    	jne    802d51 <alloc_block+0x3dc>

		void *address = create_buddy_space();
  802a03:	e8 f7 f2 ff ff       	call   801cff <create_buddy_space>
  802a08:	89 45 dc             	mov    %eax,-0x24(%ebp)
		if(address==NULL) return NULL;
  802a0b:	83 7d dc 00          	cmpl   $0x0,-0x24(%ebp)
  802a0f:	75 0a                	jne    802a1b <alloc_block+0xa6>
  802a11:	b8 00 00 00 00       	mov    $0x0,%eax
  802a16:	e9 0e 04 00 00       	jmp    802e29 <alloc_block+0x4b4>

		uint32 iaddress=(uint32) address;
  802a1b:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a1e:	89 45 d8             	mov    %eax,-0x28(%ebp)
		struct BlockMetaData *cur= (struct BlockMetaData*) address;
  802a21:	8b 45 dc             	mov    -0x24(%ebp),%eax
  802a24:	89 45 d4             	mov    %eax,-0x2c(%ebp)
		uint32 bAddress = iaddress + BLOCK_SIZE(BUDDY_UPPER_LEVEL);
  802a27:	8b 45 d8             	mov    -0x28(%ebp),%eax
  802a2a:	05 00 08 00 00       	add    $0x800,%eax
  802a2f:	89 45 d0             	mov    %eax,-0x30(%ebp)
		struct BlockMetaData *buddy= (struct BlockMetaData*)bAddress;
  802a32:	8b 45 d0             	mov    -0x30(%ebp),%eax
  802a35:	89 45 cc             	mov    %eax,-0x34(%ebp)
		cur -> is_free=1;
  802a38:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a3b:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur -> level = BUDDY_UPPER_LEVEL;
  802a3f:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802a42:	c6 00 0b             	movb   $0xb,(%eax)
		buddy -> is_free=1;
  802a45:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a48:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		buddy -> level= BUDDY_UPPER_LEVEL;
  802a4c:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a4f:	c6 00 0b             	movb   $0xb,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],buddy);
  802a52:	83 7d cc 00          	cmpl   $0x0,-0x34(%ebp)
  802a56:	75 14                	jne    802a6c <alloc_block+0xf7>
  802a58:	83 ec 04             	sub    $0x4,%esp
  802a5b:	68 08 3c 80 00       	push   $0x803c08
  802a60:	6a 5a                	push   $0x5a
  802a62:	68 2b 3c 80 00       	push   $0x803c2b
  802a67:	e8 50 df ff ff       	call   8009bc <_panic>
  802a6c:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802a72:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a75:	89 50 02             	mov    %edx,0x2(%eax)
  802a78:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a7b:	8b 40 02             	mov    0x2(%eax),%eax
  802a7e:	85 c0                	test   %eax,%eax
  802a80:	74 0d                	je     802a8f <alloc_block+0x11a>
  802a82:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802a87:	8b 55 cc             	mov    -0x34(%ebp),%edx
  802a8a:	89 50 06             	mov    %edx,0x6(%eax)
  802a8d:	eb 08                	jmp    802a97 <alloc_block+0x122>
  802a8f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a92:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802a97:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802a9a:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802a9f:	8b 45 cc             	mov    -0x34(%ebp),%eax
  802aa2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802aa9:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802aae:	40                   	inc    %eax
  802aaf:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
  802ab4:	83 7d d4 00          	cmpl   $0x0,-0x2c(%ebp)
  802ab8:	75 14                	jne    802ace <alloc_block+0x159>
  802aba:	83 ec 04             	sub    $0x4,%esp
  802abd:	68 08 3c 80 00       	push   $0x803c08
  802ac2:	6a 5b                	push   $0x5b
  802ac4:	68 2b 3c 80 00       	push   $0x803c2b
  802ac9:	e8 ee de ff ff       	call   8009bc <_panic>
  802ace:	8b 15 90 41 a0 00    	mov    0xa04190,%edx
  802ad4:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802ad7:	89 50 02             	mov    %edx,0x2(%eax)
  802ada:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802add:	8b 40 02             	mov    0x2(%eax),%eax
  802ae0:	85 c0                	test   %eax,%eax
  802ae2:	74 0d                	je     802af1 <alloc_block+0x17c>
  802ae4:	a1 90 41 a0 00       	mov    0xa04190,%eax
  802ae9:	8b 55 d4             	mov    -0x2c(%ebp),%edx
  802aec:	89 50 06             	mov    %edx,0x6(%eax)
  802aef:	eb 08                	jmp    802af9 <alloc_block+0x184>
  802af1:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802af4:	a3 94 41 a0 00       	mov    %eax,0xa04194
  802af9:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802afc:	a3 90 41 a0 00       	mov    %eax,0xa04190
  802b01:	8b 45 d4             	mov    -0x2c(%ebp),%eax
  802b04:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802b0b:	a1 9c 41 a0 00       	mov    0xa0419c,%eax
  802b10:	40                   	inc    %eax
  802b11:	a3 9c 41 a0 00       	mov    %eax,0xa0419c
		first_free_level=BUDDY_UPPER_LEVEL;
  802b16:	c7 45 ec 0b 00 00 00 	movl   $0xb,-0x14(%ebp)
	}


	while(first_free_level > level){
  802b1d:	e9 2f 02 00 00       	jmp    802d51 <alloc_block+0x3dc>
		struct BlockMetaData *cur = LIST_FIRST(&freeBlockLists[first_free_level]);
  802b22:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802b25:	c1 e0 04             	shl    $0x4,%eax
  802b28:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802b2d:	8b 00                	mov    (%eax),%eax
  802b2f:	89 45 c8             	mov    %eax,-0x38(%ebp)
		LIST_REMOVE(&freeBlockLists[first_free_level],cur);
  802b32:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802b36:	75 14                	jne    802b4c <alloc_block+0x1d7>
  802b38:	83 ec 04             	sub    $0x4,%esp
  802b3b:	68 43 3c 80 00       	push   $0x803c43
  802b40:	6a 62                	push   $0x62
  802b42:	68 2b 3c 80 00       	push   $0x803c2b
  802b47:	e8 70 de ff ff       	call   8009bc <_panic>
  802b4c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b4f:	8b 40 02             	mov    0x2(%eax),%eax
  802b52:	85 c0                	test   %eax,%eax
  802b54:	74 11                	je     802b67 <alloc_block+0x1f2>
  802b56:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b59:	8b 40 02             	mov    0x2(%eax),%eax
  802b5c:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b5f:	8b 52 06             	mov    0x6(%edx),%edx
  802b62:	89 50 06             	mov    %edx,0x6(%eax)
  802b65:	eb 14                	jmp    802b7b <alloc_block+0x206>
  802b67:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b6a:	8b 40 06             	mov    0x6(%eax),%eax
  802b6d:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b70:	c1 e2 04             	shl    $0x4,%edx
  802b73:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802b79:	89 02                	mov    %eax,(%edx)
  802b7b:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b7e:	8b 40 06             	mov    0x6(%eax),%eax
  802b81:	85 c0                	test   %eax,%eax
  802b83:	74 11                	je     802b96 <alloc_block+0x221>
  802b85:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b88:	8b 40 06             	mov    0x6(%eax),%eax
  802b8b:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802b8e:	8b 52 02             	mov    0x2(%edx),%edx
  802b91:	89 50 02             	mov    %edx,0x2(%eax)
  802b94:	eb 14                	jmp    802baa <alloc_block+0x235>
  802b96:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802b99:	8b 40 02             	mov    0x2(%eax),%eax
  802b9c:	8b 55 ec             	mov    -0x14(%ebp),%edx
  802b9f:	c1 e2 04             	shl    $0x4,%edx
  802ba2:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802ba8:	89 02                	mov    %eax,(%edx)
  802baa:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bad:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802bb4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bb7:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802bbe:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bc1:	c1 e0 04             	shl    $0x4,%eax
  802bc4:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802bc9:	8b 00                	mov    (%eax),%eax
  802bcb:	8d 50 ff             	lea    -0x1(%eax),%edx
  802bce:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bd1:	c1 e0 04             	shl    $0x4,%eax
  802bd4:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802bd9:	89 10                	mov    %edx,(%eax)
		uint32 bAdress= (uint32)cur ^ BLOCK_SIZE((first_free_level-1));
  802bdb:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bde:	48                   	dec    %eax
  802bdf:	ba 01 00 00 00       	mov    $0x1,%edx
  802be4:	88 c1                	mov    %al,%cl
  802be6:	d3 e2                	shl    %cl,%edx
  802be8:	89 d0                	mov    %edx,%eax
  802bea:	89 c2                	mov    %eax,%edx
  802bec:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802bef:	31 d0                	xor    %edx,%eax
  802bf1:	89 45 c4             	mov    %eax,-0x3c(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData*) bAdress;
  802bf4:	8b 45 c4             	mov    -0x3c(%ebp),%eax
  802bf7:	89 45 c0             	mov    %eax,-0x40(%ebp)
		buddy->level=first_free_level-1;
  802bfa:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802bfd:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c00:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c03:	88 10                	mov    %dl,(%eax)
		buddy->is_free=1;
  802c05:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c08:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->is_free=1;
  802c0c:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c0f:	c6 40 01 01          	movb   $0x1,0x1(%eax)
		cur->level=first_free_level-1;
  802c13:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c16:	8d 50 ff             	lea    -0x1(%eax),%edx
  802c19:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802c1c:	88 10                	mov    %dl,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
  802c1e:	83 7d c0 00          	cmpl   $0x0,-0x40(%ebp)
  802c22:	75 14                	jne    802c38 <alloc_block+0x2c3>
  802c24:	83 ec 04             	sub    $0x4,%esp
  802c27:	68 08 3c 80 00       	push   $0x803c08
  802c2c:	6a 69                	push   $0x69
  802c2e:	68 2b 3c 80 00       	push   $0x803c2b
  802c33:	e8 84 dd ff ff       	call   8009bc <_panic>
  802c38:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c3b:	48                   	dec    %eax
  802c3c:	c1 e0 04             	shl    $0x4,%eax
  802c3f:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c44:	8b 10                	mov    (%eax),%edx
  802c46:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c49:	89 50 02             	mov    %edx,0x2(%eax)
  802c4c:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c4f:	8b 40 02             	mov    0x2(%eax),%eax
  802c52:	85 c0                	test   %eax,%eax
  802c54:	74 16                	je     802c6c <alloc_block+0x2f7>
  802c56:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c59:	48                   	dec    %eax
  802c5a:	c1 e0 04             	shl    $0x4,%eax
  802c5d:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802c62:	8b 00                	mov    (%eax),%eax
  802c64:	8b 55 c0             	mov    -0x40(%ebp),%edx
  802c67:	89 50 06             	mov    %edx,0x6(%eax)
  802c6a:	eb 12                	jmp    802c7e <alloc_block+0x309>
  802c6c:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c6f:	48                   	dec    %eax
  802c70:	c1 e0 04             	shl    $0x4,%eax
  802c73:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802c79:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c7c:	89 02                	mov    %eax,(%edx)
  802c7e:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c81:	48                   	dec    %eax
  802c82:	c1 e0 04             	shl    $0x4,%eax
  802c85:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802c8b:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c8e:	89 02                	mov    %eax,(%edx)
  802c90:	8b 45 c0             	mov    -0x40(%ebp),%eax
  802c93:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802c9a:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802c9d:	48                   	dec    %eax
  802c9e:	89 c2                	mov    %eax,%edx
  802ca0:	c1 e2 04             	shl    $0x4,%edx
  802ca3:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802ca9:	8b 12                	mov    (%edx),%edx
  802cab:	42                   	inc    %edx
  802cac:	c1 e0 04             	shl    $0x4,%eax
  802caf:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802cb4:	89 10                	mov    %edx,(%eax)
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
  802cb6:	83 7d c8 00          	cmpl   $0x0,-0x38(%ebp)
  802cba:	75 14                	jne    802cd0 <alloc_block+0x35b>
  802cbc:	83 ec 04             	sub    $0x4,%esp
  802cbf:	68 08 3c 80 00       	push   $0x803c08
  802cc4:	6a 6a                	push   $0x6a
  802cc6:	68 2b 3c 80 00       	push   $0x803c2b
  802ccb:	e8 ec dc ff ff       	call   8009bc <_panic>
  802cd0:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cd3:	48                   	dec    %eax
  802cd4:	c1 e0 04             	shl    $0x4,%eax
  802cd7:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802cdc:	8b 10                	mov    (%eax),%edx
  802cde:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ce1:	89 50 02             	mov    %edx,0x2(%eax)
  802ce4:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802ce7:	8b 40 02             	mov    0x2(%eax),%eax
  802cea:	85 c0                	test   %eax,%eax
  802cec:	74 16                	je     802d04 <alloc_block+0x38f>
  802cee:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802cf1:	48                   	dec    %eax
  802cf2:	c1 e0 04             	shl    $0x4,%eax
  802cf5:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802cfa:	8b 00                	mov    (%eax),%eax
  802cfc:	8b 55 c8             	mov    -0x38(%ebp),%edx
  802cff:	89 50 06             	mov    %edx,0x6(%eax)
  802d02:	eb 12                	jmp    802d16 <alloc_block+0x3a1>
  802d04:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d07:	48                   	dec    %eax
  802d08:	c1 e0 04             	shl    $0x4,%eax
  802d0b:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  802d11:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d14:	89 02                	mov    %eax,(%edx)
  802d16:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d19:	48                   	dec    %eax
  802d1a:	c1 e0 04             	shl    $0x4,%eax
  802d1d:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  802d23:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d26:	89 02                	mov    %eax,(%edx)
  802d28:	8b 45 c8             	mov    -0x38(%ebp),%eax
  802d2b:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802d32:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d35:	48                   	dec    %eax
  802d36:	89 c2                	mov    %eax,%edx
  802d38:	c1 e2 04             	shl    $0x4,%edx
  802d3b:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802d41:	8b 12                	mov    (%edx),%edx
  802d43:	42                   	inc    %edx
  802d44:	c1 e0 04             	shl    $0x4,%eax
  802d47:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802d4c:	89 10                	mov    %edx,(%eax)
		first_free_level--;
  802d4e:	ff 4d ec             	decl   -0x14(%ebp)
		LIST_INSERT_HEAD(&freeBlockLists[BUDDY_UPPER_LEVEL],cur);
		first_free_level=BUDDY_UPPER_LEVEL;
	}


	while(first_free_level > level){
  802d51:	8b 45 ec             	mov    -0x14(%ebp),%eax
  802d54:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802d57:	0f 87 c5 fd ff ff    	ja     802b22 <alloc_block+0x1ad>
		cur->level=first_free_level-1;
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],buddy);
		LIST_INSERT_HEAD(&freeBlockLists[first_free_level-1],cur);
		first_free_level--;
	}
	struct BlockMetaData *ret = LIST_FIRST(&freeBlockLists[level]);
  802d5d:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802d60:	c1 e0 04             	shl    $0x4,%eax
  802d63:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802d68:	8b 00                	mov    (%eax),%eax
  802d6a:	89 45 bc             	mov    %eax,-0x44(%ebp)
	LIST_REMOVE(&freeBlockLists[level],ret);
  802d6d:	83 7d bc 00          	cmpl   $0x0,-0x44(%ebp)
  802d71:	75 14                	jne    802d87 <alloc_block+0x412>
  802d73:	83 ec 04             	sub    $0x4,%esp
  802d76:	68 43 3c 80 00       	push   $0x803c43
  802d7b:	6a 6e                	push   $0x6e
  802d7d:	68 2b 3c 80 00       	push   $0x803c2b
  802d82:	e8 35 dc ff ff       	call   8009bc <_panic>
  802d87:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d8a:	8b 40 02             	mov    0x2(%eax),%eax
  802d8d:	85 c0                	test   %eax,%eax
  802d8f:	74 11                	je     802da2 <alloc_block+0x42d>
  802d91:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802d94:	8b 40 02             	mov    0x2(%eax),%eax
  802d97:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802d9a:	8b 52 06             	mov    0x6(%edx),%edx
  802d9d:	89 50 06             	mov    %edx,0x6(%eax)
  802da0:	eb 14                	jmp    802db6 <alloc_block+0x441>
  802da2:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802da5:	8b 40 06             	mov    0x6(%eax),%eax
  802da8:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802dab:	c1 e2 04             	shl    $0x4,%edx
  802dae:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802db4:	89 02                	mov    %eax,(%edx)
  802db6:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802db9:	8b 40 06             	mov    0x6(%eax),%eax
  802dbc:	85 c0                	test   %eax,%eax
  802dbe:	74 11                	je     802dd1 <alloc_block+0x45c>
  802dc0:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dc3:	8b 40 06             	mov    0x6(%eax),%eax
  802dc6:	8b 55 bc             	mov    -0x44(%ebp),%edx
  802dc9:	8b 52 02             	mov    0x2(%edx),%edx
  802dcc:	89 50 02             	mov    %edx,0x2(%eax)
  802dcf:	eb 14                	jmp    802de5 <alloc_block+0x470>
  802dd1:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802dd4:	8b 40 02             	mov    0x2(%eax),%eax
  802dd7:	8b 55 f4             	mov    -0xc(%ebp),%edx
  802dda:	c1 e2 04             	shl    $0x4,%edx
  802ddd:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802de3:	89 02                	mov    %eax,(%edx)
  802de5:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802de8:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802def:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802df2:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802df9:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802dfc:	c1 e0 04             	shl    $0x4,%eax
  802dff:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802e04:	8b 00                	mov    (%eax),%eax
  802e06:	8d 50 ff             	lea    -0x1(%eax),%edx
  802e09:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e0c:	c1 e0 04             	shl    $0x4,%eax
  802e0f:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802e14:	89 10                	mov    %edx,(%eax)
	ret -> is_free=0;
  802e16:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e19:	c6 40 01 00          	movb   $0x0,0x1(%eax)
	void *ret_adress= (void *)((uint32) ret+META_DATA_SIZE);
  802e1d:	8b 45 bc             	mov    -0x44(%ebp),%eax
  802e20:	83 c0 0a             	add    $0xa,%eax
  802e23:	89 45 b8             	mov    %eax,-0x48(%ebp)
	return ret_adress;
  802e26:	8b 45 b8             	mov    -0x48(%ebp),%eax
}
  802e29:	c9                   	leave  
  802e2a:	c3                   	ret    

00802e2b <free_block>:

//===================================================
// [3] FREE BLOCK WITH COALESCING:
//===================================================
void free_block(void *va)
{
  802e2b:	55                   	push   %ebp
  802e2c:	89 e5                	mov    %esp,%ebp
  802e2e:	83 ec 28             	sub    $0x28,%esp
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
  802e31:	8b 45 08             	mov    0x8(%ebp),%eax
  802e34:	83 e8 0a             	sub    $0xa,%eax
  802e37:	89 45 f4             	mov    %eax,-0xc(%ebp)
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
  802e3a:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e3d:	89 45 f0             	mov    %eax,-0x10(%ebp)
	cur->is_free = 1;
  802e40:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e43:	c6 40 01 01          	movb   $0x1,0x1(%eax)

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802e47:	e9 1a 01 00 00       	jmp    802f66 <free_block+0x13b>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802e4c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802e4f:	83 c0 0a             	add    $0xa,%eax
  802e52:	89 45 ec             	mov    %eax,-0x14(%ebp)
		uint32 buddyAddress = curAddress ^ get_block_size(tva);
  802e55:	ff 75 ec             	pushl  -0x14(%ebp)
  802e58:	e8 e8 fa ff ff       	call   802945 <get_block_size>
  802e5d:	83 c4 04             	add    $0x4,%esp
  802e60:	33 45 f4             	xor    -0xc(%ebp),%eax
  802e63:	89 45 e8             	mov    %eax,-0x18(%ebp)
		struct BlockMetaData *buddy = (struct BlockMetaData *)buddyAddress;
  802e66:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e69:	89 45 e4             	mov    %eax,-0x1c(%ebp)
		if(buddy->is_free == 1 && buddy->level == cur->level){
  802e6c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e6f:	8a 40 01             	mov    0x1(%eax),%al
  802e72:	3c 01                	cmp    $0x1,%al
  802e74:	0f 85 f9 00 00 00    	jne    802f73 <free_block+0x148>
  802e7a:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802e7d:	8a 10                	mov    (%eax),%dl
  802e7f:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802e82:	8a 00                	mov    (%eax),%al
  802e84:	38 c2                	cmp    %al,%dl
  802e86:	0f 85 e7 00 00 00    	jne    802f73 <free_block+0x148>
			if(buddyAddress<curAddress) curAddress = buddyAddress;
  802e8c:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e8f:	3b 45 f4             	cmp    -0xc(%ebp),%eax
  802e92:	73 06                	jae    802e9a <free_block+0x6f>
  802e94:	8b 45 e8             	mov    -0x18(%ebp),%eax
  802e97:	89 45 f4             	mov    %eax,-0xc(%ebp)
			LIST_REMOVE(&freeBlockLists[buddy->level], buddy);
  802e9a:	83 7d e4 00          	cmpl   $0x0,-0x1c(%ebp)
  802e9e:	75 17                	jne    802eb7 <free_block+0x8c>
  802ea0:	83 ec 04             	sub    $0x4,%esp
  802ea3:	68 43 3c 80 00       	push   $0x803c43
  802ea8:	68 83 00 00 00       	push   $0x83
  802ead:	68 2b 3c 80 00       	push   $0x803c2b
  802eb2:	e8 05 db ff ff       	call   8009bc <_panic>
  802eb7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eba:	8b 40 02             	mov    0x2(%eax),%eax
  802ebd:	85 c0                	test   %eax,%eax
  802ebf:	74 11                	je     802ed2 <free_block+0xa7>
  802ec1:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ec4:	8b 40 02             	mov    0x2(%eax),%eax
  802ec7:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802eca:	8b 52 06             	mov    0x6(%edx),%edx
  802ecd:	89 50 06             	mov    %edx,0x6(%eax)
  802ed0:	eb 19                	jmp    802eeb <free_block+0xc0>
  802ed2:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ed5:	8a 00                	mov    (%eax),%al
  802ed7:	0f b6 d0             	movzbl %al,%edx
  802eda:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802edd:	8b 40 06             	mov    0x6(%eax),%eax
  802ee0:	c1 e2 04             	shl    $0x4,%edx
  802ee3:	81 c2 e4 40 a0 00    	add    $0xa040e4,%edx
  802ee9:	89 02                	mov    %eax,(%edx)
  802eeb:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802eee:	8b 40 06             	mov    0x6(%eax),%eax
  802ef1:	85 c0                	test   %eax,%eax
  802ef3:	74 11                	je     802f06 <free_block+0xdb>
  802ef5:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802ef8:	8b 40 06             	mov    0x6(%eax),%eax
  802efb:	8b 55 e4             	mov    -0x1c(%ebp),%edx
  802efe:	8b 52 02             	mov    0x2(%edx),%edx
  802f01:	89 50 02             	mov    %edx,0x2(%eax)
  802f04:	eb 19                	jmp    802f1f <free_block+0xf4>
  802f06:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f09:	8a 00                	mov    (%eax),%al
  802f0b:	0f b6 d0             	movzbl %al,%edx
  802f0e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f11:	8b 40 02             	mov    0x2(%eax),%eax
  802f14:	c1 e2 04             	shl    $0x4,%edx
  802f17:	81 c2 e0 40 a0 00    	add    $0xa040e0,%edx
  802f1d:	89 02                	mov    %eax,(%edx)
  802f1f:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f22:	c7 40 02 00 00 00 00 	movl   $0x0,0x2(%eax)
  802f29:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f2c:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  802f33:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f36:	8a 00                	mov    (%eax),%al
  802f38:	0f b6 c0             	movzbl %al,%eax
  802f3b:	89 c2                	mov    %eax,%edx
  802f3d:	c1 e2 04             	shl    $0x4,%edx
  802f40:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  802f46:	8b 12                	mov    (%edx),%edx
  802f48:	4a                   	dec    %edx
  802f49:	c1 e0 04             	shl    $0x4,%eax
  802f4c:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  802f51:	89 10                	mov    %edx,(%eax)
			cur = (struct BlockMetaData *)curAddress;
  802f53:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f56:	89 45 f0             	mov    %eax,-0x10(%ebp)
			cur->level = buddy->level+1;
  802f59:	8b 45 e4             	mov    -0x1c(%ebp),%eax
  802f5c:	8a 00                	mov    (%eax),%al
  802f5e:	8d 50 01             	lea    0x1(%eax),%edx
  802f61:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f64:	88 10                	mov    %dl,(%eax)
{
	uint32 curAddress = (uint32) va - META_DATA_SIZE;
	struct BlockMetaData *cur = (struct BlockMetaData *)curAddress;
	cur->is_free = 1;

	while(cur->level <= BUDDY_UPPER_LEVEL){
  802f66:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f69:	8a 00                	mov    (%eax),%al
  802f6b:	3c 0b                	cmp    $0xb,%al
  802f6d:	0f 86 d9 fe ff ff    	jbe    802e4c <free_block+0x21>
			cur = (struct BlockMetaData *)curAddress;
			cur->level = buddy->level+1;
		}
		else break;
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
  802f73:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802f76:	8a 00                	mov    (%eax),%al
  802f78:	3c 0b                	cmp    $0xb,%al
  802f7a:	76 1c                	jbe    802f98 <free_block+0x16d>
		void *tva = (void *)(curAddress + META_DATA_SIZE);
  802f7c:	8b 45 f4             	mov    -0xc(%ebp),%eax
  802f7f:	83 c0 0a             	add    $0xa,%eax
  802f82:	89 45 e0             	mov    %eax,-0x20(%ebp)
		delete_buddy_space(tva);
  802f85:	83 ec 0c             	sub    $0xc,%esp
  802f88:	ff 75 e0             	pushl  -0x20(%ebp)
  802f8b:	e8 b9 ed ff ff       	call   801d49 <delete_buddy_space>
  802f90:	83 c4 10             	add    $0x10,%esp
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
}
  802f93:	e9 af 00 00 00       	jmp    803047 <free_block+0x21c>
	}
	if(cur->level > BUDDY_UPPER_LEVEL){
		void *tva = (void *)(curAddress + META_DATA_SIZE);
		delete_buddy_space(tva);
	}
	else LIST_INSERT_HEAD(&freeBlockLists[cur->level], cur);
  802f98:	83 7d f0 00          	cmpl   $0x0,-0x10(%ebp)
  802f9c:	75 17                	jne    802fb5 <free_block+0x18a>
  802f9e:	83 ec 04             	sub    $0x4,%esp
  802fa1:	68 08 3c 80 00       	push   $0x803c08
  802fa6:	68 8d 00 00 00       	push   $0x8d
  802fab:	68 2b 3c 80 00       	push   $0x803c2b
  802fb0:	e8 07 da ff ff       	call   8009bc <_panic>
  802fb5:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fb8:	8a 00                	mov    (%eax),%al
  802fba:	0f b6 c0             	movzbl %al,%eax
  802fbd:	c1 e0 04             	shl    $0x4,%eax
  802fc0:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802fc5:	8b 10                	mov    (%eax),%edx
  802fc7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fca:	89 50 02             	mov    %edx,0x2(%eax)
  802fcd:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fd0:	8b 40 02             	mov    0x2(%eax),%eax
  802fd3:	85 c0                	test   %eax,%eax
  802fd5:	74 1a                	je     802ff1 <free_block+0x1c6>
  802fd7:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802fda:	8a 00                	mov    (%eax),%al
  802fdc:	0f b6 c0             	movzbl %al,%eax
  802fdf:	c1 e0 04             	shl    $0x4,%eax
  802fe2:	05 e0 40 a0 00       	add    $0xa040e0,%eax
  802fe7:	8b 00                	mov    (%eax),%eax
  802fe9:	8b 55 f0             	mov    -0x10(%ebp),%edx
  802fec:	89 50 06             	mov    %edx,0x6(%eax)
  802fef:	eb 16                	jmp    803007 <free_block+0x1dc>
  802ff1:	8b 45 f0             	mov    -0x10(%ebp),%eax
  802ff4:	8a 00                	mov    (%eax),%al
  802ff6:	0f b6 c0             	movzbl %al,%eax
  802ff9:	c1 e0 04             	shl    $0x4,%eax
  802ffc:	8d 90 e4 40 a0 00    	lea    0xa040e4(%eax),%edx
  803002:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803005:	89 02                	mov    %eax,(%edx)
  803007:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80300a:	8a 00                	mov    (%eax),%al
  80300c:	0f b6 c0             	movzbl %al,%eax
  80300f:	c1 e0 04             	shl    $0x4,%eax
  803012:	8d 90 e0 40 a0 00    	lea    0xa040e0(%eax),%edx
  803018:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80301b:	89 02                	mov    %eax,(%edx)
  80301d:	8b 45 f0             	mov    -0x10(%ebp),%eax
  803020:	c7 40 06 00 00 00 00 	movl   $0x0,0x6(%eax)
  803027:	8b 45 f0             	mov    -0x10(%ebp),%eax
  80302a:	8a 00                	mov    (%eax),%al
  80302c:	0f b6 c0             	movzbl %al,%eax
  80302f:	89 c2                	mov    %eax,%edx
  803031:	c1 e2 04             	shl    $0x4,%edx
  803034:	81 c2 ec 40 a0 00    	add    $0xa040ec,%edx
  80303a:	8b 12                	mov    (%edx),%edx
  80303c:	42                   	inc    %edx
  80303d:	c1 e0 04             	shl    $0x4,%eax
  803040:	05 ec 40 a0 00       	add    $0xa040ec,%eax
  803045:	89 10                	mov    %edx,(%eax)
}
  803047:	90                   	nop
  803048:	c9                   	leave  
  803049:	c3                   	ret    

0080304a <realloc_block>:

//===========================
// [1] REALLOCATE BLOCK:
//===========================
void *realloc_block(void* va, uint32 newSize)
{
  80304a:	55                   	push   %ebp
  80304b:	89 e5                	mov    %esp,%ebp
  80304d:	83 ec 08             	sub    $0x8,%esp
	//TODO: [PROJECT'26.BONUS#1] KERNEL REALLOC - realloc_block
	//Your code is here
	//Comment the following line
	panic("realloc_block() Not implemented yet");
  803050:	83 ec 04             	sub    $0x4,%esp
  803053:	68 64 3c 80 00       	push   $0x803c64
  803058:	68 9c 00 00 00       	push   $0x9c
  80305d:	68 2b 3c 80 00       	push   $0x803c2b
  803062:	e8 55 d9 ff ff       	call   8009bc <_panic>
  803067:	90                   	nop

00803068 <__udivdi3>:
  803068:	55                   	push   %ebp
  803069:	57                   	push   %edi
  80306a:	56                   	push   %esi
  80306b:	53                   	push   %ebx
  80306c:	83 ec 1c             	sub    $0x1c,%esp
  80306f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
  803073:	8b 4c 24 34          	mov    0x34(%esp),%ecx
  803077:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80307b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
  80307f:	89 ca                	mov    %ecx,%edx
  803081:	89 f8                	mov    %edi,%eax
  803083:	8b 74 24 3c          	mov    0x3c(%esp),%esi
  803087:	85 f6                	test   %esi,%esi
  803089:	75 2d                	jne    8030b8 <__udivdi3+0x50>
  80308b:	39 cf                	cmp    %ecx,%edi
  80308d:	77 65                	ja     8030f4 <__udivdi3+0x8c>
  80308f:	89 fd                	mov    %edi,%ebp
  803091:	85 ff                	test   %edi,%edi
  803093:	75 0b                	jne    8030a0 <__udivdi3+0x38>
  803095:	b8 01 00 00 00       	mov    $0x1,%eax
  80309a:	31 d2                	xor    %edx,%edx
  80309c:	f7 f7                	div    %edi
  80309e:	89 c5                	mov    %eax,%ebp
  8030a0:	31 d2                	xor    %edx,%edx
  8030a2:	89 c8                	mov    %ecx,%eax
  8030a4:	f7 f5                	div    %ebp
  8030a6:	89 c1                	mov    %eax,%ecx
  8030a8:	89 d8                	mov    %ebx,%eax
  8030aa:	f7 f5                	div    %ebp
  8030ac:	89 cf                	mov    %ecx,%edi
  8030ae:	89 fa                	mov    %edi,%edx
  8030b0:	83 c4 1c             	add    $0x1c,%esp
  8030b3:	5b                   	pop    %ebx
  8030b4:	5e                   	pop    %esi
  8030b5:	5f                   	pop    %edi
  8030b6:	5d                   	pop    %ebp
  8030b7:	c3                   	ret    
  8030b8:	39 ce                	cmp    %ecx,%esi
  8030ba:	77 28                	ja     8030e4 <__udivdi3+0x7c>
  8030bc:	0f bd fe             	bsr    %esi,%edi
  8030bf:	83 f7 1f             	xor    $0x1f,%edi
  8030c2:	75 40                	jne    803104 <__udivdi3+0x9c>
  8030c4:	39 ce                	cmp    %ecx,%esi
  8030c6:	72 0a                	jb     8030d2 <__udivdi3+0x6a>
  8030c8:	3b 44 24 08          	cmp    0x8(%esp),%eax
  8030cc:	0f 87 9e 00 00 00    	ja     803170 <__udivdi3+0x108>
  8030d2:	b8 01 00 00 00       	mov    $0x1,%eax
  8030d7:	89 fa                	mov    %edi,%edx
  8030d9:	83 c4 1c             	add    $0x1c,%esp
  8030dc:	5b                   	pop    %ebx
  8030dd:	5e                   	pop    %esi
  8030de:	5f                   	pop    %edi
  8030df:	5d                   	pop    %ebp
  8030e0:	c3                   	ret    
  8030e1:	8d 76 00             	lea    0x0(%esi),%esi
  8030e4:	31 ff                	xor    %edi,%edi
  8030e6:	31 c0                	xor    %eax,%eax
  8030e8:	89 fa                	mov    %edi,%edx
  8030ea:	83 c4 1c             	add    $0x1c,%esp
  8030ed:	5b                   	pop    %ebx
  8030ee:	5e                   	pop    %esi
  8030ef:	5f                   	pop    %edi
  8030f0:	5d                   	pop    %ebp
  8030f1:	c3                   	ret    
  8030f2:	66 90                	xchg   %ax,%ax
  8030f4:	89 d8                	mov    %ebx,%eax
  8030f6:	f7 f7                	div    %edi
  8030f8:	31 ff                	xor    %edi,%edi
  8030fa:	89 fa                	mov    %edi,%edx
  8030fc:	83 c4 1c             	add    $0x1c,%esp
  8030ff:	5b                   	pop    %ebx
  803100:	5e                   	pop    %esi
  803101:	5f                   	pop    %edi
  803102:	5d                   	pop    %ebp
  803103:	c3                   	ret    
  803104:	bd 20 00 00 00       	mov    $0x20,%ebp
  803109:	89 eb                	mov    %ebp,%ebx
  80310b:	29 fb                	sub    %edi,%ebx
  80310d:	89 f9                	mov    %edi,%ecx
  80310f:	d3 e6                	shl    %cl,%esi
  803111:	89 c5                	mov    %eax,%ebp
  803113:	88 d9                	mov    %bl,%cl
  803115:	d3 ed                	shr    %cl,%ebp
  803117:	89 e9                	mov    %ebp,%ecx
  803119:	09 f1                	or     %esi,%ecx
  80311b:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
  80311f:	89 f9                	mov    %edi,%ecx
  803121:	d3 e0                	shl    %cl,%eax
  803123:	89 c5                	mov    %eax,%ebp
  803125:	89 d6                	mov    %edx,%esi
  803127:	88 d9                	mov    %bl,%cl
  803129:	d3 ee                	shr    %cl,%esi
  80312b:	89 f9                	mov    %edi,%ecx
  80312d:	d3 e2                	shl    %cl,%edx
  80312f:	8b 44 24 08          	mov    0x8(%esp),%eax
  803133:	88 d9                	mov    %bl,%cl
  803135:	d3 e8                	shr    %cl,%eax
  803137:	09 c2                	or     %eax,%edx
  803139:	89 d0                	mov    %edx,%eax
  80313b:	89 f2                	mov    %esi,%edx
  80313d:	f7 74 24 0c          	divl   0xc(%esp)
  803141:	89 d6                	mov    %edx,%esi
  803143:	89 c3                	mov    %eax,%ebx
  803145:	f7 e5                	mul    %ebp
  803147:	39 d6                	cmp    %edx,%esi
  803149:	72 19                	jb     803164 <__udivdi3+0xfc>
  80314b:	74 0b                	je     803158 <__udivdi3+0xf0>
  80314d:	89 d8                	mov    %ebx,%eax
  80314f:	31 ff                	xor    %edi,%edi
  803151:	e9 58 ff ff ff       	jmp    8030ae <__udivdi3+0x46>
  803156:	66 90                	xchg   %ax,%ax
  803158:	8b 54 24 08          	mov    0x8(%esp),%edx
  80315c:	89 f9                	mov    %edi,%ecx
  80315e:	d3 e2                	shl    %cl,%edx
  803160:	39 c2                	cmp    %eax,%edx
  803162:	73 e9                	jae    80314d <__udivdi3+0xe5>
  803164:	8d 43 ff             	lea    -0x1(%ebx),%eax
  803167:	31 ff                	xor    %edi,%edi
  803169:	e9 40 ff ff ff       	jmp    8030ae <__udivdi3+0x46>
  80316e:	66 90                	xchg   %ax,%ax
  803170:	31 c0                	xor    %eax,%eax
  803172:	e9 37 ff ff ff       	jmp    8030ae <__udivdi3+0x46>
  803177:	90                   	nop

00803178 <__umoddi3>:
  803178:	55                   	push   %ebp
  803179:	57                   	push   %edi
  80317a:	56                   	push   %esi
  80317b:	53                   	push   %ebx
  80317c:	83 ec 1c             	sub    $0x1c,%esp
  80317f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
  803183:	8b 74 24 34          	mov    0x34(%esp),%esi
  803187:	8b 7c 24 38          	mov    0x38(%esp),%edi
  80318b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
  80318f:	89 44 24 0c          	mov    %eax,0xc(%esp)
  803193:	89 4c 24 08          	mov    %ecx,0x8(%esp)
  803197:	89 f3                	mov    %esi,%ebx
  803199:	89 fa                	mov    %edi,%edx
  80319b:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80319f:	89 34 24             	mov    %esi,(%esp)
  8031a2:	85 c0                	test   %eax,%eax
  8031a4:	75 1a                	jne    8031c0 <__umoddi3+0x48>
  8031a6:	39 f7                	cmp    %esi,%edi
  8031a8:	0f 86 a2 00 00 00    	jbe    803250 <__umoddi3+0xd8>
  8031ae:	89 c8                	mov    %ecx,%eax
  8031b0:	89 f2                	mov    %esi,%edx
  8031b2:	f7 f7                	div    %edi
  8031b4:	89 d0                	mov    %edx,%eax
  8031b6:	31 d2                	xor    %edx,%edx
  8031b8:	83 c4 1c             	add    $0x1c,%esp
  8031bb:	5b                   	pop    %ebx
  8031bc:	5e                   	pop    %esi
  8031bd:	5f                   	pop    %edi
  8031be:	5d                   	pop    %ebp
  8031bf:	c3                   	ret    
  8031c0:	39 f0                	cmp    %esi,%eax
  8031c2:	0f 87 ac 00 00 00    	ja     803274 <__umoddi3+0xfc>
  8031c8:	0f bd e8             	bsr    %eax,%ebp
  8031cb:	83 f5 1f             	xor    $0x1f,%ebp
  8031ce:	0f 84 ac 00 00 00    	je     803280 <__umoddi3+0x108>
  8031d4:	bf 20 00 00 00       	mov    $0x20,%edi
  8031d9:	29 ef                	sub    %ebp,%edi
  8031db:	89 fe                	mov    %edi,%esi
  8031dd:	89 7c 24 0c          	mov    %edi,0xc(%esp)
  8031e1:	89 e9                	mov    %ebp,%ecx
  8031e3:	d3 e0                	shl    %cl,%eax
  8031e5:	89 d7                	mov    %edx,%edi
  8031e7:	89 f1                	mov    %esi,%ecx
  8031e9:	d3 ef                	shr    %cl,%edi
  8031eb:	09 c7                	or     %eax,%edi
  8031ed:	89 e9                	mov    %ebp,%ecx
  8031ef:	d3 e2                	shl    %cl,%edx
  8031f1:	89 14 24             	mov    %edx,(%esp)
  8031f4:	89 d8                	mov    %ebx,%eax
  8031f6:	d3 e0                	shl    %cl,%eax
  8031f8:	89 c2                	mov    %eax,%edx
  8031fa:	8b 44 24 08          	mov    0x8(%esp),%eax
  8031fe:	d3 e0                	shl    %cl,%eax
  803200:	89 44 24 04          	mov    %eax,0x4(%esp)
  803204:	8b 44 24 08          	mov    0x8(%esp),%eax
  803208:	89 f1                	mov    %esi,%ecx
  80320a:	d3 e8                	shr    %cl,%eax
  80320c:	09 d0                	or     %edx,%eax
  80320e:	d3 eb                	shr    %cl,%ebx
  803210:	89 da                	mov    %ebx,%edx
  803212:	f7 f7                	div    %edi
  803214:	89 d3                	mov    %edx,%ebx
  803216:	f7 24 24             	mull   (%esp)
  803219:	89 c6                	mov    %eax,%esi
  80321b:	89 d1                	mov    %edx,%ecx
  80321d:	39 d3                	cmp    %edx,%ebx
  80321f:	0f 82 87 00 00 00    	jb     8032ac <__umoddi3+0x134>
  803225:	0f 84 91 00 00 00    	je     8032bc <__umoddi3+0x144>
  80322b:	8b 54 24 04          	mov    0x4(%esp),%edx
  80322f:	29 f2                	sub    %esi,%edx
  803231:	19 cb                	sbb    %ecx,%ebx
  803233:	89 d8                	mov    %ebx,%eax
  803235:	8a 4c 24 0c          	mov    0xc(%esp),%cl
  803239:	d3 e0                	shl    %cl,%eax
  80323b:	89 e9                	mov    %ebp,%ecx
  80323d:	d3 ea                	shr    %cl,%edx
  80323f:	09 d0                	or     %edx,%eax
  803241:	89 e9                	mov    %ebp,%ecx
  803243:	d3 eb                	shr    %cl,%ebx
  803245:	89 da                	mov    %ebx,%edx
  803247:	83 c4 1c             	add    $0x1c,%esp
  80324a:	5b                   	pop    %ebx
  80324b:	5e                   	pop    %esi
  80324c:	5f                   	pop    %edi
  80324d:	5d                   	pop    %ebp
  80324e:	c3                   	ret    
  80324f:	90                   	nop
  803250:	89 fd                	mov    %edi,%ebp
  803252:	85 ff                	test   %edi,%edi
  803254:	75 0b                	jne    803261 <__umoddi3+0xe9>
  803256:	b8 01 00 00 00       	mov    $0x1,%eax
  80325b:	31 d2                	xor    %edx,%edx
  80325d:	f7 f7                	div    %edi
  80325f:	89 c5                	mov    %eax,%ebp
  803261:	89 f0                	mov    %esi,%eax
  803263:	31 d2                	xor    %edx,%edx
  803265:	f7 f5                	div    %ebp
  803267:	89 c8                	mov    %ecx,%eax
  803269:	f7 f5                	div    %ebp
  80326b:	89 d0                	mov    %edx,%eax
  80326d:	e9 44 ff ff ff       	jmp    8031b6 <__umoddi3+0x3e>
  803272:	66 90                	xchg   %ax,%ax
  803274:	89 c8                	mov    %ecx,%eax
  803276:	89 f2                	mov    %esi,%edx
  803278:	83 c4 1c             	add    $0x1c,%esp
  80327b:	5b                   	pop    %ebx
  80327c:	5e                   	pop    %esi
  80327d:	5f                   	pop    %edi
  80327e:	5d                   	pop    %ebp
  80327f:	c3                   	ret    
  803280:	3b 04 24             	cmp    (%esp),%eax
  803283:	72 06                	jb     80328b <__umoddi3+0x113>
  803285:	3b 7c 24 04          	cmp    0x4(%esp),%edi
  803289:	77 0f                	ja     80329a <__umoddi3+0x122>
  80328b:	89 f2                	mov    %esi,%edx
  80328d:	29 f9                	sub    %edi,%ecx
  80328f:	1b 54 24 0c          	sbb    0xc(%esp),%edx
  803293:	89 14 24             	mov    %edx,(%esp)
  803296:	89 4c 24 04          	mov    %ecx,0x4(%esp)
  80329a:	8b 44 24 04          	mov    0x4(%esp),%eax
  80329e:	8b 14 24             	mov    (%esp),%edx
  8032a1:	83 c4 1c             	add    $0x1c,%esp
  8032a4:	5b                   	pop    %ebx
  8032a5:	5e                   	pop    %esi
  8032a6:	5f                   	pop    %edi
  8032a7:	5d                   	pop    %ebp
  8032a8:	c3                   	ret    
  8032a9:	8d 76 00             	lea    0x0(%esi),%esi
  8032ac:	2b 04 24             	sub    (%esp),%eax
  8032af:	19 fa                	sbb    %edi,%edx
  8032b1:	89 d1                	mov    %edx,%ecx
  8032b3:	89 c6                	mov    %eax,%esi
  8032b5:	e9 71 ff ff ff       	jmp    80322b <__umoddi3+0xb3>
  8032ba:	66 90                	xchg   %ax,%ax
  8032bc:	39 44 24 04          	cmp    %eax,0x4(%esp)
  8032c0:	72 ea                	jb     8032ac <__umoddi3+0x134>
  8032c2:	89 d9                	mov    %ebx,%ecx
  8032c4:	e9 62 ff ff ff       	jmp    80322b <__umoddi3+0xb3>
